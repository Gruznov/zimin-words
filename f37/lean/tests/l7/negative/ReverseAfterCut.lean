import ZiminF37.L7.Table

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

private def cut : List Letter := [0,0,0,1,2,3,4,4,5,5,0]
private def ck : ChainId := ⟨1,5,6,6⟩

-- Assumes that reversing a piece after a cut through a run of length three preserves the sum of the budgets.
example : (∑ m ∈ used cut ck, budget m) =
    ∑ m ∈ used cut.reverse (opposite cut ck), budget m := by
  decide +kernel
