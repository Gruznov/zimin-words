"""Pro audit of an L1 lean4export stream, independent of the build and generator.

Usage: python3 -B readback.py FULL.ndjson WITNESS.txt TABLE.pages
This checks concrete operands and data. Kernel and definition checks are separate.
"""
from hashlib import sha256
import json
from pathlib import Path
import re
import sys

Z = "ZiminF37."
T = Z + "PackedTree."
A = Z + "AnchorPages."
WORD = "9650c842b9ebb1496e92cee8539eb9b79ef3d80a374c42084c3d537b121f1d0c"
TABLE = "6519b575e889681f077c7f23b992000070dfe166d7e0fd027473c4865524d560"


def check(ok, detail):
    if not ok:
        raise ValueError(detail)


def unique(pairs):
    d = dict(pairs)
    check(len(d) == len(pairs), "duplicate JSON key")
    return d


def read(path):
    digest = sha256()
    names, levels, terms, declarations = [()], [("zero",)], [], {}
    with path.open("rb") as f:
        for line in f:
            digest.update(line)
            row = json.loads(line, object_pairs_hook=unique)
            if "in" in row:
                check(row.pop("in") == len(names), "name index")
                ((kind, part),) = row.items()
                atom = part[{"str": "str", "num": "i"}[kind]]
                check(0 <= part["pre"] < len(names), "name prefix")
                names.append(names[part["pre"]] + (atom,))
            elif "il" in row:
                check(row.pop("il") == len(levels), "level index")
                levels.append(next(iter(row.items())))
            elif "ie" in row:
                idx = row.pop("ie")
                check(idx == len(terms), "expression index")
                ((tag, v),) = row.items()
                if tag == "app":
                    v = v["fn"], v["arg"]
                    check(all(type(i) is int and 0 <= i < idx for i in v), "application references")
                elif tag == "const":
                    v = names[v["name"]], tuple(v["us"])
                terms.append((tag, v))
            elif "def" in row or "thm" in row:
                ((tag, d),) = row.items()
                key = names[d["name"]]
                check(key not in declarations and 0 <= d["value"] < len(terms), "declaration")
                declarations[key] = tag, d
    check(len(set(names)) == len(names), "duplicate names")
    return digest.hexdigest(), terms, declarations, levels.index(("succ", 0))


