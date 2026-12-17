import ZiminF37.L4.Balance

open ZiminF37 ZiminF37.L3 ZiminF37.L4

-- Pays the entry bonus again on the second return in gabccdefab, giving 5 instead of 4.
example : rowPay [6, 0, 1, 2, 2, 3, 4, 5, 0, 1] 5 = 5 := by decide +kernel
