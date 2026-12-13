import ZiminF36.L7.Budget

/-!
# L7 · summation over all rank-four chains and the double balance

Different chains use disjoint sets of concrete labels and every used label of rank four lies in
`marks 4` (`used_unique`, `used_legal`, summed by `L5.sum_used_le` for the nonnegative weight
`pairBudget`). Hence the chain budgets add up to at most the budget of all `11520` labels,

`Σ_{m ∈ marks 4} (10 B(m) + 4) = 10 · 34560 + 4 · 11520 = 391680`

(`label_budget_sum`, from the accepted L4 sums `beta_sum_four` and `card_marks_four`), and with the
bijection of L6 (`row_pair`) `5 (P₄(w) + P₄(w.reverse)) ≤ 391680`, i.e. `P₄(w) + P₄(w.reverse) ≤ 78336`.
This is a bound for the sum of the two readings; no bound `39168` for one reading is claimed.

With `paired_remains` of L6 (L5 for both readings): `2|w| + H(w) + H(w.reverse) ≤ 172212 + 78336 = 250548`,
and with `H ≥ 0` in both readings `2|w| ≤ 250548`.
-/

namespace ZiminF36.L7
open L3 L4 L6

variable {w : List Letter}

/-- The scaled budget of all rank-four labels. -/
theorem label_budget_sum : ∑ m ∈ marks 4, pairBudget m = 391680 := by
  rw [budget_sum, beta_sum_four, card_marks_four]
  norm_num

/-- The chain budgets of all rank-four chains, summed over disjoint label sets. -/
theorem chains_budget (hw : Free 3 w) :
    5 * ∑ k ∈ chains w 4, pairPay w k ≤ ∑ m ∈ marks 4, pairBudget m := by
  rw [Finset.mul_sum]
  calc ∑ k ∈ chains w 4, 5 * pairPay w k
      ≤ ∑ k ∈ chains w 4, ∑ m ∈ used w k, pairBudget m :=
        Finset.sum_le_sum fun k hk => chain_pair_budget hw hk
    _ ≤ ∑ m ∈ marks 4, pairBudget m :=
        L5.sum_used_le hw 4 pairBudget fun m _ => pairBudget_nonneg m

theorem chains_scaled (hw : Free 3 w) : 5 * ∑ k ∈ chains w 4, pairPay w k ≤ 391680 := by
  have h := chains_budget hw
  rw [label_budget_sum] at h
  exact h

/-- `5 (P₄(w) + P₄(w.reverse)) ≤ 391680`. -/
theorem row_four_scaled (hw : Free 3 w) : 5 * (rowPay w 4 + rowPay w.reverse 4) ≤ 391680 := by
  rw [row_pair]
  exact chains_scaled hw

/-- `P₄(w) + P₄(w.reverse) ≤ 78336`: the paired bound of rank four for the two readings together. -/
theorem row_four_pair (hw : Free 3 w) : rowPay w 4 + rowPay w.reverse 4 ≤ 78336 := by
  have := row_four_scaled hw
  omega

/-- The double balance with both losses: `2|w| + H(w) + H(w.reverse) ≤ 250548`. -/
theorem double_balance (hw : Free 3 w) : 2 * (w.length : Int) + H w + H w.reverse ≤ 250548 := by
  have R := paired_remains w hw
  have S := chains_scaled hw
  linarith

/-- Both losses are nonnegative. -/
theorem losses_nonneg (hw : Free 3 w) : 0 ≤ H w ∧ 0 ≤ H w.reverse :=
  ⟨H_nonneg hw, H_nonneg (free_reverse hw)⟩

theorem double_length (hw : Free 3 w) : 2 * (w.length : Int) ≤ 250548 := by
  have B := double_balance hw
  obtain ⟨h₁, h₂⟩ := losses_nonneg hw
  linarith

end ZiminF36.L7
