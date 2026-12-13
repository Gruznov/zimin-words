import ZiminF36.L7.Final

open ZiminF36 ZiminF36.L3 ZiminF36.L4 ZiminF36.L6 ZiminF36.L7

-- Expected to be rejected. "No premiums are needed: Q ≤ 2 Σ B."
-- False on f (abccde)³ f: Q = 28 and 2 Σ B = 24.
example : (scan [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5]).all (fun a =>
    a.internal.length != 4 || decide (pairPay [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5] a.chain ≤ 2 * ∑ m ∈ used [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5] a.chain, beta 4 m)) = true := by
  decide +kernel
