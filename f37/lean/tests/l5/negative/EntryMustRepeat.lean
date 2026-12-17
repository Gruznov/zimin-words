import ZiminF37.L5.Repeats

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L5

private def w : List Letter := [6, 5, 0, 1, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1]

-- Mistakes a repeat of a later mark for a repeat of the first mark.
example : ((scan w).take 1).map (fun a => multiplicity w a.chain (key a)) = [2] := by
  decide +kernel
