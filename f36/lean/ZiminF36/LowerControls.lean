import ZiminF36.L1

namespace ZiminF36.Controls

def endpointBlock : List Letter := [3,4,4,5,5,0,0,1,1,2,3]

/-- The two actual copies start exactly one block length apart. -/
theorem endpoint315 :
    firstBlock (witness.drop 304) = some endpointBlock ∧
    firstBlock (witness.drop 315) = some endpointBlock ∧
    anchor endpointBlock = 304 ∧ endpointBlock.length = 11 ∧
    anchor endpointBlock + endpointBlock.length = 315 ∧
    coveredStarts anchor 1 315 (witness.drop 315) = true := by
  obtain ⟨rest, pos⟩ := witness_drop_000
  rw [List.drop_zero] at pos
  have observed (i : Nat) (room : i ≤ 512)
      (h : firstBlock (chunk000.word.drop i) = some endpointBlock) :
      firstBlock (witness.drop i) = some endpointBlock := by
    rw [pos, List.drop_append_of_le_length (chunk000_length ▸ room)]
    exact firstBlock_some_append h _
  have left := observed 304 (by decide) (by decide +kernel)
  have right := observed 315 (by decide) (by decide +kernel)
  refine ⟨left, right, by decide +kernel, by decide, by decide +kernel, ?_⟩
  generalize witness.drop 315 = u at *
  cases u with
  | nil => simp [firstBlock] at right
  | cons x xs =>
    simp only [coveredStarts, right, Bool.and_true]
    decide +kernel

/-- This actual terminal suffix has twelve distinct starts and no return block on any of them. -/
theorem lastTwelve :
    (witness.drop 125262).length = 12 ∧
    (∀ j : Fin 12, firstBlock ((witness.drop 125262).drop j.val) = none) ∧
    coveredStarts anchor 12 125262 (witness.drop 125262) = true ∧
    strictStarts anchor 12 125262 (witness.drop 125262) = false := by
  have tail : witness.drop 125262 = chunk244.word.drop 334 := by
    rw [← witness_drop_244, List.drop_drop]
  rw [tail]
  decide +kernel

/-- Two occurrences with one intervening letter, in the same word and at real starts. -/
theorem gapOne :
    OccursAt ([0,1,0] : List Letter) [0,1,0,2,0,1,0] 0 ∧
    OccursAt ([0,1,0] : List Letter) [0,1,0,2,0,1,0] 4 ∧
    (4 : Nat) - 0 = ([0,1,0] : List Letter).length + 1 ∧
    Contains 3 ([0,1,0,2,0,1,0] : List Letter) :=
  ⟨by decide +kernel, by decide +kernel, rfl, abacaba_separated⟩

/-- The actual start 512 passes. Giving the same suffix coordinate 514 fails. -/
theorem wrongOffset512 :
    coveredStarts anchor 1 512 (witness.drop 512) = true ∧
    coveredStarts anchor 1 514 (witness.drop 512) = false := by
  have hb := boundary512
  generalize witness.drop 512 = u at *
  cases u with
  | nil => simp [firstBlock] at hb
  | cons x xs =>
    simp only [coveredStarts, hb, Bool.and_true]
    decide +kernel

end ZiminF36.Controls
