"""Follow exported proof values from the four new L8 theorems into both branches.

Reads one full export (raw or constructor form) without Lean or nanoda. The accepted L2 audit
(tools/l2/proof_paths.py) is applied first: `witness_free` reaches all 245 actual ranges and the
three lower-bound roots reach `witness_free`. Then, following only the values of project
declarations, each of `unavoidableAt_iff`, `morphicUnavoidableAt_iff`, `f_3_6`, `f_3_6_morphic` must
reach the fixed nodes of the lower branch and of the upper branch (tools/l8/checks.py), and the value
closure of `upper_bound` must not contain the witness, its source, the literal tree or the anchor
table: the upper branch holds for an arbitrary word.
"""
import argparse
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from accepted import load  # noqa: E402
from checks import EXTRA_REACH, LOWER_NODES, NEW, UPPER_NODES  # noqa: E402

lower = load("f36_l2_proof_paths", "l2/proof_paths.py")

WITNESS_DATA = ["ZiminF36.witness", "ZiminF36.source", "ZiminF36.literalTree", "ZiminF36.anchor",
                "ZiminF36.witness_free", "ZiminF36.chunk000"]


def require(ok, message):
    if not ok:
        raise ValueError(message)


def inspect(path):
    accepted = lower.inspect(path)
    names, values, refs, columns, digest = lower.load_stream(path)
    require(digest == accepted["sha256"], "stream changed between readings")

    def closure(start):
        visited = bytearray(len(refs))
        used = {start}
        work = [values[start]]
        while work:
            i = work.pop()
            if visited[i]:
                continue
            visited[i] = 1
            work.extend(c[i] for c in columns if c[i] >= 0)
            if refs[i] >= 0:
                name = names[refs[i]]
                if name in values and name not in used:
                    used.add(name)
                    work.append(values[name])
        return used

    reached = {}
    for root in NEW:
        require(root in values, f"missing value of {root}")
        seen = closure(root)
        needed = set(LOWER_NODES) | set(UPPER_NODES) | EXTRA_REACH.get(root, set())
        missing = sorted(needed - seen)
        require(not missing, f"{root} does not reach {missing}")
        reached[root] = dict(project_values=len(seen), lower=LOWER_NODES, upper=UPPER_NODES)
    upper = closure("ZiminF36.upper_bound")
    leaked = sorted(set(WITNESS_DATA) & upper)
    require(not leaked, f"the upper branch uses the witness data {leaked}")
    require(not any(n.startswith(("ZiminF36.Lower.", "ZiminF36.pilot", "ZiminF36.chunk")) for n in upper),
            "the upper branch uses the lower certificate")
    return dict(sha256=digest, lower=accepted, new_theorems=reached,
                upper_bound_project_values=len(upper), upper_independent_of=WITNESS_DATA)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stream", type=Path)
    print(json.dumps(inspect(parser.parse_args().stream), indent=2))
