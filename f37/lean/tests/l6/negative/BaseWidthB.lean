import ZiminF37.L6.Payment

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6

private def w : List Letter := [6, 0, 1, 2, 2, 3, 4, 5, 0, 6]
private def k : ChainId := ⟨0, 5, 7, 7⟩

-- Uses width b instead of c for the base payment.
example : pay (read w k 0) - entryBonus w k = width (key (read w k 0)) 1 := by
  decide +kernel
