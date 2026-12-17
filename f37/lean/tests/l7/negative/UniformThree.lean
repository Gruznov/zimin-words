import ZiminF37.L7.Table

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

private def tight : List Letter := [6,0,1,2,2,3,3,4,5,0,1,2,2,3,3,4,5,0,1,2,2,3,3,4,5,6]
private def dk : ChainId := ⟨0,5,7,18⟩

-- Substitutes a uniform premium of 3 for the exact table.
example : 6 * pairPay tight dk ≤ ∑ m ∈ used tight dk, (2 * phaseWeight m + 3) := by
  decide +kernel
