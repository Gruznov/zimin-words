import ZiminF35

open ZiminF35

example : witness.map encodeLetter = source.toList := witness_spelling
example : covered anchor 0 witness = true := witness_checked
example (N : Nat) (hN : N ≤ 10630) :
    (witness.take N).length = N ∧ Free 3 (witness.take N) := free_prefix N hN
example {w : List (Fin 5)} : Free 3 w ↔ ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w :=
  free_iff_morphic (by decide)
example : witness.length = 10630 := witness_length
example : Free 3 witness := witness_free
example : ∃ w : List (Fin 5), w.length = 10630 ∧ Free 3 w := lower_bound
example : ∃ w : List (Fin 5), w.length = 10630 ∧ ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w :=
  lower_bound_morphic
example (N : ℕ) : UnavoidableAt N ↔ MorphicUnavoidableAt N := unavoidableAt_iff_morphic N

#print axioms ZiminF35.witness_spelling
#print axioms ZiminF35.witness_length
#print axioms ZiminF35.witness_checked
#print axioms ZiminF35.free_of_covered
#print axioms ZiminF35.free_of_checkFree
#print axioms ZiminF35.witness_free
#print axioms ZiminF35.lower_bound
#print axioms ZiminF35.lower_bound_morphic
#print axioms ZiminF35.unavoidableAt_iff_morphic

#print axioms ZiminF35.free_prefix
#print axioms ZiminF35.free_iff_morphic
