"""Sequential proof build, Lean audits and external kernel checks."""
import json, os, re, subprocess, sys
from pathlib import Path
BASE = Path(__file__).resolve().parents[1]
project = BASE / "lean"
ports = BASE / "compat-01/ports.txt"
tools = project / "tools"
sys.path[:0] = [str(tools), str(tools/"l8"), str(tools/"kernel")]
from measure import measure, save, sha
from kernel import require, lean_identity, source_revisions, BINARIES
import checks
ALLOWED = checks.ALLOWED
PILOT_INDICES = [0,1,3,96,244]
MATHLIB = "c44e0c8ee63ca166450922a373c7409c5d26b00b"
ROOT = "ZiminF36.Exact"
NEW_RANGES = set(range(245)) - set(PILOT_INDICES)
L2_PUBLIC = {"ZiminF36." + n for n in ("witness_spelling", "witness_length", "unavoidableAt_iff_morphic",
                                       "witness_free", "lower_bound", "lower_bound_morphic", "free_prefix")}
FORBIDDEN = [r"\bsorry\b", r"\badmit\b", r"native_decide", r"decide\s*\+native", r"ofReduceBool",
             r"^\s*axiom\b", r"implemented_by", r"@\[extern", r"\bunsafe\b", r"^\s*opaque\b",
             r"set_option\s+debug\.skipKernelTC"]
def read_json(path):
    return json.loads(Path(path).read_text())


def read(cmd, *, cwd):
    return subprocess.check_output(cmd, cwd=cwd, text=True).strip()


def dependencies(project, packages):
    data = json.loads((project / "lake-manifest.json").read_text())
    require((project / "lean-toolchain").read_text().strip() == "leanprover/lean4:v4.19.0",
            "wrong Lean release pin")
    revisions = {}
    paths = []
    for package in data["packages"]:
        name = package["name"]
        repo = packages / name
        rev = read(["git", "rev-parse", "HEAD"], cwd=repo)
        require(rev == package["rev"], f"{name} revision {rev}")
        require(not read(["git", "status", "--porcelain", "--untracked-files=no"], cwd=repo),
                f"{name} contains tracked modifications")
        objects = repo / ".lake/build/lib/lean"
        require(not any(objects.glob("ZiminF36*")), f"foreign F36 objects in {objects}")
        revisions[name] = rev
        paths.append(str(objects))
    require(revisions.get("mathlib") == MATHLIB, "wrong Mathlib pin")
    return revisions, paths


def imports(project, module):
    path = project / (module.replace(".", "/") + ".lean")
    # Lean verifies all imports. The later environment inventory cross-checks this ordering.
    for match in re.finditer(r"^\s*(?:public\s+)?import\s+([^\n]+)", path.read_text(), re.M):
        for name in match[1].split("--")[0].split():
            if name == "ZiminF36" or name.startswith("ZiminF36."):
                yield name


def axioms(log, source):
    requested = re.findall(r"^\s*#print axioms ([\w.]+)\s*$", source.read_text(), re.M)
    found = {name: ax.split(", ") for name, ax in re.findall(
        r"^'([^']+)' depends on axioms: \[([^\]]+)\]$", log, re.M)}
    found.update({name: [] for name in re.findall(r"^'([^']+)' does not depend on any axioms$", log, re.M)})
    required = {f"ZiminF36.{s}" for s in ("witness_spelling", "witness_length",
                                            "unavoidableAt_iff_morphic", "free_of_covered",
                                            "pilotAdjacent", *(f"pilot{i}" for i in PILOT_INDICES))}
    require(set(requested) == found.keys() and required <= found.keys(), "missing #print axioms results")
    require(all(set(v) <= ALLOWED for v in found.values()), "unexpected axiom in L1")
    return found


def range_audit():
    rows = ["import ZiminF36", "open ZiminF36", ""]
    for i in range(245):
        start = i * 512
        width = 512 if i < 244 else 346
        name = f"ZiminF36.Lower.range{i:03d}" if i in NEW_RANGES else f"ZiminF36.pilot{i}"
        rows.extend([f"example : coveredStarts anchor {width} {start} (witness.drop {start}) = true := {name}",
                     "#check " + name])
    return "\n".join(rows) + "\n"


def closure(project, root):
    ordered, completed, visiting = [], set(), set()

    def visit(name):
        require(name not in visiting, f"cyclic module import {name}")
        if name in completed:
            return
        visiting.add(name)
        for child in imports(project, name):
            visit(child)
        visiting.remove(name)
        completed.add(name)
        ordered.append(name)

    visit(root)
    return ordered


