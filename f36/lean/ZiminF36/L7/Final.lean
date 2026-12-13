import ZiminF36.L7.Rows

/-!
# L7 · the universal upper bound

`ZiminF36.upper_bound w hw` takes an arbitrary `w : List (Fin 6)` and the single hypothesis
`hw : Free 3 w`. The empty word, incomplete alphabets, words without returns or without rank-four
chains and any number of pieces and chains are included: every step is a statement about the
executable objects of L3–L6 on `w` and on `w.reverse`, and empty sums are zero.

The upper branch imports only the shared semantics (`Words`, `Semantics`, `Window`) and L3–L6. The
literal, the witness, anchors, certificates and the lower branch L2 are not imported.
-/

namespace ZiminF36

/-- **Universal upper bound.** A word over six letters avoiding `Z₃` has length at most `125274`. -/
theorem upper_bound (w : List Letter) (hw : Free 3 w) : w.length ≤ 125274 := by
  have := L7.double_length hw
  omega

end ZiminF36

namespace ZiminF36.L7
open L3 L4 L6

/-- The interface of L7 for one word. Field names differ from the global functions they describe. -/
structure UpperBranch (w : List Letter) : Prop where
  chainBudget : ∀ k ∈ chains w 4, 5 * pairPay w k ≤ ∑ m ∈ used w k, pairBudget m
  noRepeatMargin : ∀ k ∈ chains w 4, (∀ m ∈ used w k, multiplicity w k m = 1) →
    5 * pairPay w k + 4 * ((used w k).card : Int) ≤ ∑ m ∈ used w k, pairBudget m
  repeatWide : ∀ k ∈ chains w 4, ∀ m, 1 < multiplicity w k m → 5 ≤ (used w k).card
  budgetShape : ∀ m, pairBudget m = 10 * (width m 1 + width m 2) + 4
  labelSum : ∑ m ∈ marks 4, pairBudget m = 391680
  chainsSum : 5 * ∑ k ∈ chains w 4, pairPay w k ≤ ∑ m ∈ marks 4, pairBudget m
  rowFourScaled : 5 * (rowPay w 4 + rowPay w.reverse 4) ≤ 391680
  rowFourPair : rowPay w 4 + rowPay w.reverse 4 ≤ 78336
  doubleBalance : 2 * (w.length : Int) + H w + H w.reverse ≤ 250548
  lossesNonneg : 0 ≤ H w ∧ 0 ≤ H w.reverse
  doubleLength : 2 * (w.length : Int) ≤ 250548
  upper : w.length ≤ 125274

/-- The L7 package for an arbitrary free six-letter word. -/
theorem upper_package (w : List Letter) (hw : Free 3 w) : UpperBranch w where
  chainBudget := fun _ hk => chain_pair_budget hw hk
  noRepeatMargin := fun _ hk single => budget_no_repeat hk single
  repeatWide := fun _ hk _ rep => repeat_wide hw hk rep
  budgetShape := fun m => by rw [pairBudget, beta_four]
  labelSum := label_budget_sum
  chainsSum := chains_budget hw
  rowFourScaled := row_four_scaled hw
  rowFourPair := row_four_pair hw
  doubleBalance := double_balance hw
  lossesNonneg := losses_nonneg hw
  doubleLength := double_length hw
  upper := ZiminF36.upper_bound w hw

end ZiminF36.L7
