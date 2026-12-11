"""One clean build of Exact, including the independent reference and Rust kernel audit."""
import hashlib
import json
import os
from pathlib import Path
import re
import resource
import subprocess
import sys

from kernel import require, sha256, write_json

root = Path.cwd()
out = root / ".lake/build/lib/lean"
REPORT = Path(os.environ["F35_BUILD_OUTPUT"])
FINAL = "ZiminF35.Exact"
LEAN = ["lean", "-j1", "-s", "262144"]
WORD = "2744a8a3179a6fa6f439ebf6cee2243eea0867ec3eee43b6d3bde2963769dd44"

def run(command, **kw):
    print("+", *command, flush=True)
    subprocess.run(command, check=True, **kw)

def build(module):
    source = Path(module.replace(".", "/") + ".lean")
    obj = out / source.with_suffix(".olean")
    obj.parent.mkdir(parents=True, exist_ok=True)
    run(LEAN + ["-o", str(obj), str(source)])

def record(name, command):
    target = REPORT / name
    with target.open("xb") as stream:
        run(command, stdout=stream)
    return target


def check_word():
    copy = (root / "ZiminF35/word10630.txt").read_bytes()
    ref = re.findall(rb'^def source : String := "([a-e]+)"$',
                     (root.parent / "verification/audit/L7Reference.lean").read_bytes(), re.M)
    decoded = record("witness.ascii", LEAN + ["--run", "tests/Export.lean"]).read_bytes()
    require(copy == decoded and ref == [copy], "different witness bytes")
    require(len(copy) == 10630 and set(copy) == set(b"abcde") and
            hashlib.sha256(copy).hexdigest() == WORD, "unexpected accepted witness")
    return dict(length=len(copy), first=chr(copy[0]), last=chr(copy[-1]), sha256=WORD)


def import_names(file, label):
    names = re.findall(r"^"+label+r"_IMPORT (\S+)$", file.read_text(), re.M)
    require(bool(names) and len(names) == len(set(names)), "bad import inventory")
    return set(names)


def rejection(name, folder="tests/l6/negative"):
    source = f"{folder}/{name}.lean"
    proc = subprocess.run(LEAN + [source], stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    (REPORT / (name + ".log")).write_bytes(proc.stdout)
    require(proc.returncode == 1 and proc.stdout.count(b"error:") == 1 and
            b"decide" in proc.stdout and b"is false" in proc.stdout, "unexpected rejection: "+name)
    print(source, "expected exit", proc.returncode, flush=True)
    return proc.returncode


def main():
    require(not (root / ".lake/build").exists(), "use an empty project build")
    require(sys.version_info >= (3,12) and __debug__, "use Python 3.12+ without optimization")
    _, hard = resource.getrlimit(resource.RLIMIT_STACK)
    stack = 256 * 1024**2
    resource.setrlimit(resource.RLIMIT_STACK, (stack, hard))
    require(resource.getrlimit(resource.RLIMIT_STACK)[0] == stack, "stack limit")
    order = subprocess.check_output([sys.executable, root.parent / "verification/source_order.py"],text=True).splitlines()
    for module in order:
        build(module)
    imports = import_names(record("imports.log", LEAN + ["tests/l7/Imports.lean"]), "L7")
    built = {m for m in order if m != "ZiminF35"}
    require(len(imports) == 2126 and len(built) == 79 and
            built == {m for m in imports if m.startswith("ZiminF35")}, "wrong merged imports")
    require(not any(m == "L7Reference" or m.startswith("tests.") for m in imports), "test import leak")
    for module in ("tests.l6.Boundary","tests.l6.Semantics"):
        build(module)
    for name in ("Semantics", "Audit", "l2/Semantics", "l3/Semantics", "l3/Contract",
                 "l4/Semantics", "l4/Contract", "l5/Semantics", "l5/Contract", "l6/Contract", "l7/Contract", "Entry"):
        record(name.replace("/", "-")+".log", LEAN+[f"tests/{name}.lean"])
    rejected = {n: rejection(n) for n in ("OneDirection", "Pair219", "LowFour")}
    rejected["WrongLength"] = rejection("WrongLength", "tests/l7")
    word = check_word()
    audit = record("axioms.log", LEAN+["tests/l7/Audit.lean"]).read_text()
    expected = set(re.findall(r"^#print axioms (\S+)$", (root/"tests/l7/Audit.lean").read_text(), re.M))
    rows = {n: v.split(", ") for n,v in re.findall(r"^'(\S+)' depends on axioms: \[([^\]]+)\]$", audit,re.M)}
    rows.update({n: [] for n in re.findall(r"^'(\S+)' does not depend on any axioms$",audit,re.M)})
    require(rows.keys() == expected and all(set(v) <= {"propext","Classical.choice","Quot.sound"}
                                           for v in rows.values()), "axiom audit")
    objects = {str(f.relative_to(out)): sha256(f) for f in sorted(out.rglob("*.olean"))}
    require(len(rows) == 23 and len(objects) == 82, "incomplete build inventory")
    write_json(REPORT/"lean.json", dict(root=FINAL,modules=sorted(built),imports=len(imports),objects=objects,
              witness=word,axioms=rows,negative_exits=rejected,stack_bytes=stack))

if __name__ == "__main__":
    main()
