import ZiminF37.L3.Final

open ZiminF37 ZiminF37.L3

example {w : List (Fin 7)} (hw : Free 3 w) {r : Run} (hr : MaxRun w r) :
    r.size ≤ 5 :=
  (cut_scan_chains w hw).runBound r hr
