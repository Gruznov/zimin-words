"""L8 strict certification of the final export.

All twelve public roots of the plan and all accepted L2 roots are exported together, with their
complete transitive closure through both branches, from the public module `ZiminF36`. The original
stream (A, raw lean4export) and the constructor stream (B, string literals spelled with Lean 4.19
constructors) are each checked by strict nanoda. On the same bytes that nanoda accepted, both are
compared with the separately compiled accepted specification (spec/, pinned), audited for
completeness and proof paths into both branches, and decoded back to the 125274 letters. Negative
controls: the accepted small controls (corrupted proof, foreign axiom, changed definition and type);
on a real export of `upper_bound` a corrupted proof (A) and a foreign axiom (B); changed statements
and thresholds of real roots (C, D); a changed last letter and swapped parts in each full stream
(E, F); changed semantics allowing empty images (G); a missing public root and a dropped declaration
(H).

Adapted from tools/l2/kernel_verify.py (accepted in L2); the accepted helpers of tools/kernel and
tools/l2 are used unchanged.
"""
import argparse
import json
import os
from pathlib import Path
import resource
import sys
import tempfile

HERE = Path(__file__).resolve().parent
TOOLS = HERE.parent
sys.path[:0] = [str(HERE), str(TOOLS / "kernel")]
from accepted import load  # noqa: E402
from kernel_roots import CURRENT, DATA, DEFINITIONS, NEW, PLAN, PUBLIC, SPEC  # noqa: E402
from kernel import AXIOMS, PROJECT, Verification, require, sha256, write_json  # noqa: E402
from recover import EXPECTED  # noqa: E402
import statements  # noqa: E402

kverify = load("f36_kernel_verify", "kernel/verify.py")
has_literals, inputs, STREAMS = kverify.has_literals, kverify.inputs, kverify.STREAMS

# Twelve plan type fingerprints for the isolated reference.
TWELVE_TYPES_SHA256 = "7afd18034c9b70f3d80f2ceb0c5f58abe36435ba06fbfa5ec6917c7418f30e1c"
MODULES = ("L1Reference", "LiteralReference", "RangeReference", "LowerControlReference", "LowerReference")
# Reference mutations: (module, accepted text, replacement, expected final diagnostic).
TYPE = "ValueError: Actual theorem type differs: "
CHANGED = "ValueError: Changed declaration "
WRONG = {
    "length": ("L1Reference", "axiom witness_length : witness.length = 125274",
               "axiom witness_length : witness.length = 125275", TYPE + "ZiminF36.witness_length"),
    "lower": ("L1Reference", "axiom lower_bound : ∃ w : List Letter, w.length = 125274 ∧ Free 3 w",
              "axiom lower_bound : ∃ w : List Letter, w.length = 125275 ∧ Free 3 w",
              TYPE + "ZiminF36.lower_bound"),
    "upper-125273": ("L1Reference", "axiom upper_bound (w : List Letter) (hw : Free 3 w) : w.length ≤ 125274",
                     "axiom upper_bound (w : List Letter) (hw : Free 3 w) : w.length ≤ 125273",
                     TYPE + "ZiminF36.upper_bound"),
    "threshold-125274": ("L1Reference", "axiom unavoidableAt_iff (N : Nat) : UnavoidableAt N ↔ 125275 ≤ N",
                         "axiom unavoidableAt_iff (N : Nat) : UnavoidableAt N ↔ 125274 ≤ N",
                         TYPE + "ZiminF36.unavoidableAt_iff"),
    "threshold-125276": ("L1Reference", "axiom unavoidableAt_iff (N : Nat) : UnavoidableAt N ↔ 125275 ≤ N",
                         "axiom unavoidableAt_iff (N : Nat) : UnavoidableAt N ↔ 125276 ≤ N",
                         TYPE + "ZiminF36.unavoidableAt_iff"),
    "morphic-threshold-125276": (
        "L1Reference", "axiom morphicUnavoidableAt_iff (N : Nat) : MorphicUnavoidableAt N ↔ 125275 ≤ N",
        "axiom morphicUnavoidableAt_iff (N : Nat) : MorphicUnavoidableAt N ↔ 125276 ≤ N",
        TYPE + "ZiminF36.morphicUnavoidableAt_iff"),
    "least-125276": ("L1Reference", "axiom f_3_6 : IsLeast {N : Nat | UnavoidableAt N} 125275",
                     "axiom f_3_6 : IsLeast {N : Nat | UnavoidableAt N} 125276", TYPE + "ZiminF36.f_3_6"),
    "least-morphic-125274": (
        "L1Reference", "axiom f_3_6_morphic : IsLeast {N : Nat | MorphicUnavoidableAt N} 125275",
        "axiom f_3_6_morphic : IsLeast {N : Nat | MorphicUnavoidableAt N} 125274",
        TYPE + "ZiminF36.f_3_6_morphic"),
    "least-other-semantics": (
        "L1Reference", "axiom f_3_6 : IsLeast {N : Nat | UnavoidableAt N} 125275",
        "axiom f_3_6 : IsLeast {N : Nat | MorphicUnavoidableAt N} 125275", TYPE + "ZiminF36.f_3_6"),
    "empty-image": ("L1Reference", "  | 1, w => w ≠ []", "  | 1, _ => True",
                    CHANGED + "ZiminF36.Instance:"),
    "morphic-empty-image": (
        "L1Reference", "∃ h : Nat → List α, (∀ i < n, h i ≠ []) ∧ (zimin n).flatMap h = w",
        "∃ h : Nat → List α, (zimin n).flatMap h = w", CHANGED + "ZiminF36.MorphicInstance:"),
}


