import ZiminF37.L6.Payment

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6

private def w : List Letter := [6, 0, 1, 2, 3, 4, 5, 0]
private def k : ChainId := ⟨0, 5, 7, 7⟩

-- Shifts the index of the closing run by one.
example : (mirrorCharge w k (read w k 0)).runId = runCount w k.pieceId + 4 - k.first := by
  decide +kernel
