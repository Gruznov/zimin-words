import ZiminF37.L3.Final

open ZiminF37 ZiminF37.L3

example {w : List (Fin 7)} (hw : Free 3 w) {a : Charge} (ha : a ∈ scan w) :
    a.internal.length ≤ 5 :=
  ((cut_scan_chains w hw).scanSpec.occurrence a ha).2.2.1.2
