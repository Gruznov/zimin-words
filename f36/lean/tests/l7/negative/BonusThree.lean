import ZiminF36.L7.Final

open ZiminF36 ZiminF36.L3 ZiminF36.L4 ZiminF36.L6 ZiminF36.L7

-- Expected to be rejected. "The two entry bonuses add up to at most 3."
-- False on fabccdeeaabcf: both entries have six old runs and u = v = 2.
example : (scan [5, 0, 1, 2, 2, 3, 4, 4, 0, 0, 1, 2, 5]).all (fun a =>
    a.internal.length != 4 ||
      decide (entryBonus [5, 0, 1, 2, 2, 3, 4, 4, 0, 0, 1, 2, 5] a.chain +
        entryBonus ([5, 0, 1, 2, 2, 3, 4, 4, 0, 0, 1, 2, 5] : List Letter).reverse
          (opposite [5, 0, 1, 2, 2, 3, 4, 4, 0, 0, 1, 2, 5] a.chain) ≤ 3)) = true := by
  decide +kernel
