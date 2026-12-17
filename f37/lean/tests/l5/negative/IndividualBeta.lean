import ZiminF37.L5.Repeats

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L5

private def w : List Letter := [6, 5, 0, 1, 2, 3, 4, 4, 0, 0, 1, 2, 3, 4, 4, 0]

-- Applies the Σβ bound for an entire chain to each mark separately.
example : ∀ a ∈ scan w, (∑ b ∈ fiber (row w 4) (key a), pay b) ≤ beta 4 (key a) := by
  decide +kernel
