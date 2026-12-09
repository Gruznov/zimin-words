import ZiminF33.UpperBound
import ZiminF33.Witness

/-!
# `f(3,3) = 151`

`f(3,3)` is the least `N` such that every ternary word of length `N` contains `Z₃`. The upper bound is
`upper_bound`, the lower bound is the word `witness` of length 150 together with its prefixes. Every
statement is given twice, for `Contains` / `Free` and directly for images of `Z₃` under nonerasing
morphisms. Images of different variables may coincide, and a word need not use all three letters.
-/

namespace ZiminF33

/-- Every ternary word of length `N` contains `Z₃`. -/
def UnavoidableAt (N : ℕ) : Prop := ∀ w : List Letter, w.length = N → Contains 3 w

/-- Every ternary word of length `N` has a factor that is the image of `Z₃` under a morphism that erases
no variable. -/
def MorphicUnavoidableAt (N : ℕ) : Prop :=
  ∀ w : List Letter, w.length = N → ∃ v, MorphicInstance 3 v ∧ Factor v w

theorem contains_iff_morphic {w : List Letter} :
    Contains 3 w ↔ ∃ v, MorphicInstance 3 v ∧ Factor v w := by
  simp only [Contains, instance_iff_morphic (show 1 ≤ 3 by omega)]

theorem unavoidableAt_iff_morphic {N : ℕ} : UnavoidableAt N ↔ MorphicUnavoidableAt N := by
  simp only [UnavoidableAt, MorphicUnavoidableAt, contains_iff_morphic]

/-! ### Lower bound -/

/-- **Lower bound.** There is a ternary word of length 150 that avoids `Z₃`. -/
theorem lower_bound : ∃ w : List Letter, w.length = 150 ∧ Free 3 w :=
  ⟨witness, witness_length, witness_free⟩

theorem lower_bound_morphic :
    ∃ w : List Letter, w.length = 150 ∧ ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w :=
  ⟨witness, witness_length, (free_iff_morphic (by omega)).mp witness_free⟩

/-- The prefixes of the witness avoid `Z₃`; they give all lengths up to 150, including 0. -/
theorem exists_free_of_le {N : ℕ} (hN : N ≤ 150) : ∃ w : List Letter, w.length = N ∧ Free 3 w := by
  refine ⟨witness.take N, ?_, witness_free.of_factor ⟨[], witness.drop N, ?_⟩⟩
  · rw [List.length_take, witness_length]; omega
  · rw [List.nil_append, List.take_append_drop]

/-! ### The exact threshold -/

/-- Exactly the lengths from 151 on force `Z₃`. -/
theorem unavoidableAt_iff (N : ℕ) : UnavoidableAt N ↔ 151 ≤ N := by
  constructor
  · intro h
    by_contra hN
    obtain ⟨w, hw, hfree⟩ := exists_free_of_le (show N ≤ 150 by omega)
    exact hfree (h w hw)
  · rintro hN w rfl
    exact contains_of_length w hN

theorem morphicUnavoidableAt_iff (N : ℕ) : MorphicUnavoidableAt N ↔ 151 ≤ N := by
  rw [← unavoidableAt_iff_morphic, unavoidableAt_iff]

/-- **`f(3,3) = 151`**: the least length at which every ternary word contains `Z₃`. -/
theorem f_3_3 : IsLeast {N | UnavoidableAt N} 151 :=
  ⟨(unavoidableAt_iff 151).mpr le_rfl, fun N hN => (unavoidableAt_iff N).mp hN⟩

/-- `f(3,3) = 151` in terms of nonerasing morphisms. -/
theorem f_3_3_morphic : IsLeast {N | MorphicUnavoidableAt N} 151 :=
  ⟨(morphicUnavoidableAt_iff 151).mpr le_rfl, fun N hN => (morphicUnavoidableAt_iff N).mp hN⟩

/-- The longest ternary words that avoid `Z₃` have length 150. -/
theorem longest_free : IsGreatest {n | ∃ w : List Letter, w.length = n ∧ Free 3 w} 150 :=
  ⟨lower_bound, by rintro _ ⟨w, rfl, hw⟩; exact upper_bound w hw⟩

end ZiminF33
