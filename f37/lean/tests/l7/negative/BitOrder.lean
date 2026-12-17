import ZiminF37.L7.Table

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

-- Treats the first bit as the least significant bit.
example : L7.index 2 1 1 1 1 = 1 := by
  decide +kernel