def local(script, *args):
    return [sys.executable, "-I", "-B", HERE / script, *args]


def accepted_l2(script, *args):
    return [sys.executable, "-I", "-B", TOOLS / "l2" / script, *args]


def final_line(verifier, label):
    return (verifier.out / "logs" / f"{verifier.sequence:03d}-{label}.stderr.log").read_text().splitlines()[-1]


def compile_reference(verifier, directory, mutation=None):
    """Compile the accepted specification in isolation, optionally with one textual mutation."""
    directory.mkdir()
    search = str(directory) + os.pathsep + verifier.package_path
    allowed = [directory.resolve(), (verifier.prefix / "lib/lean").resolve()]
    allowed.extend(Path(p).resolve() for p in verifier.package_path.split(os.pathsep) if p)
    require(verifier.proof_objects.resolve() not in allowed, "reference can see proof objects")
    for package in allowed[1:]:
        require(not (package / "ZiminF36").exists() and not (package / "ZiminF36.olean").exists(),
                f"reference search path contains project objects: {package}")
    for module in MODULES:
        file = directory / (module + ".lean")
        source = PROJECT / "spec" / file.name
        require(sha256(source) == SPEC[file.name], f"specification changed: {file.name}")
        content = source.read_text()
        if mutation and module == mutation[0]:
            require(content.count(mutation[1]) == 1, "mutation cannot locate one target in the reference")
            content = content.replace(mutation[1], mutation[2])
        file.write_text(content)
        label = (mutation_label(mutation) if mutation else "") + "compile-" + module
        verifier.run(label, [verifier.lean, "-j1", "-s", "262144", "-R", directory,
                             "-o", file.with_suffix(".olean"), file], search_path=search, cwd=directory)
    return search


def mutation_label(mutation):
    return "wrong-" + mutation[4] + "-"


def convert(verifier, label, left, right, direct=False):
    if has_literals(left):
        verifier.run("constructors-" + label, verifier.python("constructors.py", left, right))
        verifier.run("structural-equivalence-" + label, verifier.python("equivalence.py", left, right))
        if direct:
            verifier.run("direct-equivalence-" + label, verifier.python("literal_equivalence.py", left, right),
                         output=verifier.out / f"direct-equivalence-{label}.json")
    else:
        os.link(left, right)
        require(sha256(left) == sha256(right), "verbatim stream differs")


