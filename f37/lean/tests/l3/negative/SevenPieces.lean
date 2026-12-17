import ZiminF37.L3.Final

open ZiminF37 ZiminF37.L3

example {w : List (Fin 7)} (hw : Free 3 w) :
    (pieces w).length ≤ 7 :=
  (cut_scan_chains w hw).cutSpec.part_count
