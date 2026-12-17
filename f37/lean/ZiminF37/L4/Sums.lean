import ZiminF37.L4.Prices
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Tactic.Ring

/-!
# L4 · sums of weights over the finite label spaces

The product `Space r = (Fin (r+1) ↪ Fin 7) × (Fin r → Bool)` separates the letter choices
from the internal lengths. In ranks 1 through 6, a weight depending only on those lengths
has `7!/(6 − r)!` copies of its sum over `Fin r → Bool` (`sum_space_lengths`).
For any fixed coordinate, the sum of that length over all length patterns is
`2^(r−1) (1 + 2)` by `sum_coord`. This yields `sum_width` and the sums of `α`, `β` and `α + β`
in every rank. In particular, the sum of the third internal length in rank six is 483840.
-/

namespace ZiminF37.L4
open L3

theorem sum_marks (r : Nat) (F : Mark → Int) :
    ∑ m ∈ marks r, F m = ∑ x : Space r, F (toMark x) := by
  simp [marks, toMarkEmb, Finset.sum_map]

theorem sum_marks_const (r : Nat) (c : Int) :
    ∑ _m ∈ marks r, c = (((7 : Nat).descFactorial (r + 1) * 2 ^ r : Nat) : Int) * c := by
  rw [Finset.sum_const, card_marks, nsmul_eq_mul]

/-- An internal-length weight contributes once for each ordered choice of letters. -/
theorem sum_space_lengths (r : Nat) (G : (Fin r → Bool) → Int) :
    ∑ x : Space r, G x.2 = ((7 : Nat).descFactorial (r + 1) : Int) * ∑ ℓ : Fin r → Bool, G ℓ := by
  rw [Fintype.sum_prod_type]
  simp [Finset.sum_const, Finset.card_univ, Fintype.card_embedding_eq]

/-- Sum over all length types of a weight of one coordinate. -/
theorem sum_coord (n : Nat) (p : Fin (n + 1)) (g : Bool → Int) :
    ∑ ℓ : Fin (n + 1) → Bool, g (ℓ p) = 2 ^ n * (g false + g true) := by
  rw [← (Fin.insertNthEquiv (fun _ => Bool) p).sum_comp (fun ℓ => g (ℓ p))]
  simp [Fintype.sum_prod_type, Finset.sum_const, Finset.card_univ]; ring

theorem width_toMark {r : Nat} (x : Space r) (i : Fin r) :
    width (toMark x) i = (lengthOf (x.2 i) : Int) := by
  simp [width, toMark, List.getElem?_ofFn]

/-- `Σ_{m ∈ marks (n+1)} width m i = 7!/(5 − n)! · 2^n · 3` for `i ≤ n ≤ 5`. -/
theorem sum_width (n i : Nat) (hi : i < n + 1) :
    ∑ m ∈ marks (n + 1), width m i =
      ((7 : Nat).descFactorial (n + 1 + 1) : Int) * (2 ^ n * 3) := by
  rw [sum_marks]
  have e : ∀ x : Space (n + 1), width (toMark x) i = (lengthOf (x.2 ⟨i, hi⟩) : Int) :=
    fun x => width_toMark x ⟨i, hi⟩
  rw [Finset.sum_congr rfl (fun x _ => e x),
    sum_space_lengths (n + 1) (fun ℓ => (lengthOf (ℓ ⟨i, hi⟩) : Int)),
    sum_coord n ⟨i, hi⟩ (fun b => (lengthOf b : Int))]
  simp [lengthOf]

/-! ### Numerical values -/

theorem sum_width_one : ∑ m ∈ marks 1, width m 0 = 126 :=
  (sum_width 0 0 (by decide)).trans (by decide)
theorem sum_width_two (i : Nat) (hi : i < 2) : ∑ m ∈ marks 2, width m i = 1260 :=
  (sum_width 1 i hi).trans (by decide)
theorem sum_width_three (i : Nat) (hi : i < 3) : ∑ m ∈ marks 3, width m i = 10080 :=
  (sum_width 2 i hi).trans (by decide)
theorem sum_width_four (i : Nat) (hi : i < 4) : ∑ m ∈ marks 4, width m i = 60480 :=
  (sum_width 3 i hi).trans (by decide)
theorem sum_width_five (i : Nat) (hi : i < 5) : ∑ m ∈ marks 5, width m i = 241920 :=
  (sum_width 4 i hi).trans (by decide)
theorem sum_width_six (i : Nat) (hi : i < 6) : ∑ m ∈ marks 6, width m i = 483840 :=
  (sum_width 5 i hi).trans (by decide)