def wrong_references(verifier, roots, folder):
    """Controls C, D and G: a corrupted specification must be rejected on the accepted stream."""
    results = {}
    for name, (module, old, new, diagnostic) in WRONG.items():
        directory = verifier.out / "wrong" / name
        directory.mkdir(parents=True)
        search = compile_reference(verifier, directory / "spec", (module, old, new, diagnostic, name))
        raw = directory / "reference-raw.ndjson"
        checked = directory / "reference.ndjson"
        verifier.export_file(f"wrong-{name}-export-reference", "LowerReference", ["id", *roots], raw, search)
        convert(verifier, f"wrong-{name}-reference", raw, checked)
        label = "wrong-" + name
        verifier.run(label, local("kernel_meaning.py", folder, "--reference", checked),
                     rejection=(diagnostic.removeprefix("ValueError: ").rstrip(":"),))
        last = final_line(verifier, label)
        exact = last.startswith(diagnostic) if diagnostic.endswith(":") else last == diagnostic
        require(exact, f"different final diagnostic in {label}: {last}")
        results[name] = dict(module=module, before=old, after=new, diagnostic=last)
    return results


def data_controls(verifier, folder, canonical, stream_digest):
    """Controls E and F: mutants are temporary; keep the record edits, full SHA and diagnostics."""
    for action, label in (("letter", "change-last-letter"), ("swap", "swap-parts")):
        stem = label + "-" + folder.name
        with tempfile.TemporaryDirectory(dir=verifier.out) as temp:
            path = Path(temp) / "edited.ndjson"
            out = verifier.run("make-" + stem, accepted_l2("kernel_mutation.py", action, folder / "full.ndjson",
                                                           canonical, path),
                               output=verifier.out / (stem + ".json"))
            row = json.loads(out.read_text())
            require(row["source_sha256"] == stream_digest and row["mutant_sha256"] == sha256(path)
                    and row["expected_word_sha256"] != EXPECTED and
                    len(row["records"]) == (1 if action == "letter" else 2), "mutation receipt differs")
            verifier.run(stem, verifier.python("recover.py", path, canonical, Path(temp) / "unexpected.ascii"),
                         rejection=(row["rejection"],))
            require(final_line(verifier, stem) == row["rejection"], "wrong decoder rejection")


def audit_stream(verifier, directory, canonical, order, expected_axioms, plan, nanoda=True):
    """Strict nanoda, then meaning, completeness, paths and letters on the same bytes."""
    raw = directory.name == "raw"
    prefix = "raw-" if raw else ""
    file = directory / "full.ndjson"
    identities = inputs(directory / (stem + ".ndjson") for stem in STREAMS)
    if nanoda:
        verifier.nanoda_file("nanoda-" + prefix + "full", file, expected_count=order["declarations"],
                             expected_axioms=expected_axioms)
    meaning = json.loads(verifier.run("compare-" + prefix + "meaning", local("kernel_meaning.py", directory),
                                      output=verifier.out / (prefix + "meaning.json")).read_text())
    for name in STREAMS:
        key = "stream_sha256" if name == "full" else name + "_sha256"
        require(meaning[key] == identities[str(directory / (name + ".ndjson"))]["sha256"], "unbound " + name)
    require(set(meaning["roots"]) == set(CURRENT) and
            {n: meaning["roots"][n] for n in PUBLIC} == {n: plan[n] for n in PUBLIC},
            "the twelve public types differ from the accepted plan")
    complete = json.loads(verifier.run("completeness-" + prefix + "full", local("completeness.py", file),
                                       output=verifier.out / (prefix + "completeness.json")).read_text())
    require(complete["sha256"] == meaning["stream_sha256"] and
            complete["declarations"] == order["declarations"] == meaning["declaration_order"]["declarations"]
            and complete["groups"] == meaning["declaration_order"]["groups"], "completeness counts differ")
    paths = json.loads(verifier.run("proof-paths-" + prefix + "full", local("proof_paths.py", file),
                                    output=verifier.out / (prefix + "proof-paths.json")).read_text())
    require(paths["sha256"] == meaning["stream_sha256"] and paths["lower"]["distinct_ranges"] == 245 and
            paths["lower"]["total_starts"] == 125274 and set(paths["new_theorems"]) == set(NEW),
            "proof paths not bound to the checked stream")
    decoded = verifier.out / (prefix + "recovered.ascii")
    recovery = json.loads(verifier.run("recover-" + prefix + "letters",
                                       verifier.python("recover.py", file, canonical, decoded),
                                       output=verifier.out / (prefix + "recovered.json")).read_text())
    require(recovery["sha256"] == EXPECTED and decoded.read_bytes() == canonical.read_bytes(),
            "exported letters differ from the canonical input")
    data_controls(verifier, directory, canonical, meaning["stream_sha256"])
    require(identities == inputs(directory / (stem + ".ndjson") for stem in STREAMS),
            "stream or independently compiled reference changed after checking")
    return meaning


