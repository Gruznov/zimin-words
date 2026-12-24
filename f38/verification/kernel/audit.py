"""Inventory a lean4export stream and optionally reconcile a strict nanoda log.

Retain only names and declaration indices. Terms (including huge decimal Nat
literals) stay transient. This checks coverage, not typing or theorem meaning.
"""
import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
import re

ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
HEADER = {"meta": {"format": {"version": "3.1.0"},
                   "exporter": {"name": "lean4export", "version": "3.1.0"},
                   "lean": {"version": "4.19.0",
                            "githash": "6caaee842e9495688c1567e78c0e68dbb96942aa"}}}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def index(i, n):
    require(type(i) is int and 0 <= i < n, f"invalid index {i} (bound {n})")
    return i


def component(kind, record):
    # A dotted atom is not the same name as a path of several atoms.
    if kind == "num":
        return "#" + str(record["i"])
    require(kind == "str", "invalid name component")
    s = record["str"]
    if s and not any(c in s for c in ".#\\"):
        return s
    return "\\" + json.dumps(s, ensure_ascii=False)


def inventory(path, roots):
    names = [""]
    counts = Counter()
    seen, axioms, found = set(), set(), {}
    expressions = 0
    digest = hashlib.sha256()

    def declaration(kind, rec):
        name = names[index(rec["name"], len(names))]
        require(name and name not in seen, "empty or duplicate declaration " + name)
        seen.add(name)
        counts[kind] += 1
        if kind == "axiom":
            require(name in ALLOWED, "unexpected axiom " + name)
            axioms.add(name)
        if name in roots:
            require(kind == "thm" and "value" in rec, "not a theorem with proof: " + name)
            found[name] = {k: index(rec[k], expressions) for k in ("type", "value")}

    with path.open("rb") as stream:
        raw = stream.readline()
        digest.update(raw)
        require(json.loads(raw) == HEADER, "unexpected export header")
        for raw in stream:
            digest.update(raw)
            row = json.loads(raw)  # natVal is a JSON string in format 3.1.
            if "ie" in row:
                require(row["ie"] == expressions and len(row) == 2, "invalid expression order")
                expressions += 1
            elif "in" in row:
                require(row.pop("in") == len(names), "invalid name order")
                (kind, rec), = row.items()
                parent = names[index(rec["pre"], len(names))]
                names.append((parent + "." if parent else "") + component(kind, rec))
            elif "il" not in row:
                (kind, rec), = row.items()
                if kind == "inductive":
                    require(set(rec) == {"types", "ctors", "recs"}, "unexpected inductive fields")
                    for decls in rec.values():
                        for item in decls:
                            declaration(kind, item)
                else:
                    require(kind in {"def", "opaque", "thm", "axiom", "quot"}, "unknown " + kind)
                    declaration(kind, rec)
    require(set(found) == roots, f"missing theorem roots: {sorted(roots - set(found))}")
    return dict(declarations=len(seen), by_kind=dict(counts), expressions=expressions,
                roots=found, axioms=sorted(axioms), sha256=digest.hexdigest())


def reconcile(path, result):
    raw = path.read_bytes()
    text = raw.decode()
    successes = re.findall(r"^Checked (\d+) declarations with no errors$", text, re.M)
    require(successes == [str(result["declarations"])], "unexpected nanoda declaration count")
    printed = re.findall(r"^axiom ([A-Za-z0-9_.]+?)(?:\.\{|[ {])", text, re.M)
    require(sorted(printed) == result["axioms"] and
            len(re.findall(r"^axiom\b", text, re.M)) == len(printed), "nanoda axiom mismatch")
    result["log_sha256"] = hashlib.sha256(raw).hexdigest()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("export", type=Path)
    parser.add_argument("roots", nargs="+")
    parser.add_argument("--log", type=Path)
    args = parser.parse_args()
    report = inventory(args.export, set(args.roots))
    if args.log:
        reconcile(args.log, report)
    print(json.dumps(dict(verdict="PASS", **report), sort_keys=True))
