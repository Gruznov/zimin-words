import ZiminF37.L5.Repeats

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L5

private def w : List Letter := [6, 5, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4]

-- Assumes that only one mark in a chain can occur twice.
example : ((scan w).take 1).map (fun a => (doubled w a.chain).card) = [1] := by
  decide +kernel
