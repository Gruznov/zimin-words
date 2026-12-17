import ZiminF37.L5.Account

/-!
# L5 · one allowance β per distinct label of a maximal chain, ranks 1–4

For ranks 1–3 the gaps β − α are at least 10, 7 and 4. Every α is at most 2.
When a label repeats, there are at least r + 1 distinct labels. The remainder is
then at least 6, 8 and 4 respectively.

For rank 4 we use the non-strict argument in LEAN_PLAN.md. Each non-entry
label covers even two ordinary payments. When the entry label occurs twice,
the next two returns are present and use distinct labels, both different
from the entry. Their remainders cover its second payment by overlap
of the actual run windows.
-/

namespace ZiminF37.L5
open L3 L4

/-- Work on used labels directly, keeping the finite spaces abstract. -/
theorem used_width {w : List Letter} {k : ChainId} {r : Nat} (hk : k ∈ chains w r)
    {m : Mark} (hm : m ∈ used w k) {i : Nat} (hi : i < r) :
    1 ≤ width m i ∧ width m i ≤ 2 :=
  width_bounds (used_legal hk hm) hi

/-- A common estimate for the first three ranks. For F distinct labels, the
lower bound δ(F−1)−2F increases with F when δ ≥ 2. At F = r+1 it covers t. -/
private theorem small_chain {w : List Letter} (hw : Free 3 w) {k : ChainId} {r : Nat}
    (hk : k ∈ chains w r) (δ t : Int) (hd : ∀ m ∈ used w k, δ ≤ beta r m - alpha r m)
    (hα : ∀ m ∈ used w k, alpha r m ≤ 2) (hδ : 2 ≤ δ) (ht : 0 ≤ t)
    (hp : 2 * ((r : Int) + 1) + t ≤ δ * r) :
    chainPay w k ≤ ∑ m ∈ used w k, beta r m ∧
      ((doubled w k).Nonempty → chainPay w k + t ≤ ∑ m ∈ used w k, beta r m) := by
  have G := gap_lower hw hk hd hα
  have F := used_nonempty hk
  have DF : (doubled w k).card ≤ (used w k).card := Finset.card_filter_le _ _
  have strict : (doubled w k).Nonempty → chainPay w k + t ≤ ∑ m ∈ used w k, beta r m := by
    intro hD
    have P := repeat_distinct hw hk hD
    have extra := mul_nonneg (sub_nonneg.mpr hδ)
      (show 0 ≤ ((used w k).card : Int) - 1 - r by omega)
    have hcard : ((doubled w k).card : Int) ≤ (used w k).card := by exact_mod_cast DF
    linarith
  refine ⟨?_, strict⟩
  by_cases hD : (doubled w k).Nonempty
  · have := strict hD
    omega
  · rw [Finset.not_nonempty_iff_eq_empty.mp hD, Finset.card_empty] at G
    have := mul_nonneg (show 0 ≤ δ by omega)
      (show 0 ≤ ((used w k).card : Int) - 1 by omega)
    omega

theorem rank_one_chain {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 1) :
    chainPay w k ≤ ∑ m ∈ used w k, beta 1 m ∧
      ((doubled w k).Nonempty → chainPay w k + 6 ≤ ∑ m ∈ used w k, beta 1 m) := by
  apply small_chain hw hk 10 6 _ _ (by decide) (by decide) (by decide)
  · intro m _
    simp only [alpha, beta]
    omega
  · intro m hm
    simp only [alpha]
    exact (used_width hk hm (i := 0) (by decide)).2

theorem rank_two_chain {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 2) :
    chainPay w k ≤ ∑ m ∈ used w k, beta 2 m ∧
      ((doubled w k).Nonempty → chainPay w k + 8 ≤ ∑ m ∈ used w k, beta 2 m) := by
  apply small_chain hw hk 7 8 _ _ (by decide) (by decide) (by decide)
  · intro m hm
    have h0 := used_width hk hm (i := 0) (by decide)
    simp only [alpha, beta]
    omega
  · intro m hm
    simp only [alpha]
    exact (used_width hk hm (i := 1) (by decide)).2

