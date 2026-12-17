import ZiminF37.L4.Balance

open ZiminF37 ZiminF37.L3 ZiminF37.L4

-- Equates the forward and reverse payments for abcddefga even though c ≠ d.
example : rowPay [0, 1, 2, 3, 3, 4, 5, 6, 0] 6 =
    rowPay [0, 1, 2, 3, 3, 4, 5, 6, 0].reverse 6 := by decide +kernel
