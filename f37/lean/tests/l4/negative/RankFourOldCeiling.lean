import ZiminF37.L4.Balance

open ZiminF37 ZiminF37.L3 ZiminF37.L4

-- Uses b + c instead of a + b + c for gfabccdea at k = 7.
example : rowPay [6, 5, 0, 1, 2, 2, 3, 4, 0] 4 = 3 := by decide +kernel
