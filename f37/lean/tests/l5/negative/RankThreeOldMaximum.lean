import ZiminF37.L5.Repeats

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L5

private def w : List Letter := [6, 5, 4, 0, 0, 1, 2, 3, 0, 1, 2, 3, 0]

-- Uses the six-letter maximum of 3 instead of the full rank-three payment of 5.
example : (scan w).map pay = [3, 1, 1, 1, 1] := by
  decide +kernel
