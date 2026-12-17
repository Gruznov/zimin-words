import ZiminF37.L6.Payment

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6

private def w : List Letter := [0, 0, 0, 1, 2, 3, 4, 5, 0]

-- Assumes that reversing the word exactly reverses the end fragments left by a cut through a run of length three.
example : let sizes := fun u => (pieces u).map fun J => (pieceRuns u J).map (·.size)
          sizes w.reverse = (sizes w).reverse.map List.reverse := by
  decide +kernel
