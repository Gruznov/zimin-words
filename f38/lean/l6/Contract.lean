import ZiminF38.L6.Final
open ZiminF38 ZiminF38.L3 ZiminF38.L4 ZiminF38.L5 ZiminF38.L6

example {w : List (Fin 8)} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 6) :
    14 * chainPay w k ≤ ∑ m ∈ used w k, (14 * beta 6 m + premium m) := six_chain hw hk

example {w : List (Fin 8)} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 6) :
    14 * (∑ a ∈ members w k, pay w a) ≤ ∑ m ∈ used w k, chargeBudget m := six_chain hw hk

example {w : List (Fin 8)} {k : ChainId} (t : Track w k) (hw : Free 3 w)
    (h : Twice w k) : span k = 14 ∨ 28 ≤ span k := t.classify hw h

example {w : List (Fin 8)} {k : ChainId} (t : Track w k) (hw : Free 3 w)
    (h : Twice w k) (n : span k = 14) :
    7 * t.ends ≤ ∑ m ∈ used w k, premium m := t.critical hw h n

#check six_chain
#print axioms ZiminF38.L6.six_chain
#print axioms ZiminF38.L6.cover
#print axioms ZiminF38.L6.budget_nonneg
