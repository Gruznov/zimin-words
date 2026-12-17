import ZiminF37.L7.Table

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

private def tight : List Letter := [6,0,1,2,2,3,3,4,5,0,1,2,2,3,3,4,5,0,1,2,2,3,3,4,5,6]
private def dk : ChainId := ⟨0,5,7,18⟩

-- Pays the premium once per return instead of once per distinct mark.
example : ((marksIn tight dk).map premium).sum = ∑ m ∈ used tight dk, premium m := by
  decide +kernel
