"""L8 export of the public module. Three stages match the L2 supervisor protocol.

prepare full KERNEL
log full KERNEL {raw|checked} NANODA_STDOUT       (one per independent kernel run)
finish full REPORT KERNEL DUMP

The caller runs nanoda on each full.nanoda.json and checks both process statuses.
Only its journal can certify that both kernel passes and fresh replay were executed.
"""
import json
import os
from pathlib import Path
import sys
import tempfile

if not __debug__:
    raise SystemExit("Python assertions required")

HERE = Path(__file__).resolve().parent
TOOLS = HERE.parent
sys.path[:0] = [str(TOOLS / "l2"), str(TOOLS / "kernel")]
from export import (AXIOMS, PROJECT, Verification, compare, has_literals, ordered_cover,
                    sha256, statements, streams, verify_log as l2_log, write_json)
from roots_l2 import ROOTS as L2, PLAN, DATA, DEFINITIONS
from recover import EXPECTED

# Twelve independent targets from L1, all L2 roots and the complete L1/L2 vocabulary.
ROOTS = L2 + [name for name in PLAN if name not in L2]
NAMES = ROOTS + DEFINITIONS
SPEC = {
    "L1Reference": "c4727e64cdac7a8632a0e207c14ccb7444e50a16e69a6b50260a6350cb98e7af",
    "LiteralReference": "ec6e99767d932bad91eb898f92fbd0cbb858f2ad4375287e1569863c51acf3ce",
    "RangeReference": "317f37dcfeb16c54befaf5a8ca92abc7f80b3d18760f1a3fb0e8e43320bab1cf",
    "LowerReference": "263ffb7e59c7e3e1572bbea53ee6cbb32cf6446d72912c0de6a11ad4f640b349",
}
# Archived L1 twelve-types.json and L2 plan.json agree. L2 full-readback.json pins
# the traversal order of all 3,390 leaves and 3,389 joins in both representations.
TYPES = "34b9a1e0c7de61289e6c0a4388962e8e363f9c12ca42fdd5471fa9852b88efee"
ORDER = "7504191ef6e9216c43cca3815f145d9c15012e45bb2795bcc6dbb9e22607cb65"
REPS = ("raw", "checked")
assert len(set(PLAN)) == len(PLAN) == 12
assert len(set(ROOTS)) == len(ROOTS) == 51 and len(DEFINITIONS) == 31


def read(path):
    return json.loads(path.read_text())


def local(*args):
    return [sys.executable, "-I", "-B", HERE / "stream8.py", *args]


def verifier(out):
    v = Verification(Path(os.environ["ZIMIN_KERNEL_TOOLS"]).resolve(), out)
    assert v.proof_path.split(os.pathsep)[0] == str(v.proof_objects)
    for external in v.package_path.split(os.pathsep):
        assert external and not (Path(external) / "ZiminF37").exists()
        assert not (Path(external) / "ZiminF37.olean").exists()
    return v


def reference(v, directory, mutation=None):
    """Compile the accepted specification in a directory with no project imports."""
    directory.mkdir()
    search = str(directory) + os.pathsep + v.package_path
    for module, digest in SPEC.items():
        src = PROJECT / "spec" / (module + ".lean")
        assert sha256(src) == digest
        content = src.read_text()
        if mutation and module == "L1Reference":
            old, new = mutation
            assert content.count(old) == 1
            content = content.replace(old, new)
        file = directory / src.name
        file.write_text(content)
        v.run(directory.name + "-" + module,
              [v.lean, "-j1", "-s", "262144", "-R", directory, "-o", file.with_suffix(".olean"), file],
              search_path=search, cwd=directory)
    return search


