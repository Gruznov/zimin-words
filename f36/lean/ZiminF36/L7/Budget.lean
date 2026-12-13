import ZiminF36.L6.Final

/-!
# L7 · the paired budget of one rank-four chain

For a real forward chain `k ∈ chains w 4` with used labels `S = used w k`, `F = |S|`, and
`B(m) = b(m) + c(m) = width m 1 + width m 2 = beta 4 m`, L6 gives the exact paired payment
(`pair_pay_used`, `bonus_bounds`)

`Q = pairPay w k = Σ_{m ∈ S} mult(m)·B(m) + u + v`, `0 ≤ u ≤ b(first)`, `0 ≤ v ≤ c(last)`, `u + v ≤ 4`.

The scaled label budget is `pairBudget m = 10·B(m) + 4` (five times `2B + 4/5` of PROOF.md §4), and
`chain_pair_budget` proves `5Q ≤ Σ_{m ∈ S} pairBudget m` in `ℤ`:

* **no repeated label** (`budget_no_repeat`): every multiplicity is 1, the first and the last label are
  used labels (`ends_used`), so `u ≤ b(first) ≤ Σ b` and `v ≤ c(last) ≤ Σ c`, hence `Q ≤ 2 Σ B` and even
  `5Q + 4F ≤ Σ pairBudget`. A chain with one return has the same first and last label; the two
  bounds use its `b` and its `c`, so the case is included;
* **some repeated label** (`budget_repeat`): `F ≥ 5` by `L5.period_le_distinct` (the repeat may be any
  label, not necessarily the first), every multiplicity is at most 2 (`mult_le`), so
  `Σ mult·B ≤ 2 Σ B` and `5(u + v) ≤ 20 ≤ 4F`.

No division and no rational numbers are used.
-/

namespace ZiminF36.L7
open L3 L4 L6

/-- The scaled pair budget of a rank-four label: `10 (b + c) + 4`. -/
def pairBudget (m : Mark) : Int := 10 * beta 4 m + 4

theorem beta_four (m : Mark) : beta 4 m = width m 1 + width m 2 := by
  simp [beta]

theorem pairBudget_nonneg (m : Mark) : 0 ≤ pairBudget m := by
  have := beta_nonneg 4 m
  unfold pairBudget
  omega

/-- `Σ_{m ∈ s} (10 B(m) + 4) = 10 Σ_{m ∈ s} B(m) + 4 |s|`. -/
theorem budget_sum (s : Finset Mark) :
    ∑ m ∈ s, pairBudget m = 10 * ∑ m ∈ s, beta 4 m + 4 * (s.card : Int) := by
  rw [show (∑ m ∈ s, pairBudget m) = ∑ m ∈ s, (10 * beta 4 m + 4) from rfl, Finset.sum_add_distrib,
    ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul]
  ring

variable {w : List Letter} {k : ChainId}

/-- The labels of the first and of the last return of a rank-four chain are used labels. -/
theorem ends_used (hk : k ∈ chains w 4) :
    key (read w k 0) ∈ used w k ∧ key (read w k (countSteps k - 1)) ∈ used w k := by
  obtain ⟨B1, B2, B3⟩ := chain_bounds hk
  exact ⟨L5.mem_used (read_at hk (i := 0) (by unfold countSteps; omega)).1,
    L5.mem_used (read_at hk (i := countSteps k - 1) (by unfold countSteps; omega)).1⟩

private theorem beta_used (s : Finset Mark) :
    (∑ m ∈ s, beta 4 m) = ∑ m ∈ s, (width m 1 + width m 2) :=
  Finset.sum_congr rfl fun m _ => beta_four m

