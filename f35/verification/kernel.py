"""Pinned single-thread export, kernel controls and independent statement comparison for f35."""
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parent / "lean"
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
ROOTS = ["ZiminF35." + name for name in (
    "witness_spelling witness_length witness_free lower_bound lower_bound_morphic "
    "upper_bound free_prefix unavoidableAt_iff unavoidableAt_iff_morphic "
    "morphicUnavoidableAt_iff f_3_5 f_3_5_morphic").split()]
STREAMS = ("full.ndjson", "reference.ndjson", "axioms.ndjson", "primitives.ndjson")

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
                        RUST_MIN_STACK=str(256 * 1024**2))
        self.proof_objects = PROJECT / ".lake/build/lib/lean"
        self.proof_path = self.env["LEAN_PATH"]
        paths = self.proof_path.split(os.pathsep)
        require(Path(paths[0]) == self.proof_objects, "unexpected project object path")
        self.package_path = os.pathsep.join(paths[1:])
        self.init_path = str(self.prefix / "lib/lean")
        self.out.mkdir(parents=True, exist_ok=True)
        (self.out / "logs").mkdir(exist_ok=True)
        self.commands = self.out / "commands.jsonl"
        self.sequence = len(self.commands.read_text().splitlines()) if self.commands.exists() else 0
        write_json(self.out / "tools.json", tool_record)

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
            measurement = self.out / "logs" / (stem + ".resources")
            result = subprocess.run(["/usr/bin/time", "-o", str(measurement), "-f", "%U %S %M", *command],
                                    cwd=cwd or PROJECT, env=environment,
                                    stdout=out_stream, stderr=err_stream)
        receipt = {
            "user_s_system_s_maxrss_kib": measurement.read_text().splitlines()[-1], "step": self.sequence, "label": label, "command": command,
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

    def compare_directory(self, directory, report_name):
        report = self.out / report_name
        self.run("compare-" + report.stem,
                 self.python("l6_export_audit.py", "compare", directory), output=report)
        data = json.loads(report.read_text())
        require(data["verdict"] == "PASS" and set(data["roots"]) == set(ROOTS), "Wrong compared roots")
        require(data["counts"]["declarations"] == data["declaration_order"]["declarations"] ==
                data["declaration_index"]["entries"], "declaration inventories differ")
        require(set(data["axioms"]) == set(AXIOMS), "Unexpected actual export axioms")
        return data

    def export(self):
        raw = self.out / "raw"
        raw.mkdir()
        reference = self.out / "reference-objects"
        reference.mkdir()
        source = reference / "L7Reference.lean"
        shutil.copyfile(HERE / "audit/L7Reference.lean", source)
        extracted = ["ZiminF35." + n for n in re.findall(r"^axiom (\w+)", source.read_text(), re.M)]
        require(extracted == ROOTS, "The isolated reference must contain exactly the 12 fixed roots")
        ref_path = str(reference) + os.pathsep + self.package_path
        self.run("compile-reference", [self.lean, "-j1", "-R", reference, "-o",
                 reference / "L7Reference.olean", source], search_path=ref_path, cwd=reference)
        self.export_file("export-reference", "L7Reference", ROOTS, raw / "reference.ndjson", ref_path)
        self.export_file("export-full", "ZiminF35.Exact", ROOTS, raw / "full.ndjson", self.proof_path)
        self.export_file("export-axioms", "Init", AXIOMS, raw / "axioms.ndjson", self.init_path)
        primitive_log = self.run("find-primitives", self.python("l6_export_audit.py", "primitives", raw))
        primitive_names = primitive_log.read_text().split()
        require(primitive_names and all(re.fullmatch(r"[A-Za-z0-9_.]+", n) for n in primitive_names),
                "Invalid primitive inventory")
        self.export_file("export-primitives", "Init", primitive_names, raw / "primitives.ndjson", self.init_path)
        write_json(self.out / "raw-hashes.json", {n: sha256(raw / n) for n in STREAMS})
        self.compare_directory(raw, "meaning-raw.json")
        self.nanoda_file("raw-full-incompatibility", raw / "full.ndjson", rejection=("def_eq", "tc.rs"))

    def normalize(self):
        raw, checked = self.out / "raw", self.out / "checked"
        self.check_streams(raw, "raw-hashes.json")
        checked.mkdir()
        for name in STREAMS:
            stem = Path(name).stem
            self.run("normalize-" + stem, self.python("l6_constructor_export.py", raw / name, checked / name))
            report = self.out / ("equivalent-" + stem + ".json")
            self.run("equivalent-" + stem, self.python("l6_string_equivalence.py", raw / name, checked / name),
                     output=report)
        write_json(self.out / "checked-hashes.json", {n: sha256(checked / n) for n in STREAMS})
        result = json.loads((self.out / "equivalent-full.json").read_text())
        require(result["verdict"] == "PASS" and result["original"]["literals"] > 0 and
                result["constructors"]["literals"] == 0, "string equivalence failed")

    def check_streams(self, directory, recorded):
        hashes = json.loads((self.out / recorded).read_text())
        require(all(sha256(directory / n) == hashes[n] for n in STREAMS), "changed stream")

    def nanoda(self):
        self.check_streams(self.out / "checked", "checked-hashes.json")
        raw_report = json.loads((self.out / "meaning-raw.json").read_text())
        self.nanoda_file("nanoda-full", self.out / "checked/full.ndjson",
                         expected_count=raw_report["counts"]["declarations"])

    def compare(self):
        checked = self.out / "checked"
        self.check_streams(checked, "checked-hashes.json")
        report = self.compare_directory(checked, "meaning.json")
        before = json.loads((self.out / "meaning-raw.json").read_text())
        for key in ("declaration_index", "declarations_compared", "required_bodies", "project_definitions"):
            require(report[key] == before[key], "changed declaration inventory: " + key)
        for directory in ("raw", "checked"):
            self.run("reach-" + directory, self.python("reach.py", self.out / directory / "full.ndjson"),
                     output=self.out / ("reach-" + directory + ".json"))
        raw_depth = json.loads((self.out / "reach-raw.json").read_text())
        encoded_depth = json.loads((self.out / "reach-checked.json").read_text())
        require(raw_depth["witness_literal_hashes"] == [
            "2744a8a3179a6fa6f439ebf6cee2243eea0867ec3eee43b6d3bde2963769dd44"
        ] and not encoded_depth["witness_literal_hashes"], "long witness literal not verified")
        require(raw_depth["reachable_project_declarations"] == encoded_depth["reachable_project_declarations"],
                "changed project proof dependency")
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
                if "thm" in row and names[row["thm"]["name"]] == "ZiminF35.upper_bound":
                    require(not changed and row["thm"]["type"] != row["thm"]["value"],
                            "Cannot make the intended upper_bound type control")
                    row["thm"]["type"] = row["thm"]["value"]
                    line = json.dumps(row, separators=(",", ":")) + "\n"
                    changed = True
                dst.write(line)
        require(changed, "upper_bound was absent from the control input")
        self.run("wrong-upper-type", self.python("l6_export_audit.py", "compare", negative),
                 rejection=("Actual theorem type differs: ZiminF35.upper_bound",))
        self.check_streams(checked, "checked-hashes.json")
        # Alter only the last symbol of the independently pinned full-length literal.
        reference = self.out / "raw/reference.ndjson"
        wrong = self.out / "wrong-witness.ndjson"
        edits = 0
        with reference.open() as src, wrong.open("x") as dst:
            for line in src:
                row = json.loads(line)
                word = row.get("strVal", "")
                if len(word) == 10630:
                    row["strVal"] = word[:-1] + ("a" if word[-1] != "a" else "b")
                    line = json.dumps(row) + "\n"
                    edits += 1
                dst.write(line)
        require(edits == 1, "wrong witness control input")
        self.run("wrong-witness", self.python("l6_string_equivalence.py", wrong, checked / "reference.ndjson"),
                 rejection=("changed declaration, name or level",))

    def controls(self):
        directory = self.out / "controls"
        directory.mkdir()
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
            rejection = (expected[name],) if name in expected else ()
            result = self.run("meaning-control-" + name,
                              self.python("small_compare.py", reference, axioms, case), rejection=rejection)
            if not rejection:
                require(json.loads(result.read_text())["verdict"] == "PASS", "positive comparison failed")
            results[name] = expected.get(name, "kernel and comparison PASS")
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
    import resource
    require(__debug__ and sys.version_info >= (3,12), "use Python 3.12+ without optimization")
    os.chdir(PROJECT)
    tools = Path(os.environ.get("F35_TOOLS", PROJECT.parent/".tools")).resolve()
    if sys.argv[1:] == ["record-tools"]:
        return record_tools(tools)
    require(not sys.argv[1:], "unexpected arguments")
    build = Path(os.environ.get("F35_BUILD_OUT", PROJECT.parent/".verification/build")).resolve()
    record = json.loads((build/"lean.json").read_text())
    obj = PROJECT/".lake/build/lib/lean"
    require(record["objects"] == {str(p.relative_to(obj)):sha256(p) for p in obj.rglob("*.olean")}, "build object hashes")
    paths = [obj]
    for dep in json.loads((PROJECT/"lake-manifest.json").read_text())["packages"]:
        p = PROJECT/".lake/packages"/dep["name"]
        require(read_command(["git","-C",p,"rev-parse","HEAD"]) == dep["rev"] and
                not read_command(["git","-C",p,"status","--porcelain","--untracked-files=no"]), "changed dependency")
        lib = p/".lake/build/lib/lean"
        if lib.exists(): paths.append(lib)
    os.environ["LEAN_PATH"] = os.pathsep.join(map(str, paths))
    resource.setrlimit(resource.RLIMIT_STACK, (256*1024**2,resource.getrlimit(resource.RLIMIT_STACK)[1]))
    out = PROJECT.parent/".verification/kernel"
    require(not out.exists(), "use a fresh kernel output directory")
    subprocess.run(["sha256sum","-c","provenance/EXECUTION_INPUTS.sha256"],cwd=PROJECT.parent,check=True)
    v = Verification(tools,out)
    fresh = v.run("fresh",[v.binaries["checker"],"--verbose","--fresh","ZiminF35.Exact"])
    require("replaying ZiminF35.Exact with --fresh" in fresh.read_text().splitlines(), "incomplete fresh replay")
    for stage in ("controls","export","normalize","nanoda","compare"):
        getattr(v,stage)()
        write_json(out/(stage+".complete.json"),dict(stage=stage,commands=v.sequence,verdict="PASS"))
    raw, checked = (sha256(out/s/"full.ndjson") for s in ("raw","checked"))
    require(raw == "b861a302b59b3437e8713ca6c1e4c86f22a1d35d7b4a353041bb33a2b2a77ac7" and
            checked == "fdd8a4b9539a2d761cdab94023ea9914ff3286fb3c3443af3b640fdba0cecf30", "full export identity")
    meaning = json.loads((out/"meaning.json").read_text())
    eq = json.loads((out/"equivalent-full.json").read_text())
    require([len(meaning["roots"]),meaning["declaration_order"]["groups"],meaning["counts"]["declarations"],
             len(meaning["project_definitions"]),meaning["declarations_compared"],eq["original"]["literals"]]
            == [12,7472,8052,17,629,35], "incomplete export audit")
    write_json(out/"verified.json",dict(raw_sha256=raw,checked_sha256=checked,commands=v.sequence,verdict="PASS"))
    print("Both kernels and the independent statement audit passed.")

if __name__ == "__main__":
    main()
