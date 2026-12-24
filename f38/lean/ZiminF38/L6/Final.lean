import ZiminF38.L6.Budget

/-! # L6 · the complete local budget. No restriction on the length or multiplicities. -/
namespace ZiminF38.L6
open L3 L4 L5

theorem six_chain {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 6) :
    14 * chainPay w k ≤ ∑ m ∈ used w k, (14 * beta 6 m + premium m) := by
  obtain ⟨t⟩ := track_exists hk
  by_cases rep : (doubled w k).Nonempty
  · by_cases one : ∃ m ∈ used w k, multiplicity w k m = 1
    · exact t.mixed hw rep one
    · apply t.all_double hw
      intro m hm
      have := mult_pos hm
      have := mult_le hw k m
      have ne : multiplicity w k m ≠ 1 := fun e => one ⟨m,hm,e⟩
      omega
  · have := t.singletons hw rep
    have := premium_floor hk
    rw [Finset.sum_add_distrib, ← Finset.mul_sum]
    omega

/-- Interface for a nonnegative sum over legal marks. -/
theorem budget_nonneg (m : Mark) (hm : m ∈ marks 6) : 0 ≤ chargeBudget m := by
  have p := premium_min hm
  have a := width_nonneg m 1
  have b := width_nonneg m 2
  have c := width_nonneg m 3
  have d := width_nonneg m 4
  rw [chargeBudget, beta_eq, B, C]
  omega

end ZiminF38.L6
