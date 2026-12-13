"""Generate one total six-letter anchor function, then verify every canonical key."""
import argparse
from collections import Counter
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
INPUT = ROOT.parent / "compat-01/ports.txt"
EXPECTED = "e74942878b29af941a9a11207e5fe881d501c459a4e7031151e2c43f32fcadb1"
BUCKETS = 16381
SLOTS = 98317
PRIME = 2**127 - 1
MULT = 11400714819323198485
PAGE = 32
BITS = 17


def block_key(block):
    key = 1
    for byte in block:
        key = 6 * key + byte - ord("a")
    return key


def scan(word):
    anchors = {}
    widths = Counter()
    crossings = Counter()
    blocks = {}
    for i, x in enumerate(word):
        j = word.find(bytes([x]), i + 2)
        if j < 0:
            continue
        block = word[i:j + 1]
        key = block_key(block)
        anchor = anchors.setdefault(key, i)
        if i > anchor + len(block):
            raise ValueError(f"interval failure at {i}")
        widths[len(block)] += 1
        if i // 512 != j // 512:
            crossings[i // 512] += 1
        if i in (501, 512, 1718):
            blocks[i] = block.decode("ascii")
    stats = dict(starts=widths.total(), keys=len(anchors), longest=max(widths),
                 above_12=sum(n for width, n in widths.items() if width > 12),
                 crossed_boundaries=len(crossings), crossing_starts=crossings.total(),
                 max_key_bits=max(anchors).bit_length(), pilot_crossings={
                     k: crossings[k] for k in (0, 1, 3, 96, 244)}, blocks=blocks)
    if (stats["starts"], len(anchors), max(widths), stats["above_12"],
        len(crossings), crossings.total(), crossings[96]) != (125262, 73767, 33, 7692, 244, 2170, 12):
        raise ValueError(f"word measurements changed: {stats}")
    return anchors, stats


def slot(key, seed):
    return key * (1 + MULT * seed) % PRIME % SLOTS


def compact(anchors):
    buckets = [[] for _ in range(BUCKETS)]
    for key in anchors:
        buckets[key % BUCKETS].append(key)
    seeds = [0] * BUCKETS
    values = [None] * SLOTS
    for j in sorted(range(BUCKETS), key=lambda x: -len(buckets[x])):
        keys = buckets[j]
        if not keys:
            continue
        for seed in range(1, 1 << BITS):
            places = [slot(key, seed) for key in keys]
            if len(set(places)) != len(places) or any(values[p] is not None for p in places):
                continue
            seeds[j] = seed
            for key, p in zip(keys, places):
                values[p] = anchors[key]
            break
        else:
            raise ValueError(f"no collision-free assignment in bucket {j}")
    for key, expected in anchors.items():
        if values[slot(key, seeds[key % BUCKETS])] != expected:
            raise ValueError(f"table readback failed for key {key}")
    return seeds, [0 if x is None else x for x in values]


def render_table(name, values):
    definitions = []
    pages = []
    for i in range(0, len(values), PAGE):
        part = values[i:i + PAGE]
        if max(part) >= 1 << BITS:
            raise ValueError("table value too large")
        pages.append(sum(v << (BITS * j) for j, v in enumerate(part)))

    def tree(lo, hi):
        if hi == lo + 1:
            return f"(.page {pages[lo]})"
        mid = (lo + hi) // 2
        term = f"(.branch {mid} {tree(lo, mid)} {tree(mid, hi)})"
        if hi - lo < 24:
            return term
        label = f"{name}_{lo}_{hi}"
        definitions.append(f"private def {label} : AnchorPages :=\n  {term}\n")
        return label

    root = tree(0, len(pages))
    definitions.append(f"private def {name} : AnchorPages := {root}\n")
    return "\n".join(definitions)


def render(seeds, values):
    return """import ZiminF36.Semantics

namespace ZiminF36

/-- Each leaf packs up to 32 entries in little-endian 17-bit fields. -/
inductive AnchorPages where
  | page (data : Nat)
  | branch (cut : Nat) (left right : AnchorPages)

def AnchorPages.pageAt (i : Nat) : AnchorPages → Nat
  | .page data => data
  | .branch cut left right => if i < cut then left.pageAt i else right.pageAt i

def AnchorPages.get (t : AnchorPages) (i : Nat) : Nat :=
  (t.pageAt (i / 32) >>> (17 * (i % 32))) % 131072

-- Generated from COMPAT-01. Every pilot proof reduces this same function.
""" + render_table("seeds", seeds) + "\n" + render_table("positions", values) + f"""
def anchor (block : List Letter) : Nat :=
  let key := block.foldl (fun k x => 6 * k + x.val) 1
  let seed := seeds.get (key % {BUCKETS})
  positions.get (key * (1 + {MULT} * seed) % {PRIME} % {SLOTS})

end ZiminF36
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    word = INPUT.read_bytes()
    if len(word) != 125274 or set(word) != set(b"abcdef") or hashlib.sha256(word).hexdigest() != EXPECTED:
        raise ValueError("canonical word mismatch")
    anchors, stats = scan(word)
    seeds, values = compact(anchors)
    source = render(seeds, values).encode()
    path = ROOT / "ZiminF36/Anchors.lean"
    if args.check:
        if path.read_bytes() != source:
            raise ValueError("generated anchor source differs")
    else:
        path.write_bytes(source)
    raw = "".join(f"{key} {i}\n" for key, i in sorted(anchors.items())).encode()
    print(json.dumps(dict(**stats, max_seed=max(seeds), source_bytes=len(source),
                          table_pairs_sha256=hashlib.sha256(raw).hexdigest(),
                          source_sha256=hashlib.sha256(source).hexdigest()), sort_keys=True))


if __name__ == "__main__":
    main()
