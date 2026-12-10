"""Portable, sequential verification of the released f34 proof.

kernel.sh is the public entry point. The proof and tools are built separately.
Each invocation records its own commands and keeps failed attempts visible.
"""
import argparse
import fcntl
import hashlib
import importlib.util
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parents[1]
ROOT = HERE.parent
PROJECT = ROOT / "lean"
AXIOMS = ["propext", "Classical.choice", "Quot.sound"]
REVISIONS = {
    "lean4checker": "e11f65c651edd58d68ba260015d2bfde5102cd7f",
    "lean4export": "bae5a4a9c1cddec1fd97a82907cb5be9da884b2d",
    "nanoda_lib": "0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929",
}
BINARIES = {
    "checker": "lean4checker/.lake/build/bin/lean4checker",
    "exporter": "lean4export/.lake/build/bin/lean4export",
    "nanoda": "target/release/nanoda_bin",
}
ROOTS = ["ZiminF34." + name for name in (
    "witness_spelling witness_length witness_free lower_bound lower_bound_morphic "
    "upper_bound free_prefix unavoidableAt_iff unavoidableAt_iff_morphic "
    "morphicUnavoidableAt_iff f_3_4 f_3_4_morphic").split()]
RAW_HASHES = {
    "full.ndjson": "261c336ced19b73b2cb36d5e0bcd45eaa633dfc05f05abb7a91f0c57bd855ad1",
    "reference.ndjson": "330a1a03b51a94bc436817a5db796f8b1c0ee72885f569e19270b458c6923d3d",
    "axioms.ndjson": "76464336536ce037f7e5148949a3c034f0527ca1ba027286b019fa3f3a1cd99b",
    "primitives.ndjson": "ffb1dad93a9982d4e275b22d60fd60e120220d2de013f41b2884273b0b20efd4",
}
CHECKED_HASHES = {
    "full.ndjson": "a6d094364b17b1163672fa6304aea09c213d8033ade382216c4ceea7c22dc9c0",
    "reference.ndjson": "d1eb12ace448b10cd9958f884814088369b45ec527e2b395cd3389033b96306e",
    "axioms.ndjson": "89a0018483239cfbf91559bcd98851b4d47f2a9ff9b9e2c4bb9de1ffba3b79c1",
    "primitives.ndjson": "d1db1af7c5517c7785b94ffb4e0263901b0b65d3b12e00d03e2d29609a19c760",
}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha256(path):
    h = hashlib.sha256()
    with Path(path).open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def write_json(path, value):
    with Path(path).open("x", encoding="utf-8") as stream:
        json.dump(value, stream, indent=2, sort_keys=True)
        stream.write("\n")


def read_command(command, cwd=None):
    return subprocess.check_output(list(map(str, command)), cwd=cwd, text=True).strip()


def lean_identity():
    require((PROJECT / "lean-toolchain").read_text().strip() == "leanprover/lean4:v4.19.0",
            "The released Lean toolchain pin has changed")
    prefix = Path(read_command(["lean", "--print-prefix"], PROJECT)).resolve()
    lean = prefix / "bin/lean"
    version = read_command([lean, "--version"], PROJECT)
    require("version 4.19.0," in version and "6caaee842e94" in version,
            "Lean 4.19.0 at commit 6caaee842e94 is required")
    require(read_command([lean, "--githash"], PROJECT) == "6caaee842e9495688c1567e78c0e68dbb96942aa",
            "The Lean executable has the wrong full source revision")
    return prefix, version, sha256(lean)


def source_revisions(tools):
    found = {}
    for name, revision in REVISIONS.items():
        path = tools / name
        head = read_command(["git", "-C", path, "rev-parse", "HEAD"])
        require(head == revision, f"Unexpected {name} revision: {head}")
        require(not read_command(["git", "-C", path, "status", "--porcelain"]),
                f"Tool checkout has changed: {name}")
        found[name] = head
    return found


