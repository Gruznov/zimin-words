import ZiminF37.L5.Repeats

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L5

private def w : List Letter := [0, 1, 0, 1, 0, 2, 2, 1, 2, 1, 2]

-- Merges two rank-one chains across a rank-two return.
example : (chains w 1).card = 1 := by
  decide +kernel
