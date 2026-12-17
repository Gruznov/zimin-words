import ZiminF37.L6.Payment

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6

private def w : List Letter := [0, 1, 2, 3, 4, 5, 0, 6, 1, 2, 3, 4, 5, 6, 1]

-- Merges two separate rank-five chains in the same piece.
example : (chains w 5).card = 1 := by
  decide +kernel
