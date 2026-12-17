import ZiminF37.L6.Payment

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6

private def w : List Letter := [0, 1, 2, 3, 4, 5, 0, 1, 2, 3, 4, 5, 0]
private def k : ChainId := ⟨0, 5, 6, 12⟩

-- Sums U over distinct marks instead of all returns.
example : ((marksIn w k).map phaseWeight).sum = ∑ m ∈ used w k, phaseWeight m := by
  decide +kernel
