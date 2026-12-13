"""Read the actual L8 proof stream and the independently compiled specification in one representation.

Same comparison as tools/l2/kernel_meaning.py with the L8 roots: the 45 theorem roots (the twelve
public roots of the plan and all accepted L2 roots) must be theorems with the exact reference types;
the 26 audited definitions and every other declaration shared with the specification, the axiom
reference and the isolated Init primitives must agree completely, including bodies and recursor
rules; the four concrete data inputs must be definitions with values.
"""
import argparse
import hashlib
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent / "kernel")]
from kernel_roots import CURRENT, DATA, DEFINITIONS, NEW, PUBLIC  # noqa: E402
import declaration_order  # noqa: E402
import statements  # noqa: E402


# Local copies of the two helpers of tools/kernel/kernel.py: this script runs with `python3 -I`, which
# hides the separately installed psutil that kernel.py imports.
def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha256(path):
    digest = hashlib.sha256()
    with Path(path).open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def compare(folder, reference=None):
    proof = folder / "full.ndjson"
    reference = reference or (folder / "reference.ndjson")
    axioms = folder / "axioms.ndjson"
    primitives = folder / "primitives.ndjson"
    result = statements.compare(reference, axioms, primitives, proof, set(CURRENT), DATA)
    require(set(result["roots"]) == set(CURRENT), "L8 root inventory changed")
    require(set(DEFINITIONS) | DATA <= set(result["project_definitions"]), "missing audited definition")
    order = declaration_order.check(proof)
    require(order["declarations"] == result["counts"]["declarations"],
            "inconsistent independent declaration counts")
    result.update(public_roots=PUBLIC, new_roots=NEW, concrete_definitions=sorted(DATA),
                  declaration_order=order, stream_sha256=sha256(proof),
                  reference_sha256=sha256(reference), axioms_sha256=sha256(axioms),
                  primitives_sha256=sha256(primitives))
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path)
    parser.add_argument("--reference", type=Path)
    args = parser.parse_args()
    print(json.dumps(compare(args.folder, args.reference), indent=2))
