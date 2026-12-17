import ZiminF37.L7.Table

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

-- Assumes that a mark and its reversal have the same premium.
example : G 1 1 1 2 2 = G 2 2 1 1 1 := by
  decide +kernel
