"""Completeness audit of one full L8 export, independent of Lean and of nanoda.

Requires every root of tools/l8/kernel_roots.py to be present: the 45 theorem roots (including all
twelve public roots of the plan) as theorems with a value, the concrete data as definitions with a
value, every audited definition present. Every constant referenced by an expression and every
structure name of a projection must be declared in the same stream (no dangling reference to an
omitted declaration). Declaration and group counts are reported for comparison with nanoda.
"""
import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from kernel_roots import CURRENT, DATA, DEFINITIONS, PUBLIC  # noqa: E402


def require(ok, message):
    if not ok:
        raise ValueError(message)


def audit(path, roots=None):
    roots = list(roots or CURRENT)
    names = [""]
    declared = {}
    referenced = set()
    kinds = Counter()
    groups = 0
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for index, line in enumerate(stream):
            digest.update(line)
            if index == 0:
                continue
            row = json.loads(line)
            if "in" in row:
                i = row.pop("in")
                (tag, part), = row.items()
                require(i == len(names) and tag in ("str", "num"), "invalid name record")
                atom = part["str"] if tag == "str" else "#" + str(part["i"])
                prefix = names[part["pre"]]
                names.append((prefix + "." if prefix else "") + atom)
            elif "ie" in row:
                row.pop("ie")
                (tag, value), = row.items()
                if tag == "const":
                    referenced.add(value["name"])
                elif tag == "proj":
                    referenced.add(value["typeName"])
            elif "il" in row:
                continue
            else:
                groups += 1
                (tag, data), = row.items()
                entries = ([(kind, e) for kind, group in data.items() for e in group]
                           if tag == "inductive" else [(tag, data)])
                for kind, entry in entries:
                    name = names[entry["name"]]
                    require(name not in declared, f"Repeated declaration {name}")
                    declared[name] = (kind, "value" in entry)
                    kinds[kind] += 1
    missing = sorted(names[i] for i in referenced if names[i] not in declared)
    if missing:
        raise ValueError(f"Dangling reference to undeclared constant {missing[0]}")
    for name in PUBLIC:
        require(name in declared, f"Missing public root {name}")
    for name in roots:
        require(declared.get(name) == ("thm", True), f"Missing theorem root {name}")
    for name in sorted(DATA):
        require(declared.get(name) == ("def", True), f"Missing concrete definition {name}")
    for name in DEFINITIONS:
        require(name in declared, f"Missing audited definition {name}")
    return dict(verdict="PASS", sha256=digest.hexdigest(), declarations=len(declared), groups=groups,
                by_kind=dict(kinds), public_roots=PUBLIC, theorem_roots=len(roots),
                referenced_constants=len(referenced))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stream", type=Path)
    print(json.dumps(audit(parser.parse_args().stream), indent=2, sort_keys=True))
