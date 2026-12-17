import ZiminF37.L7.Table

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

-- Rounds half the even sum of the two length balances down by one.
example : (2402904 + 1068480 : Int) ≤ 2 * 1735691 := by
  decide +kernel
