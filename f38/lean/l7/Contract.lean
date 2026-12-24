import ZiminF38.L7.Final
open ZiminF38 ZiminF38.L3 ZiminF38.L4 ZiminF38.L5 ZiminF38.L6 ZiminF38.L7

example : Nonempty (((Fin 7 ↪ Fin 8) × Fin 64) ≃ ↥(marks 6)) := ⟨labelEquiv⟩
example : (marks 6).card = 2580480 := labels_card
example : ∑ m ∈ marks 6, (14 * beta 6 m + premium m) = 352719360 := budget_total
example {w : List (Fin 8)} (hw : Free 3 w) : rowPay w 6 ≤ 25194240 := row_6 hw
example {w : List (Fin 8)} (hw : Free 3 w) : 3 * (w.length : Int) + H w ≤ 82786968 :=
  L7.balance hw
example (w : List (Fin 8)) (hw : ¬ Contains 3 w) : w.length ≤ 27595656 := upper_bound w hw
example : ∀ w : List (Fin 8), w.length = 27595657 → Contains 3 w := L7.unavoidable
example : MorphicUnavoidableAt 27595657 := (unavoidableAt_iff_morphic _).mp L7.unavoidable
example (w : List (Fin 8)) (len : w.length = 27595657) :
    ∃ A B C : List (Fin 8), A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧
      Factor (A ++ B ++ A ++ C ++ A ++ B ++ A) w :=
  (contains_iff_explicit w).mp (L7.unavoidable w len)

#check ZiminF38.upper_bound
#print axioms ZiminF38.upper_bound
#print axioms ZiminF38.L7.row_6
#print axioms ZiminF38.L7.budget_total
#print axioms ZiminF38.L7.unavoidable
