import ZiminF37.L4.RankSix
import Mathlib.Tactic.Linarith

/-!
# L4 · the ordinary bound `α + β` per concrete label (integration control)

All actual charges of one concrete label `m` pay at most `α(m) + β(m)` together
(`label_pay_le`): there are at most two of them, and only the first return of a chain pays more
than `α`, by at most `β − α`; two charges of one label lie in one chain `p` returns apart, so at
most one of them is a chain entry. Summing over the concrete labels of each rank gives
`P_r ≤ 1092, 8820, 53760, 241920, 725760, 967680` and, with `H ≥ 0`, `|w| ≤ 1999158` for every free word.
This control is not used by the later stages.
-/

namespace ZiminF37.L4
open L3

theorem alpha_nonneg (r : Nat) (m : Mark) : 0 ≤ alpha r m := by
  have := width_nonneg m 0; have := width_nonneg m 1; have := width_nonneg m 2
  unfold alpha
  split <;> omega

theorem beta_nonneg (r : Nat) (m : Mark) : 0 ≤ beta r m := by
  have := width_nonneg m 0; have := width_nonneg m 1; have := width_nonneg m 2
  unfold beta
  split <;> omega

theorem label_pay_le {w : List Letter} (hw : Free 3 w) (r : Nat) (m : Mark) :
    ∑ a ∈ fiber (row w r) m, pay a ≤ alpha r m + beta r m := by
  have mem : ∀ a ∈ fiber (row w r) m, a ∈ scan w ∧ a.internal.length = r ∧ key a = m := by
    intro a ha
    obtain ⟨ha, hk⟩ := Finset.mem_filter.mp ha
    obtain ⟨hs, hr⟩ := mem_row.mp ha
    exact ⟨hs, hr, hk⟩
  have hα := alpha_nonneg r m
  have hβ := beta_nonneg r m
  rcases (fiber (row w r) m).eq_empty_or_nonempty with he | ⟨a0, ha0⟩
  · rw [he, Finset.sum_empty]
    omega
  obtain ⟨s0, r0, k0⟩ := mem a0 ha0
  have p0 := price_facts s0
  rw [r0, k0] at p0
  have term : ∀ a ∈ fiber (row w r) m, pay a =
      alpha r m + if a.runId = a.chain.first then pay a - alpha r m else 0 := by
    intro a ha
    obtain ⟨hs, hr, hk⟩ := mem a ha
    by_cases e : a.runId = a.chain.first
    · simp [e]
    · have := pay_of_ne_first hs e
      rw [hr, hk] at this
      simp [e, this]
  rw [Finset.sum_congr rfl term, Finset.sum_add_distrib, Finset.sum_const, ← Finset.sum_filter]
  have hcard : (fiber (row w r) m).card ≤ 2 :=
    fiber_bound hw (Finset.filter_subset _ _ : row w r ⊆ actual w) m
  have hentry : ((fiber (row w r) m).filter (fun a => a.runId = a.chain.first)).card ≤ 1 := by
    apply Finset.card_le_one.mpr
    intro a ha b hb
    obtain ⟨ha, ea⟩ := Finset.mem_filter.mp ha
    obtain ⟨hb, eb⟩ := Finset.mem_filter.mp hb
    obtain ⟨sa, -, ka⟩ := mem a ha
    obtain ⟨sb, -, kb⟩ := mem b hb
    rcases key_repeat hw sa sb (ka.trans kb.symm) with h | ⟨hc, h | h⟩
    · exact h
    · rw [hc] at ea; omega
    · rw [hc] at ea; omega
  have hsum := Finset.sum_le_card_nsmul ((fiber (row w r) m).filter (fun a => a.runId = a.chain.first))
    (fun a => pay a - alpha r m) (beta r m - alpha r m) (by
      intro a ha
      obtain ⟨sa, ra, ka⟩ := mem a (Finset.mem_filter.mp ha).1
      have pa := price_facts sa
      rw [ra, ka] at pa
      show pay a - alpha r m ≤ beta r m - alpha r m
      linarith [pa.2.1])
  rw [nsmul_eq_mul] at hsum
  rw [nsmul_eq_mul]
  have c1 : ((fiber (row w r) m).card : Int) * alpha r m ≤ 2 * alpha r m :=
    mul_le_mul_of_nonneg_right (by exact_mod_cast hcard) hα
  have c2 : (((fiber (row w r) m).filter (fun a => a.runId = a.chain.first)).card : Int) *
      (beta r m - alpha r m) ≤ 1 * (beta r m - alpha r m) :=
    mul_le_mul_of_nonneg_right (by exact_mod_cast hentry) (by linarith [p0.1, p0.2.1])
  linarith

/-- `P_r ≤ Σ_{m ∈ marks r} (α + β)` for every free word. -/
theorem row_le {w : List Letter} (hw : Free 3 w) (r : Nat) :
    rowPay w r ≤ ∑ m ∈ marks r, (alpha r m + beta r m) := by
  unfold rowPay
  rw [← Finset.sum_fiberwise_of_maps_to (s := row w r) (t := (row w r).image key) (g := key)
    (fun a ha => Finset.mem_image_of_mem _ ha) pay]
  calc ∑ m ∈ (row w r).image key, ∑ a ∈ (row w r).filter (fun a => key a = m), pay a
      ≤ ∑ m ∈ (row w r).image key, (alpha r m + beta r m) :=
        Finset.sum_le_sum fun m _ => label_pay_le hw r m
    _ ≤ ∑ m ∈ marks r, (alpha r m + beta r m) := by
        apply Finset.sum_le_sum_of_subset_of_nonneg
        · intro m hm
          obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hm
          obtain ⟨hs, hr⟩ := mem_row.mp ha
          rw [← hr]
          exact key_mem hs
        · intro m _ _
          have := alpha_nonneg r m
          have := beta_nonneg r m
          omega

/-- The coarse integration control `|w| ≤ 126 + 1092 + 8820 + 53760 + 241920 + 725760 + 967680 = 1999158`. -/
theorem coarse_length_le {w : List Letter} (hw : Free 3 w) : w.length ≤ 1999158 := by
  have b := source_balance w
  have h := H_nonneg hw
  have r1 := (row_le hw 1).trans_eq ab_sum_one
  have r2 := (row_le hw 2).trans_eq ab_sum_two
  have r3 := (row_le hw 3).trans_eq ab_sum_three
  have r4 := (row_le hw 4).trans_eq ab_sum_four
  have r5 := (row_le hw 5).trans_eq ab_sum_five
  have r6 := (row_le hw 6).trans_eq ab_sum_six
  omega

end ZiminF37.L4
