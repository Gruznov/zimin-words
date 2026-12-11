import ZiminF35.Exact
open ZiminF35

example (N : Nat) : UnavoidableAt N ↔ 10631 ≤ N := unavoidableAt_iff N
example (N : Nat) : MorphicUnavoidableAt N ↔ 10631 ≤ N := morphicUnavoidableAt_iff N
example : IsLeast {N : Nat | UnavoidableAt N} 10631 := f_3_5
example : IsLeast {N : Nat | MorphicUnavoidableAt N} 10631 := f_3_5_morphic
example : ¬ UnavoidableAt 0 := by rw [unavoidableAt_iff]; decide
example : ¬ MorphicUnavoidableAt 0 := by rw [morphicUnavoidableAt_iff]; decide
example : ¬ UnavoidableAt 10630 := by rw [unavoidableAt_iff]; decide
example : ¬ MorphicUnavoidableAt 10630 := by rw [morphicUnavoidableAt_iff]; decide
example : UnavoidableAt 10631 := (unavoidableAt_iff _).mpr le_rfl
example : MorphicUnavoidableAt 10631 := (morphicUnavoidableAt_iff _).mpr le_rfl
