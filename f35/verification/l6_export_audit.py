"""Audit the f35 export with the pinned, locally bundled structural comparator."""
import hashlib
import importlib.util
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parent
REFERENCE = ROOT / "audit/L7Reference.lean"
NAMESPACE = "ZiminF35."
AXIOMS = ["propext", "Classical.choice", "Quot.sound"]


def load_pinned(path, name, sha):
    if hashlib.sha256(path.read_bytes()).hexdigest() != sha:
        raise ValueError(f"source hash mismatch for {path}")
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def roots():
    return [NAMESPACE + name for name in re.findall(r"^axiom (\w+)", REFERENCE.read_text(), re.M)]


def declaration_index(export, destination):
    """Emit every declaration in exporter order, including mutual-block members."""
    names = [""]
    count = 0
    with export.open() as source, destination.open("w") as out:
        for line in source:
            row = json.loads(line)
            if "in" in row:
                index = row.pop("in")
                (kind, part), = row.items()
                if index != len(names):
                    raise ValueError("unexpected name index")
                atom = str(part["i"]) if kind == "num" else part["str"]
                prefix = names[part["pre"]]
                names.append((prefix + "." if prefix else "") + atom)
            elif not any(tag in row for tag in ("meta", "ie", "il")):
                (kind, decl), = row.items()
                groups = decl.items() if kind == "inductive" else [(kind,[decl])]
                for tag, items in groups:
                    for item in items:
                        print(json.dumps([tag, names[item["name"]], item["name"]], ensure_ascii=False), file=out)
                        count += 1
    return count


def run(action, out, index_name="export-declarations.jsonl"):
    tools = ROOT
    comparator = load_pinned(tools / "statements.py", "f33_statements",
                             "244d087f28c2d6a2a17d7a5f665cf3a6f2af7806bd401ffff6a8e1d5413df55b")
    actual = out / "full.ndjson"
    if action == "primitives":
        decls, _, _ = comparator.normalize(actual, comparator.PRIMITIVES)
        print(" ".join(sorted(set(decls) & comparator.PRIMITIVES)))
        return
    order = load_pinned(tools / "declaration_order.py", "f33_order",
                        "96e5321c3a57bc449aff9b3130db73937f8a24c51ce3bbb6f112d35710360bc5")
    report = comparator.compare(out/"reference.ndjson", out/"axioms.ndjson",
                                out/"primitives.ndjson", actual, set(roots()))
    # The accepted generic comparison is namespace-independent. Its legacy
    # display filter uses ZiminF33; derive this display field for ZiminF35.
    ref, _, _ = comparator.normalize(out/"reference.ndjson")
    report["project_definitions"] = sorted(n for n in ref if n.startswith(NAMESPACE) and n not in roots())
    required = {NAMESPACE+s for s in (
        "witness_checked free_of_covered witness_free free_prefix lower_bound upper_bound "
        "L2.cover_four L2.cover_zero L4.source_upper L5.transfer L5.zero_forward L5.zero_reverse "
        "L6.low_forward L6.pair_loss L6.pair_pay L6.reindex_orders L6.row_three_pair L6.twice_length "
        "unavoidableAt_iff morphicUnavoidableAt_iff f_3_5 f_3_5_morphic").split()}
    decls, _, _ = comparator.normalize(actual, required)
    missing = required - set(decls)
    if missing:
        raise ValueError("Missing proof dependencies: " + repr(sorted(missing)))
    if any(decls[n][0] != "thm" or "value" not in decls[n][1] for n in required):
        raise ValueError("A required proof body is missing")
    report["required_bodies"] = sorted(required)
    report["declaration_order"] = order.check(actual)
    index = out/index_name
    indexed = declaration_index(actual, index)
    if indexed != report["counts"]["declarations"]:
        raise ValueError("declaration inventory disagrees with structural comparison")
    report["declaration_index"] = {"file":index.name, "entries":indexed,
                                   "sha256":hashlib.sha256(index.read_bytes()).hexdigest()}
    print(json.dumps(report, indent=2, sort_keys=True))


if __name__ == "__main__":
    if len(sys.argv) == 2 and sys.argv[1] == "roots":
        print("\n".join(roots()))
    elif len(sys.argv) >= 3 and sys.argv[1] in ("primitives", "compare"):
        run(sys.argv[1], Path(sys.argv[2]), *sys.argv[3:])
    else:
        raise SystemExit("usage: l6_export_audit.py roots | {primitives|compare} OUTPUT [INDEX_NAME]")