def audit(path, witness, table):
    stream, terms, decl, one = read(path)

    def body(name, kind="def", field="value"):
        key = tuple(name.split(".")) if isinstance(name, str) else name
        tag, d = decl[key]
        check(tag == kind and d["levelParams"] == [] and d.get("safety", "safe") == "safe", key)
        return d[field]

    def const(i, name, levels=()):
        check(terms[i] == ("const", (tuple(name.split(".")), levels)), f"expected {name} at {i}")

    def call(i, name, levels=()):
        args = []
        while terms[i][0] == "app":
            i, arg = terms[i][1]
            args.append(arg)
        const(i, name, levels)
        return tuple(reversed(args))

    def natural(i):
        ty, num, inst = call(i, "OfNat.ofNat", (0,))
        const(ty, "Nat")
        check(call(inst, "instOfNatNat") == (num,), "different numeral instance")
        tag, v = terms[num]
        check(tag == "natVal" and re.fullmatch(r"0|[1-9][0-9]*", v), "noncanonical numeral")
        return int(v)

    # Follow both roots to one tree. Obtain the chunk order only by applications of join.
    tree, = call(body(Z + "witness"), T + "word")
    chars, = call(body(Z + "source"), "String.mk")
    check(call(chars, T + "chars") == (tree,), "different source and witness trees")
    const(tree, Z + "literalTree")
    chunks, spans, word = [], set(), bytearray()

    def visit(i):
        if terms[i][0] == "app":
            left, right = call(i, T + "join")
            visit(left)
            visit(right)
            return
        tag, (key, levels) = terms[i]
        check(tag == "const" and not levels and len(key) == 2 and key[0] == "ZiminF37", "tree name")
        span = re.fullmatch(r"span([0-9]+)_([0-9]+)", key[1])
        if span:
            start, stop = map(int, span.groups())
            check(start == len(chunks) < stop <= 3390 and key not in spans, "span start")
            spans.add(key)
            visit(body(key))
            check(stop == len(chunks), "span end")
        else:
            check(key[1] == f"chunk{len(chunks):04d}" and len(chunks) < 3390, "chunk order")
            chunks.append(body(key))

    visit(body(Z + "literalTree"))
    check(len(chunks) == 3390, "chunk count")
    leaves = 0
    for number, node in enumerate(chunks):
        remaining = 524 if number == 3389 else 512
        todo = [node]
        while todo:
            i = todo.pop()
            check(terms[i][0] == "app", "packed node")
            pair, r = terms[i][1]
            check(terms[pair][0] == "app", "packed node arity")
            head, l = terms[pair][1]
            if terms[head] == ("const", (("ZiminF37", "PackedTree", "join"), ())):
                todo.extend((r, l))
                continue
            const(head, T + "leaf")
            width, code = natural(l), natural(r)
            check(0 < width == min(32, remaining) and code < 7**width, "packed digit range")
            word.extend(97 + code // (7**j) % 7 for j in range(width))
            leaves += 1
            remaining -= width
        check(remaining == 0, f"width of chunk {number}")
    check(leaves == 54241 and len(word) == 1735692, "literal shape")
    check(word == witness.read_bytes() and sha256(word).hexdigest() == WORD, "witness bytes")

    # Parse the actual lambda and its arguments before interpreting the two ordered trees.
    tag, lam = terms[body(Z + "anchor")]
    check(tag == "lam" and lam["binderInfo"] == "default", "anchor lambda")
    letter, = call(lam["type"], "List", (0,))
    const(letter, Z + "Letter")
    seeds, positions, block = call(lam["body"], Z + "lookupAnchor")
    check(terms[block] == ("bvar", 0), "anchor block")
    pages = bytearray()
    counts = {}
    for root, label, size in ((seeds, "seeds", 262133), (positions, "positions", 1376923)):
        const(root, Z + label)
        n = (size + 127) // 128
        groups = bytearray()
        aliases = set()

        def walk(i, lo, hi):
            if terms[i][0] == "const":
                name = Z + f"{label}_{lo}_{hi}"
                const(i, name)
                check(name not in aliases, "repeated table subtree")
                aliases.add(name)
                i = body(name)
            if hi == lo + 1:
                data, = call(i, A + "page")
                check(len(groups) == 336 * lo, "group order")
                groups.extend(natural(data).to_bytes(336, "little"))
                return
            cut, left, right = call(i, A + "branch")
            mid = natural(cut)
            check(mid == (lo + hi) // 2, "table cut")
            walk(left, lo, mid)
            walk(right, mid, hi)

        walk(body(Z + label), 0, n)
        # The final 128-field group may contain fewer than four 84-byte pages.
        used = size - 128 * (n - 1)
        check(len(groups) == 336 * n and int.from_bytes(groups[-336:], "little") >> (21 * used) == 0,
              "nonzero padding or wrong table length")
        page_count = (size + 31) // 32
        pages.extend(groups[:84 * page_count])
        counts[label] = dict(groups=n, cuts=n-1, pages=page_count, fields=size)
    check(pages == table.read_bytes() and sha256(pages).hexdigest() == TABLE, "table bytes")

    def coverage(t):
        ty, proposition, truth = call(t, "Eq", (one,))
        const(ty, "Bool")
        const(truth, "Bool.true")
        alpha, eq, anchor, width, start, suffix = call(proposition, Z + "coveredStarts", (0,))
        check(alpha == letter, "wrong alphabet")
        modulus, = call(eq, "instDecidableEqFin")
        check(natural(modulus) == 7, "wrong Fin")
        const(anchor, Z + "anchor")
        return alpha, eq, anchor, width, start, suffix

    def interval(name, offset, width):
        args = coverage(body(Z + name, "thm", "type"))
        ty, drop, w = call(args[5], "List.drop", (0,))
        const(w, Z + "witness")
        check(ty == letter and drop == args[4] and natural(drop) == offset and natural(args[3]) == width,
              "pilot range " + name)
        return args

    pilots = {}
    for num in (0, 1, 14, 2789, 3389):
        pilots[num] = interval(f"pilot{num}", num * 512, 524 if num == 3389 else 512)
    interval("pilotAdjacent", 0, 1024)
    # The first proof is direct. The second is transported by Eq.mpr from pilot1.
    # Inspect the proof arguments themselves, not a set of referenced theorem names.
    alpha, eq, anchor, n, m, start, w, left, right = call(
        body(Z + "pilotAdjacent", "thm"), Z + "coveredStarts_compose", (0,))
    check((alpha, eq, anchor, n, start, w) == pilots[0] and m == pilots[1][3], "composition arguments")
    const(left, Z + "pilot0")
    target, origin, _, proof = call(right, "Eq.mpr", (0,))
    const(proof, Z + "pilot1")
    check(origin == body(Z + "pilot1", "thm", "type"), "second proof origin")
    a, e, f, width, offset, tail = coverage(target)
    check((a, e, f, width) == (alpha, eq, anchor, m), "second proof target")
    check(call(tail, "List.drop", (0,)) == (alpha, n, w), "second suffix")
    t1, t2, t3, inst, x, y = call(offset, "HAdd.hAdd", (0, 0, 0))
    const(t1, "Nat")
    check(t1 == t2 == t3 and (x, y) == (start, n), "second offset")
    ty, add = call(inst, "instHAdd", (0,))
    check(ty == t1, "addition type")
    const(add, "instAddNat")
    return dict(verdict="PASS", stream_sha256=stream, expressions=len(terms),
                chunks=len(chunks), spans=len(spans), leaves=leaves, letters=len(word),
                witness_sha256=WORD, table_bytes=len(pages), table_sha256=TABLE, tables=counts,
                pilots=[[natural(v[4]), natural(v[3])] for v in pilots.values()],
                pilotAdjacent=["pilot0", "Eq.mpr pilot1"],
                covered_starts=sum(natural(v[3]) for v in pilots.values()))


if __name__ == "__main__":
    print(json.dumps(audit(*map(Path, sys.argv[1:])), indent=2, sort_keys=True))
