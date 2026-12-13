"""L8 kernel roots: the twelve public roots of the plan together with every accepted L2 root.

The names are fixed here, independently of the exported module. The isolated specification spec/
is the accepted L1/L2 reference (pinned below): `L1Reference.lean` holds
the twelve plan types as axioms, the other files the L2 controls and the lower certificate.
"""
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from accepted import load  # noqa: E402

_l2 = load("f36_l2_kernel_roots", "l2/kernel_roots.py")
L2_CURRENT, DATA, DEFINITIONS, PLAN, fq = _l2.CURRENT, _l2.DATA, _l2.DEFINITIONS, _l2.PLAN, _l2.fq

PUBLIC = list(PLAN)
NEW = fq("unavoidableAt_iff morphicUnavoidableAt_iff f_3_6 f_3_6_morphic")
CURRENT = L2_CURRENT + [n for n in PLAN if n not in L2_CURRENT]
SPEC = {
    "L1Reference.lean": "9d55bb29bac9e2ce6a353b2f1cc2078da6675328f6016e65ef277acdfecbb2e6",
    "LiteralReference.lean": "467734d3dc9568b974a7a222138f6fa3cd986b60283b72cb5e42ba2514b95615",
    "RangeReference.lean": "7b4e33f40d94ce103fe2e2dfc54776b1d49852ef1ecb2f75547b26d8ed7c65a5",
    "LowerControlReference.lean": "eb3ffb007745235eb11326509842d875a63b621cdd381a2185e4f587f46332ec",
    "LowerReference.lean": "18eb99ccfb8f3b6148a79e7a038f5497f268c3af2fb919961ef75ea5d0a28999",
}
assert len(PUBLIC) == 12 and len(set(CURRENT)) == len(CURRENT) == 45 and set(PUBLIC) <= set(CURRENT)