theorem rank_three_chain {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 3) :
    chainPay w k ≤ ∑ m ∈ used w k, beta 3 m ∧
      ((doubled w k).Nonempty → chainPay w k + 4 ≤ ∑ m ∈ used w k, beta 3 m) := by
  apply small_chain hw hk 4 4 _ _ (by decide) (by decide) (by decide)
  · intro m hm
    have h0 := used_width hk hm (i := 0) (by decide)
    have h1 := used_width hk hm (i := 1) (by decide)
    simp only [alpha, beta]
    omega
  · intro m hm
    simp only [alpha]
    exact (used_width hk hm (i := 2) (by decide)).2

/-! ### Rank four -/

/-- `β − 2α = a + b − c ≥ 0` for every label of rank four. -/
theorem rank_four_rem {w : List Letter} {k : ChainId} (hk : k ∈ chains w 4)
    {m : Mark} (hm : m ∈ used w k) : 0 ≤ beta 4 m - 2 * alpha 4 m := by
  have h0 := used_width hk hm (i := 0) (by decide)
  have h1 := used_width hk hm (i := 1) (by decide)
  have h2 := used_width hk hm (i := 2) (by decide)
  simp only [alpha, beta]
  omega

/-- For the ordinary part n·α alone, the remainder is at least β − 2α. The entry bonus is handled separately. -/
theorem rem_le_slack {w : List Letter} (hw : Free 3 w) (r : Nat) (k : ChainId) (m : Mark) :
    beta r m - 2 * alpha r m ≤ beta r m - multiplicity w k m * alpha r m := by
  have := mul_le_mul_of_nonneg_right (mult_le hw k m) (alpha_nonneg r m)
  linarith

/-- The compensation lemma: if the first label of a rank-four chain is charged twice, the next two
returns carry two further labels, different from each other and from the first, with internal
lengths `(b, c, d, e)` and `(c, d, e, f)` when the first label has `(a, b, c, d)`; their remainders
`β − 2α` together cover `α = c` of the first label. -/
theorem compensation {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 4)
    {g : Charge} (hg : g ∈ members w k) (ig : g.runId = k.first)
    (rep : 1 < multiplicity w k (key g)) :
    ∃ b ∈ members w k, ∃ c ∈ members w k,
      b.runId = k.first + 1 ∧ c.runId = k.first + 2 ∧
      key b ≠ key g ∧ key c ≠ key g ∧ key b ≠ key c ∧
      width (key b) 0 = width (key g) 1 ∧ width (key b) 1 = width (key g) 2 ∧
      width (key c) 0 = width (key g) 2 ∧ width (key c) 1 = width (key b) 2 ∧
      width (key b) 2 = width (key g) 3 ∧ width (key c) 2 = width (key b) 3 ∧
      alpha 4 (key g) ≤
        (beta 4 (key b) - 2 * alpha 4 (key b)) + (beta 4 (key c) - 2 * alpha 4 (key c)) := by
  obtain ⟨d, hd, -, di⟩ := entry_repeat hw hk hg ig rep
  have last := (member_bounds hd).2
  have rank : k.rank = 4 := (chain_data hk).1
  obtain ⟨b, hb, bi⟩ := member_at hk (i := k.first + 1) (by omega) (by omega)
  obtain ⟨c, hc, ci⟩ := member_at hk (i := k.first + 2) (by omega) (by omega)
  have gb := different_keys hw hk hg hb (by omega) (by omega)
  have gc := different_keys hw hk hg hc (by omega) (by omega)
  have bc := different_keys hw hk hb hc (by omega) (by omega)
  have b0 : width (key b) 0 = width (key g) 1 := adjacent_widths hg hb (by omega) (by omega)
  have b1 : width (key b) 1 = width (key g) 2 := adjacent_widths hg hb (by omega) (by omega)
  have c0 : width (key c) 0 = width (key b) 1 := adjacent_widths hb hc (by omega) (by omega)
  have c1 : width (key c) 1 = width (key b) 2 := adjacent_widths hb hc (by omega) (by omega)
  have b2 : width (key b) 2 = width (key g) 3 := adjacent_widths hg hb (by omega) (by omega)
  have c2 : width (key c) 2 = width (key b) 3 := adjacent_widths hb hc (by omega) (by omega)
  have wb := used_width hk (mem_used hb) (i := 0) (by decide)
  have wg := used_width hk (mem_used hg) (i := 2) (by decide)
  have wc := used_width hk (mem_used hc) (i := 2) (by decide)
  refine ⟨b, hb, c, hc, bi, ci, Ne.symm gb, Ne.symm gc, bc, b0, b1, c0.trans b1, c1, b2, c2, ?_⟩
  simp only [alpha, beta]
  omega

