"""Read back the closed L2 theorem and every certified page from lean4export.

Run python3 -IB readback.py file.raw.ndjson layout.json.
This checks syntax and the graph of proof values. Kernel replay and strict
nanoda check typing separately. No generated Lean sources are read here.
"""
import argparse
from array import array
from contextlib import redirect_stdout
from hashlib import sha256
import io
import json
from pathlib import Path
import re
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from audit import ALLOWED, HEADER, component, index, require
from raw_rows import verify_bits

if not __debug__:
    raise RuntimeError("raw_rows needs assertions enabled")

NS = "ZiminF38."
L2 = NS + "L2."
PACKED = NS + "Pilot.Packed."
BRIDGE = NS + "Bridge."
ROOT = NS + "lower_bound"
FINISH = L2 + "finish"
LOWER = NS + "lower_of_certificate"
# Full sequence of 19-byte records in L1 evidence/fit.log.
ROWS_SHA256 = "373b142b3583ea34cd01f274a8f054effff76ab66228274943d4a9e122c5607d"
ROWS = 52096
APP, CONST, LAM, FORALL, LET, PROJ, BVAR, NAT, OTHER = range(9)
KINDS = {"app": APP, "const": CONST, "lam": LAM, "forallE": FORALL, "letE": LET,
         "proj": PROJ, "bvar": BVAR, "natVal": NAT, "strVal": OTHER, "sort": OTHER}


def decimal(s):
    """Parse large natVal strings without lifting Python's integer input limit."""
    if len(s) <= 512:
        return int(s)
    m = len(s) // 2
    return decimal(s[:-m]) * 10**m + decimal(s[-m:])


class Export:
    # Nine bytes per expression on the reference platform. Large decimal
    # literals stay on disk. Check their line digests on random access.
    def __init__(self, stream):
        self.stream = stream
        self.names = [""]
        self.decls = {}
        self.axioms = set()
        self.kind = bytearray()
        self.x, self.y = array("I"), array("I")
        self.literals = {}
        header = stream.readline()
        require(json.loads(header) == HEADER, "unexpected export header")
        digest = sha256(header)
        for raw in stream:
            digest.update(raw)
            row = json.loads(raw)
            if "ie" in row:
                i = row.pop("ie")
                require(i == len(self.kind), "expression order")
                (kind, r), = row.items()
                self.expression(i, kind, r, raw)
            elif "in" in row:
                require(row.pop("in") == len(self.names), "name order")
                (kind, r), = row.items()
                pre = self.names[index(r["pre"], len(self.names))]
                self.names.append((pre + "." if pre else "") + component(kind, r))
            elif "il" not in row:
                (kind, r), = row.items()
                if kind == "inductive":
                    for group in ("types", "ctors", "recs"):
                        for item in r[group]:
                            self.declaration(kind, item)
                else:
                    self.declaration(kind, r)
        self.sha256 = digest.hexdigest()

    def declaration(self, kind, r):
        name = self.names[index(r["name"], len(self.names))]
        require(name and name not in self.decls, "empty or duplicate declaration " + name)
        ty = index(r["type"], len(self.kind))
        value = None
        if kind in ("thm", "def", "opaque"):
            value = index(r["value"], len(self.kind))
        elif kind == "axiom":
            require(name in ALLOWED, "unexpected axiom " + name)
            self.axioms.add(name)
        else:
            require(kind in ("inductive", "quot"), "unknown declaration " + kind)
        self.decls[name] = (kind, ty, value, r["levelParams"])

    def expression(self, i, kind, r, raw):
        x = y = 0
        if kind == "app":
            x, y = index(r["fn"], i), index(r["arg"], i)
        elif kind in ("lam", "forallE"):
            x, y = index(r["type"], i), index(r["body"], i)
        elif kind == "letE":
            x, y = index(r["value"], i), index(r["body"], i)
        elif kind == "proj":
            x = index(r["struct"], i)
        elif kind == "const":
            x = index(r["name"], len(self.names))
        elif kind == "natVal":
            require(r.isascii() and r.isdecimal(), "invalid literal")
            self.literals[i] = (self.stream.tell() - len(raw), sha256(raw).digest())
        elif kind == "bvar":
            x = r
        self.kind.append(KINDS[kind])
        self.x.append(x)
        self.y.append(y)

    def get(self, name, expected="thm"):
        kind, ty, value, params = self.decls[name]
        require(kind == expected and params == [], "unexpected declaration " + name)
        return ty, value

    def const(self, i):
        require(self.kind[i] == CONST, f"expected constant at {i}")
        return self.names[self.x[i]]

    def args(self, i, head):
        args = []
        while self.kind[i] == APP:
            args.append(self.y[i])
            i = self.x[i]
        name = self.const(i)
        require(name == head, f"expected {head}, got {name}")
        return args[::-1]

    def nat(self, i):
        if self.kind[i] != NAT:
            ty, i, inst = self.args(i, "OfNat.ofNat")
            require(self.const(ty) == "Nat" and self.args(inst, "instOfNatNat") == [i],
                    "unexpected OfNat instance")
        pos, digest = self.literals[i]
        self.stream.seek(pos)
        line = self.stream.readline()
        require(sha256(line).digest() == digest, f"changed literal at {pos}")
        return decimal(json.loads(line)["natVal"])

    def eq_true(self, i):
        ty, lhs, rhs = self.args(i, "Eq")
        require(self.const(ty) == "Bool" and self.const(rhs) == "Bool.true", "expected = true")
        return lhs

    def dependencies(self, value):
        """Syntactic references in values, including private auxiliaries.

        No edges from declaration types, binder types or forall expressions.
        Both arguments of applications count, including implicit arguments.
        """
        seen = bytearray(len(self.kind))
        found = set()
        stack = [value]
        while stack:
            i = stack.pop()
            if seen[i]:
                continue
            seen[i] = 1
            k = self.kind[i]
            if k == CONST:
                name = self.const(i)
                if name not in found:
                    found.add(name)
                    v = self.decls[name][2]
                    if v is not None:
                        stack.append(v)
            elif k in (APP, LET):
                stack.extend((self.x[i], self.y[i]))
            elif k == LAM:
                stack.append(self.y[i])
            elif k == PROJ:
                stack.append(self.x[i])
        return found