def record_tools(tools):
    tools.mkdir(parents=True, exist_ok=True)
    prefix, version, lean_sha = lean_identity()
    rust = (tools / "rust-version.txt").read_text().strip()
    cargo = (tools / "cargo-version.txt").read_text().strip()
    require(rust.startswith("rustc 1.94.0 ") and cargo.startswith("cargo 1.94.0 "),
            "The tool build must use Rust and Cargo 1.94.0")
    result = {
        "schema_version": 1,
        "revisions": source_revisions(tools),
        "lean": {"version": version, "sha256": lean_sha},
        "rust": rust,
        "cargo": cargo,
        "binaries": {name: {"path": path, "sha256": sha256(tools / path)}
                     for name, path in BINARIES.items()},
    }
    temporary = tools / "tools.json.new"
    write_json(temporary, result)
    temporary.replace(tools / "tools.json")
    print(json.dumps(result, indent=2, sort_keys=True))


class Verification:
    def __init__(self, tools, out):
        self.tools, self.out = tools, out
        self.prefix, version, lean_sha = lean_identity()
        self.lean = self.prefix / "bin/lean"
        tool_record = json.loads((tools / "tools.json").read_text())
        require(tool_record["revisions"] == source_revisions(tools), "Tool source record differs")
        require(tool_record["lean"] == {"version": version, "sha256": lean_sha},
                "Lean differs from the setup-kernels.sh build")
        self.binaries = {}
        for name, path in BINARIES.items():
            binary = tools / path
            require(tool_record["binaries"][name] == {"path": path, "sha256": sha256(binary)},
                    f"Tool binary differs from setup: {name}")
            require(os.access(binary, os.X_OK), f"Tool is not executable: {binary}")
            self.binaries[name] = binary
        self.env = dict(os.environ, LEAN_SYSROOT=str(self.prefix), LEAN_NUM_THREADS="1",
                        PATH=str(self.prefix / "bin") + os.pathsep + os.environ.get("PATH", ""))
        manifest = json.loads((PROJECT / "lake-manifest.json").read_text())
        packages = manifest["packages"]
        require(len(packages) == 9 and
                {p["rev"] for p in packages if p["name"] == "mathlib"} ==
                {"c44e0c8ee63ca166450922a373c7409c5d26b00b"}, "Unexpected dependency manifest")
        package_paths = []
        for package in packages:
            checkout = PROJECT / ".lake/packages" / package["name"]
            require(read_command(["git", "-C", checkout, "rev-parse", "HEAD"]) == package["rev"],
                    f"Dependency revision differs: {package['name']}")
            require(not read_command(["git", "-C", checkout, "status", "--porcelain", "--untracked-files=no"]),
                    f"Tracked dependency sources differ: {package['name']}")
            objects = checkout / ".lake/build/lib/lean"
            if objects.is_dir():
                package_paths.append(str(objects))
        require(package_paths and (PROJECT / ".lake/packages/mathlib/.lake/build/lib/lean").is_dir(),
                "Run verification/build.sh to build the pinned dependency objects first")
        self.package_path = os.pathsep.join(package_paths)
        self.proof_objects = PROJECT / ".lake/build/lib/lean"
        self.proof_path = str(self.proof_objects) + os.pathsep + self.package_path
        self.init_path = str(self.prefix / "lib/lean")
        self.env["LEAN_PATH"] = self.proof_path
        self.sources = sorted((PROJECT / "ZiminF34").rglob("*.lean")) + [PROJECT / "ZiminF34.lean"]
        require(len(self.sources) == 77, "Expected all 77 released proof modules")
        self.modules = {str(p.relative_to(PROJECT).with_suffix("")).replace(os.sep, ".")
                        for p in self.sources}
        objects = {}
        for module in sorted(self.modules):
            path = self.proof_objects / Path(*module.split(".")).with_suffix(".olean")
            require(path.is_file(), f"Run verification/build.sh first: missing {module}")
            objects[module] = sha256(path)
        build_out = Path(os.environ.get("F34_BUILD_OUT", ROOT / ".verification/build"))
        if not build_out.is_absolute():
            build_out = PROJECT / build_out
        build_result_path = build_out / "RESULT.json"
        build_result = json.loads(build_result_path.read_text())
        require(build_result["decision"] == "PASS" and build_result["modules"] == 77,
                "A complete successful build.sh result is required")
        recorded_objects = {row["module"]: row["sha256"] for row in build_result["objects"]}
        require(len(build_result["objects"]) == 77 and recorded_objects == objects,
                "The proof objects differ from the build.sh result")
        require(build_result["witness_bytes"] == 1098 and build_result["witness_sha256"] ==
                "7196230b0aa1ddbc93968b54d5d3b831a82ae720eeafd8abac17cfd5b479a3ab",
                "The build did not confirm the exact witness round trip")
        self.out.mkdir(parents=True, exist_ok=True)
        (self.out / "logs").mkdir(exist_ok=True)
        self.commands = self.out / "commands.jsonl"
        self.sequence = len(self.commands.read_text().splitlines()) if self.commands.exists() else 0
        inputs = [*self.sources, PROJECT / "ZiminF34/word1098.txt", PROJECT / "lean-toolchain",
                  PROJECT / "lake-manifest.json", PROJECT / "lakefile.toml"]
        identity = {"proof_sources": {str(p.relative_to(PROJECT)): sha256(p) for p in inputs},
                    "proof_objects": objects, "build_result_sha256": sha256(build_result_path),
                    "tools": tool_record}
        saved = self.out / "inputs.json"
        if saved.exists():
            require(json.loads(saved.read_text()) == identity,
                    "Sources, proof objects or tools changed during this verification run")
        else:
            write_json(saved, identity)

    def run(self, label, command, *, search_path=None, cwd=None, output=None, rejection=()):
        self.sequence += 1
        stem = f"{self.sequence:03d}-{label}"
        stdout = output or self.out / "logs" / (stem + ".stdout.log")
        stderr = self.out / "logs" / (stem + ".stderr.log")
        environment = dict(self.env)
        if search_path is not None:
            environment["LEAN_PATH"] = search_path
        command = list(map(str, command))
        print(f"[{stem}] {' '.join(command)}", flush=True)
        started = time.monotonic()
        with stdout.open("xb") as out_stream, stderr.open("xb") as err_stream:
            result = subprocess.run(command, cwd=cwd or PROJECT, env=environment,
                                    stdout=out_stream, stderr=err_stream)
        receipt = {
            "step": self.sequence, "label": label, "command": command,
            "cwd": str(cwd or PROJECT), "lean_path": environment["LEAN_PATH"],
            "returncode": result.returncode, "wall_seconds": round(time.monotonic() - started, 3),
            "stdout": str(stdout.relative_to(self.out)), "stdout_sha256": sha256(stdout),
            "stderr": str(stderr.relative_to(self.out)), "stderr_sha256": sha256(stderr),
            "expected_rejection": list(rejection),
        }
        with self.commands.open("a", encoding="utf-8") as stream:
            stream.write(json.dumps(receipt, sort_keys=True) + "\n")
        if rejection:
            text = stdout.read_text() + stderr.read_text()
            require(result.returncode != 0 and all(part in text for part in rejection),
                    f"Missing intended rejection for {label}; inspect {stderr}")
        else:
            require(result.returncode == 0, f"{label} failed; inspect {stderr}")
        return stdout

    def python(self, script, *args):
        return [sys.executable, "-I", "-B", HERE / script, *args]

    def export_file(self, label, module, roots, destination, search_path):
        return self.run(label, [self.binaries["exporter"], module, "--", *roots],
                        search_path=search_path, output=destination)

    def nanoda_file(self, label, path, *, rejection=(), expected_count=None):
        config = path.with_name(path.stem + ".nanoda.json")
        write_json(config, {
            "export_file_path": path.name, "num_threads": 1,
            "permitted_axioms": AXIOMS, "unpermitted_axiom_hard_error": True,
            "unsafe_permit_all_axioms": False, "nat_extension": True, "string_extension": True,
            "print_success_message": True, "print_axioms": True, "pp_to_stdout": True,
        })
        log = self.run(label, [self.binaries["nanoda"], config.name], cwd=path.parent,
                       rejection=rejection)
        if not rejection:
            text = log.read_text()
            count = re.findall(r"^Checked (\d+) declarations with no errors$", text, re.M)
            require(len(count) == 1, f"Missing complete nanoda success: {log}")
            if expected_count is not None:
                require(int(count[0]) == expected_count, "Incomplete nanoda declaration coverage")
                printed = re.findall(r"^axiom ([A-Za-z0-9_.]+?)(?:\.\{|[ {])", text, re.M)
                require(set(printed) == set(AXIOMS) and len(printed) == 3,
                        "The full nanoda log must print exactly the three standard axioms")
        return log

    def check_hashes(self, directory, expected):
        for name, digest in expected.items():
            require(sha256(directory / name) == digest, f"Accepted export hash differs: {directory/name}")

    def fresh(self):
        imports_log = self.run("import-closure", [self.lean, "-j1", "tests/L6Imports.lean"])
        imports = re.findall(r"^L6_IMPORT (\S+)$", imports_log.read_text(), re.M)
        own = {m for m in imports if m == "ZiminF34" or m.startswith("ZiminF34.")}
        require(own == self.modules - {"ZiminF34"} and len(imports) == len(set(imports)),
                "Exact does not import the complete expected project closure")
        require(len(imports) == 2123, "The pinned complete import environment has changed")
        write_json(self.out / "imports.json", {"target": "ZiminF34.Exact", "modules": imports,
                   "own_modules": sorted(own), "own_count": len(own)})
        log = self.run("fresh", [self.binaries["checker"], "--verbose", "--fresh", "ZiminF34.Exact"])
        require("replaying ZiminF34.Exact with --fresh" in log.read_text().splitlines(),
                "Missing full fresh replay marker")

    def compare_directory(self, directory, report_name):
        report = self.out / report_name
        self.run("compare-" + report.stem,
                 self.python("l6_export_audit.py", "compare", directory), output=report)
        data = json.loads(report.read_text())
        require(data["verdict"] == "PASS" and set(data["roots"]) == set(ROOTS), "Wrong compared roots")
        require(data["counts"]["declarations"] == 8616 and data["declarations_compared"] == 541 and
                data["reference_size"] == 515 and data["declaration_order"]["groups"] == 8019,
                "Comparison coverage differs from the accepted complete export")
        require(set(data["axioms"]) == set(AXIOMS), "Unexpected actual export axioms")
        return data

    def export(self):
        raw = self.out / "raw"
        raw.mkdir()
        reference = self.out / "reference-objects"
        reference.mkdir()
        source = reference / "L6Reference.lean"
        shutil.copyfile(HERE / "audit/L6Reference.lean", source)
        extracted = ["ZiminF34." + n for n in re.findall(r"^axiom (\w+)", source.read_text(), re.M)]
        require(extracted == ROOTS, "The isolated reference must contain exactly the 12 fixed roots")
        ref_path = str(reference) + os.pathsep + self.package_path
        self.run("compile-reference", [self.lean, "-j1", "-R", reference, "-o",
                 reference / "L6Reference.olean", source], search_path=ref_path, cwd=reference)
        self.export_file("export-reference", "L6Reference", ROOTS, raw / "reference.ndjson", ref_path)
        self.export_file("export-full", "ZiminF34.Exact", ROOTS, raw / "full.ndjson", self.proof_path)
        self.export_file("export-axioms", "Init", AXIOMS, raw / "axioms.ndjson", self.init_path)
        primitive_log = self.run("find-primitives", self.python("l6_export_audit.py", "primitives", raw))
        primitive_names = primitive_log.read_text().split()
        require(primitive_names and all(re.fullmatch(r"[A-Za-z0-9_.]+", n) for n in primitive_names),
                "Invalid primitive inventory")
        self.export_file("export-primitives", "Init", primitive_names, raw / "primitives.ndjson", self.init_path)
        self.check_hashes(raw, RAW_HASHES)
        self.compare_directory(raw, "meaning-raw.json")
        self.nanoda_file("raw-full-incompatibility", raw / "full.ndjson", rejection=("def_eq", "tc.rs"))

    def normalize(self):
        raw, checked = self.out / "raw", self.out / "checked"
        self.check_hashes(raw, RAW_HASHES)
        checked.mkdir()
        for name in RAW_HASHES:
            stem = Path(name).stem
            self.run("normalize-" + stem, self.python("l6_constructor_export.py", raw / name, checked / name))
            report = self.out / ("equivalent-" + stem + ".json")
            self.run("equivalent-" + stem, self.python("l6_string_equivalence.py", raw / name, checked / name),
                     output=report)
        self.check_hashes(checked, CHECKED_HASHES)
        result = json.loads((self.out / "equivalent-full.json").read_text())
        require(result["verdict"] == "PASS" and result["original"]["declaration_groups"] == 8019 and
                result["constructors"]["declaration_groups"] == 8019 and
                result["original"]["literals"] == 39 and result["constructors"]["literals"] == 0,
                "Incomplete string-equivalence coverage")

    def nanoda(self):
        self.check_hashes(self.out / "checked", CHECKED_HASHES)
        self.nanoda_file("nanoda-full", self.out / "checked/full.ndjson", expected_count=8616)

    def compare(self):
        checked = self.out / "checked"
        self.check_hashes(checked, CHECKED_HASHES)
        self.compare_directory(checked, "meaning.json")
        # A separate incorrect type must be rejected specifically by the root comparison.
        negative = self.out / "wrong-upper-type"
        negative.mkdir()
        for name in ("reference.ndjson", "axioms.ndjson", "primitives.ndjson"):
            (negative / name).hardlink_to(checked / name)
        names, changed = [""], False
        with (checked / "full.ndjson").open() as src, (negative / "full.ndjson").open("x") as dst:
            for line in src:
                row = json.loads(line)
                if "in" in row:
                    part = row.get("str", row.get("num"))
                    prefix = names[part["pre"]]
                    suffix = str(part.get("str", part.get("i")))
                    require(row["in"] == len(names), "Invalid name order in negative control input")
                    names.append((prefix + "." if prefix else "") + suffix)
                if "thm" in row and names[row["thm"]["name"]] == "ZiminF34.upper_bound":
                    require(not changed and row["thm"]["type"] != row["thm"]["value"],
                            "Cannot make the intended upper_bound type control")
                    row["thm"]["type"] = row["thm"]["value"]
                    line = json.dumps(row, separators=(",", ":")) + "\n"
                    changed = True
                dst.write(line)
        require(changed, "upper_bound was absent from the control input")
        self.run("wrong-upper-type", self.python("l6_export_audit.py", "compare", negative),
                 rejection=("Actual theorem type differs: ZiminF34.upper_bound",))
        self.check_hashes(checked, CHECKED_HASHES)

    def controls(self):
        directory = self.out / "controls"
        directory.mkdir()
        comparator_path = HERE / "statements.py"
        require(sha256(comparator_path) == "244d087f28c2d6a2a17d7a5f665cf3a6f2af7806bd401ffff6a8e1d5413df55b",
                "The bundled generic comparator has changed")
        spec = importlib.util.spec_from_file_location("f34_control_statements", comparator_path)
        comparator = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(comparator)

        def small(name, definition, declaration):
            case = directory / name
            case.mkdir()
            source = case / "Small.lean"
            source.write_text("namespace Small\ndef Project (P Q : Prop) : Prop := " + definition +
                              "\n" + declaration + "\nend Small\n")
            search = str(case) + os.pathsep + self.init_path
            self.run("control-compile-" + name, [self.lean, "-j1", "-R", case, "-o",
                     case / "Small.olean", source], search_path=search, cwd=case)
            self.export_file("control-export-" + name, "Small", ["Small.pick"], case / "case.ndjson", search)
            return case / "case.ndjson"

        reference = small("reference", "P → Q → P", "axiom pick (P Q : Prop) : Project P Q")
        axioms = directory / "axioms.ndjson"
        self.export_file("control-export-axioms", "Init", AXIOMS, axioms, self.init_path)
        theorem = "theorem pick (P Q : Prop) : Project P Q := "
        cases = {
            "good": small("good", "P → Q → P", theorem + "fun p _ => p"),
            "leak": small("leak", "P → Q → P", "axiom leak (P Q : Prop) : Project P Q\n" + theorem + "leak P Q"),
            "changed-definition": small("changed-definition", "P → Q → Q", theorem + "fun _ q => q"),
            "changed-type": small("changed-type", "P → Q → P",
                                  "theorem pick (P Q R : Prop) : Project P Q := fun p _ => p"),
        }
        rows = [json.loads(line) for line in cases["good"].read_text().splitlines()]
        targets = [row["thm"] for row in rows if "thm" in row]
        require(len(targets) == 1 and targets[0]["value"] != targets[0]["type"], "Invalid proof-body control")
        targets[0]["value"] = targets[0]["type"]
        (directory / "bad-proof").mkdir()
        bad = directory / "bad-proof/case.ndjson"
        with bad.open("x") as stream:
            for row in rows:
                stream.write(json.dumps(row, separators=(",", ":")) + "\n")
        self.nanoda_file("control-bad-proof", bad, rejection=("def_eq", "tc.rs"))
        expected = {"leak": "Unexpected axioms", "changed-definition": "Changed declaration Small.Project",
                    "changed-type": "Actual theorem type differs: Small.pick"}
        results = {"bad-proof": "kernel rejected altered proof body"}
        for name, case in cases.items():
            self.nanoda_file("control-" + name, case,
                             rejection=("unpermitted axiom", "Small.leak") if name == "leak" else ())
            try:
                result = comparator.compare(reference, axioms, None, case, {"Small.pick"})
            except ValueError as error:
                require(name in expected and str(error).startswith(expected[name]),
                        f"Unexpected comparison rejection in {name}: {error}")
                results[name] = str(error)
            else:
                require(name == "good" and result["verdict"] == "PASS", f"Control {name} was wrongly accepted")
                results[name] = "kernel and comparison PASS"
        self.string_controls(directory)
        write_json(directory / "result.json", {"verdict": "PASS", "cases": results,
                   "strings": "raw rejection; explicit and converted success; character mutation rejected"})

    def string_controls(self, directory):
        strings = directory / "strings"
        strings.mkdir()
        source = strings / "L6Strings.lean"
        shutil.copyfile(HERE / "audit/L6Strings.lean", source)
        search = str(strings) + os.pathsep + self.init_path
        self.run("string-compile", [self.lean, "-j1", "-R", strings, "-o", strings / "L6Strings.olean", source],
                 search_path=search, cwd=strings)
        for label, root, rejection in (("explicit", "explicitCtor", ()), ("literal", "literal", ("def_eq", "tc.rs"))):
            target = strings / (label + ".ndjson")
            self.export_file("string-export-" + label, "L6Strings", ["L6Strings." + root], target, search)
            self.nanoda_file("string-kernel-" + label, target, rejection=rejection)
        raw, encoded = strings / "cases.ndjson", strings / "constructors.ndjson"
        self.export_file("string-export-cases", "L6Strings",
                         ["L6Strings.literal", "L6Strings.unicode", "L6Strings.empty"], raw, search)
        self.run("string-normalize", self.python("l6_constructor_export.py", raw, encoded))
        self.run("string-equivalent", self.python("l6_string_equivalence.py", raw, encoded))
        mutation = self.run("string-mutation", self.python("l6_string_equivalence.py", "--negative-control", raw, encoded))
        require("Rejected the character substitution a -> b in a proof closure." in mutation.read_text(),
                "The character mutation was not rejected by the structural comparison")
        self.nanoda_file("string-kernel-constructors", encoded)


