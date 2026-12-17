import ZiminF37.L5.Repeats

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L5

private def w : List Letter := [6, 5, 0, 1, 2, 3, 4, 4, 0, 0, 1, 2, 3, 4, 4, 0]

-- Requires the nonnegative remainder in the second phase to be strictly positive.
example : ∀ a ∈ scan w, a.runId = 8 → 0 < beta 4 (key a) - 2 * alpha 4 (key a) := by
  decide +kernel