def negative(v, raw):
    """Compare changed real types, one extra hypothesis and relaxed semantics to the actual proof."""
    tests = {
        "witness_length": ("witness.length = 1735692", "witness.length = 1735691"),
        "upper_bound": ("w.length ≤ 1735692", "w.length ≤ 1735691"),
        "unavoidableAt_iff": (" UnavoidableAt N ↔ 1735693 ≤ N", " UnavoidableAt N ↔ 1735692 ≤ N"),
        "morphicUnavoidableAt_iff": ("MorphicUnavoidableAt N ↔ 1735693 ≤ N",
                                      "MorphicUnavoidableAt N ↔ 1735694 ≤ N"),
        "f_3_7": ("UnavoidableAt N} 1735693\naxiom", "UnavoidableAt N} 1735694\naxiom"),
        "f_3_7_morphic": ("axiom f_3_7_morphic :", "axiom f_3_7_morphic (h : MorphicUnavoidableAt 1735693) :"),
        "MorphicInstance": ("(∀ i < n, h i ≠ []) ∧ (zimin n).flatMap h", "(zimin n).flatMap h"),
    }
    diagnostics = {}
    for target, change in tests.items():
        folder = v.out / ("wrong-" + target)
        search = reference(v, folder, change)
        wrong = folder / "reference.ndjson"
        v.export_file("wrong-" + target, "LowerReference", ["id", *NAMES], wrong, search)
        try:
            statements.compare(wrong, raw / "axioms.ndjson", raw / "primitives.ndjson",
                               raw / "full.ndjson", set(ROOTS), DATA)
        except ValueError as exc:
            detail = str(exc)
            if target == "MorphicInstance":
                assert detail.startswith("Changed declaration ZiminF37.MorphicInstance:"), detail
            else:
                assert detail == "Actual theorem type differs: ZiminF37." + target, detail
            diagnostics[target] = dict(before=change[0], after=change[1], rejection=detail)
        else:
            raise ValueError("accepted wrong specification " + target)
    write_json(v.out / "mutations.json", diagnostics)


def config(rep):
    assert rep in REPS
    return dict(export_file_path="full.ndjson", num_threads=1, stack_size_bytes=256*1024**2,
                permitted_axioms=AXIOMS, unpermitted_axiom_hard_error=True,
                unsafe_permit_all_axioms=False, nat_extension=True, string_extension=rep == "raw",
                print_success_message=True, print_axioms=True, pp_to_stdout=True)


def meanings(out, rep):
    assert sha256(out / "plan.json") == TYPES
    result = compare(out / rep, ROOTS)
    assert {name: result["roots"][name] for name in PLAN} == read(out / "plan.json")
    assert set(DEFINITIONS) | DATA <= set(result["project_definitions"])
    order = result["declaration_order"]
    direct = read(out / "equivalence.json")
    assert result["counts"]["expressions"] == order["expressions"] == direct["visited_" + rep]
    assert order["by_kind"] == direct["kinds"] and order["groups"] == direct["groups"]
    assert order["declarations"] == direct["declarations"] and direct["verdict"] == "PASS"
    return result


def prepare(out):
    v = verifier(out)
    v.controls()
    raw, checked = (out / rep for rep in REPS)
    raw.mkdir()
    checked.mkdir()
    search = reference(v, out / "reference-objects")
    v.export_file("plan", "L1Reference", PLAN, raw / "plan.ndjson", search)
    v.run("types", v.python("meaning.py", "plan", raw / "plan.ndjson"), output=out / "plan.json")
    assert sha256(out / "plan.json") == TYPES
    v.export_file("reference", "LowerReference", ["id", *NAMES], raw / "reference.ndjson", search)
    v.export_file("proof", "ZiminF37", NAMES, raw / "full.ndjson", v.proof_path)
    v.export_file("axioms", "Init", AXIOMS, raw / "axioms.ndjson", v.init_path)
    prim = v.run("primitives", v.python("meaning.py", "primitives", raw / "full.ndjson")).read_text().split()
    assert prim
    v.export_file("core", "Init", prim, raw / "primitives.ndjson", v.init_path)
    for stem in ("full", "reference", "axioms", "primitives"):
        left, right = [folder / (stem + ".ndjson") for folder in (raw, checked)]
        if has_literals(left):
            v.run("convert-" + stem, v.python("constructors.py", left, right))
            v.run("equiv-" + stem, v.python("equivalence.py", left, right))
        else:
            os.link(left, right)
    assert not has_literals(checked / "full.ndjson")
    hashes = streams(out)
    v.run("structural", v.python("literal_equivalence.py", raw / "full.ndjson", checked / "full.ndjson"),
          output=out / "equivalence.json")
    for rep in REPS:
        report = meanings(out, rep)
        write_json(out / (rep + "-pre.json"), report)
        write_json(out / rep / "full.nanoda.json", config(rep))
        v.run(rep + "-paths", local("paths", out / rep / "full.ndjson"), output=out / (rep + "-paths.json"))
        assert read(out / (rep + "-paths.json"))["sha256"] == report["stream_sha256"]
    assert read(out / "raw-paths.json") | {"sha256": None} == read(out / "checked-paths.json") | {"sha256": None}
    negative(v, raw)
    assert streams(out) == hashes
    write_json(out / "streams.json", hashes)


