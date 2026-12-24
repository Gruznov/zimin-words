"""Require exactly the annotated Lean failures from one compilation."""
from pathlib import Path
import re
import subprocess as sp

assert __debug__
path = Path("l8/Faults.lean")
expected = {i: row.split("-- FAULT ")[1] for i, row in
            enumerate(path.read_text().splitlines(), 1) if "-- FAULT " in row}
p = sp.run(["lean", "-j1", "-s", "262144", "-DElab.async=false", "-R", ".", path],
           capture_output=True, text=True)
print(p.stdout, end="")
assert p.returncode == 1 and not p.stderr
failed = [int(x) for x in re.findall(r"^l8/Faults\.lean:(\d+):\d+: error: type mismatch$", p.stdout, re.M)]
assert failed == list(expected) and p.stdout.count("error:") == len(expected) == 12
print("PASS", *expected.values())
