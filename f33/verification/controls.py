"""Four small controls of the new binaries and of the adapted comparison.

good   a correct theorem: accepted by nanoda and by the comparison
bad    the same export with the proof body replaced by its type: rejected by nanoda
leak   a proof through a foreign axiom: rejected by nanoda's strict mode and by the comparison
right  a correctly proved theorem about a changed definition: accepted by nanoda, rejected by the comparison
usage: run verification/kernel.sh controls
"""
import json
import os
from pathlib import Path
import re
import subprocess
import sys

sys.dont_write_bytecode = True
sys.path.insert(0, str(Path(__file__).resolve().parent))
import statements  # noqa: E402

TOOLCHAIN = Path(os.environ["LEAN_SYSROOT"])
EXPORT, NANODA = Path(os.environ["LEAN4EXPORT"]), Path(os.environ["NANODA"])
AXIOMS = ["propext", "Classical.choice", "Quot.sound"]
out = Path(sys.argv[1]).resolve()
out.mkdir()


def run(*cmd, path=None, stdout=None):
    env = dict(os.environ, LEAN_SYSROOT=str(TOOLCHAIN), **({"LEAN_PATH": str(path)} if path else {}))
    return subprocess.run([str(c) for c in cmd], env=env, stdout=stdout or subprocess.PIPE,
                          stderr=subprocess.PIPE, text=True, cwd=path)


def export(name, project, rest, root="Small.pick"):
    d = out / name
    d.mkdir()
    (d / "Small.lean").write_text(f"namespace Small\ndef Project (P Q : Prop) : Prop := {project}\n{rest}\nend Small\n")
    r = run(TOOLCHAIN / "bin/lean", "-j1", "-R", d, "-o", d / "Small.olean", d / "Small.lean", path=d)
    assert r.returncode == 0, r.stdout + r.stderr
    with open(d / "case.ndjson", "w") as f:
        assert run(EXPORT, "Small", "--", root, path=d, stdout=f).returncode == 0
    return d / "case.ndjson"


def nanoda(case):
    config = case.with_name("config.json")
    config.write_text(json.dumps(dict(
        export_file_path=str(case), num_threads=1, permitted_axioms=AXIOMS, unpermitted_axiom_hard_error=True,
        unsafe_permit_all_axioms=False, nat_extension=True, string_extension=True, print_success_message=True)))
    r = run(NANODA, config)
    return r.returncode, (r.stdout + r.stderr).strip()


def compared(case):
    try:
        return statements.compare(reference, axioms, None, case, {"Small.pick"})["verdict"]
    except ValueError as e:
        return str(e)


THEOREM = "theorem pick (P Q : Prop) : Project P Q := "
reference = export("reference", "P → Q → P", "axiom pick (P Q : Prop) : Project P Q")
axioms = out / "axioms.ndjson"
with open(axioms, "w") as f:
    assert run(EXPORT, "Init", "--", *AXIOMS, path=TOOLCHAIN / "lib/lean", stdout=f).returncode == 0
cases = {"good": export("good", "P → Q → P", THEOREM + "fun p _ => p"),
         "leak": export("leak", "P → Q → P", "axiom leak (P Q : Prop) : Project P Q\n" + THEOREM + "leak P Q"),
         "right": export("right", "P → Q → Q", THEOREM + "fun _ q => q")}
lines = cases["good"].read_text().splitlines(keepends=True)
at, = (i for i, line in enumerate(lines) if '"thm"' in line)
thm = json.loads(lines[at])["thm"]
lines[at], n = re.subn(rf'"value":{thm["value"]}(?=[,}}])', f'"value":{thm["type"]}', lines[at])
assert n == 1 and thm["value"] != thm["type"]
(out / "bad").mkdir()
cases["bad"] = out / "bad/case.ndjson"
cases["bad"].write_text("".join(lines))

results = {name: (*nanoda(case), compared(case)) for name, case in cases.items()}
for name, (code, text, verdict) in results.items():
    print(f"== {name}: nanoda exit {code}; comparison: {verdict}\n{text}")
code, text, verdict = results["good"]
assert code == 0 and "with no" in text and verdict == "PASS"
code, text, _ = results["bad"]
assert code != 0 and "def_eq" in text and "tc.rs" in text
code, text, verdict = results["leak"]
assert code != 0 and "unpermitted axiom" in text and "leak" in text and "Unexpected axioms" in verdict
code, text, verdict = results["right"]
assert code == 0 and "with no" in text and verdict.startswith("Changed declaration Small.Project")
print("4 controls as expected")
