"""Regenerate the packed certificate, all pages, their index and the witness in an empty tree."""
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parents[1]
certificate = Path("lean/ZiminF33/Certificate")
expected = {
    certificate / "Data.lean",
    certificate / "AllPages.lean",
    Path("lean/ZiminF33/Witness.lean"),
    *(certificate / "Pages" / f"P{page:02}.lean" for page in range(25)),
}
with tempfile.TemporaryDirectory() as tmp:
    work = Path(tmp)
    (work / certificate / "Pages").mkdir(parents=True)
    (work / "tools").mkdir()
    shutil.copytree(root / "data", work / "data")
    for name in ("gen_table.py", "gen_pages.py", "gen_witness.py"):
        script = work / "tools" / name
        shutil.copyfile(root / "tools" / name, script)
        subprocess.run([sys.executable, "-B", str(script)], check=True)
    generated = {p.relative_to(work) for p in (work / "lean").rglob("*.lean")}
    if generated != expected:
        sys.exit(f"Unexpected generated paths: {generated ^ expected}")
    for path in sorted(expected):
        if (root / path).read_bytes() != (work / path).read_bytes():
            sys.exit(f"Regeneration mismatch: {path}")
print(f"Reproduced {len(expected)} Lean files byte for byte, including all 25 certificate pages.")
