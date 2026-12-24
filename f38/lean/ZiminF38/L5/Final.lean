import ZiminF38.L5.Rows

/-! # L5 · six final row budgets and one open row

All terms on the right, and the loss H, are in thirds. The unconditional
numerical corollary spends both allowances on every rank-six label.
-/
namespace ZiminF38.L5
open L3 L4

theorem balance_six (w : List Letter) (hw : Free 3 w) :
    3 * (w.length : Int) + H w ≤ 57592728 + rowPay w 6 := by
  have bal := source_balance w
  have h1 := row_1 hw
  have h2 := row_2 hw
  have h3 := row_3 hw
  have h4 := row_4 hw
  have h5 := row_5 hw
  have h7 := row_7 hw
  omega

theorem six_remains (w : List Letter) (hw : Free 3 w) :
    3 * (w.length : Int) ≤ 57592728 + rowPay w 6 := by
  have := balance_six w hw
  have := H_nonneg hw
  omega

theorem coarse_length (w : List Letter) (hw : Free 3 w) : w.length ≤ 30809736 := by
  have := six_remains w hw
  have := row_6_coarse hw
  omega

theorem coarse_upper : UnavoidableAt 30809737 := by
  intro w len
  by_contra hf
  have := coarse_length w hf
  omega

structure RowBounds (w : List Letter) : Prop where
  small : ∀ r, 1 ≤ r ∧ r ≤ 5 → ∀ k ∈ chains w r,
    chainPay w k ≤ ∑ m ∈ used w k, beta r m
  strict : ∀ r, 1 ≤ r ∧ r ≤ 5 → ∀ k ∈ chains w r, (doubled w k).Nonempty →
    chainPay w k + ((r : Int) * margin r - 6) ≤ ∑ m ∈ used w k, beta r m
  last : ∀ k ∈ chains w 7, chainPay w k ≤ ∑ m ∈ used w k, 2 * beta 7 m
  disjoint : ∀ r (f : Mark → Int), (∀ m ∈ marks r, 0 ≤ f m) →
    ∑ k ∈ chains w r, ∑ m ∈ used w k, f m ≤ ∑ m ∈ marks r, f m
  one : rowPay w 1 ≤ 4536
  two : rowPay w 2 ≤ 44352
  three : rowPay w 3 ≤ 342720
  four : rowPay w 4 ≤ 2042880
  five : rowPay w 5 ≤ 8709120
  seven : rowPay w 7 ≤ 46448640
  balance : 3 * (w.length : Int) + H w ≤ 57592728 + rowPay w 6
  total : 3 * (w.length : Int) ≤ 57592728 + rowPay w 6
  coarseSix : rowPay w 6 ≤ 34836480
  length : w.length ≤ 30809736

theorem row_bounds (w : List Letter) (hw : Free 3 w) : RowBounds w where
  small := fun _ hr _ hk => (small_chain hw hr hk).1
  strict := fun _ hr _ hk => (small_chain hw hr hk).2
  last := fun _ hk => seven_chain hw hk
  disjoint := sum_used_le hw
  one := row_1 hw
  two := row_2 hw
  three := row_3 hw
  four := row_4 hw
  five := row_5 hw
  seven := row_7 hw
  balance := balance_six w hw
  total := six_remains w hw
  coarseSix := row_6_coarse hw
  length := coarse_length w hw

end ZiminF38.L5
