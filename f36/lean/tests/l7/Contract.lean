import ZiminF36.L7.Final

/-! Typed applications of the L7 interface to an arbitrary free word. Nothing here is evaluated:
each example only checks that the stated type follows from the public theorems with the single
hypothesis `Free 3 w`. -/

open ZiminF36 ZiminF36.L3 ZiminF36.L4 ZiminF36.L6 ZiminF36.L7

variable (w : List Letter) (hw : Free 3 w)

-- The final theorem, with the real alphabet `Fin 6` and the accepted semantics of freeness.
example : w.length ≤ 125274 := ZiminF36.upper_bound w hw
example (v : List (Fin 6)) (hv : ZiminF36.Free 3 v) : v.length ≤ 125274 := ZiminF36.upper_bound v hv
example : ∀ v : List Letter, Free 3 v → v.length ≤ 125274 := ZiminF36.upper_bound
example : UpperBranch w := upper_package w hw
example : Free 3 w.reverse → w.reverse.length ≤ 125274 := ZiminF36.upper_bound w.reverse

-- The paired budget of every actual rank-four chain.
example (k : ChainId) (hk : k ∈ chains w 4) : 5 * pairPay w k ≤ ∑ m ∈ used w k, pairBudget m :=
  chain_pair_budget hw hk
example (k : ChainId) (hk : k ∈ chains w 4) :
    5 * (chainPay w k + chainPay w.reverse (opposite w k)) ≤
      ∑ m ∈ used w k, (10 * (width m 1 + width m 2) + 4) := by
  have h := chain_pair_budget hw hk
  have e : ∀ m, pairBudget m = 10 * (width m 1 + width m 2) + 4 := (upper_package w hw).budgetShape
  simp only [e] at h
  exact h
example (k : ChainId) (hk : k ∈ chains w 4) (single : ∀ m ∈ used w k, multiplicity w k m = 1) :
    5 * pairPay w k + 4 * ((used w k).card : Int) ≤ ∑ m ∈ used w k, pairBudget m :=
  budget_no_repeat hk single
example (k : ChainId) (hk : k ∈ chains w 4) (m : Mark) (rep : 1 < multiplicity w k m) :
    5 ≤ (used w k).card := repeat_wide hw hk rep
example (k : ChainId) (hk : k ∈ chains w 4) :
    key (read w k 0) ∈ used w k ∧ key (read w k (countSteps k - 1)) ∈ used w k := ends_used hk
example (m : Mark) : pairBudget m = 10 * beta 4 m + 4 := rfl
example (m : Mark) : beta 4 m = width m 1 + width m 2 := beta_four m
example (m : Mark) : 0 ≤ pairBudget m := pairBudget_nonneg m
example (s : Finset Mark) : ∑ m ∈ s, pairBudget m = 10 * ∑ m ∈ s, beta 4 m + 4 * (s.card : Int) :=
  budget_sum s

-- Summation over all labels and chains.
example : ∑ m ∈ marks 4, pairBudget m = 391680 := label_budget_sum
example : (391680 : Int) = 10 * 34560 + 4 * 11520 := by norm_num
example : 5 * ∑ k ∈ chains w 4, pairPay w k ≤ ∑ m ∈ marks 4, pairBudget m := chains_budget hw
example : 5 * (rowPay w 4 + rowPay w.reverse 4) ≤ 391680 := row_four_scaled hw
example : rowPay w 4 + rowPay w.reverse 4 ≤ 78336 := row_four_pair hw
example : (78336 : Int) = 144 * 544 := by norm_num

-- The double balance with losses and the final bound.
example : 2 * (w.length : Int) + H w + H w.reverse ≤ 250548 := double_balance hw
example : (250548 : Int) = 172212 + 78336 ∧ (172212 : Int) = 2 * 86106 := by norm_num
example : 0 ≤ H w ∧ 0 ≤ H w.reverse := losses_nonneg hw
example : 2 * (w.length : Int) ≤ 250548 := double_length hw
example : 2 * (w.length : Int) + H w + H w.reverse ≤ 172212 + ∑ k ∈ chains w 4, pairPay w k :=
  paired_remains w hw

-- The final constant: `2 · 125274 = 250548`.
example : (125274 : Int) * 2 = 250548 := by norm_num
