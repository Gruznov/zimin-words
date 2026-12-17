import ZiminF37.L7.Final
import ZiminF37.CheckFree

/-! The exact table can be tight where a flat premium of three fails. -/
namespace ZiminF37.L7Tests
open L3 L4 L6 L7

private def tight : List Letter := [6,0,1,2,2,3,3,4,5,0,1,2,2,3,3,4,5,0,1,2,2,3,3,4,5,6]
private def k : ChainId := ⟨0,5,7,18⟩

theorem tight_star : Free 3 tight ∧ k ∈ chains tight 5 ∧ countSteps k = 12 ∧
    (used tight k).card = 6 ∧ (∀ m ∈ used tight k, multiplicity tight k m = 2) ∧
    endWeight tight k = 24 ∧ (∑ m ∈ used tight k, premium m) = 24 ∧
    6 * pairPay tight k = 216 ∧ (∑ m ∈ used tight k, budget m) = 216 :=
  ⟨free_of_checkFree (by decide +kernel), by decide +kernel⟩

theorem flat_three_fails :
    ¬ ∀ w : List Letter, Free 3 w → ∀ c ∈ chains w 5,
      6 * pairPay w c ≤ ∑ m ∈ used w c, (2 * phaseWeight m + 3) := by
  intro h
  have E := h tight tight_star.1 k tight_star.2.1
  have F : (∑ m ∈ used tight k, (2 * phaseWeight m + 3)) < 6 * pairPay tight k := by decide +kernel
  exact (not_lt_of_ge E) F

theorem asymmetric_premium :
    ∃ w : List Letter, Free 3 w ∧ ∃ c ∈ chains w 5, ∃ m ∈ used w c, premium m ≠ premium (reflectMark m) :=
  ⟨[0,0,0,1,2,3,4,4,5,5,0], free_of_checkFree (by decide +kernel), by decide +kernel⟩

#print axioms tight_star
#print axioms flat_three_fails
#print axioms asymmetric_premium
end ZiminF37.L7Tests
