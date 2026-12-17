import ZiminF37.Lower.Assembly

namespace ZiminF37

theorem witness_all_starts : coveredStarts anchor 1735692 0 witness = true := by
  simpa only [List.drop_zero] using Lower.span0000_3390

theorem coverage_length : 3389 * 512 + 524 = witness.length :=
  witness_length.symm

theorem witness_exhausted : witness.drop 1735692 = [] :=
  List.drop_eq_nil_of_le (Nat.le_of_eq coverage_length.symm)

theorem witness_checked : covered anchor 0 witness = true := by
  apply covered_of_starts anchor 1735692 0 witness witness_all_starts
  rw [witness_exhausted]
  rfl

theorem witness_free : Free 3 witness := free_of_covered anchor witness_checked

theorem lower_bound : ∃ w : List Letter, w.length = 1735692 ∧ Free 3 w :=
  ⟨witness, witness_length, witness_free⟩

theorem lower_bound_morphic :
    ∃ w : List Letter, w.length = 1735692 ∧ ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w :=
  ⟨witness, witness_length, (free_iff_morphic (by decide)).mp witness_free⟩

theorem free_prefix (N : Nat) (hN : N ≤ 1735692) :
    (witness.take N).length = N ∧ Free 3 (witness.take N) := by
  refine ⟨?_, witness_free.of_factor ⟨[], witness.drop N, ?_⟩⟩
  · rw [List.length_take, witness_length, Nat.min_eq_left hN]
  · rw [List.nil_append, List.take_append_drop]

theorem excludes_shorter_upper :
    ¬ ∀ w : List Letter, Free 3 w → w.length ≤ 1735691 := by
  intro h
  have bound := h witness witness_free
  rw [witness_length] at bound
  exact (by decide : ¬ 1735692 ≤ 1735691) bound

end ZiminF37
