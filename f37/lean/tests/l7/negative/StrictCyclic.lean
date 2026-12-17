import ZiminF37.L7.Table

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

-- Makes the bound strict for the adjacent pair spanning the end and the start of the cycle.
example : 6 * (vertex 33 5 + vertex 33 0) < ((List.range 6).map (projection 33)).sum := by
  decide +kernel