theorem const_one (c : Int) : ∑ _m ∈ marks 1, c = 84 * c := by
  simp [Finset.sum_const, card_marks_one]
theorem const_two (c : Int) : ∑ _m ∈ marks 2, c = 840 * c := by
  simp [Finset.sum_const, card_marks_two]
theorem const_three (c : Int) : ∑ _m ∈ marks 3, c = 6720 * c := by
  simp [Finset.sum_const, card_marks_three]

theorem sum_c_five : ∑ m ∈ marks 5, width m 2 = 241920 := sum_width_five 2 (by decide)
theorem sum_c_six : ∑ m ∈ marks 6, width m 2 = 483840 := sum_width_six 2 (by decide)

theorem alpha_sum_one : ∑ m ∈ marks 1, alpha 1 m = 126 := by
  simp only [alpha]; exact sum_width_one
theorem alpha_sum_two : ∑ m ∈ marks 2, alpha 2 m = 1260 := by
  simp only [alpha]; exact sum_width_two 1 (by decide)
theorem alpha_sum_three : ∑ m ∈ marks 3, alpha 3 m = 10080 := by
  simp only [alpha]; exact sum_width_three 2 (by decide)
theorem alpha_sum_four : ∑ m ∈ marks 4, alpha 4 m = 60480 := by
  simp only [alpha]; exact sum_width_four 2 (by decide)
theorem alpha_sum_five : ∑ m ∈ marks 5, alpha 5 m = 241920 := by
  simp only [alpha]; exact sum_c_five
theorem alpha_sum_six : ∑ m ∈ marks 6, alpha 6 m = 483840 := by
  simp only [alpha]; exact sum_c_six

theorem beta_sum_one : ∑ m ∈ marks 1, beta 1 m = 966 := by
  simp only [beta, Finset.sum_add_distrib, const_one, sum_width_one]; decide
theorem beta_sum_two : ∑ m ∈ marks 2, beta 2 m = 7560 := by
  simp only [beta, Finset.sum_add_distrib, const_two, sum_width_two 0 (by decide),
    sum_width_two 1 (by decide)]; decide
theorem beta_sum_three : ∑ m ∈ marks 3, beta 3 m = 43680 := by
  simp only [beta, Finset.sum_add_distrib, const_three, sum_width_three 0 (by decide),
    sum_width_three 1 (by decide), sum_width_three 2 (by decide)]; decide
theorem beta_sum_four : ∑ m ∈ marks 4, beta 4 m = 181440 := by
  simp only [beta, Finset.sum_add_distrib, sum_width_four 0 (by decide),
    sum_width_four 1 (by decide), sum_width_four 2 (by decide)]; decide
theorem beta_sum_five : ∑ m ∈ marks 5, beta 5 m = 483840 := by
  simp only [beta, Finset.sum_add_distrib, sum_width_five 1 (by decide),
    sum_width_five 2 (by decide)]; decide
theorem beta_sum_six : ∑ m ∈ marks 6, beta 6 m = 483840 := by
  simp only [beta]; exact sum_c_six

/-- The ordinary allowance `α + β` per concrete label, summed over all labels of rank one. -/
theorem ab_sum_one : ∑ m ∈ marks 1, (alpha 1 m + beta 1 m) = 1092 := by
  rw [Finset.sum_add_distrib, alpha_sum_one, beta_sum_one]; decide
theorem ab_sum_two : ∑ m ∈ marks 2, (alpha 2 m + beta 2 m) = 8820 := by
  rw [Finset.sum_add_distrib, alpha_sum_two, beta_sum_two]; decide
theorem ab_sum_three : ∑ m ∈ marks 3, (alpha 3 m + beta 3 m) = 53760 := by
  rw [Finset.sum_add_distrib, alpha_sum_three, beta_sum_three]; decide
theorem ab_sum_four : ∑ m ∈ marks 4, (alpha 4 m + beta 4 m) = 241920 := by
  rw [Finset.sum_add_distrib, alpha_sum_four, beta_sum_four]; decide
theorem ab_sum_five : ∑ m ∈ marks 5, (alpha 5 m + beta 5 m) = 725760 := by
  rw [Finset.sum_add_distrib, alpha_sum_five, beta_sum_five]; decide
theorem ab_sum_six : ∑ m ∈ marks 6, (alpha 6 m + beta 6 m) = 967680 := by
  rw [Finset.sum_add_distrib, alpha_sum_six, beta_sum_six]; decide

end ZiminF37.L4
