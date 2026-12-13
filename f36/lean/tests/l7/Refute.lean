import ZiminF36.L7.Final
import ZiminF36.CheckFree

/-! Controls outside the L7 import closure. The accepted L1 checker `free_of_checkFree` proves that
the control words are free; the L7 interface is applied to them, equality in the chain budget is shown
to be attained, and false strengthenings are refuted on free words. Compiled only after the clean L7
build and replay, in a separate object directory. -/

open ZiminF36 ZiminF36.L3 ZiminF36.L4 ZiminF36.L6 ZiminF36.L7

private def fabcdeaf : List Letter := [5, 0, 1, 2, 3, 4, 0, 5]
private def fabcddeabf : List Letter := [5, 0, 1, 2, 3, 3, 4, 0, 1, 5]
private def fabccdeeaabcf : List Letter := [5, 0, 1, 2, 2, 3, 4, 4, 0, 0, 1, 2, 5]
private def abcdeabcdea : List Letter := [0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0]
private def fabcdeabcdeabcdef : List Letter := [5, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 0, 1, 2, 3, 4, 5]
private def fabccdeabccdeabccdef : List Letter :=
  [5, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 0, 1, 2, 2, 3, 4, 5]
private def faabbcc : List Letter :=
  [5, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5]
private def abccdeaaafbcdef : List Letter := [0, 1, 2, 2, 3, 4, 0, 0, 0, 5, 1, 2, 3, 4, 5]

theorem fabcdeaf_free : Free 3 fabcdeaf := free_of_checkFree (by decide +kernel)
theorem fabcddeabf_free : Free 3 fabcddeabf := free_of_checkFree (by decide +kernel)
theorem fabccdeeaabcf_free : Free 3 fabccdeeaabcf := free_of_checkFree (by decide +kernel)
theorem abcdeabcdea_free : Free 3 abcdeabcdea := free_of_checkFree (by decide +kernel)
theorem fabcdeabcdeabcdef_free : Free 3 fabcdeabcdeabcdef := free_of_checkFree (by decide +kernel)
theorem fabccdeabccdeabccdef_free : Free 3 fabccdeabccdeabccdef := free_of_checkFree (by decide +kernel)
theorem faabbcc_free : Free 3 faabbcc := free_of_checkFree (by decide +kernel)
theorem abccdeaaafbcdef_free : Free 3 abccdeaaafbcdef := free_of_checkFree (by decide +kernel)

/-- Equality in the chain budget is attained on real chains of free words: `f (abccde)³ f` with
`5Q = 140` and `f (aabbccddee)³ f` with `5Q = 220`; the proved bound applies to the same chains. -/
theorem budget_equality :
    (∃ k ∈ chains fabccdeabccdeabccdef 4, 5 * pairPay fabccdeabccdeabccdef k = 140 ∧
      ∑ m ∈ used fabccdeabccdeabccdef k, pairBudget m = 140 ∧
      5 * pairPay fabccdeabccdeabccdef k ≤ ∑ m ∈ used fabccdeabccdeabccdef k, pairBudget m) ∧
    (∃ k ∈ chains faabbcc 4, 5 * pairPay faabbcc k = 220 ∧ ∑ m ∈ used faabbcc k, pairBudget m = 220 ∧
      5 * pairPay faabbcc k ≤ ∑ m ∈ used faabbcc k, pairBudget m) := by
  have e6 : ∃ k ∈ chains fabccdeabccdeabccdef 4, 5 * pairPay fabccdeabccdeabccdef k = 140 ∧
      ∑ m ∈ used fabccdeabccdeabccdef k, pairBudget m = 140 := by decide +kernel
  have e7 : ∃ k ∈ chains faabbcc 4, 5 * pairPay faabbcc k = 220 ∧
      ∑ m ∈ used faabbcc k, pairBudget m = 220 := by decide +kernel
  obtain ⟨k, hk, a, b⟩ := e6
  obtain ⟨l, hl, c, d⟩ := e7
  exact ⟨⟨k, hk, a, b, chain_pair_budget fabccdeabccdeabccdef_free hk⟩,
    ⟨l, hl, c, d, chain_pair_budget faabbcc_free hl⟩⟩

/-- A. Lowering the premium from 4 to 3 is false: on `f (abccde)³ f`, `140 ≤ 135` fails. -/
theorem small_premium_false :
    ¬ ∀ w : List Letter, Free 3 w → ∀ k ∈ chains w 4,
      5 * pairPay w k ≤ ∑ m ∈ used w k, (10 * beta 4 m + 3) := by
  intro h
  have ex : ∃ k ∈ chains fabccdeabccdeabccdef 4, 5 * pairPay fabccdeabccdeabccdef k = 140 ∧
      ∑ m ∈ used fabccdeabccdeabccdef k, (10 * beta 4 m + 3) = 135 := by decide +kernel
  obtain ⟨k, hk, a, b⟩ := ex
  have := h _ fabccdeabccdeabccdef_free k hk
  omega

/-- B. Strict inequality for every chain is false: both equality words attain the budget. -/
theorem strict_budget_false :
    ¬ ∀ w : List Letter, Free 3 w → ∀ k ∈ chains w 4, 5 * pairPay w k < ∑ m ∈ used w k, pairBudget m := by
  intro h
  obtain ⟨⟨k, hk, a, b, -⟩, -⟩ := budget_equality
  have := h _ fabccdeabccdeabccdef_free k hk
  omega

