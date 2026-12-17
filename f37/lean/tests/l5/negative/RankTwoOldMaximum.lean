import ZiminF37.L5.Repeats

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L5

private def w : List Letter := [6, 5, 4, 3, 3, 0, 0, 1, 2, 0, 1, 2, 0]

-- Uses the six-letter maximum of 6 instead of the full rank-two payment of 8.
example : (scan w).map pay = [6, 1, 1, 1] := by
  decide +kernel
