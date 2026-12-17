import ZiminF37.L6.Payment

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6

private def w : List Letter := [6, 0, 1, 2, 3, 4, 5, 0]

-- Doubles the forward payment instead of adding the payments in both directions.
example : (∑ k ∈ chains w 5, pairPay w k) = 2 * rowPay w 5 := by
  decide +kernel
