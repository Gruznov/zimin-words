"""Meaning controls for kernel-valid proofs of the wrong statement."""
import json
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from statements import compare
ref, axioms, actual = map(Path, sys.argv[1:])
print(json.dumps(compare(ref, axioms, None, actual, {"Small.pick"})))
