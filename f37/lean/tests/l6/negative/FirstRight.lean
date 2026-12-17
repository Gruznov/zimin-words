import ZiminF37.L6.Payment

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6

private def w : List Letter := [6, 0, 1, 2, 2, 3, 3, 4, 4, 5, 0, 1, 6]
private def k : ChainId := ⟨0, 5, 7, 8⟩

-- Computes the reverse entry bonus using d from the first mark instead of the last.
example : entryBonus w.reverse (opposite w k) = width (key (read w k 0)) 3 := by
  decide +kernel
