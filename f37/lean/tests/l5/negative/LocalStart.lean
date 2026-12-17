import ZiminF37.L5.Repeats

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L5

private def w : List Letter := [1, 2, 1, 6, 6, 6, 6, 6, 6, 5, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0]

-- Uses local starting positions after a cut instead of global positions.
example : (scan w).map Charge.start = [0, 3, 4, 5, 6, 7, 8] := by
  decide +kernel
