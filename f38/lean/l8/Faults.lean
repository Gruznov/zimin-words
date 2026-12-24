import ZiminF38
open ZiminF38

/- Every line marked FAULT must raise a Lean type mismatch. -/
example : IsLeast {N : Nat | UnavoidableAt N} 27595656 := f_3_8 -- FAULT shorter
example : IsLeast {N : Nat | UnavoidableAt N} 27595658 := f_3_8 -- FAULT longer
example : IsLeast {N : Nat | MorphicUnavoidableAt N} 27595656 := f_3_8_morphic -- FAULT morphic
example : IsLeast {N : Nat | ExplicitAt N} 27595658 := f_3_8_explicit -- FAULT explicit
example : IsGreatest {N : Nat | UnavoidableAt N} 27595657 := f_3_8 -- FAULT order
example : UnavoidableAt 27595656 := L7.unavoidable -- FAULT endpoint
example : ∀ n : Nat, UnavoidableAt n ↔ 27595657 < n := unavoidableAt_iff -- FAULT strict
example : ∀ n : Nat, MorphicUnavoidableAt n ↔ n ≤ 27595657 := morphicUnavoidableAt_iff -- FAULT reversed
example : ∃ w : List (Fin 7), w.length = 27595656 ∧ Free 3 w := lower_bound -- FAULT alphabet
example : ∃ w : List (Fin 8), w.length = 27595656 ∧ Free 4 w := lower_bound -- FAULT rank
example : ∀ w : List Letter, w.length ≤ 27595656 := upper_bound -- FAULT hypothesis
example : ∀ w : List Letter, w.length = 27595657 → Instance 3 w := L7.unavoidable -- FAULT whole_word
