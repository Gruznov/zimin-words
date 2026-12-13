import ZiminF36.L7.Final

open ZiminF36 ZiminF36.L3 ZiminF36.L4 ZiminF36.L6 ZiminF36.L7

-- Expected to be rejected. "Every chain is strictly within its budget: 5Q < Σ (10 B + 4)."
-- False on f (abccde)³ f: 5Q = 140 = Σ (10 B + 4).
example : (scan [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5]).all (fun a =>
    a.internal.length != 4 || decide (5 * pairPay [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5] a.chain < ∑ m ∈ used [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5] a.chain, pairBudget m)) = true := by
  decide +kernel
