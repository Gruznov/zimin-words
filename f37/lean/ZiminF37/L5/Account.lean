import ZiminF37.L5.Repeats

/-!
# L5 · the remainder of a chain budget, the identity in UPPER.md §3

For a maximal chain `k` of rank `r` with entry charge `g` (the actual charge at `k.first`), first
label `m₀ = key g` and entry payment `z = pay g`, let `U = used w k` be its distinct labels, `F = |U|`,
`d = β − α` and `D = doubled w k` its labels charged twice. From `pay_split` (L4: every return pays
`α` of its label, the entry adds `z − α(m₀)`) and multiplicities in `{1, 2}`:

`Σ_{m ∈ U} β(m) − chainPay = (β(m₀) − z) + Σ_{m ∈ U, m ≠ m₀} d(m) − Σ_{m ∈ D} α(m)`
(`residue_eq`).

The first sum counts each label other than the first once; the last sum counts each doubled label
once, the first label included when it is doubled. `residue_slack` is the same remainder grouped by
labels: `Σ_{m ≠ m₀} (β − n_m α) + (β(m₀) − z − (n_{m₀} − 1) α(m₀))`. Neither form assumes that the
first label is the repeated one.
-/

namespace ZiminF37.L5
open L3 L4

/-- The entry of a chain of rank `r` pays between `α` and `β` of its label. -/
theorem entry_le_beta {w : List Letter} {k : ChainId} {r : Nat} (hk : k ∈ chains w r)
    {g : Charge} (hg : g ∈ members w k) : alpha r (key g) ≤ pay g ∧ pay g ≤ beta r (key g) := by
  have e := price_facts (mem_members.mp hg).1
  rw [(member_rank hg).trans (chain_data hk).1] at e
  exact ⟨e.1, e.2.1⟩

/-- Multiplicities one and two: `Σ n_m f(m) = Σ f(m) + Σ_{doubled} f(m)`. -/
theorem sum_mult {w : List Letter} (hw : Free 3 w) (k : ChainId) (f : Mark → Int) :
    ∑ m ∈ used w k, multiplicity w k m * f m =
      ∑ m ∈ used w k, f m + ∑ m ∈ doubled w k, f m := by
  rw [doubled, Finset.sum_filter, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro m hm
  have low := mult_pos hm
  have hi := mult_le hw k m
  rcases (show multiplicity w k m = 1 ∨ multiplicity w k m = 2 by omega) with e | e
  · rw [e, if_neg (show (1 : Int) ≠ 2 by norm_num)]
    ring
  · rw [e, if_pos rfl]
    ring

/-- The remainder grouped by labels; no freeness is needed. -/
theorem residue_slack {w : List Letter} {r : Nat} {k : ChainId} {g : Charge}
    (hk : k ∈ chains w r) (hg : g ∈ members w k) (ig : g.runId = k.first) :
    (∑ m ∈ used w k, beta r m) - chainPay w k =
      (∑ m ∈ (used w k).erase (key g), (beta r m - multiplicity w k m * alpha r m)) +
        (beta r (key g) - pay g - (multiplicity w k (key g) - 1) * alpha r (key g)) := by
  have gm := mem_used hg
  have E1 := Finset.add_sum_erase (used w k) (beta r) gm
  have E2 : multiplicity w k (key g) * alpha r (key g) +
      ∑ m ∈ (used w k).erase (key g), multiplicity w k m * alpha r m =
        ∑ m ∈ used w k, multiplicity w k m * alpha r m :=
    Finset.add_sum_erase (used w k) (fun m => multiplicity w k m * alpha r m) gm
  have E3 : ∑ m ∈ (used w k).erase (key g), (beta r m - multiplicity w k m * alpha r m) =
      ∑ m ∈ (used w k).erase (key g), beta r m -
        ∑ m ∈ (used w k).erase (key g), multiplicity w k m * alpha r m := by
    rw [Finset.sum_sub_distrib]
  have P := pay_split hk hg ig
  rw [E3]
  linarith

/-- The identity in UPPER.md §3 for an actual chain. -/
theorem residue_eq {w : List Letter} (hw : Free 3 w) {r : Nat} {k : ChainId} {g : Charge}
    (hk : k ∈ chains w r) (hg : g ∈ members w k) (ig : g.runId = k.first) :
    (∑ m ∈ used w k, beta r m) - chainPay w k =
      (beta r (key g) - pay g) + (∑ m ∈ (used w k).erase (key g), (beta r m - alpha r m)) -
        ∑ m ∈ doubled w k, alpha r m := by
  have gm := mem_used hg
  have P := pay_split hk hg ig
  rw [sum_mult hw k (alpha r)] at P
  have E1 := Finset.add_sum_erase (used w k) (beta r) gm
  have E2 := Finset.add_sum_erase (used w k) (alpha r) gm
  rw [Finset.sum_sub_distrib]
  linarith

/-- Lower bound of the remainder for a uniform gap `δ ≤ β − α` and `α ≤ 2`:
`δ (F − 1) − 2 |D| ≤ Σ β − chainPay`. -/
theorem gap_lower {w : List Letter} (hw : Free 3 w) {r : Nat} {k : ChainId}
    (hk : k ∈ chains w r) {δ : Int} (hd : ∀ m ∈ used w k, δ ≤ beta r m - alpha r m)
    (hα : ∀ m ∈ used w k, alpha r m ≤ 2) :
    δ * (((used w k).card : Int) - 1) - 2 * ((doubled w k).card : Int) ≤
      (∑ m ∈ used w k, beta r m) - chainPay w k := by
  obtain ⟨g, hg, ig⟩ := entry_exists hk
  have gm := mem_used hg
  have R := residue_eq hw hk hg ig
  have Z := (entry_le_beta hk hg).2
  have L := Finset.card_nsmul_le_sum ((used w k).erase (key g)) (fun m => beta r m - alpha r m) δ
    (fun m hm => hd m (Finset.mem_of_mem_erase hm))
  rw [nsmul_eq_mul] at L
  have U := Finset.sum_le_card_nsmul (doubled w k) (alpha r) 2
    (fun m hm => hα m (Finset.mem_filter.mp hm).1)
  rw [nsmul_eq_mul] at U
  have E : ((used w k).erase (key g)).card + 1 = (used w k).card := Finset.card_erase_add_one gm
  have E' : (((used w k).erase (key g)).card : Int) = ((used w k).card : Int) - 1 := by omega
  rw [E'] at L
  linarith

end ZiminF37.L5
