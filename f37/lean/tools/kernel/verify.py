"""Full, single-process external-kernel audit from the clean project's LEAN_PATH."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import resource
import shutil
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from kernel import AXIOMS, PROJECT, Verification, require, sha256, write_json
from recover import EXPECTED
from roots import CURRENT, PLAN, DEFINITIONS

STREAMS = ("full", "reference", "axioms", "primitives")


def has_literals(path):
    with path.open("rb") as stream:
        return any(b'"strVal":' in line for line in stream)


def inputs(paths):
    return {str(p): {"bytes":p.stat().st_size,"sha256":sha256(p)} for p in paths}


def compile_reference(v, folder, *, wrong_length=False):
    """Compile against Init and external packages only; never load the proof library."""
    folder.mkdir()
    ref_path = str(folder) + os.pathsep + v.package_path
    for module in ("L1Reference","LiteralReference","RangeReference","PilotReference"):
        file = folder/(module+".lean")
        if module == "PilotReference":
            file.write_text("import LiteralReference\nimport RangeReference\n")
        else:
            contents=(PROJECT/"spec"/file.name).read_text()
            if wrong_length and module=="L1Reference":
                target="axiom witness_length : witness.length = 1735692"
                require(contents.count(target)==1,"wrong threshold control cannot locate its single target")
                contents=contents.replace(target,"axiom witness_length : witness.length = 1735693")
            file.write_text(contents)
        label=("wrong-" if wrong_length else "")+"compile-"+module
        v.run(label,[v.lean,"-j1","-s","262144","-R",folder,"-o",file.with_suffix(".olean"),file],
              search_path=ref_path,cwd=folder)
    return ref_path


def verify(out, source):
    require(not out.exists() or not any(out.iterdir()), "need a fresh external audit output directory")
    require(sha256(source) == EXPECTED, "unexpected PHASE-01-LAST witness")
    stack_limit = 256 * 1024**2
    _, maximum = resource.getrlimit(resource.RLIMIT_STACK)
    resource.setrlimit(resource.RLIMIT_STACK, (stack_limit,maximum))
    v = Verification(Path(os.environ["ZIMIN_KERNEL_TOOLS"]).resolve(), out)
    v.controls()
    reference = out/"reference-objects"
    raw, checked = out/"raw", out/"checked"
    raw.mkdir()
    checked.mkdir()
    ref_path = compile_reference(v,reference)
    v.export_file("export-plan","L1Reference",PLAN,raw/"plan.ndjson",ref_path)
    v.run("inventory-plan",v.python("meaning.py","plan",raw/"plan.ndjson"),output=out/"twelve-types.json")
    roots = CURRENT + DEFINITIONS
    v.export_file("export-reference","PilotReference",["id",*roots],raw/"reference.ndjson",ref_path)
    v.export_file("export-full","ZiminF37.L1",roots,raw/"full.ndjson",v.proof_path)
    v.export_file("export-axioms","Init",AXIOMS,raw/"axioms.ndjson",v.init_path)
    primitives = v.run("find-primitives",v.python("meaning.py","primitives",raw/"full.ndjson")).read_text().split()
    require(bool(primitives), "empty primitive set")
    v.export_file("export-primitives","Init",primitives,raw/"primitives.ndjson",v.init_path)
    v.run("recover-raw-letters",v.python("recover.py",raw/"full.ndjson",source,out/"raw-recovered.ascii"),
          output=out/"raw-recovered.json")
    raw_inventory = inputs(raw/(stem+".ndjson") for stem in STREAMS)
    write_json(out/"raw-hashes.json",raw_inventory)
    for stem in STREAMS:
        left, right = raw/(stem+".ndjson"), checked/(stem+".ndjson")
        if has_literals(left):
            v.run("constructors-"+stem,v.python("constructors.py",left,right))
            v.run("structural-equivalence-"+stem,v.python("equivalence.py",left,right))
            if stem == "full":
                v.run("direct-equivalence-full",v.python("literal_equivalence.py",left,right),
                      output=out/"direct-equivalence-full.json")
        else:
            os.link(left,right)
            require(sha256(left)==sha256(right), "verbatim stream differs")
    checked_files=[checked/(stem+".ndjson") for stem in STREAMS]
    checked_inventory=inputs(checked_files)
    write_json(out/"checked-hashes.json",checked_inventory)
    # Count complete declarations before running nanoda; compare their types and
    # the definitions on those exact bytes after the independent kernel returns.
    order=json.loads(v.run("declaration-order",v.python("declaration_order.py",checked/"full.ndjson"),
                           output=out/"order.json").read_text())
    import statements
    _, axioms, _ = statements.normalize(checked/"full.ndjson",set())
    v.run("precheck-meaning",v.python("meaning.py","compare",raw),output=out/"precheck-meaning.json")
    v.nanoda_file("nanoda-raw-full",raw/"full.ndjson",expected_count=order["declarations"],expected_axioms=axioms)
    v.run("compare-raw-meaning",v.python("meaning.py","compare",raw),output=out/"raw-meaning.json")
    v.nanoda_file("nanoda-full",checked/"full.ndjson",expected_count=order["declarations"],expected_axioms=axioms)
    require(checked_inventory==inputs(checked_files), "stream changed after nanoda")
    meaning=json.loads(v.run("compare-meaning",v.python("meaning.py","compare",checked),
                             output=out/"meaning.json").read_text())
    require(set(meaning["roots"])==set(CURRENT) and meaning["stream_sha256"]==sha256(checked/"full.ndjson"),
            "meaning report not bound to complete checked roots")
    v.run("recover-letters",v.python("recover.py",checked/"full.ndjson",source,out/"recovered.ascii"),
          output=out/"recovered.json")
    require((out/"raw-recovered.ascii").read_bytes() == (out/"recovered.ascii").read_bytes()
            == source.read_bytes(), "recovered source changed")
    negative=out/"wrong-real-type"
    negative.mkdir()
    for stem in ("full","axioms","primitives"):
        os.link(checked/(stem+".ndjson"),negative/(stem+".ndjson"))
    wrong_objects=out/"wrong-reference-objects"
    wrong_path=compile_reference(v,wrong_objects,wrong_length=True)
    wrong_raw=negative/"reference-raw.ndjson"
    v.export_file("wrong-export-reference","PilotReference",["id",*roots],wrong_raw,wrong_path)
    wrong_checked=negative/"reference.ndjson"
    if has_literals(wrong_raw):
        v.run("wrong-reference-constructors",v.python("constructors.py",wrong_raw,wrong_checked))
        v.run("wrong-reference-equivalence",v.python("equivalence.py",wrong_raw,wrong_checked))
    else:
        os.link(wrong_raw, wrong_checked)
    v.run("wrong-real-type",v.python("meaning.py","compare",negative),
          rejection=("Actual theorem type differs: ZiminF37.witness_length",))
    require(raw_inventory==inputs(raw/(stem+".ndjson") for stem in STREAMS), "raw export changed")
    require(checked_inventory==inputs(checked_files), "checked stream changed after comparison")
    write_json(out/"result.json",dict(verdict="PASS",roots=CURRENT,plan=PLAN,
               declarations=order["declarations"],checked_sha256=meaning["stream_sha256"],
               witness_sha256=sha256(out/"recovered.ascii"),steps=v.sequence))
    print("Strict nanoda, independent meanings, real-type control and byte recovery PASS",flush=True)


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output",required=True,type=Path)
    parser.add_argument("--source",required=True,type=Path)
    args=parser.parse_args()
    verify(args.output.resolve(),args.source.resolve())
