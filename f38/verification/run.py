"""Build a private working copy from the public source package. Run via run.sh."""
from concurrent.futures import ThreadPoolExecutor
import fcntl
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess as sp
import sys
import time

if not __debug__ or sys.version_info < (3, 11):
    raise RuntimeError("Enable assertions and use Python 3.11 or later")

ROOT = Path(__file__).resolve().parents[1]
TOOLS = ROOT/"verification"
REF = json.loads((TOOLS/"RUN.json").read_bytes())
LEAN = ["lean", "-j1", "-s", "262144", "-DElab.async=false", "-R", "."]
PY = [sys.executable, "-IBu"]
LOG = Path("logs")
ALLOW = set(REF["axioms"])
BATCHES = [f"ZiminF38/L2/Data/B{i:04d}" for i in range(263)]


def sha(path):
    with open(path, "rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def manifest(p):
    rows = Path(p).read_text().splitlines()
    result = {n: h for h, n in (r.split("  ", 1) for r in rows)}
    assert len(result) == len(rows)
    return result


OBJECTS = manifest(ROOT/"provenance/OBJECTS.sha256")


def run(name, args, cwd=None):
    cmd = list(map(str, args))
    print("Running", name, flush=True)
    start = time.monotonic()
    out, err = LOG/(name+".out"), LOG/(name+".err")
    with out.open("wb") as so, err.open("wb") as se:
        proc = sp.run(cmd, stdout=so, stderr=se, cwd=cwd)
    record = dict(name=name, cmd=cmd, rc=proc.returncode, wall_s=round(time.monotonic()-start, 4),
                  stdout=sha(out), stderr_bytes=err.stat().st_size)
    with (LOG/"commands.jsonl").open("a") as f:
        print(json.dumps(record, sort_keys=True), file=f)
    if proc.returncode or record["stderr_bytes"]:
        raise RuntimeError(f"{name} failed, see {out} and {err}")
    return out


def module(mod):
    name = "obj/"+mod+".olean"
    dest = Path(name)
    if dest.exists():
        if sha(dest) != OBJECTS[name]:
            raise RuntimeError(f"Object changed: {name}. Start in a fresh extraction.")
        return
    dest.parent.mkdir(parents=True, exist_ok=True)
    piece = dest.with_suffix(".part.olean")
    run("build."+mod.replace("/", "."), LEAN+["-o", piece, mod+".lean"])
    if sha(piece) != OBJECTS[name]:
        raise RuntimeError(f"Reference hash mismatch for {mod}")
    piece.replace(dest)


def clients():
    def client(name):
        return run(name, LEAN+["l8/"+name+".lean"]).read_text()

    def check_axioms(text, names):
        entries = re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]", text)
        assert [n for n,_ in entries] == names
        assert all({x.strip() for x in group.split(",")} <= ALLOW for _,group in entries)

    assert client("Contract").splitlines() == ["L8_TYPE_OK "+r for r in REF["roots"]]
    assert re.findall(r"^(?:below|above) (\d+)$", client("Semantics"), re.M) == [
        "0", "27595655", "27595656", "27595657", "27595658"]
    run("Faults", PY+["l8/faults.py"])
    run("Controls", LEAN+["l2/Controls.lean"])
    audit = client("Audit").splitlines()
    own = {s.split()[1] for s in audit if s.startswith("L8_IMPORT ")}
    mods = {n[4:-6].replace("/", ".") for n in OBJECTS}
    assert len(own) == 418 and own == mods-{"ZiminF38.Controls", "l8.Replay"}
    thms = set()
    for line in (LOG/"declarations.txt").read_text().splitlines():
        kind, mod, name = line.split(" ", 2)
        assert mod in own
        if kind == "L8_DECL_AXIOM":
            assert re.search(r"\._spec_\d+$", name)
        elif kind == "L8_THM":
            thms.add(name)
        else:
            assert kind == "L8_DEF"
    assert set(REF["roots"]) <= thms and len(thms) == REF["theorems"]
    for key, count in (("THM", "theorems"), ("DEF", "definitions")):
        line, = [s for s in audit if s.startswith("L8_UNION "+key+" ")]
        assert set(line.split("[")[1][:-1].split(", ")) == ALLOW and int(line.split()[2]) == REF[count]
    check_axioms(client("Axioms"), REF["roots"])
    alphabet = run("Alphabet", LEAN+[TOOLS/"Alphabet.lean"]).read_text()
    check_axioms(alphabet, ["EightLetters.maximum", "EightLetters.minimum"])
    print("PASS 14 theorem types, logical closures, alphabet transport and 12 type rejections")


