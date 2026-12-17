import ZiminF37.L7.Table

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

-- Starts the projection with the coordinate that should be omitted.
example : projection 24 0 = G 1 2 2 1 1 := by
  decide +kernel
