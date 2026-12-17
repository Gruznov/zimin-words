import ZiminF37.L7.Table

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

private def old : List Letter := [6,0,1,2,3,4,5,0,1,2,3,4,5,0,1,2,3,4,5]
private def dk : ChainId := ⟨0,5,7,18⟩

-- Applies the one-sided budget for lower ranks to rank five.
example : chainPay old dk ≤ ∑ m ∈ used old dk, beta 5 m := by
  decide +kernel
