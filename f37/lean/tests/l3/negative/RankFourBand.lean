import ZiminF37.L3.Final

open ZiminF37 ZiminF37.L3

example {rs : List Run} {i lo hi : Nat} (hc : MaximalRankAt (steps rs) 4 i lo hi) :
    (rankFourBand rs lo hi).length = (hi+1-lo)+2 :=
  (rank_four_windows hc).2.1
