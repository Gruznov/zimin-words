import ZiminF38.L5.Final
open ZiminF38 ZiminF38.L4 ZiminF38.L5

example (w : List (Fin 8)) (hw : Free 3 w) :
    rowPay w 1 ≤ 4536 ∧ rowPay w 2 ≤ 44352 ∧ rowPay w 3 ≤ 342720 ∧
    rowPay w 4 ≤ 2042880 ∧ rowPay w 5 ≤ 8709120 ∧ rowPay w 7 ≤ 46448640 := by
  have h := row_bounds w hw
  exact ⟨h.one, h.two, h.three, h.four, h.five, h.seven⟩

example (w : List (Fin 8)) (hw : Free 3 w) :
    3 * (w.length : Int) + H w ≤ 57592728 + rowPay w 6 := (row_bounds w hw).balance

example : ∀ w : List (Fin 8), w.length = 30809737 → Contains 3 w := coarse_upper
example : MorphicUnavoidableAt 30809737 := (unavoidableAt_iff_morphic _).mp coarse_upper

#check (row_bounds : ∀ w : List (Fin 8), Free 3 w → RowBounds w)
#print axioms ZiminF38.L5.row_bounds
#print axioms ZiminF38.L5.six_remains
#print axioms ZiminF38.L5.coarse_upper
