import ZiminF37.L6.Payment

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6

private def w : List Letter := [6, 0, 1, 2, 2, 3, 3, 4, 4, 5, 0, 1, 6]
private def k : ChainId := ⟨0, 5, 7, 8⟩

-- Reverses the order of the marks but leaves each mark unchanged.
example : marksIn w.reverse (opposite w k) = (marksIn w k).reverse := by
  decide +kernel
