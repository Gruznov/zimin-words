import ZiminF37.L6.Payment

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6

private def w : List Letter := [0, 0, 0, 1, 2, 3, 4, 5, 0]
private def k : ChainId := ⟨1, 5, 6, 6⟩

-- Assumes equality in the paired payment bound when both entries are incomplete.
example : 6 * pairPay w k = ((marksIn w k).map phaseWeight).sum + endWeight w k := by
  decide +kernel
