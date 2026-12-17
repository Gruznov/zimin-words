import ZiminF37.L4.Balance

open ZiminF37 ZiminF37.L3 ZiminF37.L4

-- Uses the six-letter payment of 3 instead of 4 for efgabcda at k = 7.
example : rowPay [4, 5, 6, 0, 1, 2, 3, 0] 3 = 3 := by decide +kernel
