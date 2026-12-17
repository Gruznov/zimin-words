import ZiminF37.L4.Balance

open ZiminF37 ZiminF37.L3 ZiminF37.L4

-- Sets the loss from extending a to ab to zero instead of one.
example : slackLoss [0, 1] = 0 := by decide +kernel
