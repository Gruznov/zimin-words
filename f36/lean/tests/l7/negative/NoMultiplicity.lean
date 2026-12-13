import ZiminF36.L7.Final

open ZiminF36 ZiminF36.L3 ZiminF36.L4 ZiminF36.L6 ZiminF36.L7

-- Expected to be rejected. "Q = Σ_{m ∈ used} B(m) + u + v", the paired payment without multiplicities.
-- False on f (abccde)³ f: every label is doubled, Q = 28 but Σ B + u + v = 12 + 2 + 2 = 16.
example : (scan [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5]).all (fun a =>
    a.internal.length != 4 ||
      decide (pairPay [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5] a.chain = (∑ m ∈ used [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5] a.chain, beta 4 m) + entryBonus [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5] a.chain +
        entryBonus ([5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5] : List Letter).reverse (opposite [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5] a.chain))) = true := by
  decide +kernel
