"""Compare the mathematical vocabulary and public declarations in the exact kernel stream."""
import hashlib
import json
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
import declaration_order
import statements
from roots import CURRENT, DATA, DEFINITIONS, PLAN


def compare(folder):
    stream = folder/"full.ndjson"
    report = statements.compare(folder/"reference.ndjson", folder/"axioms.ndjson",
                                folder/"primitives.ndjson", stream, set(CURRENT), DATA)
    required_defs = set(DEFINITIONS) | DATA
    decls, _, _ = statements.normalize(stream, required_defs)
    if any(n not in decls or "value" not in decls[n][1] for n in required_defs):
        raise ValueError("Missing essential definition")
    report["declaration_order"] = declaration_order.check(stream)
    if report["counts"]["declarations"] != report["declaration_order"]["declarations"]:
        raise ValueError("Conflicting declaration inventories")
    with stream.open("rb") as source:
        report["stream_sha256"] = hashlib.file_digest(source, "sha256").hexdigest()
    report["concrete_definitions"] = sorted(DATA)
    return report


if __name__ == "__main__":
    action, path = sys.argv[1], Path(sys.argv[2])
    if action == "primitives":
        decls, _, _ = statements.normalize(path, statements.PRIMITIVES)
        print(" ".join(sorted(set(decls) & statements.PRIMITIVES)))
    elif action == "plan":
        decls, _, _ = statements.normalize(path, set(PLAN))
        if not all(name in decls and decls[name][0] == "axiom" for name in PLAN):
            raise ValueError("Incomplete isolated plan specification")
        print(json.dumps({n:decls[n][1]["type"] for n in PLAN}, indent=2))
    elif action == "compare":
        print(json.dumps(compare(path), indent=2))
    else:
        raise SystemExit("usage: meaning.py {primitives|plan|compare} PATH")
