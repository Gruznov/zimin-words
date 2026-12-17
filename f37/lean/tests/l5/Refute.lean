import ZiminF37.L5.Final
import ZiminF37.CheckFree

/-! Reject tempting strengthenings with free words over the original alphabet. -/
namespace ZiminF37.L5Tests
open L3 L4 L5

private def four : List Letter := [6,5,0,1,2,3,4,4,0,0,1,2,3,4,4,0]
private def five : List Letter := [6,0,1,2,3,4,5,0,1,2,3,4,5,0,1,2,3,4,5]
private def six : List Letter := [0,1,2,3,4,5,6,0,1,2,3,4,5,6,0]

/-- At rank four a single label can overdraw its own allowance. -/
theorem individual_beta_fails :
    ¬ ∀ w : List Letter, Free 3 w → ∀ a ∈ scan w, a.chain.rank = 4 →
      ∑ b ∈ fiber (row w 4) (key a), pay b ≤ beta 4 (key a) := by
  intro h
  have hw : Free 3 four := free_of_checkFree (by decide +kernel)
  have ex : ∃ a ∈ scan four, a.chain.rank = 4 ∧
      beta 4 (key a) < ∑ b ∈ fiber (row four 4) (key a), pay b := by decide +kernel
  obtain ⟨a, ha, hr, hp⟩ := ex
  exact (not_lt_of_ge (h _ hw a ha hr)) hp

/-- A rank-five chain with six doubled labels costs 13 against a budget of 12. -/
theorem chain_five_fails :
    ¬ ∀ w : List Letter, Free 3 w → ∀ a ∈ scan w, a.chain.rank = 5 →
      chainPay w a.chain ≤ ∑ m ∈ used w a.chain, beta 5 m := by
  intro h
  have hw : Free 3 five := free_of_checkFree (by decide +kernel)
  have ex : ∃ a ∈ scan five, a.chain.rank = 5 ∧
      (∑ m ∈ used five a.chain, beta 5 m) < chainPay five a.chain := by decide +kernel
  obtain ⟨a, ha, hr, hp⟩ := ex
  exact (not_lt_of_ge (h _ hw a ha hr)) hp

/-- The extension to rank six also fails, with 8 against 7. -/
theorem chain_six_fails :
    ¬ ∀ w : List Letter, Free 3 w → ∀ a ∈ scan w, a.chain.rank = 6 →
      chainPay w a.chain ≤ ∑ m ∈ used w a.chain, beta 6 m := by
  intro h
  have hw : Free 3 six := free_of_checkFree (by decide +kernel)
  have ex : ∃ a ∈ scan six, a.chain.rank = 6 ∧
      (∑ m ∈ used six a.chain, beta 6 m) < chainPay six a.chain := by decide +kernel
  obtain ⟨a, ha, hr, hp⟩ := ex
  exact (not_lt_of_ge (h _ hw a ha hr)) hp

#print axioms individual_beta_fails
#print axioms chain_five_fails
#print axioms chain_six_fails
end ZiminF37.L5Tests