def l7_tests(invoke, lc, project, cmds, l7_modules):
    """The accepted L7 tests of tools/l7/verify.py, run against the combined object directory."""
    log = invoke("l7-imports", lc + ["tests/l7/Imports.lean"])
    actual = re.findall(r"^L7_IMPORT (\S+)$", log, re.M)
    own = {m for m in actual if m.startswith("ZiminF36")}
    require(own == set(l7_modules), f"L7 import closure differs: {sorted(own ^ set(l7_modules))}")
    require(not any(m.startswith("ZiminF35") for m in actual), "five-letter modules imported")
    texts = {}
    for name in ("Semantics", "Contract", "Statement"):
        texts[name] = invoke("l7-" + name.lower(), lc + [f"tests/l7/{name}.lean"])
        require("error" not in texts[name], f"L7 {name} reported an error")
    require("L7_UPPER_TYPE_OK" in texts["Statement"], "exact statement of ZiminF36.upper_bound")
    require(set(checks.axioms_of(texts["Statement"]).get("ZiminF36.upper_bound", ["missing"])) <= checks.ALLOWED,
            "axioms of ZiminF36.upper_bound")
    inventory = invoke("l7-inventory", lc + ["tests/l7/Inventory.lean"])
    rows = re.findall(r"L7_DECL (\S+) (\S+) (\S+) (\S+)", inventory)
    module_of = {n: m for _, _, n, m in rows}
    kinds = {n: k for _, k, n, _ in rows}
    require(set(module_of.values()) == set(l7_modules), "L7 inventory modules differ from the closure")
    public = sorted(n for v, k, n, m in rows if v == "public" and k == "theorem" and m.startswith("ZiminF36.L7."))
    require(module_of.get("ZiminF36.upper_bound") == "ZiminF36.L7.Final", "upper_bound module")
    axiom_kind = sorted(n for n, k in kinds.items() if k == "AXIOM")
    require(all(checks.SPEC.search(n) for n in axiom_kind), "non-compiler axiom declarations in L7")
    invoke("l7-audit-generation", [sys.executable, "-B", "tools/l7/gen_audit.py", cmds / "l7-inventory.log", "--check"])
    audit = invoke("l7-axioms-types", lc + ["tests/l7/Audit.lean"])
    audited = checks.axioms_of(audit)
    requested = re.findall(r"^#print axioms (\S+)$", (project / "tests/l7/Audit.lean").read_text(), re.M)
    require(sorted(requested) == public and audited.keys() == set(requested), "L7 audit coverage")
    require(all(set(v) <= checks.ALLOWED for v in audited.values()), "unapproved axiom in a public L7 theorem")
    sweep = invoke("l7-axiom-sweep", lc + ["tests/l7/AxiomSweep.lean"])
    swept = {n: [x for x in v.split(", ") if x] for n, v in re.findall(r"L7_AXIOMS (\S+) \[([^\]]*)\]", sweep)}
    require(sorted(re.findall(r"L7_AXIOM_DECL (\S+)", sweep)) == axiom_kind, "L7 axiom declaration lists differ")
    require(swept.keys() == {n for n, k in kinds.items() if k in ("theorem", "def")}, "L7 sweep coverage")
    require(all(set(v) <= checks.ALLOWED for n, v in swept.items() if kinds[n] == "theorem"),
            "L7 theorem with unapproved axiom")
    negatives = {}
    for path in sorted((project / "tests/l7/negative").glob("*.lean")):
        text = invoke("l7-negative-" + path.stem, lc + [path.relative_to(project)], expect=1)
        negatives[path.stem] = checks.negative(text)
        require(negatives[path.stem], f"L7 negative {path.stem} was not rejected as a false decidable claim")
    require(len(negatives) == 6, "six L7 negatives")
    refute = invoke("l7-refute", lc + ["tests/l7/Refute.lean"])
    refuted = checks.axioms_of(refute)
    requested = re.findall(r"^#print axioms (\S+)$", (project / "tests/l7/Refute.lean").read_text(), re.M)
    require(refuted.keys() == set(requested) and len(requested) == 8 and
            all(set(v) <= checks.ALLOWED for v in refuted.values()) and "error" not in refute, "L7 refutations")
    return dict(imports=len(actual), public_theorems=len(public), swept=len(swept), compiler_axiom_decls=len(axiom_kind),
                negatives=negatives, refute=sorted(refuted))



def objects_hashes():
    return {str(p.relative_to(objects)): sha(p) for p in sorted(objects.rglob("*.olean"))}


