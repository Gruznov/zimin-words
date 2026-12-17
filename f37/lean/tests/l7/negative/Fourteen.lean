import ZiminF37.L7.Table

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

private def over : List Letter := [0,1,1,2,3,4,5,0,1,2,3,4,5,0,1,2,3,4,5,0,1]
private def ok : ChainId := ⟨0,5,6,19⟩

-- Infers from N = 14 and F = 7 alone that every mark occurs twice, without assuming avoidance.
example : ((members over ok).card = 14 ∧ (used over ok).card = 7) →
    ∀ m ∈ used over ok, multiplicity over ok m = 2 := by
  decide +kernel
