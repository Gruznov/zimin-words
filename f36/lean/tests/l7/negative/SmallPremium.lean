import ZiminF36.L7.Final

open ZiminF36 ZiminF36.L3 ZiminF36.L4 ZiminF36.L6 ZiminF36.L7

-- Expected to be rejected. "The premium 4 per label can be lowered to 3: 5Q ≤ Σ (10 B + 3)."
-- False on f (abccde)³ f: 5Q = 140 and Σ (10 B + 3) = 135.
example : (scan [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5]).all (fun a =>
    a.internal.length != 4 ||
      decide (5 * pairPay [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5] a.chain ≤ ∑ m ∈ used [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5] a.chain, (10 * beta 4 m + 3))) = true := by
  decide +kernel