def invoke(label, cmd, expect=0):
    print(label, flush=True)
    try:
        measure(cmds, label, cmd, cwd=project, env=env, inputs=fingerprint, rss_limit=4500000000)
    except RuntimeError:
        receipt = read_json(cmds / (label + ".json"))
        if not expect or receipt["exit"] != expect or receipt["failure"] is not None:
            raise
    else:
        require(not expect, f"{label} was expected to fail")
    return (cmds / (label + ".log")).read_text()


def build():
    objects.mkdir(parents=True)
    py = [sys.executable, "-B"]
    for label, script, opt in [
            ("literal-source", "tools/generate_literal.py", "--check"),
            ("literal-mutations", "tools/generate_literal.py", "--controls"),
            ("anchor-generation", "tools/generate_anchors.py", "--check"),
            ("coverage-generation", "tools/l2/generate.py", "--check")]:
        invoke(label, py + [script, opt])

    scanned = [project / (m.replace(".", "/") + ".lean") for m in ordered] + [project / "ZiminF36.lean"]
    scanned += sorted((project / "tests/l8").rglob("*.lean"))
    hits = []
    for path in scanned:
        text = path.read_text()
        for pattern in FORBIDDEN:
            for m in re.finditer(pattern, text, re.M):
                hits.append(f"{path.relative_to(project)}:{text[:m.start()].count(chr(10)) + 1}: {pattern}")
    save(out / "static.json", dict(patterns=FORBIDDEN, files=len(scanned), hits=hits))
    require(not hits, f"forbidden constructs: {hits}")

    lc = [lean, "-j1", "-s", "262144"]
    for mod in [*ordered, "ZiminF36"]:
        path = Path(*mod.split("."))
        obj = (objects / path).with_suffix(".olean")
        obj.parent.mkdir(parents=True, exist_ok=True)
        label = "build-" + mod if mod != "ZiminF36" else "build-alias-ZiminF36"
        invoke(label, lc + ["-o", obj, path.with_suffix(".lean")])
        require(obj.stat().st_size > 0, f"empty object {mod}")
    actual = checks.imports(invoke("imports", lc + ["tests/l8/Imports.lean"]), ordered)
    probes = out / "probes"
    probes.mkdir()
    ranges = probes / "AllRanges.lean"
    ranges.write_text(range_audit())
    spanlog = invoke("all-range-types", lc + ["-R", probes, ranges])
    names = re.findall(r"^ZiminF36\.(?:Lower\.range\d+|pilot\d+)(?=\s*:)", spanlog, re.M)
    require(len(names) == len(set(names)) == 245, "incomplete exact interval audit")
    audit_l1 = invoke("axioms-types-l1", lc + ["Audit.lean"])
    l1audit = axioms(audit_l1, project / "Audit.lean")
    found = axioms(invoke("axioms-types-l2", lc + ["AuditL2.lean"]), project / "AuditL2.lean")
    require(L2_PUBLIC <= found.keys(), "missing public lower theorem audit")
    invoke("l2-controls", py + ["tools/l2/controls.py", "--output", out / "controls"])
    controls = read_json(out / "controls/result.json")
    require(controls["verdict"] == "PASS" and
            {k: controls["coverage"][k] for k in ("chunks", "joins", "starts")} ==
            {"chunks": 245, "joins": 244, "starts": 125274}, "L2 interval controls incomplete")
    dumped = out / "witness.ascii"
    invoke("lean-dump", lc + ["--run", "Dump.lean", dumped])
    require(dumped.read_bytes() == ports.read_bytes(), "Lean dump differs from ports.txt")
    upper = l7_tests(invoke, lc, project, cmds, closure(project, "ZiminF36.L7.Final"))

    l8 = {}
    l8["roots"] = checks.roots(invoke("l8-roots", lc + ["tests/l8/Roots.lean"]))
    l8["definitions"] = checks.definitions(invoke("l8-definitions", lc + ["tests/l8/Definitions.lean"]),
                                           (project / "tests/l8/Definitions.lean").read_text())
    l8["controls"] = checks.controls(invoke("l8-controls", lc + ["tests/l8/Controls.lean"]),
                                     (project / "tests/l8/Controls.lean").read_text())
    inv = checks.inventory(invoke("l8-inventory", lc + ["tests/l8/Inventory.lean"]), ordered)
    l8["sweep"] = checks.sweep(invoke("l8-axiom-sweep", lc + ["tests/l8/AxiomSweep.lean"]), inv)
    l8["inventory"] = dict(declarations=inv["declarations"], compiler_axiom_decls=len(inv["axiom_kind"]),
                           public_theorems=len(inv["public_theorems"]), modules=len(inv["modules"]))
    negatives = {}
    for path in sorted((project / "tests/l8/negative").glob("*.lean")):
        text = invoke("l8-negative-" + path.stem, lc + [path.relative_to(project)], expect=1)
        negatives[path.stem] = checks.negative(text)
        require(negatives[path.stem], f"L8 negative {path.stem} was not rejected as a false decidable claim")
    require(len(negatives) == 6, "six L8 negatives")
    l8["negatives"] = negatives


    return dict(imports=len(actual), modules=ordered, objects=objects_hashes(), lower=dict(
        interval_types=len(names), l1_axioms=l1audit, l2_axioms=found), upper=upper, l8=l8,
        witness_sha256=sha(dumped))


