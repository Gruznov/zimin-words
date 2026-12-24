import ZiminF38.L4.Final

open ZiminF38 ZiminF38.L3 ZiminF38.L4

example (w : List (Fin 8)) (hw : Free 3 w) :
    3 * (w.length : Int) ≤
      480 + rowPay w 1 + rowPay w 2 + rowPay w 3 + rowPay w 4 +
      rowPay w 5 + rowPay w 6 + rowPay w 7 :=
  (length_balance w hw).total

example (w : List (Fin 8)) (hw : Free 3 w) :
    3 * (w.length : Int) + H w = 480 + ((scan w).map (pay w)).sum :=
  (length_balance w hw).balance

example (v : List Nat) (hl : v.length ≤ 8) (hs : ∀ x ∈ v, 1 ≤ x ∧ x ≤ 2) :
    0 ≤ D3 v ∧ D3 v ≤ 6 * (v.length : Int) :=
  D3_bounds v hl hs

example (w : List (Fin 8)) (hw : Free 3 w) (a : Charge) (ha : a ∈ scan w)
    (later : a.chain.first < a.runId) :
    (∃ old : Run, a.before = old :: a.internal) ∧ pay w a ≤ alpha3 (sizes a.internal) :=
  ⟨(length_balance w hw).later a ha later, ((length_balance w hw).prices a ha).2 later⟩

example (w : List (Fin 8)) (hw : Free 3 w) (a : Charge) (ha : a ∈ scan w) :
    pay w a ≤ beta3 (sizes a.internal) :=
  ((length_balance w hw).prices a ha).1

example (w : List (Fin 8)) (hw : Free 3 w) (J : Span) (hj : J ∈ pieces w)
    (s : Step) (hs : s ∈ steps (pieceRuns w J))
    (hf : s.transition = .first ∨ s.transition = .newLetter) :
    net s ≤ 0 := (length_balance w hw).fresh J hj s hs hf

#check (length_balance : ∀ w : List (Fin 8), Free 3 w → LengthBalance w)
#print axioms ZiminF38.L4.length_balance
#print axioms ZiminF38.L4.length_le_rows
