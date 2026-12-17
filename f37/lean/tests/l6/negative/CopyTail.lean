import ZiminF37.L6.Payment

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6

private def w : List Letter := [6, 0, 1, 2, 3, 4, 5, 0]
private def k : ChainId := ⟨0, 5, 7, 7⟩

-- Copies the length of the forward entry tail to the reverse reading.
example : (read w k 0).before.length = (read w.reverse (opposite w k) 0).before.length := by
  decide +kernel
