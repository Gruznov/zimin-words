import ZiminF37.L4.Balance

open ZiminF37 ZiminF37.L3 ZiminF37.L4

-- Uses the maximum payment of 11 instead of the actual payment of 8 for gfedcaba at k = 7.
example : rowPay [6, 5, 4, 3, 2, 0, 1, 0] 1 = 11 := by decide +kernel
