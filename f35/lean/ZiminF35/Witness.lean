import ZiminF35.Ranges

namespace ZiminF35

theorem witness_free : Free 3 witness := free_of_covered anchor witness_checked

theorem lower_bound : ∃ w : List Letter, w.length = 10630 ∧ Free 3 w :=
  ⟨witness, witness_length, witness_free⟩

theorem lower_bound_morphic :
    ∃ w : List Letter, w.length = 10630 ∧ ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w :=
  ⟨witness, witness_length, (free_iff_morphic (by decide)).mp witness_free⟩

theorem free_prefix (N : Nat) (hN : N ≤ 10630) :
    (witness.take N).length = N ∧ Free 3 (witness.take N) := by
  refine ⟨?_,witness_free.of_factor ⟨[],witness.drop N,?_⟩⟩
  · rw [List.length_take,witness_length]
    omega
  · rw [List.nil_append,List.take_append_drop]

end ZiminF35
