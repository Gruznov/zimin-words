import ZiminF37.L6.Final
import ZiminF37.CheckFree

/-! Free words distinguishing the entry rules, the upper estimate and its sharp endpoint. -/
namespace ZiminF37.L6Tests
open L3 L4 L6

private def one : List Letter := [6,0,1,2,3,4,5,0]
private def cut : List Letter := [0,0,0,1,2,3,4,5,0]
private def tight : List Letter := [6,0,1,2,2,3,3,4,4,5,0,6]

theorem tails_differ :
    ∃ w : List Letter, Free 3 w ∧ ∃ k ∈ chains w 5,
      (read w k 0).before.length ≠ (read w.reverse (opposite w k) 0).before.length ∧
        entryBonus w k ≠ entryBonus w.reverse (opposite w k) :=
  ⟨one, free_of_checkFree (by decide +kernel), by decide +kernel⟩

theorem scaled_strict :
    ∃ w : List Letter, Free 3 w ∧ ∃ k ∈ chains w 5,
      6 * pairPay w k < (∑ a ∈ members w k, phaseWeight (key a)) + endWeight w k :=
  ⟨cut, free_of_checkFree (by decide +kernel), by decide +kernel⟩

theorem endpoint_sharp :
    ∃ w : List Letter, Free 3 w ∧ ∃ k ∈ chains w 5, countSteps k = 1 ∧ endWeight w k = 24 ∧
      6 * pairPay w k = (∑ a ∈ members w k, phaseWeight (key a)) + endWeight w k :=
  ⟨tight, free_of_checkFree (by decide +kernel), by decide +kernel⟩

#print axioms tails_differ
#print axioms scaled_strict
#print axioms endpoint_sharp
end ZiminF37.L6Tests
