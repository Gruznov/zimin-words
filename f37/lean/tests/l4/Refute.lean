import ZiminF37.L4.Final
import ZiminF37.CheckFree

/-! Real counterexamples to stronger, incorrect payment rules. -/
namespace ZiminF37.L4Tests
open L3 L4

private def four : List Letter := [6,5,0,1,2,2,3,4,0]
private def five : List Letter := [6,0,1,2,2,3,4,5,0]
private def six : List Letter := [0,1,2,3,3,4,5,6,0]

theorem four_can_exceed_bc :
    ¬ ∀ w : List Letter, Free 3 w → ∀ a ∈ scan w, a.internal.length = 4 →
      pay a ≤ width (key a) 1 + width (key a) 2 := by
  intro h
  have hw : Free 3 four := free_of_checkFree (by decide +kernel)
  have ex : ∃ a ∈ scan four, a.internal.length = 4 ∧
      width (key a) 1 + width (key a) 2 < pay a := by decide +kernel
  obtain ⟨a, ha, hr, hp⟩ := ex
  exact (not_lt_of_ge (h _ hw a ha hr)) hp

theorem five_can_exceed_c :
    ¬ ∀ w : List Letter, Free 3 w → ∀ a ∈ scan w, a.internal.length = 5 →
      pay a = width (key a) 2 := by
  intro h
  have hw : Free 3 five := free_of_checkFree (by decide +kernel)
  have ex : ∃ a ∈ scan five, a.internal.length = 5 ∧ pay a ≠ width (key a) 2 := by decide +kernel
  obtain ⟨a, ha, hr, hp⟩ := ex
  exact hp (h _ hw a ha hr)

theorem six_reversal_changes_payment :
    ¬ ∀ w : List Letter, Free 3 w → Free 3 w.reverse → rowPay w 6 = rowPay w.reverse 6 := by
  intro h
  have hw : Free 3 six := free_of_checkFree (by decide +kernel)
  have hr : Free 3 six.reverse := free_of_checkFree (by decide +kernel)
  have ne : rowPay six 6 ≠ rowPay six.reverse 6 := by decide +kernel
  exact ne (h _ hw hr)

#print axioms four_can_exceed_bc
#print axioms five_can_exceed_c
#print axioms six_reversal_changes_payment
end ZiminF37.L4Tests
