"""Use the L7 detached-child probe against the L2 guard used in this run."""
from pathlib import Path
import sys

here = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(here / 'l2'), str(here / 'l7')]
from probe import probe, guard

if not __debug__ or Path(sys.modules[guard.__module__].__file__) != here / 'l2/supervise.py':
    raise SystemExit('wrong guard or optimized Python')
probe(Path(sys.argv[1]))
