import ZiminF37.L4.Balance

open ZiminF37 ZiminF37.L3 ZiminF37.L4

-- Sets H(∅) to zero instead of 126.
example : H [] = 0 := by decide +kernel