def kernel():
    prior = read_json(out.parent / "build/result.json")
    require(prior["completed"] and prior["inputs"] == fingerprint and prior["objects"] == objects_hashes()
            and prior["lean"] == lean_hash and prior["packages"] == revisions, "build inputs changed")
    kit = Path(env["ZIMIN_KERNEL_TOOLS"]).resolve()
    record = read_json(kit/"tools.json")
    require(record["revisions"] == source_revisions(kit), "tool revisions")
    checker = kit/BINARIES["checker"]
    require(sha(checker) == record["binaries"]["checker"]["sha256"], "checker binary")
    fresh = invoke("fresh", [checker, "--verbose", "--fresh", ROOT])
    require(f"replaying {ROOT} with --fresh" in fresh.splitlines(), "incomplete fresh replay")
    invoke("independent-kernel", [sys.executable,"-B","tools/l8/kernel_verify.py",
                                  "--output",out/"kernel","--source",ports])
    result = read_json(out/"kernel/result.json")
    require(result["completed"] and result["ok"] and result["verdict"]=="PASS" and
            result["checked_by_nanoda"] == ["raw","checked"] and
            set(result["public_roots"]) == set(checks.PLAN) and
            set(result["axioms"]) == ALLOWED and result["witness_sha256"] == sha(ports),
            "kernel coverage")
    require((result["declarations"], result["groups"]) == (9824,9241) and
            read_json(out/"kernel/direct-equivalence-full.json")["decoded_strings"] == 38, "export inventory")
    for kind, prefix_, digest in [
        ("raw","raw-","20629c43999a33b339cf8558fc3c553545d4c764f9db71bfc5e3a2ffc32ea3aa"),
        ("checked","","f19202f2f1ad069c95f36d48f0941a171013e976cc59e57008518b78a563c514")]:
        stream = out/"kernel"/kind/"full.ndjson"
        meaning = read_json(out/"kernel"/(prefix_+"meaning.json"))
        require(meaning["verdict"]=="PASS" and digest == result[kind+"_sha256"] == sha(stream)
                == meaning["stream_sha256"] and (out/"kernel"/(prefix_+"recovered.ascii")).read_bytes()
                == ports.read_bytes(), "stream or literal mismatch")
    require(prior["objects"] == objects_hashes(), "objects changed during replay")
    return dict(fresh=True, external=result)


if __name__ == "__main__":
    mode, = sys.argv[1:]
    run = {"build":build, "kernel":kernel}[mode]
    out = BASE/".verification"/mode
    out.mkdir(parents=True)
    cmds = out/"commands"
    ordered = closure(project, ROOT)
    require(list(imports(project,"ZiminF36")) == [ROOT], "public module")
    require(set(ordered) == {str(p.relative_to(project).with_suffix("")).replace("/",".")
                           for p in (project/"ZiminF36").rglob("*.lean")}, "module inventory")
    prefix, version, lean_hash = lean_identity()
    lean = prefix/"bin/lean"
    package_path = Path(os.environ["F36_PACKAGES"]).resolve()
    if mode == "kernel" and not package_path.exists():
        package_path = Path(read_json(out.parent/"build/result.json")["package_path"])
    revisions, paths = dependencies(project, package_path)
    objects = project/".lake/build/lib/lean"
    fingerprint = sha(BASE/"provenance/EXECUTION_INPUTS.sha256")
    env = dict(os.environ, PATH=str(prefix/"bin")+os.pathsep+os.environ["PATH"],
               LEAN_SYSROOT=str(prefix), LEAN_PATH=os.pathsep.join([str(objects),*paths,str(prefix/"lib/lean")]))
    result = run()
    subprocess.run(["sha256sum","-c","--quiet","provenance/EXECUTION_INPUTS.sha256"],cwd=BASE,check=True)
    save(out/"result.json",dict(completed=True,ok=True,inputs=fingerprint,lean=lean_hash,
                                  packages=revisions, package_path=str(package_path), **result))
    print(mode+" PASS")
