import ZiminF37.L3.Final

open ZiminF37 ZiminF37.L3

example {w : List (Fin 7)} {a : Charge} (ha : a ∈ scan w) (hr : a.internal.length = 5) :
    a.before.length = 6 :=
  charge_five_tail ha hr
