"""Local L3 development check. Input LEAN_PATH must resolve pinned Mathlib.
Run from lean-f37 with a new output directory outside this checkout.
This does not run lean4checker or replace the Linux acceptance cycle.
"""
import hashlib
import json
import os
from pathlib import Path
import platform
import re
import shutil
import subprocess
import sys
import time

LIB = Path("ZiminF37")
TEST = Path("tests/l3")
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
BASE = ["Words", "Semantics", "Window"]
ORDER = """Occurrences Cut CutShort CutGeometry LabelCounts
Scan ScanTransition ScanSound ScanEndpoints ChainInterval
RepeatPiece ScanSpec ChainsPeriodic ChainStructure ChainAlignment Chains ChainLabels
Certified Windows Tails Repeats ReturnIndex WindowCharge Interface Final""".split()


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def audit(text):
    imports = re.findall(r"^L3_IMPORT (\S+)$", text, re.M)
    expect = {"ZiminF37." + m for m in BASE} | {"ZiminF37.L3." + m for m in ORDER}
    assert set(imports) == expect and len(imports) == len(expect)
    special = set(re.findall(r"^L3_DECL_AXIOM \S+ (\S+)$", text, re.M))
    assert all(re.search(r"\._at\..*\._spec_\d+$", n) for n in special)
    # One specialization comes from an imported library outside ZiminF37.
    # This list applies only to compiler-generated definitions, never to proofs.
    compiler = special | {"lcProof", "List.foldr._at.Nat.sum._spec_1"}
    counts = {"THM": 0, "DEF": 0}
    seen, proofmods, used = set(), set(), set()
    compiler_only = 0
    l3_theorems = 0
    for line in text.splitlines():
        if line.startswith(("L3_IMPORT ", "L3_DECL_AXIOM ")):
            continue
        row = re.fullmatch(r"L3_(THM|DEF) (\S+) (\S+) \[(.*)\]", line)
        assert row, line
        kind, mod, name, axs = row.groups()
        assert name not in seen and mod in expect, name
        seen.add(name)
        counts[kind] += 1
        deps = set(filter(None, axs.split(", ")))
        if kind == "THM":
            assert deps <= ALLOWED, (name, deps)
            proofmods.add(mod)
            used |= deps
            l3_theorems += int(mod.startswith("ZiminF37.L3."))
        elif deps - ALLOWED:
            assert re.search(r"\._cstage[12]$", name) and deps <= ALLOWED | compiler, (name, deps)
            compiler_only += 1
    assert "ZiminF37.L3.cut_scan_chains" in seen and proofmods == expect
    assert "L3_THM ZiminF37.L3.Final ZiminF37.L3.cut_scan_chains [" in text
    return dict(imports=len(imports), l3_theorems=l3_theorems, theorems=counts["THM"],
                definitions=counts["DEF"], theorem_axioms=sorted(used),
                generated_specializations=len(special), stages_using_compiler_axioms=compiler_only)


def main():
    if not __debug__ or len(sys.argv) != 2:
        raise SystemExit("use python3 -B tests/l3/dev_check.py NEW_DIRECTORY")
    out = Path(sys.argv[1]).resolve()
    assert Path.cwd() not in out.parents and not out.exists()
    obj = out / "objects"
    obj.mkdir(parents=True)
    env = dict(os.environ, LEAN_NUM_THREADS="1", PYTHONDONTWRITEBYTECODE="1")
    env["LEAN_PATH"] = os.pathsep.join([str(obj), os.environ["LEAN_PATH"]])
    assert subprocess.check_output(["lean", "--githash"], text=True).strip() == "6caaee842e9495688c1567e78c0e68dbb96942aa"
    assert {p.stem for p in (LIB / "L3").glob("*.lean")} == set(ORDER)
    for p in (LIB / "L3").glob("*.lean"):
        assert not re.search(r"\b(sorry|sorryAx|admit|native_decide|axiom|unsafe|implemented_by|opaque)\b|decide\s*\+native", p.read_text()), p

    flags = ["lean", "-j1", "-s", "262144", "-DElab.async=false"]
    jobs = []

    def run(label, cmd, path):
        if shutil.disk_usage(out).free < 2 * 1024**3:
            raise RuntimeError("disk reserve")
        log = out / (label + ".log")
        begin = time.monotonic()
        with log.open("wb") as stream:
            proc = subprocess.Popen(cmd, stdout=stream, stderr=subprocess.STDOUT, env=env)
            _, status, usage = os.wait4(proc.pid, 0)
            code = proc.returncode = os.waitstatus_to_exitcode(status)
        peak = usage.ru_maxrss * (1 if sys.platform == "darwin" else 1024)
        row = dict(step=label, source=str(path), sha256=sha(path), rc=code,
                   elapsed=round(time.monotonic()-begin, 3), rss_bytes=peak,
                   cpu=round(usage.ru_utime+usage.ru_stime, 3), log_sha256=sha(log))
        jobs.append(row)
        with (out / "steps.jsonl").open("a") as f:
            print(json.dumps(row, sort_keys=True), file=f)
        print(label, code, row["elapsed"], flush=True)
        if code or "declaration uses 'sorry'" in log.read_text():
            raise SystemExit(log.read_text()[-1500:])
        return log.read_text()

    def build(mod):
        path = LIB / (mod.replace(".", "/") + ".lean")
        dst = obj / path.with_suffix(".olean")
        dst.parent.mkdir(exist_ok=True, parents=True)
        run(mod, flags + ["-o", str(dst), str(path)], path)

    def test(name):
        p = TEST / (name + ".lean")
        return run(name, flags + [str(p)], p)

    def py(name, *args):
        p = TEST / (name + ".py")
        return run(name, [sys.executable, "-B", str(p), *args], p)

    for mod in BASE + ["L3." + name for name in ORDER]:
        build(mod)
    assert "ZiminF37.L3.cut_scan_chains' depends on axioms" in test("Contract")
    inventory = audit(test("Audit"))
    for mod in ["Normal", "CheckFree"]:
        build(mod)
    controls = test("Refute")
    deps = re.findall(r"depends on axioms: \[(.*)\]", controls)
    assert len(deps) == 7 and all(set(s.split(", ")) <= ALLOWED for s in deps)
    py("check_cases")
    test("Vectors")
    vectors = json.loads(py("compare", str(out / "Vectors.log")))
    result = dict(status="LOCAL_DEV_CHECK", platform=platform.system(), arch=platform.machine(),
                  version=subprocess.check_output(["lean", "--version"], text=True).strip(),
                  audit=inventory, controls=len(deps), vectors=vectors, commands=len(jobs),
                  wall_commands_s=round(sum(j["elapsed"] for j in jobs), 3),
                  peak_child_rss_bytes=max(j["rss_bytes"] for j in jobs),
                  cpu_commands_s=round(sum(j["cpu"] for j in jobs), 3))
    (out / "summary.json").write_text(json.dumps(result, indent=2, sort_keys=True)+"\n")
    print(json.dumps(result, ensure_ascii=False))


if __name__ == "__main__":
    main()
