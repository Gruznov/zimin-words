import ZiminF36.L5.Rows

/-!
# L5 · the three small rows for an arbitrary free word

`lower_rows w hw` takes an arbitrary `w : List (Fin 6)` and the single hypothesis `hw : Free 3 w`.
The empty word, incomplete alphabets and words without returns or chains are included. The bounds
are about the actual payments `rowPay w r` of the executable scan of L3, with the L4 payment `pay`,
labels `key` and prices `alpha`, `beta`.

`LowerRows w` collects the intermediate results for later stages: formula (1) of PROOF.md §3 and
its grouping by labels, the positions of repeats inside a chain, the overlap of consecutive windows,
the chain budgets with the strict loss of rank-one and rank-two chains with a repeat, the two cases
of rank three (first label single, with any later repeat; first label doubled) and its compensation
lemma, the summation over disjoint label sets, the three row bounds and
the integration with the L4 balance, `|w| + H ≤ 86106 + P₄`. Field names differ from the global
functions they describe.
-/

namespace ZiminF36.L5
open L3 L4

/-- The conclusion of the compensation lemma for a rank-three chain `k` with entry charge `g`. -/
abbrev Compensates (w : List Letter) (k : ChainId) (g : Charge) : Prop :=
  ∃ b ∈ members w k, ∃ c ∈ members w k,
    b.runId = k.first + 1 ∧ c.runId = k.first + 2 ∧
    key b ≠ key g ∧ key c ≠ key g ∧ key b ≠ key c ∧
    width (key b) 0 = width (key g) 1 ∧ width (key b) 1 = width (key g) 2 ∧
    width (key c) 0 = width (key g) 2 ∧ width (key c) 1 = width (key b) 2 ∧
    alpha 3 (key g) ≤
      (beta 3 (key b) - 2 * alpha 3 (key b)) + (beta 3 (key c) - 2 * alpha 3 (key c))

/-- The L5 package for one free word. -/
structure LowerRows (w : List Letter) : Prop where
  residueEq : ∀ (r : Nat) (k : ChainId) (g : Charge), k ∈ chains w r → g ∈ members w k →
    g.runId = k.first →
    (∑ m ∈ used w k, beta r m) - chainPay w k =
      (beta r (key g) - pay g) + (∑ m ∈ (used w k).erase (key g), (beta r m - alpha r m)) -
        ∑ m ∈ doubled w k, alpha r m
  residueSlack : ∀ (r : Nat) (k : ChainId) (g : Charge), k ∈ chains w r → g ∈ members w k →
    g.runId = k.first →
    (∑ m ∈ used w k, beta r m) - chainPay w k =
      (∑ m ∈ (used w k).erase (key g), (beta r m - multiplicity w k m * alpha r m)) +
        (beta r (key g) - pay g - (multiplicity w k (key g) - 1) * alpha r (key g))
  entryPrice : ∀ (r : Nat) (k : ChainId) (g : Charge), k ∈ chains w r → g ∈ members w k →
    alpha r (key g) ≤ pay g ∧ pay g ≤ beta r (key g)
  multSplit : ∀ (k : ChainId) (f : Mark → Int),
    ∑ m ∈ used w k, multiplicity w k m * f m = ∑ m ∈ used w k, f m + ∑ m ∈ doubled w k, f m
  entryRepeat : ∀ (r : Nat) (k : ChainId) (g : Charge), k ∈ chains w r → g ∈ members w k →
    g.runId = k.first → 1 < multiplicity w k (key g) →
    ∃ d ∈ members w k, key d = key g ∧ d.runId = k.first + r + 1
  nearDistinct : ∀ (r : Nat) (k : ChainId) (a b : Charge), k ∈ chains w r → a ∈ members w k →
    b ∈ members w k → a.runId < b.runId → b.runId ≤ a.runId + r → key a ≠ key b
  periodDistinct : ∀ (r : Nat) (k : ChainId) (m : Mark), k ∈ chains w r →
    1 < multiplicity w k m → r + 1 ≤ (used w k).card
  overlap : ∀ (k : ChainId) (a b : Charge) (j : Nat), a ∈ members w k → b ∈ members w k →
    b.runId = a.runId + 1 → j + 1 < k.rank → width (key b) j = width (key a) (j + 1)
  budgetOne : ∀ k ∈ chains w 1, chainPay w k ≤ ∑ m ∈ used w k, beta 1 m
  budgetTwo : ∀ k ∈ chains w 2, chainPay w k ≤ ∑ m ∈ used w k, beta 2 m
  budgetThree : ∀ k ∈ chains w 3, chainPay w k ≤ ∑ m ∈ used w k, beta 3 m
  strictOne : ∀ k ∈ chains w 1, (doubled w k).Nonempty →
    chainPay w k + 4 ≤ ∑ m ∈ used w k, beta 1 m
  strictTwo : ∀ k ∈ chains w 2, (doubled w k).Nonempty →
    chainPay w k + 4 ≤ ∑ m ∈ used w k, beta 2 m
  threeSingle : ∀ (k : ChainId) (g : Charge), k ∈ chains w 3 → g ∈ members w k →
    g.runId = k.first → multiplicity w k (key g) = 1 →
    0 ≤ beta 3 (key g) - pay g ∧ beta 3 (key g) - pay g ≤ (∑ m ∈ used w k, beta 3 m) - chainPay w k
  threeDouble : ∀ (k : ChainId) (g : Charge), k ∈ chains w 3 → g ∈ members w k →
    g.runId = k.first → multiplicity w k (key g) = 2 → 0 ≤ (∑ m ∈ used w k, beta 3 m) - chainPay w k
  compensate : ∀ (k : ChainId) (g : Charge), k ∈ chains w 3 → g ∈ members w k →
    g.runId = k.first → 1 < multiplicity w k (key g) → Compensates w k g
  disjointSum : ∀ (r : Nat) (f : Mark → Int), (∀ m ∈ marks r, 0 ≤ f m) →
    ∑ k ∈ chains w r, ∑ m ∈ used w k, f m ≤ ∑ m ∈ marks r, f m
  rowOne : rowPay w 1 ≤ 570
  rowTwo : rowPay w 2 ≤ 3360
  rowThree : rowPay w 3 ≤ 12960
  balanceFour : (w.length : Int) + H w ≤ 86106 + rowPay w 4
  lengthFour : (w.length : Int) ≤ 86106 + rowPay w 4