def upper_controls(verifier):
    """Controls A and B on a real export: the closure of `upper_bound` alone."""
    folder = verifier.out / "upper"
    folder.mkdir()
    raw = folder / "raw.ndjson"
    verifier.export_file("export-upper", "ZiminF36", ["ZiminF36.upper_bound"], raw, verifier.proof_path)
    stream = folder / "upper.ndjson"
    convert(verifier, "upper", raw, stream)
    order = json.loads(verifier.run("upper-order", verifier.python("declaration_order.py", stream),
                                    output=folder / "order.json").read_text())
    _, axioms, _ = statements.normalize(stream, set())
    verifier.nanoda_file("nanoda-upper", stream, expected_count=order["declarations"], expected_axioms=axioms)
    results = {"positive": dict(declarations=order["declarations"], sha256=sha256(stream))}
    for kind, rejection in (("bad-proof", ("def_eq", "tc.rs")),
                            ("leak", ('unpermitted axiom "ZiminF36.leakUpper"',))):
        case = folder / kind
        case.mkdir()
        mutant = case / "upper.ndjson"
        receipt = json.loads(verifier.run("make-upper-" + kind,
                                          local("stream_controls.py", kind, "ZiminF36.upper_bound", stream, mutant),
                                          output=case / "mutation.json").read_text())
        require(receipt["source_sha256"] == sha256(stream) and receipt["mutant_sha256"] == sha256(mutant),
                "upper mutation receipt differs")
        verifier.nanoda_file("nanoda-upper-" + kind, mutant, rejection=rejection)
        results[kind] = dict(rejection=list(rejection), mutant_sha256=receipt["mutant_sha256"])
        mutant.unlink()
    require(sha256(stream) == results["positive"]["sha256"], "upper stream changed")
    return results


def completeness_controls(verifier, roots, checked):
    """Control H: a missing public root and a dropped declaration."""
    folder = verifier.out / "incomplete"
    folder.mkdir()
    omitted = "ZiminF36.f_3_6_morphic"
    raw = folder / "missing-root.ndjson"
    verifier.export_file("export-missing-root", "ZiminF36", [r for r in roots if r != omitted], raw,
                         verifier.proof_path)
    verifier.run("missing-root", local("completeness.py", raw), rejection=("Missing public root " + omitted,))
    require(final_line(verifier, "missing-root") == "ValueError: Missing public root " + omitted,
            "wrong missing-root diagnostic")
    raw.unlink()
    dropped = "ZiminF36.free_prefix"
    with tempfile.TemporaryDirectory(dir=verifier.out) as temp:
        mutant = Path(temp) / "dropped.ndjson"
        verifier.run("make-dropped", local("stream_controls.py", "drop", dropped, checked, mutant),
                     output=folder / "dropped.json")
        verifier.run("dropped-declaration", local("completeness.py", mutant),
                     rejection=("Dangling reference to undeclared constant " + dropped,))
        require(final_line(verifier, "dropped-declaration") ==
                "ValueError: Dangling reference to undeclared constant " + dropped, "wrong dropped diagnostic")
    return dict(missing_root=omitted, dropped_declaration=dropped)


