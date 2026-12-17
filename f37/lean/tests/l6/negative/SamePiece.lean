import ZiminF37.L6.Payment

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6

private def w : List Letter := [0, 0, 0, 1, 2, 3, 4, 5, 0]
private def k : ChainId := ⟨1, 5, 6, 6⟩

-- Keeps the piece index unchanged when reversing a word with a cut.
example : (opposite w k).pieceId = k.pieceId := by
  decide +kernel
