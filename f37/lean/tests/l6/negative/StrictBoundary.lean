import ZiminF37.L6.Payment

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6

private def w : List Letter := [6, 0, 1, 2, 2, 3, 3, 4, 4, 5, 0, 6]
private def k : ChainId := ⟨0, 5, 7, 7⟩

-- Replaces the bound of 24 on the end term with a strict inequality.
example : endWeight w k < 24 := by
  decide +kernel
