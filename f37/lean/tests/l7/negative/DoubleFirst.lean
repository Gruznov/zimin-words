import ZiminF37.L7.Table

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

private def mixed : List Letter := [6,0,1,1,2,3,4,5,0,1,2,3,4,5,0,1,6]
private def mk : ChainId := ⟨0,5,7,14⟩

-- Assumes that the first mark must repeat whenever a later mark repeats.
example : multiplicity mixed mk (key (read mixed mk 0)) = 2 := by
  decide +kernel
