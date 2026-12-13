import ZiminF36.L5.Account

/-!
# L5 · the budget of one maximal chain in ranks one, two and three

For every actual maximal chain `k` of rank `r ∈ {1, 2, 3}`:
`chainPay w k ≤ Σ_{m ∈ used w k} β_r(m)`.

**Ranks 1 and 2** (PROOF.md §3). In rank 1, `d = β − α = 8`; in rank 2, `d = 4 + a ≥ 5`; in both
`α ≤ 2`. By `gap_lower` the remainder is at least `δ (F − 1) − 2 |D|` with `|D| ≤ F`. Without a
doubled label `|D| = 0` and `F ≥ 1`. With one, `F ≥ p` (`repeat_distinct`), and
`8 (F − 1) − 2F ≥ 4` for `F ≥ 2`, `5 (F − 1) − 2F ≥ 4` for `F ≥ 3`: a chain with a repeat loses at
least four (`rank_one_chain`, `rank_two_chain`).

**Rank 3** (compensation in PROOF.md §3). Here `α = c`, `β = a + b + c`. Every label keeps
`β − 2α = a + b − c ≥ 0` even when charged twice, so by `residue_slack` only the first label can be
short. If it is charged once its term is `β − z ≥ 0`, whatever later labels are doubled
(`three_single_first`). If it is charged twice it lacks at most `c` (`three_double_first`);
then the chain contains the returns at `first + 1` and `first + 2` (its second charge is at
`first + 4`, `entry_repeat`), their labels differ from each other and from the first label
(`different_keys`), and their internal lengths are `(b, c, d)` and `(c, d, e)` by the overlap of
actual windows (`adjacent_widths`). Their remainders give `(b + c − d) + (c + d − e) = b + 2c − e ≥ c`
because `b + c ≥ 2 ≥ e` (`compensation`). These two labels are counted once each, whether or not
they are doubled themselves.
-/

namespace ZiminF36.L5
open L3 L4

/-! ### Ranks one and two -/

theorem rank_one_chain {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 1) :
    chainPay w k ≤ ∑ m ∈ used w k, beta 1 m ∧
      ((doubled w k).Nonempty → chainPay w k + 4 ≤ ∑ m ∈ used w k, beta 1 m) := by
  have hd : ∀ m ∈ used w k, (8 : Int) ≤ beta 1 m - alpha 1 m := by
    intro m _
    simp only [alpha, beta]
    omega
  have hα : ∀ m ∈ used w k, alpha 1 m ≤ 2 := by
    intro m hm
    simp only [alpha]
    exact (width_bounds (used_legal hk hm) (i := 0) (by decide)).2
  have G := gap_lower hw hk hd hα
  have F := used_nonempty hk
  have DF : (doubled w k).card ≤ (used w k).card := Finset.card_filter_le _ _
  have strict : (doubled w k).Nonempty → chainPay w k + 4 ≤ ∑ m ∈ used w k, beta 1 m := by
    intro hD
    have P := repeat_distinct hw hk hD
    omega
  refine ⟨?_, strict⟩
  by_cases hD : (doubled w k).Nonempty
  · have := strict hD
    omega
  · rw [Finset.not_nonempty_iff_eq_empty.mp hD, Finset.card_empty] at G
    omega

theorem rank_two_chain {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 2) :
    chainPay w k ≤ ∑ m ∈ used w k, beta 2 m ∧
      ((doubled w k).Nonempty → chainPay w k + 4 ≤ ∑ m ∈ used w k, beta 2 m) := by
  have hd : ∀ m ∈ used w k, (5 : Int) ≤ beta 2 m - alpha 2 m := by
    intro m hm
    have := width_bounds (used_legal hk hm) (i := 0) (by decide)
    simp only [alpha, beta]
    omega
  have hα : ∀ m ∈ used w k, alpha 2 m ≤ 2 := by
    intro m hm
    simp only [alpha]
    exact (width_bounds (used_legal hk hm) (i := 1) (by decide)).2
  have G := gap_lower hw hk hd hα
  have F := used_nonempty hk
  have DF : (doubled w k).card ≤ (used w k).card := Finset.card_filter_le _ _
  have strict : (doubled w k).Nonempty → chainPay w k + 4 ≤ ∑ m ∈ used w k, beta 2 m := by
    intro hD
    have P := repeat_distinct hw hk hD
    omega
  refine ⟨?_, strict⟩
  by_cases hD : (doubled w k).Nonempty
  · have := strict hD
    omega
  · rw [Finset.not_nonempty_iff_eq_empty.mp hD, Finset.card_empty] at G
    omega

