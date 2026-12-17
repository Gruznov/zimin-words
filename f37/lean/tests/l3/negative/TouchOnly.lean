import ZiminF37.L3.Final

open ZiminF37 ZiminF37.L3

example {w : List (Fin 7)} (hw : Free 3 w) {a b : Charge} (ha : a ∈ scan w) (hb : b ∈ scan w)
    (hs : a.start < b.start) (hm : a.label = b.label) :
    b.start = a.start + a.label.length :=
  ((cut_scan_chains w hw).repeats a ha b hb hs hm).1