def verify(out, canonical):
    require(not out.exists() or not any(out.iterdir()), "need an empty L8 kernel output directory")
    require(sha256(canonical) == EXPECTED, "canonical word differs")
    resource.setrlimit(resource.RLIMIT_STACK, (2**28, resource.getrlimit(resource.RLIMIT_STACK)[1]))
    v = Verification(Path(os.environ["ZIMIN_KERNEL_TOOLS"]).resolve(), out)
    v.controls()
    raw, checked = out / "raw", out / "checked"
    raw.mkdir()
    checked.mkdir()
    ref_path = compile_reference(v, out / "reference-objects")
    v.export_file("export-plan", "L1Reference", PLAN, raw / "plan.ndjson", ref_path)
    twelve = v.run("inventory-plan", v.python("meaning.py", "plan", raw / "plan.ndjson"),
                   output=out / "twelve-types.json")
    require(sha256(twelve) == TWELVE_TYPES_SHA256, "twelve plan types differ from the accepted L2 record")
    plan = json.loads(twelve.read_text())
    roots = CURRENT + DEFINITIONS
    v.export_file("export-reference", "LowerReference", ["id", *roots], raw / "reference.ndjson", ref_path)
    v.export_file("export-full", "ZiminF36", roots, raw / "full.ndjson", v.proof_path)
    v.export_file("export-axioms", "Init", AXIOMS, raw / "axioms.ndjson", v.init_path)
    primitives = v.run("find-primitives", v.python("meaning.py", "primitives", raw / "full.ndjson")).read_text().split()
    require(bool(primitives), "empty primitive set")
    v.export_file("export-primitives", "Init", primitives, raw / "primitives.ndjson", v.init_path)
    for name in STREAMS:
        convert(v, name, raw / (name + ".ndjson"), checked / (name + ".ndjson"), direct=(name == "full"))
    for directory in (raw, checked):
        write_json(out / (directory.name + "-hashes.json"), inputs(directory / (stem + ".ndjson") for stem in STREAMS))
    order = json.loads(v.run("declaration-order", v.python("declaration_order.py", checked / "full.ndjson"),
                             output=out / "order.json").read_text())
    raw_order = json.loads(v.run("raw-declaration-order", v.python("declaration_order.py", raw / "full.ndjson"),
                                 output=out / "raw-order.json").read_text())
    require(raw_order["declarations"] == order["declarations"] and raw_order["groups"] == order["groups"],
            "raw and constructor streams differ in declarations or groups")
    _, axioms, _ = statements.normalize(checked / "full.ndjson", set())
    raw_meaning = audit_stream(v, raw, canonical, order, axioms, plan)
    checked_meaning = audit_stream(v, checked, canonical, order, axioms, plan)
    require(checked_meaning["declaration_order"] == order, "repeated checked inventory differs")
    require(raw_meaning["declaration_order"]["groups"] == order["groups"], "different raw group count")
    wrong = wrong_references(v, roots, checked)
    upper = upper_controls(v)
    incomplete = completeness_controls(v, roots, checked / "full.ndjson")
    require(raw_meaning["stream_sha256"] == sha256(raw / "full.ndjson") and
            checked_meaning["stream_sha256"] == sha256(checked / "full.ndjson"), "a full stream changed")
    write_json(out / "result.json", dict(
        verdict="PASS", completed=True, ok=True,
        roots=CURRENT, public_roots=PUBLIC, new_roots=NEW, plan=PLAN,
        declarations=order["declarations"], groups=order["groups"], by_kind=order["by_kind"],
        expressions=dict(raw=raw_order["expressions"], checked=order["expressions"]),
        steps=v.sequence, axioms=sorted(axioms),
        raw_sha256=raw_meaning["stream_sha256"], raw_bytes=(raw / "full.ndjson").stat().st_size,
        checked_sha256=checked_meaning["stream_sha256"], checked_bytes=(checked / "full.ndjson").stat().st_size,
        checked_by_nanoda=["raw", "checked"],
        witness_sha256=EXPECTED, wrong_references=wrong, upper_controls=upper, completeness_controls=incomplete))
    print("L8 exports, strict kernels, independent specification, completeness, paths, letters and controls PASS")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", required=True, type=Path)
    parser.add_argument("--source", required=True, type=Path)
    args = parser.parse_args()
    verify(args.output.resolve(), args.source.resolve())
