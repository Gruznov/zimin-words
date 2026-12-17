"""Audit dependencies of the four L8 proof values on the very bytes read by nanoda."""
import hashlib
import json
from pathlib import Path
import sys
import tempfile

if not __debug__:
    raise SystemExit("Python assertions required")

TOOLS = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(TOOLS / "kernel"), str(TOOLS.parents[1] / "review-lean-l1")]
from literal_equivalence import parse
from roots import PLAN, fq
from readback import audit

NEW = fq("unavoidableAt_iff morphicUnavoidableAt_iff f_3_7 f_3_7_morphic")
LOWER = fq("free_prefix witness_free witness_checked witness_all_starts Lower.span0000_3390")
UPPER = fq("""upper_bound L7.paired_length L7.paired_five L7.scaled_row L7.chain_budget
              L7.end_cover L7.budget_total L6.paired_remains L6.row_pair L5.five_remains
              L5.sum_used_le L4.H_nonneg""")
BRIDGE = "ZiminF37.unavoidableAt_iff_morphic"
FORBIDDEN = fq("witness source literalTree witness_free anchor seeds positions free_prefix")
PREFIX = tuple(fq("chunk pilot Lower. positions_ seeds_ span"))


def require(ok, message):
    if not ok:
        raise ValueError(message)


def paths(path):
    terms, records, names = parse(path)
    # parse returns tuples of atoms (including numeric atoms), not ambiguous dotted names.
    # A name with a dot inside one atom cannot impersonate a project theorem.
    values = {}
    kinds = {}
    for row in records:
        for kind in ("thm", "def", "opaque"):
            if kind in row:
                declaration = row[kind]
                name = names[declaration["name"]]
                require(name not in values, f"repeated declaration {name}")
                values[name] = declaration["value"]
                kinds[name] = kind
    assert len(set(names)) == len(names)

    def key(name):
        return tuple(name.split("."))

    for name in PLAN:
        require(kinds.get(key(name)) == "thm", "missing public theorem " + name)

    def closure(name):
        used = {key(name)}
        stack, visited = [values[key(name)]], bytearray(len(terms))
        while stack:
            i = stack.pop()
            if visited[i]:
                continue
            visited[i] = 1
            tag, data, children = terms[i]
            stack.extend(children)
            if tag == "const":
                symbol, _ = data
                if symbol in values and symbol not in used:
                    used.add(symbol)
                    stack.append(values[symbol])
        return used

    upper = closure("ZiminF37.upper_bound")
    for symbol in upper:
        if symbol[:1] == ("ZiminF37",):
            name = ".".join(map(str, symbol))
            require(name not in FORBIDDEN and not name.startswith(PREFIX), "lower data in upper proof " + name)
    reached = {}
    for root in NEW:
        needed = set(UPPER + LOWER + [NEW[0]])
        if root in (NEW[1], NEW[3]):
            needed.update([BRIDGE, NEW[1]])
        seen = closure(root)
        missing = sorted(n for n in needed if key(n) not in seen)
        require(not missing, f"{root} missing proof paths {missing}")
        reached[root] = dict(values=len(seen), required=sorted(needed))
    return dict(verdict="PASS", upper_values=len(upper), upper_excluded=FORBIDDEN,
                upper_excluded_prefixes=list(PREFIX), reached=reached,
                sha256=digest(path))


def digest(path):
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def controls(path, source, table, work):
    """Test the accepted L1 decoder and the L8 path audit on actual stream mutations.

    Temporary mutants exercise the indicated readers only. They are never kernel inputs.
    """
    raw = path.read_bytes()
    names = [()]
    thm, constants = {}, {}
    cursor = 0
    for line in raw.splitlines(keepends=True):
        if b'"in":' in line:
            row = json.loads(line)
            node = row.get("str", row.get("num"))
            assert row["in"] == len(names)
            names.append(names[node["pre"]] + (node.get("str", node.get("i")),))
        elif b'"thm":' in line or b'"const":' in line:
            row = json.loads(line)
            tag = "thm" if "thm" in row else "const"
            symbol = names[row[tag]["name"]]
            if symbol[:1] == ("ZiminF37",) and len(symbol) == 2:
                target = thm if tag == "thm" else constants
                if tag == "thm" or not row[tag]["us"]:
                    assert symbol[1] not in target
                    target[symbol[1]] = (cursor, line, row)
        cursor += len(line)
    assert cursor == len(raw)

    def edit(*changes):
        changed = bytearray(raw)
        for (start, line, _), replacement in sorted(changes, reverse=True):
            assert changed[start:start+len(line)] == line
            changed[start:start+len(line)] = replacement
        return changed

    def replace(record, field, value):
        obj = record[2].copy()
        tag = "thm" if "thm" in obj else "const"
        obj[tag] = dict(obj[tag], **{field: value})
        return record, json.dumps(obj, separators=(",", ":")).encode() + b"\n"

    def rename(symbol, other):
        return replace(constants[symbol], "name", constants[other][2]["const"]["name"])

    report = {}
    with tempfile.TemporaryDirectory(dir=work) as folder:
        mutant = Path(folder) / "edited.ndjson"

        def reject(label, data, expected, reader):
            mutant.write_bytes(data)
            try:
                reader(mutant)
            except ValueError as exc:
                diagnostic = str(exc)
                require(diagnostic.startswith(expected), f"unexpected {label} rejection: {diagnostic}")
                report[label] = dict(sha256=digest(mutant), diagnostic=diagnostic)
            else:
                raise ValueError("accepted mutation " + label)

        def data_check(p):
            return audit(p, source, table)

        tail = source.read_bytes()[-12:]
        assert len(tail) == 12 and tail[-1] == ord("a")
        code = sum((x - 97) * 7**i for i, x in enumerate(tail))
        assert code < 7**11

        def numeral(n):
            return f'"natVal":"{n}"'.encode()

        # The one short leaf is the final one. Its top digit is zero. Changing
        # the shared numeral 12 to 11 deletes just that digit in the literal.
        # Other references to this numeral may change outside the literal.
        assert raw.count(numeral(12)) == raw.count(numeral(code)) == 1
        reject("lost-letter", raw.replace(numeral(12), numeral(11)), "packed digit range", data_check)
        reject("last-letter", raw.replace(numeral(code), numeral(code + 7**11)), "witness bytes", data_check)
        reject("swap", edit(rename("chunk0000", "chunk0001"), rename("chunk0001", "chunk0000")),
               "chunk order", data_check)
        reject("repeat", edit(rename("pilot1", "pilot0")), "expected ZiminF37.pilot1 at ", data_check)
        reject("missing-root", edit((thm["f_3_7_morphic"], b"")),
               "missing public theorem ZiminF37.f_3_7_morphic", paths)
        reject("one-branch", edit(replace(thm["f_3_7"], "value", thm["upper_bound"][2]["thm"]["value"])),
               "ZiminF37.f_3_7 missing proof paths", paths)
    assert hashlib.sha256(raw).hexdigest() == digest(path)
    return dict(original=digest(path), rejected=report)


if __name__ == "__main__":
    action, *args = sys.argv[1:]
    result = {"paths": paths, "controls": controls}[action](*map(Path, args))
    print(json.dumps(result, indent=2, sort_keys=True))