/-! ### Rank three -/

/-- `β − 2α = a + b − c ≥ 0` for every label of rank three. -/
theorem rank_three_rem {m : Mark} (hm : m ∈ marks 3) : 0 ≤ beta 3 m - 2 * alpha 3 m := by
  have h0 := width_bounds hm (i := 0) (by decide)
  have h1 := width_bounds hm (i := 1) (by decide)
  have h2 := width_bounds hm (i := 2) (by decide)
  simp only [alpha, beta]
  omega

/-- A label charged at most twice keeps at least `β − 2α` of its budget. -/
theorem rem_le_slack {w : List Letter} (hw : Free 3 w) (r : Nat) (k : ChainId) (m : Mark) :
    beta r m - 2 * alpha r m ≤ beta r m - multiplicity w k m * alpha r m := by
  have := mul_le_mul_of_nonneg_right (mult_le hw k m) (alpha_nonneg r m)
  linarith

/-- The compensation lemma: if the first label of a rank-three chain is charged twice, the next two
returns carry two further labels, different from each other and from the first, with internal
lengths `(b, c, d)` and `(c, d, e)` when the first label has `(a, b, c)`; their remainders
`β − 2α` together cover `α = c` of the first label. -/
theorem compensation {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 3)
    {g : Charge} (hg : g ∈ members w k) (ig : g.runId = k.first)
    (rep : 1 < multiplicity w k (key g)) :
    ∃ b ∈ members w k, ∃ c ∈ members w k,
      b.runId = k.first + 1 ∧ c.runId = k.first + 2 ∧
      key b ≠ key g ∧ key c ≠ key g ∧ key b ≠ key c ∧
      width (key b) 0 = width (key g) 1 ∧ width (key b) 1 = width (key g) 2 ∧
      width (key c) 0 = width (key g) 2 ∧ width (key c) 1 = width (key b) 2 ∧
      alpha 3 (key g) ≤
        (beta 3 (key b) - 2 * alpha 3 (key b)) + (beta 3 (key c) - 2 * alpha 3 (key c)) := by
  obtain ⟨d, hd, -, di⟩ := entry_repeat hw hk hg ig rep
  have last := (member_bounds hd).2
  have rank : k.rank = 3 := (chain_data hk).1
  obtain ⟨b, hb, bi⟩ := member_at hk (i := k.first + 1) (by omega) (by omega)
  obtain ⟨c, hc, ci⟩ := member_at hk (i := k.first + 2) (by omega) (by omega)
  have gb := different_keys hw hk hg hb (by omega) (by omega)
  have gc := different_keys hw hk hg hc (by omega) (by omega)
  have bc := different_keys hw hk hb hc (by omega) (by omega)
  have b0 : width (key b) 0 = width (key g) 1 := adjacent_widths hg hb (by omega) (by omega)
  have b1 : width (key b) 1 = width (key g) 2 := adjacent_widths hg hb (by omega) (by omega)
  have c0 : width (key c) 0 = width (key b) 1 := adjacent_widths hb hc (by omega) (by omega)
  have c1 : width (key c) 1 = width (key b) 2 := adjacent_widths hb hc (by omega) (by omega)
  have wb := width_bounds (used_legal hk (mem_used hb)) (i := 0) (by decide)
  have wg := width_bounds (used_legal hk (mem_used hg)) (i := 2) (by decide)
  have wc := width_bounds (used_legal hk (mem_used hc)) (i := 2) (by decide)
  refine ⟨b, hb, c, hc, bi, ci, Ne.symm gb, Ne.symm gc, bc, b0, b1, c0.trans b1, c1, ?_⟩
  simp only [alpha, beta]
  omega