def main():
    # Resolve the pinned executable independently of a caller's old Lean session.
    # Verification sets the explicit sysroot and search paths after identification.
    for variable in ("LEAN_PATH", "LEAN_SRC_PATH", "LEAN_SYSROOT", "PYTHONOPTIMIZE", "PYTHONPATH"):
        os.environ.pop(variable, None)
    parser = argparse.ArgumentParser(description=__doc__)
    stages = ("fresh", "controls", "export", "normalize", "nanoda", "compare")
    parser.add_argument("stage", nargs="?", default="all", choices=("all", "record-tools", *stages))
    args = parser.parse_args()
    require(sys.version_info >= (3, 12), "Python 3.12 or later is required")
    tools = Path(os.environ.get("F34_TOOLS", ROOT / ".tools")).resolve()
    if args.stage == "record-tools":
        record_tools(tools)
        return
    out = Path(os.environ.get("F34_OUT", ROOT / ".verification/kernel")).resolve()
    if args.stage == "all":
        require(not out.exists() or not any(out.iterdir()), "Use a fresh F34_OUT for a complete run")
    out.mkdir(parents=True, exist_ok=True)
    with (out / "run.lock").open("a") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        verification = Verification(tools, out)
        for stage in stages if args.stage == "all" else (args.stage,):
            marker = out / (stage + ".complete.json")
            require(not marker.exists(), f"{stage} was already completed; use a new F34_OUT to repeat it")
            getattr(verification, stage)()
            write_json(marker, {"stage": stage, "verdict": "PASS", "commands": verification.sequence})
        print(f"Verification {args.stage}: PASS. Evidence: {out}")


if __name__ == "__main__":
    main()