private theorem four_terms {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 4)
    {g : Charge} :
    ∀ m ∈ (used w k).erase (key g), 0 ≤ beta 4 m - multiplicity w k m * alpha 4 m :=
  fun m hm => (rank_four_rem hk (Finset.mem_of_mem_erase hm)).trans
    (rem_le_slack hw 4 k m)

/-- Rank 4, the first label charged once. Later labels may be doubled, at any position of the
chain; each keeps `β − 2α ≥ 0`, so the remainder is at least `β(m₀) − z ≥ 0`. -/
theorem four_single_first {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 4)
    {g : Charge} (hg : g ∈ members w k) (ig : g.runId = k.first)
    (single : multiplicity w k (key g) = 1) :
    0 ≤ beta 4 (key g) - pay g ∧
      beta 4 (key g) - pay g ≤ (∑ m ∈ used w k, beta 4 m) - chainPay w k := by
  have S := residue_slack hk hg ig
  have Z := (entry_le_beta hk hg).2
  have T := Finset.sum_nonneg (four_terms hw hk (g := g))
  rw [single] at S
  constructor <;> linarith

/-- Rank 4, the first label charged twice: it lacks at most `α = c`, and the labels of the next two
returns compensate it (`compensation`). -/
theorem four_double_first {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 4)
    {g : Charge} (hg : g ∈ members w k) (ig : g.runId = k.first)
    (double : multiplicity w k (key g) = 2) :
    0 ≤ (∑ m ∈ used w k, beta 4 m) - chainPay w k := by
  have S := residue_slack hk hg ig
  have Z := (entry_le_beta hk hg).2
  obtain ⟨b, hb, c, hc, -, -, gb, gc, bc, -, -, -, -, -, -, cover⟩ :=
    compensation hw hk hg ig (by omega)
  have sub : {key b, key c} ⊆ (used w k).erase (key g) := by
    intro m hm
    simp only [Finset.mem_insert, Finset.mem_singleton] at hm
    rcases hm with rfl | rfl
    · exact Finset.mem_erase.mpr ⟨gb, mem_used hb⟩
    · exact Finset.mem_erase.mpr ⟨gc, mem_used hc⟩
  have T := Finset.sum_le_sum_of_subset_of_nonneg sub (fun m hm _ => four_terms hw hk m hm)
  rw [Finset.sum_pair bc] at T
  have sb := rem_le_slack hw 4 k (key b)
  have sc := rem_le_slack hw 4 k (key c)
  rw [double] at S
  linarith

theorem rank_four_chain {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 4) :
    chainPay w k ≤ ∑ m ∈ used w k, beta 4 m := by
  obtain ⟨g, hg, ig⟩ := entry_exists hk
  have n₁ := mult_pos (mem_used hg)
  have n₂ := mult_le hw k (key g)
  rcases (show multiplicity w k (key g) = 1 ∨ multiplicity w k (key g) = 2 by omega) with e | e
  · have := four_single_first hw hk hg ig e
    linarith [this.1, this.2]
  · have := four_double_first hw hk hg ig e
    linarith

/-- The budget of each actual chain in ranks 1–4. -/
theorem chain_budget {w : List Letter} (hw : Free 3 w) {r : Nat} (hr : 1 ≤ r ∧ r ≤ 4)
    {k : ChainId} (hk : k ∈ chains w r) : chainPay w k ≤ ∑ m ∈ used w k, beta r m := by
  rcases (show r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 by omega) with rfl | rfl | rfl | rfl
  · exact (rank_one_chain hw hk).1
  · exact (rank_two_chain hw hk).1
  · exact (rank_three_chain hw hk).1
  · exact rank_four_chain hw hk

end ZiminF37.L5
