import ZiminF37.L4.Balance

open ZiminF37 ZiminF37.L3 ZiminF37.L4

-- Uses the maximum payment of 8 instead of the actual payment of 6 for gfedabca at k = 7.
example : rowPay [6, 5, 4, 3, 0, 1, 2, 0] 2 = 8 := by decide +kernel
