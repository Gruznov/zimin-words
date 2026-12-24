import ZiminF38.L5.Account

/-!
# L5 · a common margin argument for ranks one through five

If there is a repeat, at least r distinct keys besides the entry key
each save at least margin r, even when visited twice. One possible
second visit of the entry costs at most six. For r=5 the margin is
e₁ + 2e₂ + e₃ − e₅ ≥ 2. No periodicity of the width sequence is needed.
-/

namespace ZiminF38.L5
open L3 L4

theorem small_chain {w : List Letter} (hw : Free 3 w) {k : ChainId} {r : Nat}
    (hr : 1 ≤ r ∧ r ≤ 5) (hk : k ∈ chains w r) :
    chainPay w k ≤ ∑ m ∈ used w k, beta r m ∧
    ((doubled w k).Nonempty →
     chainPay w k + ((r : Int) * margin r - 6) ≤ ∑ m ∈ used w k, beta r m) := by
  obtain ⟨g, hg, ig⟩ := entry_exists hk
  let s := (used w k).erase (key g)
  have payLe : chainPay w k ≤ ∑ a ∈ members w k, allowance a :=
    Finset.sum_le_sum fun _ ha => pay_le_allowance (mem_members.mp ha).1
  have eq := residue hk hg ig
  change _ - _ = (∑ m ∈ s, (beta r m - multiplicity w k m * alpha r m)) - _ at eq
  have bounds (m : Mark) (hm : m ∈ s) :
      margin r ≤ beta r m - multiplicity w k m * alpha r m := by
    obtain ⟨ha, _, h⟩ := small_prices hr (used_legal hk (Finset.mem_of_mem_erase hm))
    have h' := mul_le_mul_of_nonneg_right (mult_le hw k m) ha
    omega
  have lower := Finset.card_nsmul_le_sum s
    (fun m => beta r m - multiplicity w k m * alpha r m) (margin r) bounds
  rw [nsmul_eq_mul] at lower
  obtain ⟨pos, gain⟩ := margin_facts hr
  have base := mul_nonneg (Int.natCast_nonneg s.card) pos
  have card : s.card + 1 = (used w k).card := Finset.card_erase_add_one (mem_used hg)
  have first := small_prices hr (used_legal hk (mem_used hg))
  have hi := mult_le hw k (key g)
  have debit := mul_le_mul_of_nonneg_right
    (show multiplicity w k (key g) - 1 ≤ 1 by omega) first.1
  rw [one_mul] at debit
  by_cases rep : (doubled w k).Nonempty
  · have size := repeat_distinct hw hk rep
    have enough := mul_le_mul_of_nonneg_right (show (r : Int) ≤ s.card by omega) pos
    exact ⟨by omega, fun _ => by omega⟩
  · have n := mult_pos (mem_used hg)
    have one : multiplicity w k (key g) = 1 := by
      by_contra h
      exact rep ((doubled_nonempty hw).mpr ⟨key g, mem_used hg, by omega⟩)
    rw [one, sub_self, zero_mul] at eq
    exact ⟨by omega, fun h => (rep h).elim⟩

theorem seven_chain {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 7) :
    chainPay w k ≤ ∑ m ∈ used w k, 2 * beta 7 m := by
  obtain ⟨g, hg, ig⟩ := entry_exists hk
  have h := chain_le_split hk hg ig
  rw [(seven_price (key g)).2, sub_self, add_zero] at h
  refine h.trans (Finset.sum_le_sum fun m _ => ?_)
  rw [(seven_price m).2]
  exact mul_le_mul_of_nonneg_right (mult_le hw k m) (seven_price m).1



/-- Fallback for the untreated row. Reserve both prices for every
label, regardless of which label enters. No cube or premium estimate. -/
theorem six_coarse {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 6) :
    chainPay w k ≤ ∑ m ∈ used w k, (beta 6 m + alpha 6 m) := by
  obtain ⟨g, hg, ig⟩ := entry_exists hk
  have h := chain_le_split hk hg ig
  have pos (m : Mark) : 0 ≤ alpha 6 m ∧ 0 ≤ beta 6 m - alpha 6 m := by
    have a := width_nonneg m 1
    have b := width_nonneg m 2
    have c := width_nonneg m 3
    have d := width_nonneg m 4
    simp [alpha, beta, firstPrice, laterPrice]; omega
  have bound : (∑ m ∈ used w k, multiplicity w k m * alpha 6 m) ≤
      ∑ m ∈ used w k, 2 * alpha 6 m :=
    Finset.sum_le_sum fun m _ => mul_le_mul_of_nonneg_right (mult_le hw k m) (pos m).1
  have extra := Finset.single_le_sum (f := fun m => beta 6 m - alpha 6 m)
    (fun m _ => (pos m).2) (mem_used hg)
  simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum] at extra bound ⊢
  omega

end ZiminF38.L5
