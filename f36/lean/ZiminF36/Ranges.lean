import ZiminF36.Pilot0
import ZiminF36.Pilot1
import ZiminF36.Pilot3
import ZiminF36.Pilot96
import ZiminF36.Pilot244

namespace ZiminF36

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

def seamBlock : List Letter := [4,4,0,0,5,5,1,1,3,3,2,4]

def longBlock : List Letter :=
  [5,5,4,4,3,3,2,2,1,1,0,0,4,4,3,3,2,2,1,1,0,0,4,4,3,3,2,2,1,1,0,0,5]

theorem boundary501 : firstBlock (witness.drop 501) = some seamBlock := by
  obtain ⟨rest, pos⟩ := witness_drop_000
  rw [← List.append_assoc] at pos
  exact windowBlock (offset := 501) pos
    (by simp only [List.length_append, chunk000_length, chunk001_length]; decide)
    (by decide +kernel)

theorem boundary512 : firstBlock (witness.drop 512) = some seamBlock := by
  obtain ⟨rest, pos⟩ := witness_drop_001
  exact windowBlock (offset := 0) pos (Nat.zero_le _) (by decide +kernel)

theorem longBlock1718 : firstBlock (witness.drop 1718) = some longBlock := by
  obtain ⟨rest, pos⟩ := witness_drop_003
  exact windowBlock (offset := 182) pos (by rw [chunk003_length]; decide)
    (by decide +kernel)

theorem seamAnchor : anchor seamBlock = 501 := by decide +kernel

/-- Damage just the actual seam's lower endpoint. -/
def badAnchor (b : List Letter) : Nat := if b = seamBlock then 502 else anchor b

private theorem fails_start {w b : List Letter} {a : List Letter → Nat} {i : Nat}
    (hb : firstBlock w = some b) (bad : ¬ (a b ≤ i ∧ i ≤ a b + b.length)) :
    coveredStarts a 1 i w = false := by
  cases w with
  | nil => simp [firstBlock] at hb
  | cons x t => simp [coveredStarts, hb, bad]

theorem badAnchor501 : coveredStarts badAnchor 1 501 (witness.drop 501) = false :=
  fails_start boundary501 (by simp [badAnchor])

theorem truncated501 :
    firstBlock ((witness.drop 501).take 11) = none ∧
    strictStarts anchor 1 501 ((witness.drop 501).take 11) = false := by
  obtain ⟨rest, pos⟩ := witness_drop_000
  rw [List.drop_zero] at pos
  have room : 501 ≤ chunk000.word.length := by rw [chunk000_length]; decide
  have trunc : 11 ≤ (chunk000.word.drop 501).length := by
    rw [List.length_drop, chunk000_length]
  rw [pos, List.drop_append_of_le_length room, List.take_append_of_le_length trunc]
  decide +kernel

end ZiminF36
