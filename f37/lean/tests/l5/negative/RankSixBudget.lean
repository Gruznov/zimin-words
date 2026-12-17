import ZiminF37.L5.Repeats

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L5

private def w : List Letter := [0, 1, 2, 3, 4, 5, 6, 0, 1, 2, 3, 4, 5, 6, 0]

-- Uses Σβ to bound a rank-six chain whose payment is 8 even though Σβ is only 7.
example : ∀ k ∈ chains w 6, chainPay w k ≤ ∑ m ∈ used w k, beta 6 m := by
  decide +kernel
