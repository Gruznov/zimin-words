"""Trace constants through the exported expression DAG and measure constructor depth."""
from array import array
import hashlib
import json
from pathlib import Path
import sys

WORD_HASH = "2744a8a3179a6fa6f439ebf6cee2243eea0867ec3eee43b6d3bde2963769dd44"
PREFIX = "ZiminF35."


def inspect(path):
    names = [""]
    edges = [array("i") for _ in range(3)]
    constants, depths = array("i"), array("I")
    declarations = {}
    witness_literals = []
    with path.open("rb") as stream:
        for line in stream:
            row = json.loads(line)
            if "in" in row:
                part = row.get("str", row.get("num"))
                parent = names[part["pre"]]
                names.append((parent + "." if parent else "") + str(part.get("str", part.get("i"))))
            elif "ie" in row:
                index = row.pop("ie")
                (kind, term), = row.items()
                children = [term[k] for k in ("type", "value", "body", "fn", "arg", "struct")
                            if isinstance(term, dict) and k in term]
                assert index == len(depths) and len(children) <= 3
                depths.append(1 + max((depths[c] for c in children), default=0))
                for i, col in enumerate(edges):
                    col.append(children[i] if i < len(children) else -1)
                constants.append(term["name"] if kind == "const" else term["typeName"] if kind == "proj" else -1)
                if kind == "strVal" and len(term) >= 10630:
                    witness_literals.append(hashlib.sha256(term.encode()).hexdigest())
            elif "meta" not in row and "il" not in row:
                (kind, decl), = row.items()
                members = [x for group in decl.values() for x in group] if kind == "inductive" else [decl]
                exprs = [x[k] for x in members for k in ("type", "value") if k in x]
                exprs.extend(rule["rhs"] for x in members for rule in x.get("rules", []))
                for member in members:
                    declarations[member["name"]] = exprs
    def trace(name):
        start = names.index(PREFIX + name)
        seen = bytearray(len(depths))
        used = {start}
        todo = declarations[start].copy()
        while todo:
            node = todo.pop()
            if seen[node]:
                continue
            seen[node] = 1
            todo.extend(col[node] for col in edges if col[node] >= 0)
            dep = constants[node]
            if dep >= 0 and dep not in used:
                used.add(dep)
                todo.extend(declarations[dep])
        return sorted(names[k] for k in used if names[k].startswith(PREFIX))
    roots = ("unavoidableAt_iff", "morphicUnavoidableAt_iff", "f_3_5", "f_3_5_morphic")
    paths = {r: trace(r) for r in roots}
    required = {PREFIX + n for n in ("witness_checked free_of_covered free_prefix upper_bound L5.transfer "
                                      "L2.cover_four L2.cover_zero").split()}
    for n, reachable in paths.items():
        assert required <= set(reachable), (n, required - set(reachable))
    return dict(expressions=len(depths), maximum_expression_depth=max(depths), declarations=len(declarations),
                witness_literal_hashes=witness_literals, reachable_project_declarations=paths)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("use Python without optimization")
    print(json.dumps(inspect(Path(sys.argv[1])), indent=2))
