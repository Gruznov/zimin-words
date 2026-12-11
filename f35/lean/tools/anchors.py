"""Generate candidate global intervals. Soundness and coverage are checked in Lean."""
import argparse
import hashlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DIGEST = "2744a8a3179a6fa6f439ebf6cee2243eea0867ec3eee43b6d3bde2963769dd44"


def read_word(data):
    if hashlib.sha256(data).hexdigest() != DIGEST or len(data) != 10630:
        raise ValueError("source byte identity")
    if set(data) != set(b"abcde"):
        raise ValueError("source alphabet")
    return data


def generate(word):
    anchors, last, lengths = {}, {}, []
    for i, x in enumerate(word):
        j = word.find(bytes([x]), i + 2)
        if j < 0:
            continue
        block = word[i:j + 1]
        key = 1
        for letter in block:
            key = 5 * key + letter - ord("a")
        anchors.setdefault(key, i)
        last[key] = (i, len(block))
        lengths.append(len(block))
    assert all(i <= anchors[k] + size for k, (i, size) in last.items())
    print(dict(starts=len(lengths), keys=len(anchors), longest=max(lengths),
               above_ten=sum(n > 10 for n in lengths),
               tight=sum(i == anchors[k] + size for k, (i, size) in last.items())))
    definitions = []

    def tree(items):
        if not items:
            return ".empty"
        m = len(items) // 2
        k, pos = items[m]
        left, right = tree(items[:m]), tree(items[m + 1:])
        node = f"(.node {k} {pos} {left} {right})"
        if len(items) >= 24:
            name = f"branch{k}"
            definitions.append(f"private def {name} : AnchorTree :=\n  {node}\n")
            return name
        return node

    root = tree(sorted(anchors.items()))
    return """import ZiminF35.Data

namespace ZiminF35

inductive AnchorTree where
  | empty
  | node (key position : Nat) (left right : AnchorTree)

def AnchorTree.lookup (code : Nat) : AnchorTree → Nat
  | .empty => 0
  | .node k p l r => if code < k then l.lookup code else if k < code then r.lookup code else p

-- Generated from the accepted ASCII bytes by tools/anchors.py.
""" + "\n".join(definitions) + f"""
def anchor (block : List Letter) : Nat :=
  {root}.lookup (block.foldl (fun k x => 5 * k + x.val) 1)

end ZiminF35
"""


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    word = read_word((ROOT / "ZiminF35/word10630.txt").read_bytes())
    replacement = b"b" if word[:1] == b"a" else b"a"
    for label, bad in [("added LF", word + b"\n"), ("changed letter", replacement + word[1:])]:
        try:
            read_word(bad)
        except ValueError as error:
            print(f"rejected {label}: {error}")
            continue
        raise AssertionError("altered input accepted")
    generated = generate(word)
    target = ROOT / "ZiminF35/Anchors.lean"
    if args.check:
        if target.read_text() != generated:
            raise SystemExit("different anchor table")
    else:
        target.write_text(generated)
