import ZiminF37.L4.Balance

open ZiminF37 ZiminF37.L3 ZiminF37.L4

-- Uses c instead of b + c for fabccdea at k = 6.
example : rowPay [5, 0, 1, 2, 2, 3, 4, 0] 4 = 1 := by decide +kernel
