import ZiminF37.L5.Repeats

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L5

private def w : List Letter := [6, 0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 5]

-- Uses Σβ to bound a rank-five chain whose payment is 13 even though Σβ is only 12.
example : ∀ k ∈ chains w 5, chainPay w k ≤ ∑ m ∈ used w k, beta 5 m := by
  decide +kernel