def verify_log(out, rep, log):
    assert read(out / rep / "full.nanoda.json") == config(rep)
    assert read(out / "streams.json") == streams(out)
    l2_log(out, rep, log)
    data = log.read_text()
    tail = "Checked " + str(read(out / (rep + "-pre.json"))["counts"]["declarations"]) + " declarations with no errors"
    # Test the same validator on a genuinely incomplete copy of the receipt.
    assert data.count(tail) == 1
    with tempfile.TemporaryDirectory() as d:
        broken = Path(d) / "truncated.log"
        broken.write_text(data.split(tail)[0])
        try:
            l2_log(out, rep, broken)
        except AssertionError:
            pass
        else:
            raise ValueError("accepted truncated nanoda receipt")


def finish(dest, out, dump):
    expected = read(out / "streams.json")
    assert streams(out) == expected
    dest.mkdir()
    v = verifier(dest)
    src = PROJECT.parent / "phase-01-last/candidate/witness.txt"
    assert sha256(src) == EXPECTED
    reports = {}
    for rep in REPS:
        assert read(out / rep / "full.nanoda.json") == config(rep)
        path = out / rep / "full.ndjson"
        post = meanings(out, rep)
        assert post == read(out / (rep + "-pre.json"))
        write_json(dest / (rep + "-post.json"), post)
        recovered = dest / (rep + ".ascii")
        v.run("recover-" + rep, v.python("recover.py", path, src, recovered), output=dest / (rep + "-data.json"))
        assert recovered.read_bytes() == src.read_bytes()
        table = dump / "table.pages"
        assert recovered.with_suffix(".pages").read_bytes() == table.read_bytes()
        v.run("readback-" + rep, [sys.executable, "-I", "-B", PROJECT.parent / "review-lean-l1/readback.py",
              path, src, table], output=dest / (rep + "-readback.json"))
        reports[rep] = ordered_cover.inspect(path, "full")
        assert reports[rep]["order_sha256"] == ORDER
        v.run(rep + "-controls", local("controls", path, src, table, dest), output=dest / (rep + "-controls.json"))
        assert (reports[rep]["sha256"] == post["stream_sha256"] == read(out / (rep + "-paths.json"))["sha256"]
                == read(dest / (rep + "-readback.json"))["stream_sha256"]
                == read(dest / (rep + "-controls.json"))["original"])
    assert dict(reports["raw"], sha256=None) == dict(reports["checked"], sha256=None)
    assert streams(out) == expected
    write_json(dest / "cover.json", reports)
    write_json(dest / "public.json", read(out / "plan.json"))


if __name__ == "__main__":
    action, mode, *args = sys.argv[1:]
    if mode != "full":
        raise SystemExit("L8 requires full mode")
    if action == "prepare":
        prepare(Path(args[0]).resolve())
    elif action == "log":
        verify_log(Path(args[0]).resolve(), args[1], Path(args[2]).resolve())
    elif action == "finish":
        finish(*[Path(arg).resolve() for arg in args])
    else:
        raise SystemExit(action)
