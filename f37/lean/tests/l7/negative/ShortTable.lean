import ZiminF37.L7.Table

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

-- Omits the last row when summing the table.
example : ((List.range 31).map payment).sum = 1272 := by
  decide +kernel
