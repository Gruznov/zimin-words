import ZiminF38.L5.Prices
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Tactic.Ring

/-!
# L5 · sums of weights over the finite label spaces

The product `Space r = (Fin (r+1) ↪ Fin 8) × (Fin r → Bool)` separates the letter choices
from the internal lengths. In ranks 1 through 7, a weight depending only on those lengths
has `8!/(7 − r)!` copies of its sum over `Fin r → Bool` (`sum_space_lengths`).
For any fixed coordinate, the sum of that length over all length patterns is
`2^(r−1) (1 + 2)` by `sum_coord`. This gives each coordinate sum without enumerating the label space.
-/

namespace ZiminF38.L5
open L3 L4

theorem sum_marks (r : Nat) (F : Mark → Int) :
    ∑ m ∈ marks r, F m = ∑ x : Space r, F (toMark x) := by
  simp [marks, toMarkEmb, Finset.sum_map]

theorem sum_marks_const (r : Nat) (c : Int) :
    ∑ _m ∈ marks r, c = (((8 : Nat).descFactorial (r + 1) * 2 ^ r : Nat) : Int) * c := by
  rw [Finset.sum_const, card_marks, nsmul_eq_mul]

/-- An internal-length weight contributes once for each ordered choice of letters. -/
theorem sum_space_lengths (r : Nat) (G : (Fin r → Bool) → Int) :
    ∑ x : Space r, G x.2 = ((8 : Nat).descFactorial (r + 1) : Int) * ∑ ℓ : Fin r → Bool, G ℓ := by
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

/-- `Σ_{m ∈ marks (n+1)} width m i = 8!/(6 − n)! · 2^n · 3` for `i ≤ n ≤ 6`. -/
theorem sum_width (n i : Nat) (hi : i < n + 1) :
    ∑ m ∈ marks (n + 1), width m i =
      ((8 : Nat).descFactorial (n + 1 + 1) : Int) * (2 ^ n * 3) := by
  rw [sum_marks]
  have e : ∀ x : Space (n + 1), width (toMark x) i = (lengthOf (x.2 ⟨i, hi⟩) : Int) :=
    fun x => width_toMark x ⟨i, hi⟩
  rw [Finset.sum_congr rfl (fun x _ => e x),
    sum_space_lengths (n + 1) (fun ℓ => (lengthOf (ℓ ⟨i, hi⟩) : Int)),
    sum_coord n ⟨i, hi⟩ (fun b => (lengthOf b : Int))]
  simp [lengthOf]

theorem budget_sum_1 : ∑ m ∈ marks 1, beta 1 m = 4536 := by
  have coord (j : Nat) (hj : j < 1) : ∑ m ∈ marks 1, width m j = 168 :=
    (sum_width 0 j hj).trans (by decide)
  simp only [beta, firstPrice, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    ← Finset.mul_sum, sum_marks_const, coord 0 (by decide)]
  decide

theorem budget_sum_2 : ∑ m ∈ marks 2, beta 2 m = 44352 := by
  have coord (j : Nat) (hj : j < 2) : ∑ m ∈ marks 2, width m j = 2016 :=
    (sum_width 1 j hj).trans (by decide)
  simp only [beta, firstPrice, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    ← Finset.mul_sum, sum_marks_const, coord 0 (by decide), coord 1 (by decide)]
  decide

theorem budget_sum_3 : ∑ m ∈ marks 3, beta 3 m = 342720 := by
  have coord (j : Nat) (hj : j < 3) : ∑ m ∈ marks 3, width m j = 20160 :=
    (sum_width 2 j hj).trans (by decide)
  simp only [beta, firstPrice, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    ← Finset.mul_sum, sum_marks_const, coord 0 (by decide), coord 1 (by decide), coord 2 (by decide)]
  decide

theorem budget_sum_4 : ∑ m ∈ marks 4, beta 4 m = 2042880 := by
  have coord (j : Nat) (hj : j < 4) : ∑ m ∈ marks 4, width m j = 161280 :=
    (sum_width 3 j hj).trans (by decide)
  simp only [beta, firstPrice, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    ← Finset.mul_sum, sum_marks_const, coord 0 (by decide), coord 1 (by decide), coord 2 (by decide), coord 3 (by decide)]
  decide

theorem budget_sum_5 : ∑ m ∈ marks 5, beta 5 m = 8709120 := by
  have coord (j : Nat) (hj : j < 5) : ∑ m ∈ marks 5, width m j = 967680 :=
    (sum_width 4 j hj).trans (by decide)
  simp only [beta, firstPrice, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    ← Finset.mul_sum, sum_marks_const, coord 0 (by decide), coord 1 (by decide), coord 2 (by decide), coord 3 (by decide), coord 4 (by decide)]
  decide

theorem budget_sum_7 : ∑ m ∈ marks 7, 2 * beta 7 m = 46448640 := by
  have coord (j : Nat) (hj : j < 7) : ∑ m ∈ marks 7, width m j = 7741440 :=
    (sum_width 6 j hj).trans (by decide)
  simp only [beta, firstPrice, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    ← Finset.mul_sum, sum_marks_const, coord 2 (by decide), coord 3 (by decide), coord 4 (by decide)]
  decide

theorem coarse_sum_6 : ∑ m ∈ marks 6, (beta 6 m + alpha 6 m) = 34836480 := by
  have coord (j : Nat) (hj : j < 6) : ∑ m ∈ marks 6, width m j = 3870720 :=
    (sum_width 5 j hj).trans (by decide)
  simp only [beta, firstPrice, alpha, laterPrice, show 5 ≤ 6 by decide, if_true,
    Finset.sum_add_distrib, coord 1 (by decide), coord 2 (by decide),
    coord 3 (by decide), coord 4 (by decide)]
  decide

end ZiminF38.L5
