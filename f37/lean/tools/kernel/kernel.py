"""Pinned single-thread export, kernel controls and independent statement comparison for the f37 L1 pilot."""
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import time
import resource
import psutil

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[1]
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
        paths = [str(Path(p).resolve()) for p in self.proof_path.split(os.pathsep) if p]
        require(str(self.proof_objects) in paths, "project objects absent from LEAN_PATH")
        self.package_path = os.pathsep.join(p for p in paths if p != str(self.proof_objects))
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
            p = subprocess.Popen(command, cwd=cwd or PROJECT, env=environment,
                                 stdout=out_stream, stderr=err_stream)
            process = psutil.Process(p.pid)
            peak = 0
            samples = 0
            while True:
                try:
                    children = process.children(recursive=True)
                except psutil.NoSuchProcess:
                    children = []
                memory = 0
                for member in [process, *children]:
                    try:
                        memory += member.memory_info().rss
                    except psutil.NoSuchProcess:
                        pass
                peak = max(peak, memory)
                samples += 1
                pid, status, usage = os.wait4(p.pid, os.WNOHANG)
                if pid:
                    break
                time.sleep(0.1)
            p.returncode = os.waitstatus_to_exitcode(status)
        receipt = {
            "user_s": usage.ru_utime, "system_s": usage.ru_stime, "max_process_rss_bytes": usage.ru_maxrss*1024,
            "sampled_tree_rss_bytes": peak, "samples": samples, "stack": resource.getrlimit(resource.RLIMIT_STACK), "step": self.sequence, "label": label, "command": command,
            "cwd": str(cwd or PROJECT), "lean_path": environment["LEAN_PATH"],
            "returncode": p.returncode, "wall_seconds": round(time.monotonic() - started, 3),
            "stdout": str(stdout.relative_to(self.out)), "stdout_sha256": sha256(stdout),
            "stderr": str(stderr.relative_to(self.out)), "stderr_sha256": sha256(stderr),
            "expected_rejection": list(rejection),
        }
        with self.commands.open("a", encoding="utf-8") as stream:
            stream.write(json.dumps(receipt, sort_keys=True) + "\n")
        if rejection:
            text = stdout.read_text() + stderr.read_text()
            require(p.returncode != 0 and all(part in text for part in rejection),
                    f"Missing intended rejection for {label}; inspect {stderr}")
        else:
            require(p.returncode == 0, f"{label} failed; inspect {stderr}")
        return stdout

    def python(self, script, *args):
        return [sys.executable, "-I", "-B", HERE / script, *args]

    def export_file(self, label, module, roots, destination, search_path):
        return self.run(label, [self.binaries["exporter"], module, "--", *roots],
                        search_path=search_path, output=destination)

    def nanoda_file(self, label, path, *, rejection=(), expected_count=None, expected_axioms=None):
        config = path.with_name(path.stem + ".nanoda.json")
        write_json(config, {
            "export_file_path": path.name, "num_threads": 1, "stack_size_bytes": 256 * 1024**2,
            "permitted_axioms": AXIOMS, "unpermitted_axiom_hard_error": True,
            "unsafe_permit_all_axioms": False, "nat_extension": True, "string_extension": path.parent.name != "checked",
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
                require(set(printed) == set(expected_axioms) and len(printed) == len(expected_axioms),
                        "The full nanoda log must print exactly the axioms present in the stream")
        return log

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
        write_json(directory / "result.json", {"verdict": "PASS", "cases": results})