/-- L5 for an arbitrary free word over six letters. Freeness is the only hypothesis. -/
theorem lower_package (w : List Letter) (hw : Free 3 w) : LowerRows w where
  residueEq := fun _ _ _ hk hg ig => residue_eq hw hk hg ig
  residueSlack := fun _ _ _ hk hg ig => residue_slack hk hg ig
  entryPrice := fun _ _ _ hk hg => entry_le_beta hk hg
  multSplit := fun k f => sum_mult hw k f
  entryRepeat := fun _ _ _ hk hg ig rep => entry_repeat hw hk hg ig rep
  nearDistinct := fun _ _ _ _ hk ha hb h near => different_keys hw hk ha hb h near
  periodDistinct := fun _ _ _ hk rep => period_le_distinct hw hk rep
  overlap := fun _ _ _ _ ha hb hi hj => adjacent_widths ha hb hi hj
  budgetOne := fun _ hk => (rank_one_chain hw hk).1
  budgetTwo := fun _ hk => (rank_two_chain hw hk).1
  budgetThree := fun _ hk => rank_three_chain hw hk
  strictOne := fun _ hk => (rank_one_chain hw hk).2
  strictTwo := fun _ hk => (rank_two_chain hw hk).2
  threeSingle := fun _ _ hk hg ig e => three_single_first hw hk hg ig e
  threeDouble := fun _ _ hk hg ig e => three_double_first hw hk hg ig e
  compensate := fun _ _ hk hg ig rep => compensation hw hk hg ig rep
  disjointSum := fun r f hf => sum_used_le hw r f hf
  rowOne := row_one_le hw
  rowTwo := row_two_le hw
  rowThree := row_three_le hw
  balanceFour := balance_four hw
  lengthFour := length_four hw

/-- The universal bounds of the three small rows for one reading of a free word. -/
theorem lower_rows (w : List Letter) (hw : Free 3 w) :
    rowPay w 1 ≤ 570 ∧ rowPay w 2 ≤ 3360 ∧ rowPay w 3 ≤ 12960 :=
  ⟨row_one_le hw, row_two_le hw, row_three_le hw⟩

theorem row_one_bound (w : List Letter) (hw : Free 3 w) : rowPay w 1 ≤ 570 := row_one_le hw
theorem row_two_bound (w : List Letter) (hw : Free 3 w) : rowPay w 2 ≤ 3360 := row_two_le hw
theorem row_three_bound (w : List Letter) (hw : Free 3 w) : rowPay w 3 ≤ 12960 := row_three_le hw

/-- `|w| + H ≤ 86106 + P₄` and `|w| ≤ 86106 + P₄`: only the fourth row remains for L6–L7. -/
theorem four_remains (w : List Letter) (hw : Free 3 w) :
    (w.length : Int) + H w ≤ 86106 + rowPay w 4 ∧ (w.length : Int) ≤ 86106 + rowPay w 4 :=
  ⟨balance_four hw, length_four hw⟩

end ZiminF36.L5
