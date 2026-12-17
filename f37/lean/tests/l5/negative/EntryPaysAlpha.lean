import ZiminF37.L5.Repeats

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L5

private def w : List Letter := [6, 5, 4, 3, 3, 2, 2, 0, 0, 1, 0, 1, 0]

-- Pays α for the first rank-one return instead of the full payment of 11.
example : rowPay w 1 = 3 := by
  decide +kernel
