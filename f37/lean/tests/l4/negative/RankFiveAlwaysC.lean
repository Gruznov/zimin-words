import ZiminF37.L4.Balance

open ZiminF37 ZiminF37.L3 ZiminF37.L4

-- Omits the entry bonus b for gabccdefa at k = 7.
example : rowPay [6, 0, 1, 2, 2, 3, 4, 5, 0] 5 = 1 := by decide +kernel
