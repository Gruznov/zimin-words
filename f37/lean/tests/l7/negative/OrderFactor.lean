import ZiminF37.L7.Table

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

-- Counts cyclic orders instead of ordered six-tuples.
example : (840 * 1272 : Int) = 6 * 1068480 := by
  decide +kernel
