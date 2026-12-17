import ZiminF37.L4.Balance

open ZiminF37 ZiminF37.L3 ZiminF37.L4

-- Uses b + c instead of c for abccdea at k = 5.
example : rowPay [0, 1, 2, 2, 3, 4, 0] 4 = 3 := by decide +kernel
