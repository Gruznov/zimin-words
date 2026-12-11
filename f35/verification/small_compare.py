"""Run the statement comparator on one isolated control and expose its exit code."""
import json
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parent))
from l6_export_audit import load_pinned

if __name__ == "__main__":
    comparator = load_pinned(Path(__file__).with_name("statements.py"), "statements",
                             "244d087f28c2d6a2a17d7a5f665cf3a6f2af7806bd401ffff6a8e1d5413df55b")
    ref, axioms, actual = map(Path, sys.argv[1:])
    print(json.dumps(comparator.compare(ref, axioms, None, actual, {"Small.pick"})))
