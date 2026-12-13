"""L2 additions to the independent L1 target list."""
from pathlib import Path
import sys

KERNEL = Path(__file__).resolve().parents[1] / "kernel"
sys.path.insert(0, str(KERNEL))

from roots import CURRENT as L1_ROOTS, DATA, DEFINITIONS as L1_DEFINITIONS, PLAN, fq

PUBLIC = fq("""witness_spelling witness_length unavoidableAt_iff_morphic
               witness_free lower_bound lower_bound_morphic free_prefix""")
CURRENT = L1_ROOTS + PUBLIC[3:] + fq("""
    witness_all_starts witness_checked Controls.endpoint315 Controls.lastTwelve
    Controls.gapOne Controls.wrongOffset512""")
DEFINITIONS = L1_DEFINITIONS + fq("Controls.endpointBlock")
