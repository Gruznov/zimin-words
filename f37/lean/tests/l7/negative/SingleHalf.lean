import ZiminF37.L7.Table

open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

private def cut : List Letter := [0,0,0,1,2,3,4,4,5,5,0]
private def ck : ChainId := ⟨1,5,6,6⟩

-- Halves the end weight of the only mark.
example : 2 * endWeight cut ck = phaseWeight (key (read cut ck 0)) := by
  decide +kernel