/-- C. Without the premiums the bound is false: on `f (abccde)³ f`, `Q = 28 > 24 = 2 Σ B`. -/
theorem no_premium_false :
    ¬ ∀ w : List Letter, Free 3 w → ∀ k ∈ chains w 4, pairPay w k ≤ 2 * ∑ m ∈ used w k, beta 4 m := by
  intro h
  have ex : ∃ k ∈ chains fabccdeabccdeabccdef 4, pairPay fabccdeabccdeabccdef k = 28 ∧
      ∑ m ∈ used fabccdeabccdeabccdef k, beta 4 m = 12 := by decide +kernel
  obtain ⟨k, hk, a, b⟩ := ex
  have := h _ fabccdeabccdeabccdef_free k hk
  omega

/-- D. A repeat does not force six labels: `abcdeabcdea` doubles its first label with `F = 5`. -/
theorem repeat_six_false :
    ¬ ∀ w : List Letter, Free 3 w → ∀ k ∈ chains w 4, ∀ m, 1 < multiplicity w k m → 6 ≤ (used w k).card := by
  intro h
  have ex : ∃ k ∈ chains abcdeabcdea 4, ∃ m ∈ used abcdeabcdea k, 1 < multiplicity abcdeabcdea k m ∧
      (used abcdeabcdea k).card = 5 := by decide +kernel
  obtain ⟨k, hk, m, -, rep, card⟩ := ex
  have := h _ abcdeabcdea_free k hk m rep
  omega

/-- E. The two bonuses can add up to 4: `fabccdeeaabcf` has `u = v = 2`. -/
theorem bonus_three_false :
    ¬ ∀ w : List Letter, Free 3 w → ∀ k ∈ chains w 4,
      entryBonus w k + entryBonus w.reverse (opposite w k) ≤ 3 := by
  intro h
  have ex : ∃ k ∈ chains fabccdeeaabcf 4, entryBonus fabccdeeaabcf k = 2 ∧
      entryBonus fabccdeeaabcf.reverse (opposite fabccdeeaabcf k) = 2 := by decide +kernel
  obtain ⟨k, hk, a, b⟩ := ex
  have := h _ fabccdeeaabcf_free k hk
  omega

/-- F. The paired payment needs the multiplicities: on `f (abccde)³ f`, `Q = 28` but
`Σ B + u + v = 16`. -/
theorem no_multiplicity_false :
    ¬ ∀ w : List Letter, Free 3 w → ∀ k ∈ chains w 4,
      pairPay w k = (∑ m ∈ used w k, beta 4 m) + entryBonus w k + entryBonus w.reverse (opposite w k) := by
  intro h
  have ex : ∃ k ∈ chains fabccdeabccdeabccdef 4, pairPay fabccdeabccdeabccdef k = 28 ∧
      (∑ m ∈ used fabccdeabccdeabccdef k, beta 4 m) = 12 ∧ entryBonus fabccdeabccdeabccdef k = 2 ∧
      entryBonus fabccdeabccdeabccdef.reverse (opposite fabccdeabccdeabccdef k) = 2 := by decide +kernel
  obtain ⟨k, hk, a, b, c, d⟩ := ex
  have := h _ fabccdeabccdeabccdef_free k hk
  omega

/-- The coordinator's control words with the interface: both rows four and the final bound. -/
theorem control_rows :
    rowPay fabcdeaf 4 + rowPay fabcdeaf.reverse 4 = 4 ∧
      rowPay fabcddeabf 4 + rowPay fabcddeabf.reverse 4 = 8 ∧
      rowPay fabccdeeaabcf 4 + rowPay fabccdeeaabcf.reverse 4 = 14 ∧
      rowPay abcdeabcdea 4 + rowPay abcdeabcdea.reverse 4 = 12 ∧
      rowPay fabcdeabcdeabcdef 4 + rowPay fabcdeabcdeabcdef.reverse 4 = 22 ∧
      rowPay fabccdeabccdeabccdef 4 + rowPay fabccdeabccdeabccdef.reverse 4 = 28 ∧
      rowPay faabbcc 4 + rowPay faabbcc.reverse 4 = 44 ∧
      rowPay abccdeaaafbcdef 4 + rowPay abccdeaaafbcdef.reverse 4 = 6 ∧
      rowPay faabbcc 4 + rowPay faabbcc.reverse 4 ≤ 78336 ∧ faabbcc.length ≤ 125274 := by
  have rows : rowPay fabcdeaf 4 + rowPay fabcdeaf.reverse 4 = 4 ∧
      rowPay fabcddeabf 4 + rowPay fabcddeabf.reverse 4 = 8 ∧
      rowPay fabccdeeaabcf 4 + rowPay fabccdeeaabcf.reverse 4 = 14 ∧
      rowPay abcdeabcdea 4 + rowPay abcdeabcdea.reverse 4 = 12 ∧
      rowPay fabcdeabcdeabcdef 4 + rowPay fabcdeabcdeabcdef.reverse 4 = 22 ∧
      rowPay fabccdeabccdeabccdef 4 + rowPay fabccdeabccdeabccdef.reverse 4 = 28 ∧
      rowPay faabbcc 4 + rowPay faabbcc.reverse 4 = 44 ∧
      rowPay abccdeaaafbcdef 4 + rowPay abccdeaaafbcdef.reverse 4 = 6 := by
    decide +kernel
  exact ⟨rows.1, rows.2.1, rows.2.2.1, rows.2.2.2.1, rows.2.2.2.2.1, rows.2.2.2.2.2.1,
    rows.2.2.2.2.2.2.1, rows.2.2.2.2.2.2.2, (upper_package faabbcc faabbcc_free).rowFourPair,
    ZiminF36.upper_bound faabbcc faabbcc_free⟩

#print axioms budget_equality
#print axioms small_premium_false
#print axioms strict_budget_false
#print axioms no_premium_false
#print axioms repeat_six_false
#print axioms bonus_three_false
#print axioms no_multiplicity_false
#print axioms control_rows
