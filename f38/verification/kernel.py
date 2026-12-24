"""Verify the assembled proof in the working Lean project.

The default mode replays the public import, exports the 14 theorem roots,
rechecks both encodings with nanoda and inspects the certificate. The two
optional modes accept existing streams and do not replay the public import.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import time

if not __debug__:
    raise RuntimeError("Enable Python assertions")

TOOLS = Path(__file__).resolve().with_name("kernel")
EXPECTED = json.loads((TOOLS/"expected.json").read_bytes())
LOG = Path("logs/kernel")
ROOTS = EXPECTED["roots"]
ALLOWED = ["propext", "Classical.choice", "Quot.sound"]
RAW = Path("Exact.raw.ndjson")
CHECKED = Path("Exact.checked.ndjson")
LEAN = ["lean", "-j1", "-s", "262144", "-DElab.async=false", "-R", "."]


def sha(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def verify(path, expected):
    actual = sha(path)
    if actual != expected:
        raise ValueError(f"{path}: expected SHA-256 {expected}, found {actual}")
    return actual


def save(path, data):
    with path.open("x") as f:
        print(json.dumps(data, sort_keys=True, indent=2), file=f)


def run(name, args, *, cwd=None, env=None, output=None):
    """Keep stderr, output digests and exit status, including failed attempts."""
    stdout = output or LOG/(name+".out")
    stderr = LOG/(name+".err")
    cmd = list(map(str, args))
    print("Running", name, flush=True)
    with stdout.open("xb") as out, stderr.open("xb") as err:
        start = time.monotonic()
        rc = subprocess.run(cmd, stdout=out, stderr=err, cwd=cwd, env=env).returncode
        seconds = round(time.monotonic()-start, 4)
    receipt = dict(name=name, cmd=cmd, cwd=str(cwd or "."), rc=rc, wall_s=seconds,
                   stdout=str(stdout), sha256=sha(stdout), stderr_bytes=stderr.stat().st_size)
    with (LOG/"commands.jsonl").open("a") as f:
        print(json.dumps(receipt, sort_keys=True), file=f)
    if rc or receipt["stderr_bytes"]:
        raise RuntimeError(f"{name} exited with {rc}, see {stdout} and {stderr}")
    return stdout


def python(name, script, *args):
    return run(name, [sys.executable, "-IB", TOOLS/(script+".py"), *args])


def isolate():
    """Only Words and Semantics from the project are on the reference path."""
    work = (LOG/"reference").resolve()
    obj = work/"obj"
    (obj/"ZiminF38").mkdir(parents=True)
    (work/"ZiminF38").mkdir()
    external = []
    for item in os.environ["LEAN_PATH"].split(os.pathsep):
        path = Path(item).resolve()
        if not item or path == Path("obj").resolve():
            continue
        if (path/"ZiminF38").exists() or (path/"ZiminF38.olean").exists():
            raise ValueError(f"Unexpected project in dependency path: {path}")
        external.append(str(path))
    env = dict(os.environ, LEAN_PATH=os.pathsep.join([str(obj), *external]))
    for name in ("ZiminF38/Words", "ZiminF38/Semantics", "Reference"):
        src = name+".lean"
        dest = "obj/"+name+".olean"
        shutil.copyfile(TOOLS/src if name == "Reference" else Path(src), work/src)
        run("spec."+Path(name).name, LEAN+["-o", dest, src], cwd=work, env=env)
        verify(work/dest, EXPECTED["objects"][dest])
    names = ["Ref."+n.removeprefix("ZiminF38.") for n in ROOTS]
    return run("spec.export", [env["LEAN4EXPORT"], "Reference", "--", *names],
               cwd=work, env=env, output=work/"Reference.ndjson")


def generate():
    # The checker expands module prefixes. The single client avoids matching
    # every module below ZiminF38 when replaying the complete public import.
    assert Path("l8/Replay.lean").read_bytes() == b"import ZiminF38\n"
    for dest, digest in EXPECTED["objects"].items():
        if dest != "obj/Reference.olean":
            verify(Path(dest), digest)
    out = run("fresh", [os.environ["LEAN4CHECKER"], "--fresh", "-v", "l8.Replay"])
    assert out.read_text().strip() == "replaying l8.Replay with --fresh"
    run("export", [os.environ["LEAN4EXPORT"], "ZiminF38", "--", *ROOTS], output=RAW)
    verify(RAW, EXPECTED["streams"]["raw"]["sha256"])
    conversion = python("convert", "constructors", RAW, CHECKED)
    assert json.loads(conversion.read_bytes()) == EXPECTED["conversion"]


def inspect_stream(mode, path, check_kernel):
    expected = EXPECTED["streams"][mode]
    digest = verify(path, expected["sha256"])
    args = [path, *ROOTS]
    if check_kernel:
        config = LOG/(mode+".nanoda.json")
        save(config, dict(export_file_path=str(path), num_threads=4, stack_size_bytes=268435456,
                          permitted_axioms=ALLOWED, unpermitted_axiom_hard_error=True,
                          unsafe_permit_all_axioms=False, nat_extension=True,
                          string_extension=mode == "raw", print_success_message=True,
                          print_axioms=True, pp_to_stdout=True))
        log = run(mode+".nanoda", [os.environ["NANODA"], config])
        args.extend(["--log", log])
    audit = json.loads(python(mode+".audit", "audit", *args).read_bytes())
    if check_kernel:
        assert audit.pop("log_sha256") == sha(log)
    assert audit == expected and set(audit["roots"]) == set(ROOTS)
    assert sorted(ALLOWED) == audit["axioms"] and audit["declarations"] == 55470
    for test in ("readback", "route_check"):
        report = python(mode+"."+test, test, path, "layout.json")
        assert json.loads(report.read_bytes()) == dict(EXPECTED[test], export_sha256=digest)
    return dict(sha256=digest, declarations=audit["declarations"], axioms=audit["axioms"],
                expressions=audit["expressions"], nanoda="PASS" if check_kernel else "SKIPPED")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument("--streams", action="store_true", help="use existing exports, run both nanoda checks")
    modes.add_argument("--inspect", action="store_true", help="analyse existing exports without kernel replay")
    parser.add_argument("--reference", type=Path, help="use an existing reference export with --inspect only")
    opt = parser.parse_args()
    if opt.reference and not opt.inspect:
        parser.error("--reference requires --inspect")
    mode = "inspect" if opt.inspect else "streams" if opt.streams else "full"
    assert len(set(ROOTS)) == len(ROOTS) == 14
    assert Path("l8/roots.txt").read_text().splitlines() == ROOTS
    verify(Path("layout.json"), EXPECTED["layout"])
    if mode == "full":
        if RAW.exists() or CHECKED.exists():
            raise FileExistsError("Use a fresh directory for a full check")
    else:
        verify(RAW, EXPECTED["streams"]["raw"]["sha256"])
        verify(CHECKED, EXPECTED["streams"]["checked"]["sha256"])
    LOG.mkdir(parents=True, exist_ok=False)
    reference = opt.reference or isolate()
    ref_sha = verify(reference, EXPECTED["paths"]["reference"])
    if mode == "full":
        generate()
    verify(CHECKED, EXPECTED["streams"]["checked"]["sha256"])
    eq = json.loads(python("equivalence", "equivalence", RAW, CHECKED).read_bytes())
    assert eq == EXPECTED["equivalence"] and eq["constructors"]["literals"] == 0
    streams = {name: inspect_stream(name, path, not opt.inspect)
               for name, path in (("checked", CHECKED), ("raw", RAW))}
    lines = python("negative", "negative").read_text().splitlines()
    assert sum(line.startswith("correctly rejected ") for line in lines) == 9
    assert lines[-1] == "PASS 9 negative controls and restored route "+streams["raw"]["sha256"]
    paths = json.loads(python("paths", "paths", reference, RAW, CHECKED).read_bytes())
    assert paths == EXPECTED["paths"] and paths["typed_roots"] == 14
    verify(RAW, streams["raw"]["sha256"])
    verify(CHECKED, streams["checked"]["sha256"])
    verify(Path("layout.json"), EXPECTED["layout"])
    verify(reference, ref_sha)
    result = dict(mode=mode, verdict="PASS", roots=ROOTS, streams=streams,
                  fresh="PASS" if mode == "full" else "SKIPPED", exported=mode == "full",
                  reference_sha256=ref_sha, reference_built=opt.reference is None,
                  equivalence=eq, typed_roots=paths["typed_roots"], negative_controls=9,
                  pages=EXPECTED["readback"]["pages"], rows=EXPECTED["readback"]["rows"],
                  insertions=EXPECTED["route_check"]["insertions"])
    save(LOG/"result.json", result)
    print("F38", mode.upper(), "kernel checks" if not opt.inspect else "analysis only",
          "PASS", LOG/"result.json", flush=True)


if __name__ == "__main__":
    main()
