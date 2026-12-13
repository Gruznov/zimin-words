import ZiminF36.Lower.Assembly
import ZiminF36.LowerControls

namespace ZiminF36

theorem witness_all_starts : coveredStarts anchor 125274 0 witness = true := by
  simpa only [List.drop_zero] using Lower.span000_245

/-- The suffix after the last certified start is empty in the actual witness. -/
theorem witness_checked : covered anchor 0 witness = true := by
  apply covered_of_starts anchor 125274 0 witness witness_all_starts
  rw [List.drop_eq_nil_of_le (Nat.le_of_eq witness_length)]
  rfl

theorem witness_free : Free 3 witness := free_of_covered anchor witness_checked

theorem lower_bound : ∃ w : List Letter, w.length = 125274 ∧ Free 3 w :=
  ⟨witness, witness_length, witness_free⟩

theorem lower_bound_morphic :
    ∃ w : List Letter, w.length = 125274 ∧ ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w :=
  ⟨witness, witness_length, (free_iff_morphic (by decide)).mp witness_free⟩

theorem free_prefix (N : Nat) (hN : N ≤ 125274) :
    (witness.take N).length = N ∧ Free 3 (witness.take N) := by
  refine ⟨?_, witness_free.of_factor ⟨[], witness.drop N, ?_⟩⟩
  · rw [List.length_take, witness_length]
    omega
  · rw [List.nil_append, List.take_append_drop]

end ZiminF36
