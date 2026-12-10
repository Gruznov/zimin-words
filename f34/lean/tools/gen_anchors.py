"""Recreate the interval anchors from the embedded ASCII witness."""
from pathlib import Path
import sys

project = Path(__file__).resolve().parents[1]
word = (project / "ZiminF34/word1098.txt").read_bytes()
anchors = {}
for i, letter in enumerate(word):
    j = word.find(bytes([letter]), i + 2)
    if j >= 0:
        code = 1
        for c in word[i:j + 1]:
            code = 4 * code + c - ord("a")
        anchors.setdefault(code, i)


def tree(items, depth=1):
    if not items:
        return ".empty"
    m = len(items) // 2
    key, pos = items[m]
    left = tree(items[:m], depth + 1)
    right = tree(items[m + 1:], depth + 1)
    sep = " " if len(items) < 4 else "\n" + "  " * depth
    return f"(.node {key} {pos}{sep}{left}{sep}{right})"


text = """import ZiminF34.Data

namespace ZiminF34

/-- A concrete function assigning a candidate left endpoint to each block. -/
inductive AnchorTree where
  | empty
  | node (key position : Nat) (left right : AnchorTree)

def AnchorTree.lookup (code : Nat) : AnchorTree → Nat
  | .empty => 0
  | .node k p l r => if code < k then l.lookup code else if k < code then r.lookup code else p

-- Generated from the ASCII bytes by tools/gen_anchors.py.
def anchors : AnchorTree :=
  """ + tree(sorted(anchors.items())) + """

def anchor (block : List Letter) : Nat :=
  anchors.lookup (block.foldl (fun k x => 4 * k + x.val) 1)

end ZiminF34
"""
target = project / "ZiminF34/Anchors.lean"
if sys.argv[1:] == ["--check"]:
    if target.read_text() != text:
        raise SystemExit("Anchor table differs from the deterministic reconstruction")
else:
    target.write_text(text)
