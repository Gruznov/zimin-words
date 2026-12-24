import ZiminF38.L7.Totals

/-! # L7 · the sharp upper bound over eight letters -/
namespace ZiminF38
open L3 L4 L5 L6

namespace L7

/-- All visits on the left, each used mark only once on the right. -/
theorem row_to_used {w : List Letter} (hw : Free 3 w) :
    14 * rowPay w 6 ≤ ∑ k ∈ chains w 6, ∑ m ∈ used w k, chargeBudget m := by
  rw [← sum_chains, Finset.mul_sum]
  exact Finset.sum_le_sum fun _ hk => six_chain hw hk

/-- Distinct chains have disjoint used sets. Unused legal marks have nonnegative budgets. -/
theorem scaled_row {w : List Letter} (hw : Free 3 w) :
    14 * rowPay w 6 ≤ 352719360 := by
  calc
    _ ≤ ∑ k ∈ chains w 6, ∑ m ∈ used w k, chargeBudget m := row_to_used hw
    _ ≤ ∑ m ∈ marks 6, chargeBudget m := sum_used_le hw 6 chargeBudget budget_nonneg
    _ = _ := budget_total

/-- Return from forty-seconds to thirds only after summing the entire row. -/
theorem row_6 {w : List Letter} (hw : Free 3 w) : rowPay w 6 ≤ 25194240 := by
  have := scaled_row hw
  omega

theorem balance {w : List Letter} (hw : Free 3 w) :
    3 * (w.length : Int) + H w ≤ 82786968 := by
  have := balance_six w hw
  have := row_6 hw
  omega

end L7

/-- Every Z₃-free word over eight letters has at most 27,595,656 letters. -/
theorem upper_bound (w : List Letter) (hw : Free 3 w) : w.length ≤ 27595656 := by
  have := L7.balance hw
  have := H_nonneg hw
  omega

theorem L7.unavoidable : UnavoidableAt 27595657 := by
  intro w len
  by_contra hf
  have := upper_bound w hf
  omega

end ZiminF38