/-- **No repeated label.** Both bonuses are covered by the unused second copies of `b` and `c`:
`u ≤ b(first) ≤ Σ b`, `v ≤ c(last) ≤ Σ c`, so `Q ≤ 2 Σ B`; the premiums `4F` remain as margin. -/
theorem budget_no_repeat (hk : k ∈ chains w 4) (single : ∀ m ∈ used w k, multiplicity w k m = 1) :
    5 * pairPay w k + 4 * ((used w k).card : Int) ≤ ∑ m ∈ used w k, pairBudget m := by
  have P := pair_pay_used hk
  obtain ⟨u0, ub, v0, vc, uv⟩ := bonus_bounds hk
  obtain ⟨hf, hl⟩ := ends_used hk
  have M : (∑ m ∈ used w k, multiplicity w k m * (width m 1 + width m 2)) =
      ∑ m ∈ used w k, (width m 1 + width m 2) :=
    Finset.sum_congr rfl fun m hm => by rw [single m hm, one_mul]
  have Sb : width (key (read w k 0)) 1 ≤ ∑ m ∈ used w k, width m 1 :=
    Finset.single_le_sum (f := fun m => width m 1) (fun m _ => width_nonneg m 1) hf
  have Sc : width (key (read w k (countSteps k - 1))) 2 ≤ ∑ m ∈ used w k, width m 2 :=
    Finset.single_le_sum (f := fun m => width m 2) (fun m _ => width_nonneg m 2) hl
  have D : (∑ m ∈ used w k, (width m 1 + width m 2)) =
      ∑ m ∈ used w k, width m 1 + ∑ m ∈ used w k, width m 2 := Finset.sum_add_distrib
  have E := budget_sum (used w k)
  have Bs := beta_used (used w k)
  linarith

/-- **Some repeated label.** Then `F ≥ 5`, multiplicities are at most two, and the premiums
`4F ≥ 20 ≥ 5(u + v)` cover both bonuses. -/
theorem budget_repeat (hw : Free 3 w) (hk : k ∈ chains w 4) {m₀ : Mark}
    (rep : 1 < multiplicity w k m₀) :
    5 * pairPay w k ≤ ∑ m ∈ used w k, pairBudget m := by
  have F5 : 4 + 1 ≤ (used w k).card := L5.period_le_distinct hw hk rep
  have Fc : (5 : Int) ≤ (used w k).card := by omega
  have P := pair_pay_used hk
  obtain ⟨u0, ub, v0, vc, uv⟩ := bonus_bounds hk
  have M : (∑ m ∈ used w k, multiplicity w k m * (width m 1 + width m 2)) ≤
      ∑ m ∈ used w k, 2 * (width m 1 + width m 2) :=
    Finset.sum_le_sum fun m _ =>
      mul_le_mul_of_nonneg_right (mult_le hw k m) (add_nonneg (width_nonneg m 1) (width_nonneg m 2))
  have T : (∑ m ∈ used w k, 2 * (width m 1 + width m 2)) = 2 * ∑ m ∈ used w k, (width m 1 + width m 2) :=
    (Finset.mul_sum ..).symm
  have E := budget_sum (used w k)
  have Bs := beta_used (used w k)
  linarith

/-- In a rank-four chain with a repeated label there are at least five distinct labels. -/
theorem repeat_wide (hw : Free 3 w) (hk : k ∈ chains w 4) {m : Mark} (rep : 1 < multiplicity w k m) :
    5 ≤ (used w k).card := by
  have := L5.period_le_distinct hw hk rep
  omega

/-- **The paired budget of one chain.** For every actual rank-four chain of a free word,
`5 Q ≤ Σ_{m ∈ used w k} (10 (b(m) + c(m)) + 4)`. -/
theorem chain_pair_budget (hw : Free 3 w) (hk : k ∈ chains w 4) :
    5 * pairPay w k ≤ ∑ m ∈ used w k, pairBudget m := by
  by_cases h : ∃ m ∈ used w k, 1 < multiplicity w k m
  · obtain ⟨m, -, rep⟩ := h
    exact budget_repeat hw hk rep
  · push_neg at h
    have single : ∀ m ∈ used w k, multiplicity w k m = 1 := fun m hm =>
      le_antisymm (h m hm) (mult_pos hm)
    have N := budget_no_repeat hk single
    have : (0 : Int) ≤ 4 * ((used w k).card : Int) := by positivity
    linarith

end ZiminF36.L7