def statement(t, target):
    word, pred = t.args(target, "Exists")
    letter, = t.args(word, "List")
    size, = t.args(letter, "Fin")
    require(t.nat(size) == 8, "wrong alphabet")
    require(t.kind[pred] == LAM and t.x[pred] == word, "unexpected existential binder")
    length, free = t.args(t.y[pred], "And")
    ty, lhs, rhs = t.args(length, "Eq")
    require(t.const(ty) == "Nat" and t.nat(rhs) == 27595656, "wrong length")
    a, w = t.args(lhs, "List.length")
    b, rank, u = t.args(free, NS + "Free")
    require(a == b == letter and t.nat(rank) == 3, "wrong letter type or pattern")
    require(u == w and t.kind[w] == BVAR and t.x[w] == 0, "wrong bound variable")


def page(t, row, reachable):
    tag, count = row["tag"], row["n"]
    v, o, p, g, c = [L2 + prefix + tag for prefix in "vopgc"]
    for name in (c, p, g):
        require(name in reachable, "unreachable proof " + name)
    vt, vv = t.get(v, "def")
    ot, ov = t.get(o, "def")
    require(t.const(vt) == "Nat" and t.const(ot) == PACKED + "Inventory", "page types " + tag)
    packed, out = t.args(t.eq_true(t.get(p)[0]), PACKED + "check")
    n, data = t.args(packed, PACKED + "page")
    require(t.nat(n) == count and t.const(data) == v and t.const(out) == o, "packed " + tag)
    require(t.args(t.eq_true(t.get(g)[0]), BRIDGE + "guardPage") == [n, data], "guard " + tag)
    ty, val = t.get(c)
    xs, inv = t.args(ty, BRIDGE + "Certified")
    require(t.args(xs, PACKED + "rows") == [n, data] and inv == out, "certified " + tag)
    size, src, dest, hp, hg = t.args(val, BRIDGE + "certify_page")
    require([size, src, dest] == [n, data, out] and t.const(hp) == p and t.const(hg) == g,
            "certificate inputs " + tag)

    buf = t.nat(vv).to_bytes(19 * count, "little")
    require(sha256(buf).hexdigest() == row["sha256"], "row digest " + tag)
    for j in range(count):
        ident = int.from_bytes(buf[19*j : 19*j + 2], "little")
        require(ident == row["first"] + j, f"row id {tag}/{j}")
    bits = [t.nat(i) for i in t.args(ov, PACKED + "Inventory.mk")]
    hashes = [sha256(b.to_bytes(20000, "little")).hexdigest() for b in bits]
    require(hashes == row["bits"], "inventory digest " + tag)
    with redirect_stdout(io.StringIO()):
        rebuilt = verify_bits(buf)
    require(bits == rebuilt, "literal minima disagree with inventory " + tag)
    return buf, bits


def check(t, pages):
    ty, value = t.get(ROOT)
    statement(t, ty)
    reachable = t.dependencies(value)
    require(FINISH in reachable and LOWER in reachable, "missing L2 or L1 proof")
    require(LOWER in t.dependencies(t.get(FINISH)[1]), "finish does not use the L1 theorem")
    t.get(LOWER)
    tags = set()
    digest = sha256()
    first = 0
    main = raw = images = 0
    for row in pages:
        tag, n = row["tag"], row["n"]
        require(re.fullmatch("[0-9]+", tag) and tag not in tags, "bad page tag " + tag)
        tags.add(tag)
        require(type(n) is int and 0 < n <= ROWS - first and
                type(row["first"]) is int and row["first"] == first, "range " + tag)
        buf, (m, r, s) = page(t, row, reachable)
        require(not (main & m or raw & r), "duplicate primary or exact mark " + tag)
        main |= m
        raw |= r
        images |= s
        digest.update(buf)
        first += n
    require(first == ROWS and digest.hexdigest() == ROWS_SHA256, "full L1 row sequence")
    for name in t.decls:
        if name.startswith(L2) and re.fullmatch("[cpg][0-9]+", name[len(L2):]):
            require(name[len(L2)+1:] in tags, "unlisted page proof " + name)
    require(not (main & images or (main | raw) & 1), "inventory collision")
    counts = [bin(b).count("1") for b in (main, raw, images)]
    require(counts == [150960, 55216, 986], "full inventory sizes")
    return dict(verdict="PASS", root=ROOT, proof_chain=[ROOT, FINISH, LOWER], export_sha256=t.sha256,
                statement="exists w : List (Fin 8), w.length = 27595656 and Free 3 w",
                reachable_constants=len(reachable), pages=len(tags), guards=len(tags),
                packed_checks=len(tags), rows=first, rows_sha256=digest.hexdigest(),
                inventory_sizes=counts, axioms=sorted(t.axioms))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("export", type=Path)
    parser.add_argument("layout", type=Path)
    args = parser.parse_args()
    raw = args.layout.read_bytes()
    layout = json.loads(raw)
    if "rows_sha256" in layout:
        require(layout["rows_sha256"] == ROWS_SHA256, "wrong L1 row digest in layout")
    with args.export.open("rb") as stream:
        result = check(Export(stream), layout["pages"])
    result["layout_sha256"] = sha256(raw).hexdigest()
    print(json.dumps(result, sort_keys=True))