def comparisons():
    total = 0
    for i in range(3,8):
        stage = f"l{i}"
        work = Path("regression")/stage
        (work/"tmp").mkdir(exist_ok=True, parents=True)
        for n in ("ZiminF38", stage, f"l{i-1}"):
            if not (work/n).exists():
                (work/n).symlink_to(Path(n).resolve())
        for test in ("Contract", "Type"):
            run(stage+"."+test, LEAN+[stage+"/"+test+".lean"], work)
        run(stage+".Controls", LEAN+[f"ZiminF38/L{i}/Controls.lean"], work)
        if i == 7:
            data = json.loads(run("labels", PY+["l7/universe.py"], work).read_bytes())
            assert data["verdict"]=="PASS" and data["labels"]==2580480 and data["scaled"]==352719360
        ref = REF["vectors"][stage]
        run(stage+".finite", PY+[stage+"/finite.py"]+([] if i == 3 else ["tmp"]), work)
        words = work/"tmp/words"
        assert set(words.read_bytes()) <= set(b"abcdefgh\n") and sha(words) == ref["words"]
        out = run(stage+".compare", LEAN+["--run", stage+"/Compare.lean"], work)
        assert out.read_bytes() == (work/"tmp/vectors").read_bytes() and sha(out)==ref["actual"]
        assert len(out.read_bytes().splitlines()) == ref["count"]
        total += ref["count"]
    assert total == 36688
    print("PASS", total, "regression comparisons")


def main():
    mode, = sys.argv[1:]
    assert mode in ("full","smoke","resume")
    smoke = mode == "smoke"
    tasks = int(os.environ.get("F38_JOBS","2"))
    if not 1 <= tasks <= 5:
        raise ValueError("Choose 1 to 5 workers")
    work = ROOT/".verification"/("smoke" if smoke else "full")
    work.parent.mkdir(exist_ok=True)
    lock = (work.parent/"lock").open("a")
    fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
    project = work/"lean"
    if mode == "resume":
        if not (work/"generated").exists() or (project/LOG/"kernel").exists() or (project/"regression").exists():
            raise RuntimeError("Resume is only supported between generation and regression")
    else:
        work.mkdir()
        shutil.copytree(ROOT/"lean", project)
    os.chdir(project)
    for n, h in manifest(ROOT/"provenance/EXECUTION_INPUTS.sha256").items():
        if n.startswith("lean/"):
            assert sha(n[5:]) == h, n
    packages = Path(os.environ["F38_PACKAGES"])
    tools = Path(os.environ["ZIMIN_KERNEL_TOOLS"])
    pins = json.loads(Path("lake-manifest.json").read_bytes())["packages"]
    for folder, rev in ([(packages/pkg["name"], pkg["rev"]) for pkg in pins] +
                        [(tools/k, v) for k,v in REF["revisions"].items()]):
        assert sp.check_output(["git","-C",folder,"rev-parse","HEAD"], text=True).strip() == rev, folder
    paths = sorted(packages/pkg["name"]/".lake/build/lib/lean" for pkg in pins)
    assert not any((p/"ZiminF38").exists() or (p/"ZiminF38.olean").exists() for p in paths)
    binaries = {"LEAN4CHECKER":"lean4checker/.lake/build/bin/lean4checker",
                "LEAN4EXPORT":"lean4export/.lake/build/bin/lean4export",
                "NANODA":"target/release/nanoda_bin"}
    for var, filename in binaries.items():
        assert Path(os.environ[var]).resolve() == (tools/filename).resolve()
    print("Tool SHA-256", {k:sha(os.environ[k]) for k in binaries})
    assert paths and all(p.is_absolute() for p in paths)
    (project/"obj").mkdir(exist_ok=True)
    os.environ["LEAN_PATH"] = os.pathsep.join(map(str, [
        project/"obj", *paths, Path(os.environ["LEAN_SYSROOT"])/"lib/lean"]))
    LOG.mkdir(exist_ok=True)
    if mode != "resume":
        run("pages", PY+["l2/pages.py"])
        run("chains", PY+["l2/chains.py"])
    generated = manifest("tools/generator/generated.sha256")
    assert len(generated)==340 and all(sha(n)==h for n,h in generated.items())
    (work/"generated").touch()
    run("witness", PY+[TOOLS/"witness.py", ROOT/"witness.txt"])
    modules = REF["modules"]
    assert len(modules)==157 and len(OBJECTS)==420
    for name in modules[:27]:
        module(name)
    if smoke:
        module(BATCHES[-1])
        print("F38 SMOKE PASS")
        return
    with ThreadPoolExecutor(max_workers=tasks) as pool:
        list(pool.map(module, BATCHES))
    for name in modules[27:]:
        module(name)
    assert {str(p):sha(p) for p in Path("obj").rglob("*.olean")} == OBJECTS
    clients()
    comparisons()
    sp.run(PY+[TOOLS/"kernel.py"], check=True)
    k = json.loads((LOG/"kernel/result.json").read_bytes())
    assert k["mode"]=="full" and k["verdict"]==k["fresh"]=="PASS"
    assert k["typed_roots"]==14 and k["negative_controls"]==9
    for name, row in k["streams"].items():
        assert row["nanoda"]=="PASS" and row["declarations"]==55470
        assert row["sha256"] == REF["exports"]["Exact."+name+".ndjson"]
    assert set(k["streams"]) == {"raw","checked"}
    (work/"result.json").write_text(json.dumps(dict(verdict="PASS",objects=420,
        regression=36688, kernel=k), indent=2, sort_keys=True)+"\n")
    print("F38 FULL PASS")


if __name__ == "__main__":
    main()
