import ZiminF36.L4.Prices
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Tactic.Ring

/-!
# L4 · sums of weights over the finite label spaces

Sums over `marks r` are sums over the product `Space r = (Fin (r+1) ↪ Fin 6) × (Fin r → Bool)`.
A weight depending only on the internal lengths factors through the letter choice
(`sum_space_lengths`): `6!/(5 − r)!` copies of a sum over `Fin r → Bool`. A weight depending on
one internal length is summed over that coordinate (`sum_coord`): `2^(r−1) (1 + 2)`. No external
enumeration is used.

Results: `Σ width m i` over `marks (n+1)` (`sum_width`), the sums of `α`, `β`, `α + β` in every
rank (`alpha_sum_*`, `beta_sum_*`, `ab_sum_*`), in particular the control sums
`660, 4080, 17280, 51840, 69120` and `Σ_{m ∈ marks 5} c = 34560`.
-/

namespace ZiminF36.L4
open L3

theorem sum_marks (r : Nat) (F : Mark → Int) :
    ∑ m ∈ marks r, F m = ∑ x : Space r, F (toMark x) := by
  simp [marks, toMarkEmb, Finset.sum_map]

theorem sum_marks_const (r : Nat) (c : Int) :
    ∑ _m ∈ marks r, c = (((6 : Nat).descFactorial (r + 1) * 2 ^ r : Nat) : Int) * c := by
  rw [Finset.sum_const, card_marks, nsmul_eq_mul]

/-- A weight of the internal lengths only: one copy for each ordered choice of letters. -/
theorem sum_space_lengths (r : Nat) (G : (Fin r → Bool) → Int) :
    ∑ x : Space r, G x.2 = ((6 : Nat).descFactorial (r + 1) : Int) * ∑ ℓ : Fin r → Bool, G ℓ := by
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

/-- `Σ_{m ∈ marks (n+1)} width m i = 6!/(4 − n)! · 2^n · 3` for every coordinate `i ≤ n`. -/
theorem sum_width (n i : Nat) (hi : i < n + 1) :
    ∑ m ∈ marks (n + 1), width m i =
      ((6 : Nat).descFactorial (n + 1 + 1) : Int) * (2 ^ n * 3) := by
  rw [sum_marks]
  have e : ∀ x : Space (n + 1), width (toMark x) i = (lengthOf (x.2 ⟨i, hi⟩) : Int) :=
    fun x => width_toMark x ⟨i, hi⟩
  rw [Finset.sum_congr rfl (fun x _ => e x),
    sum_space_lengths (n + 1) (fun ℓ => (lengthOf (ℓ ⟨i, hi⟩) : Int)),
    sum_coord n ⟨i, hi⟩ (fun b => (lengthOf b : Int))]
  simp [lengthOf]

/-! ### Numerical values -/

theorem sum_width_one : ∑ m ∈ marks 1, width m 0 = 90 :=
  (sum_width 0 0 (by decide)).trans (by decide)
theorem sum_width_two (i : Nat) (hi : i < 2) : ∑ m ∈ marks 2, width m i = 720 :=
  (sum_width 1 i hi).trans (by decide)
theorem sum_width_three (i : Nat) (hi : i < 3) : ∑ m ∈ marks 3, width m i = 4320 :=
  (sum_width 2 i hi).trans (by decide)
theorem sum_width_four (i : Nat) (hi : i < 4) : ∑ m ∈ marks 4, width m i = 17280 :=
  (sum_width 3 i hi).trans (by decide)
theorem sum_width_five (i : Nat) (hi : i < 5) : ∑ m ∈ marks 5, width m i = 34560 :=
  (sum_width 4 i hi).trans (by decide)

theorem const_one (c : Int) : ∑ _m ∈ marks 1, c = 60 * c := by
  simp [Finset.sum_const, card_marks_one]
theorem const_two (c : Int) : ∑ _m ∈ marks 2, c = 480 * c := by
  simp [Finset.sum_const, card_marks_two]

/-- `Σ_{m ∈ marks 5} c = 34560`, `c` the third internal length. -/
theorem sum_c_five : ∑ m ∈ marks 5, width m 2 = 34560 := sum_width_five 2 (by decide)

theorem alpha_sum_one : ∑ m ∈ marks 1, alpha 1 m = 90 := by
  simp only [alpha]; exact sum_width_one
theorem alpha_sum_two : ∑ m ∈ marks 2, alpha 2 m = 720 := by
  simp only [alpha]; exact sum_width_two 1 (by decide)
theorem alpha_sum_three : ∑ m ∈ marks 3, alpha 3 m = 4320 := by
  simp only [alpha]; exact sum_width_three 2 (by decide)
theorem alpha_sum_four : ∑ m ∈ marks 4, alpha 4 m = 17280 := by
  simp only [alpha]; exact sum_width_four 2 (by decide)
theorem alpha_sum_five : ∑ m ∈ marks 5, alpha 5 m = 34560 := by
  simp only [alpha]; exact sum_c_five

theorem beta_sum_one : ∑ m ∈ marks 1, beta 1 m = 570 := by
  simp only [beta, Finset.sum_add_distrib, const_one, sum_width_one]; decide
theorem beta_sum_two : ∑ m ∈ marks 2, beta 2 m = 3360 := by
  simp only [beta, Finset.sum_add_distrib, const_two, sum_width_two 0 (by decide),
    sum_width_two 1 (by decide)]; decide
theorem beta_sum_three : ∑ m ∈ marks 3, beta 3 m = 12960 := by
  simp only [beta, Finset.sum_add_distrib, sum_width_three 0 (by decide),
    sum_width_three 1 (by decide), sum_width_three 2 (by decide)]; decide
theorem beta_sum_four : ∑ m ∈ marks 4, beta 4 m = 34560 := by
  simp only [beta, Finset.sum_add_distrib, sum_width_four 1 (by decide),
    sum_width_four 2 (by decide)]; decide
theorem beta_sum_five : ∑ m ∈ marks 5, beta 5 m = 34560 := by
  simp only [beta]; exact sum_c_five

/-- The ordinary bound `α + β` per concrete label: `660, 4080, 17280, 51840, 69120`. -/
theorem ab_sum_one : ∑ m ∈ marks 1, (alpha 1 m + beta 1 m) = 660 := by
  rw [Finset.sum_add_distrib, alpha_sum_one, beta_sum_one]; decide
theorem ab_sum_two : ∑ m ∈ marks 2, (alpha 2 m + beta 2 m) = 4080 := by
  rw [Finset.sum_add_distrib, alpha_sum_two, beta_sum_two]; decide
theorem ab_sum_three : ∑ m ∈ marks 3, (alpha 3 m + beta 3 m) = 17280 := by
  rw [Finset.sum_add_distrib, alpha_sum_three, beta_sum_three]; decide
theorem ab_sum_four : ∑ m ∈ marks 4, (alpha 4 m + beta 4 m) = 51840 := by
  rw [Finset.sum_add_distrib, alpha_sum_four, beta_sum_four]; decide
theorem ab_sum_five : ∑ m ∈ marks 5, (alpha 5 m + beta 5 m) = 69120 := by
  rw [Finset.sum_add_distrib, alpha_sum_five, beta_sum_five]; decide

end ZiminF36.L4
