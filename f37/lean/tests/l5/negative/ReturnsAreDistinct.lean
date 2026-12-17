import ZiminF37.L5.Repeats

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L5

private def w : List Letter := [6, 5, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4]

-- Counts ten returns as ten distinct marks, although there are only five distinct marks.
example : ((scan w).take 1).map (fun a => (used w a.chain).card) = [10] := by
  decide +kernel
