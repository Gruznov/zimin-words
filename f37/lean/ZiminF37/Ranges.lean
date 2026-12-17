import ZiminF37.Pilot0
import ZiminF37.Pilot1
import ZiminF37.Pilot14
import ZiminF37.Pilot2789
import ZiminF37.Pilot3389

namespace ZiminF37

theorem pilotAdjacent : coveredStarts anchor 1024 0 (witness.drop 0) = true := by
  apply coveredStarts_compose anchor 512 512 0
  · exact pilot0
  · simpa only [List.drop_zero, Nat.zero_add] using pilot1

/-- Move a checked, complete first block from a bounded window onto the full suffix. -/
private theorem windowBlock {start offset : Nat} {w u rest b : List Letter}
    (hw : w.drop start = u ++ rest) (hlen : offset ≤ u.length)
    (hb : firstBlock (u.drop offset) = some b) :
    firstBlock (w.drop (start + offset)) = some b := by
  rw [← List.drop_drop, hw, List.drop_append_of_le_length hlen]
  exact firstBlock_some_append hb _

set_option maxRecDepth 8192

def seamBlock : List Letter := [1, 1, 5, 2, 6, 4, 0, 0, 3, 3, 1]

theorem boundary508 : firstBlock (witness.drop 508) = some seamBlock := by
  obtain ⟨rest, pos⟩ := witness_drop_0000
  rw [← List.append_assoc] at pos
  exact windowBlock (offset := 508) pos
    (by simp only [List.length_append, chunk0000_length, chunk0001_length]; decide)
    (by decide +kernel)

theorem boundary518 : firstBlock (witness.drop 518) = some seamBlock := by
  obtain ⟨rest, pos⟩ := witness_drop_0001
  rw [← List.append_assoc] at pos
  exact windowBlock (offset := 6) pos
    (by simp only [List.length_append, chunk0001_length, chunk0002_length]; decide)
    (by decide +kernel)

def longBlock : List Letter := [5, 5, 1, 1, 6, 6, 4, 4, 2, 2, 0, 0, 3, 3, 1, 6, 6, 4, 4, 2, 2, 0, 0, 3, 3, 1, 6, 6, 4, 4, 2, 2, 0, 0, 3, 3, 5]

theorem longBlock7381 : firstBlock (witness.drop 7381) = some longBlock := by
  obtain ⟨rest, pos⟩ := witness_drop_0014
  rw [← List.append_assoc] at pos
  exact windowBlock (offset := 213) pos
    (by simp only [List.length_append, chunk0014_length, chunk0015_length]; decide)
    (by decide +kernel)

def spillBlock : List Letter := [1, 2, 2, 5, 5, 3, 3, 0, 0, 4, 4, 6, 6, 2, 5, 5, 3, 3, 0, 0, 4, 4, 6, 6, 2, 5, 5, 3, 3, 0, 0, 4, 4, 6, 6, 1]

theorem spill1428479 : firstBlock (witness.drop 1428479) = some spillBlock := by
  obtain ⟨rest, pos⟩ := witness_drop_2789
  rw [← List.append_assoc] at pos
  exact windowBlock (offset := 511) pos
    (by simp only [List.length_append, chunk2789_length, chunk2790_length]; decide)
    (by decide +kernel)

def touchBlock : List Letter := [2, 1, 1, 3, 3, 5, 5, 4, 4, 0, 2]

theorem touch1735175 : firstBlock (witness.drop 1735175) = some touchBlock := by
  rw [show 1735175 = 1735168 + 7 from rfl, ← List.drop_drop, witness_drop_3389]
  decide +kernel

theorem seamAnchor : anchor seamBlock = 508 := by decide +kernel

/-- Damage just the actual seam's lower endpoint. -/
def badAnchor (b : List Letter) : Nat := if b = seamBlock then 509 else anchor b

private theorem fails_start {w b : List Letter} {a : List Letter → Nat} {i : Nat}
    (hb : firstBlock w = some b) (bad : ¬ (a b ≤ i ∧ i ≤ a b + b.length)) :
    coveredStarts a 1 i w = false := by
  cases w with
  | nil => simp [firstBlock] at hb
  | cons x t => simp [coveredStarts, hb, bad]

theorem badAnchor508 : coveredStarts badAnchor 1 508 (witness.drop 508) = false :=
  fails_start boundary508 (by simp [badAnchor])

theorem truncated508 :
    firstBlock ((witness.drop 508).take 4) = none ∧
    strictStarts anchor 1 508 ((witness.drop 508).take 4) = false := by
  obtain ⟨rest, pos⟩ := witness_drop_0000
  rw [List.drop_zero] at pos
  have room : 508 ≤ chunk0000.word.length := by rw [chunk0000_length]; decide
  have trunc : 4 ≤ (chunk0000.word.drop 508).length := by
    rw [List.length_drop, chunk0000_length]
  rw [pos, List.drop_append_of_le_length room, List.take_append_of_le_length trunc]
  decide +kernel

theorem rightEdge : anchor touchBlock = 1735164 ∧ anchor touchBlock + touchBlock.length = 1735175 := by decide +kernel

theorem gapRejected : coveredStarts anchor 1 1735176 (witness.drop 1735175) = false := fails_start touch1735175 (by decide +kernel)

theorem noMoreReturns :
    (witness.drop 1735678).length = 14 ∧
    (List.range 14).all (fun i => (firstBlock ((witness.drop 1735678).drop i)).isNone) = true := by
  rw [show 1735678 = 1735168 + 510 from rfl, ← List.drop_drop, witness_drop_3389]
  decide +kernel

end ZiminF37