private theorem three_terms {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 3)
    {g : Charge} :
    ∀ m ∈ (used w k).erase (key g), 0 ≤ beta 3 m - multiplicity w k m * alpha 3 m :=
  fun m hm => (rank_three_rem (used_legal hk (Finset.mem_of_mem_erase hm))).trans
    (rem_le_slack hw 3 k m)

/-- Rank 3, the first label charged once. Later labels may be doubled, at any position of the
chain; each keeps `β − 2α ≥ 0`, so the remainder is at least `β(m₀) − z ≥ 0`. -/
theorem three_single_first {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 3)
    {g : Charge} (hg : g ∈ members w k) (ig : g.runId = k.first)
    (single : multiplicity w k (key g) = 1) :
    0 ≤ beta 3 (key g) - pay g ∧
      beta 3 (key g) - pay g ≤ (∑ m ∈ used w k, beta 3 m) - chainPay w k := by
  have S := residue_slack hk hg ig
  have Z := (entry_le_beta hk hg).2
  have T := Finset.sum_nonneg (three_terms hw hk (g := g))
  rw [single] at S
  constructor <;> linarith

/-- Rank 3, the first label charged twice: it lacks at most `α = c`, and the labels of the next two
returns compensate it (`compensation`). -/
theorem three_double_first {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 3)
    {g : Charge} (hg : g ∈ members w k) (ig : g.runId = k.first)
    (double : multiplicity w k (key g) = 2) :
    0 ≤ (∑ m ∈ used w k, beta 3 m) - chainPay w k := by
  have S := residue_slack hk hg ig
  have Z := (entry_le_beta hk hg).2
  obtain ⟨b, hb, c, hc, -, -, gb, gc, bc, -, -, -, -, cover⟩ :=
    compensation hw hk hg ig (by omega)
  have sub : {key b, key c} ⊆ (used w k).erase (key g) := by
    intro m hm
    simp only [Finset.mem_insert, Finset.mem_singleton] at hm
    rcases hm with rfl | rfl
    · exact Finset.mem_erase.mpr ⟨gb, mem_used hb⟩
    · exact Finset.mem_erase.mpr ⟨gc, mem_used hc⟩
  have T := Finset.sum_le_sum_of_subset_of_nonneg sub (fun m hm _ => three_terms hw hk m hm)
  rw [Finset.sum_pair bc] at T
  have sb := rem_le_slack hw 3 k (key b)
  have sc := rem_le_slack hw 3 k (key c)
  rw [double] at S
  linarith

theorem rank_three_chain {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 3) :
    chainPay w k ≤ ∑ m ∈ used w k, beta 3 m := by
  obtain ⟨g, hg, ig⟩ := entry_exists hk
  have n₁ := mult_pos (mem_used hg)
  have n₂ := mult_le hw k (key g)
  rcases (show multiplicity w k (key g) = 1 ∨ multiplicity w k (key g) = 2 by omega) with e | e
  · have := three_single_first hw hk hg ig e
    linarith [this.1, this.2]
  · have := three_double_first hw hk hg ig e
    linarith

/-- The chain budget in ranks one to three. -/
theorem chain_budget {w : List Letter} (hw : Free 3 w) {r : Nat} (hr : 1 ≤ r ∧ r ≤ 3)
    {k : ChainId} (hk : k ∈ chains w r) : chainPay w k ≤ ∑ m ∈ used w k, beta r m := by
  obtain ⟨h₁, h₃⟩ := hr
  rcases (show r = 1 ∨ r = 2 ∨ r = 3 by omega) with rfl | rfl | rfl
  · exact (rank_one_chain hw hk).1
  · exact (rank_two_chain hw hk).1
  · exact rank_three_chain hw hk

end ZiminF36.L5
