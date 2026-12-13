"""Generate the six-letter lower certificate. The accepted L1 tree supplies every letter."""
from argparse import ArgumentParser
from pathlib import Path

PROJECT = Path(__file__).resolve().parents[2]
LOWER = Path("ZiminF36/Lower")
CHUNKS = 245
WIDTH = 512
TERMINAL = 346
ACCEPTED = {0, 1, 3, 96, 244}
PILOTS = {4, 5, 200}


def piece(i):
    return f"chunk{i:03d}"


def groups():
    # Keep one kernel reflection per declaration. Amortize imports across eight declarations.
    return {f"Group{start:03d}": [k for k in range(start, min(start + 8, CHUNKS))
                                  if k not in ACCEPTED | PILOTS]
            for start in range(0, CHUNKS - 1, 8)}


def sequence_source():
    chunks = ",\n  ".join(", ".join(piece(j) for j in range(i, min(CHUNKS, i+8)))
                           for i in range(0, CHUNKS, 8))
    return f"""import ZiminF36.L1

namespace ZiminF36.Lower

-- The equality below checks this sequence against the already accepted tree.
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

def pieces : List PackedTree := [
  {chunks}]

theorem witnessPieces : witness = pieces.flatMap PackedTree.word := by
  simp only [witness, literalTree, pieces, PackedTree.word_join, List.flatMap_cons,
    List.flatMap_nil, List.append_nil, List.append_assoc]

theorem pieceCounts : pieces.map PackedTree.count = List.replicate 244 512 ++ [346] := by
  rfl

theorem prefixLength (k : Nat) (hk : k ≤ 244) :
    ((pieces.take k).flatMap PackedTree.word).length = k * 512 := by
  rw [List.length_flatMap]
  simp only [PackedTree.word_length, List.map_take, pieceCounts]
  rw [List.take_append_of_le_length (by simpa only [List.length_replicate] using hk),
    List.take_replicate, Nat.min_eq_left hk, List.sum_replicate_nat]

/-- At every chunk boundary, the global suffix is exactly the remaining chunk sequence. -/
theorem suffixAt (k : Nat) (hk : k ≤ 244) :
    witness.drop (k * 512) = (pieces.drop k).flatMap PackedTree.word := by
  have split : witness = (pieces.take k).flatMap PackedTree.word ++
      (pieces.drop k).flatMap PackedTree.word := by
    rw [← List.flatMap_append, List.take_append_drop, ← witnessPieces]
  rw [split, List.drop_left' (prefixLength k hk)]

theorem ofBuffer (k : Nat) (hk : k ≤ 244) (a b : PackedTree)
    (position : pieces.drop k = a :: b :: pieces.drop (k + 2))
    (certificate : strictStarts anchor 512 (k*512) (a.word ++ b.word) = true) :
    coveredStarts anchor 512 (k*512) (witness.drop (k*512)) = true := by
  rw [suffixAt k hk, position]
  simp only [List.flatMap_cons, ← List.append_assoc]
  exact coveredStarts_of_strict 512 (k*512) _ _ certificate

/-- Both premises refer to the same global word and to adjacent coordinates. -/
theorem join (i n m : Nat)
    (left : coveredStarts anchor n i (witness.drop i) = true)
    (right : coveredStarts anchor m (i+n) (witness.drop (i+n)) = true) :
    coveredStarts anchor (n+m) i (witness.drop i) = true :=
  coveredStarts_compose anchor n m i _ left (by simpa only [List.drop_drop] using right)

end ZiminF36.Lower
"""


def strict_source(index):
    a, b = piece(index), piece(index+1)
    start = index*WIDTH
    return f"""private theorem buffer{index:03d} :
    strictStarts anchor 512 {start} ({a}.word ++ {b}.word) = true := by decide +kernel

theorem range{index:03d} : coveredStarts anchor 512 {start} (witness.drop {start}) = true :=
  ofBuffer {index} (by decide) {a} {b} rfl buffer{index:03d}
"""


def group_source(indices):
    return ("import ZiminF36.Lower.Sequence\n\nnamespace ZiminF36.Lower\n\n"
            "set_option maxRecDepth 8192\n\n" + "\n".join(strict_source(k) for k in indices))


def pilot_source():
    return group_source(sorted(PILOTS)) + """
theorem pilotPair : coveredStarts anchor 1024 2048 (witness.drop 2048) = true :=
  join 2048 512 512 range004 range005

theorem pilotFar : coveredStarts anchor 512 102400 (witness.drop 102400) = true :=
  range200

end ZiminF36.Lower
"""


def pilot_sources():
    return {LOWER/"Sequence.lean": sequence_source(), LOWER/"Pilot.lean": pilot_source()}



def base_spans():
    spans = []
    i = 0
    while i < CHUNKS:
        if i in (0, 4):
            hi = i + 2
            name = "pilotAdjacent" if i == 0 else "pilotPair"
        else:
            hi = i + 1
            if i in ACCEPTED:
                name = f"pilot{i}"
            elif i == 200:
                name = "pilotFar"
            else:
                name = f"range{i:03d}"
        spans.append((i, hi, name))
        i = hi
    return spans


def coordinate(k):
    return WIDTH * k if k < CHUNKS else WIDTH * (CHUNKS - 1) + TERMINAL


def assembly_source():
    lines = ["import ZiminF36.Lower.Pilot"]
    lines.extend(f"import ZiminF36.Lower.{name}" for name in groups())
    lines.extend(["", "namespace ZiminF36.Lower", ""])

    def assemble(spans):
        if len(spans) == 1:
            return spans[0]
        mid = len(spans) // 2
        lo, cut, left = assemble(spans[:mid])
        next_lo, hi, right = assemble(spans[mid:])
        if cut != next_lo:
            raise ValueError(f"gap in composition between {cut} and {next_lo}")
        start, middle, end = map(coordinate, (lo, cut, hi))
        name = f"span{lo:03d}_{hi:03d}"
        lines.extend([f"theorem {name} : coveredStarts anchor {end-start} {start} (witness.drop {start}) = true :=",
                      f"  join {start} {middle-start} {end-middle} {left} {right}", ""])
        return lo, hi, name

    if assemble(base_spans()) != (0, CHUNKS, "span000_245"):
        raise ValueError("incomplete coverage")
    lines.extend(["end ZiminF36.Lower", ""])
    return "\n".join(lines)


def expected_sources():
    files = pilot_sources()
    for name, indices in groups().items():
        files[LOWER/f"{name}.lean"] = group_source(indices) + "\nend ZiminF36.Lower\n"
    files[LOWER/"Assembly.lean"] = assembly_source()
    return files


def emit(files, check):
    for name, contents in files.items():
        path = PROJECT / name
        if check:
            if not path.is_file() or path.read_bytes() != contents.encode():
                raise SystemExit(f"generated source differs: {name}")
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(contents.encode())
    print(f"{len(files)} generated sources {'verified' if check else 'written'}")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--pilot", action="store_true")
    args = parser.parse_args()
    sources = pilot_sources() if args.pilot else expected_sources()
    if args.check and not args.pilot:
        actual = {p.relative_to(PROJECT) for p in (PROJECT / LOWER).glob("*.lean")}
        if actual != set(sources):
            raise SystemExit(f"generated module inventory differs: {sorted(map(str, actual ^ set(sources)))}")
    emit(sources, args.check)
