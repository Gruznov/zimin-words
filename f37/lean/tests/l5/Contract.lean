import ZiminF37.L5.Final

/-! Check the exact input and output types against L1 and the actual L3/L4 objects. -/
open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L5

#check (lower_package : ∀ w : List (Fin 7), Free 3 w → LowerRows w)
#check (lower_rows : ∀ w : List (Fin 7), Free 3 w →
  rowPay w 1 ≤ 966 ∧ rowPay w 2 ≤ 7560 ∧ rowPay w 3 ≤ 43680 ∧ rowPay w 4 ≤ 181440)
#check (five_remains : ∀ w : List (Fin 7), Free 3 w →
  (w.length : Int) + H w ≤ 1201452 + rowPay w 5 ∧ (w.length : Int) ≤ 1201452 + rowPay w 5)
#print axioms ZiminF37.L5.lower_package
#print axioms ZiminF37.L5.lower_rows
#print axioms ZiminF37.L5.compensation
#print axioms ZiminF37.L5.five_remains
#print axioms ZiminF37.L5.one_scan_length

variable (w : List (Fin 7)) (hw : Free 3 w)
include hw

example : ∀ (r : Nat) (k : ChainId) (g : Charge), k ∈ chains w r → g ∈ members w k →
    g.runId = k.first →
    (∑ m ∈ used w k, beta r m) - chainPay w k =
      (beta r (key g) - pay g) + (∑ m ∈ (used w k).erase (key g), (beta r m - alpha r m)) -
        ∑ m ∈ doubled w k, alpha r m := (lower_package w hw).residueEq
example : ∀ (r : Nat) (k : ChainId) (m : Mark), k ∈ chains w r →
    1 < multiplicity w k m → r + 1 ≤ (used w k).card := (lower_package w hw).periodDistinct
example : ∀ (k : ChainId) (a b : Charge) (j : Nat), a ∈ members w k → b ∈ members w k →
    b.runId = a.runId + 1 → j + 1 < k.rank → width (key b) j = width (key a) (j + 1) :=
  (lower_package w hw).overlap
example : ∀ r, 1 ≤ r ∧ r ≤ 4 → ∀ k ∈ chains w r, chainPay w k ≤ ∑ m ∈ used w k, beta r m :=
  fun _ hr _ hk => chain_budget hw hr hk
example : ∀ k ∈ chains w 1, (doubled w k).Nonempty →
    chainPay w k + 6 ≤ ∑ m ∈ used w k, beta 1 m := (lower_package w hw).strictOne
example : ∀ k ∈ chains w 2, (doubled w k).Nonempty →
    chainPay w k + 8 ≤ ∑ m ∈ used w k, beta 2 m := (lower_package w hw).strictTwo
example : ∀ k ∈ chains w 3, (doubled w k).Nonempty →
    chainPay w k + 4 ≤ ∑ m ∈ used w k, beta 3 m := (lower_package w hw).strictThree
example : ∀ (k : ChainId) (g : Charge), k ∈ chains w 4 → g ∈ members w k →
    g.runId = k.first → multiplicity w k (key g) = 1 →
    0 ≤ beta 4 (key g) - pay g ∧ beta 4 (key g) - pay g ≤ (∑ m ∈ used w k, beta 4 m) - chainPay w k :=
  (lower_package w hw).fourSingle
example : ∀ (k : ChainId) (g : Charge), k ∈ chains w 4 → g ∈ members w k →
    g.runId = k.first → multiplicity w k (key g) = 2 →
    0 ≤ (∑ m ∈ used w k, beta 4 m) - chainPay w k := (lower_package w hw).fourDouble
example : ∀ (k : ChainId) (g : Charge), k ∈ chains w 4 → g ∈ members w k →
    g.runId = k.first → 1 < multiplicity w k (key g) → Compensates w k g :=
  (lower_package w hw).compensate
example : ∀ r, ∑ k ∈ chains w r, ∑ m ∈ used w k, beta r m ≤ ∑ m ∈ marks r, beta r m :=
  fun r => sum_used_le hw r (beta r) (fun m _ => beta_nonneg r m)
example : rowPay w 1 ≤ 966 := (lower_package w hw).rowOne
example : rowPay w 2 ≤ 7560 := (lower_package w hw).rowTwo
example : rowPay w 3 ≤ 43680 := (lower_package w hw).rowThree
example : rowPay w 4 ≤ 181440 := (lower_package w hw).rowFour
example : (w.length : Int) + H w ≤ 1201452 + rowPay w 5 := (lower_package w hw).balanceFive
example : (w.length : Int) ≤ 1201452 + rowPay w 5 := (lower_package w hw).lengthFive
example : w.length ≤ 1927212 := one_scan_length hw
