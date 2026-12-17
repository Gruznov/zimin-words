import ZiminF37.L4.Balance

open ZiminF37 ZiminF37.L3 ZiminF37.L4

-- Sets the third internal length in abcddefga to 1 instead of 2.
example : rowPay [0, 1, 2, 3, 3, 4, 5, 6, 0] 6 = 1 := by decide +kernel
