import ZiminF37.L7.Table

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

-- Doubles the adjacent width b instead of the central width c.
example : payment 4 = 6 * (2 * 1 + 2 + 1) + G 1 1 2 1 1 := by
  decide +kernel
