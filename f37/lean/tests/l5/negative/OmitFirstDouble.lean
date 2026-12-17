import ZiminF37.L5.Repeats

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L5

private def w : List Letter := [6, 5, 0, 1, 2, 3, 3, 4, 0, 1, 2, 3, 3, 4, 0]

-- Omits the first mark from the sum of α over doubled marks.
example : ((scan w).take 1).map (fun a => ∑ m ∈ doubled w a.chain, alpha 4 m) = [0] := by
  decide +kernel
