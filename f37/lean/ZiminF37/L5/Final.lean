import ZiminF37.L5.Rows

/-!
# L5 · the four small rows for an arbitrary free word

The only assumption is `Free 3 w` for `w : List (Fin 7)`. The rows use the actual L3
scan and L4 payments. The package includes the remainder identity of UPPER.md §3,
a lower bound on the number of labels in any chain with repeats, the overlap of
actual runs, the compensation at rank four and the sum over disjoint label sets.
No condition on the alphabet used or the existence of chains is needed.
-/

namespace ZiminF37.L5
open L3 L4

/-- The two next phases cover the second occurrence of the first label at rank four. -/
abbrev Compensates (w : List Letter) (k : ChainId) (g : Charge) : Prop :=
  ∃ b ∈ members w k, ∃ c ∈ members w k,
    b.runId = k.first + 1 ∧ c.runId = k.first + 2 ∧
    key b ≠ key g ∧ key c ≠ key g ∧ key b ≠ key c ∧
    width (key b) 0 = width (key g) 1 ∧ width (key b) 1 = width (key g) 2 ∧
    width (key c) 0 = width (key g) 2 ∧ width (key c) 1 = width (key b) 2 ∧
    width (key b) 2 = width (key g) 3 ∧ width (key c) 2 = width (key b) 3 ∧
    alpha 4 (key g) ≤
      (beta 4 (key b) - 2 * alpha 4 (key b)) + (beta 4 (key c) - 2 * alpha 4 (key c))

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
  budgetFour : ∀ k ∈ chains w 4, chainPay w k ≤ ∑ m ∈ used w k, beta 4 m
  strictOne : ∀ k ∈ chains w 1, (doubled w k).Nonempty →
    chainPay w k + 6 ≤ ∑ m ∈ used w k, beta 1 m
  strictTwo : ∀ k ∈ chains w 2, (doubled w k).Nonempty →
    chainPay w k + 8 ≤ ∑ m ∈ used w k, beta 2 m
  strictThree : ∀ k ∈ chains w 3, (doubled w k).Nonempty →
    chainPay w k + 4 ≤ ∑ m ∈ used w k, beta 3 m
  fourSingle : ∀ (k : ChainId) (g : Charge), k ∈ chains w 4 → g ∈ members w k →
    g.runId = k.first → multiplicity w k (key g) = 1 →
    0 ≤ beta 4 (key g) - pay g ∧ beta 4 (key g) - pay g ≤ (∑ m ∈ used w k, beta 4 m) - chainPay w k
  fourDouble : ∀ (k : ChainId) (g : Charge), k ∈ chains w 4 → g ∈ members w k →
    g.runId = k.first → multiplicity w k (key g) = 2 → 0 ≤ (∑ m ∈ used w k, beta 4 m) - chainPay w k
  compensate : ∀ (k : ChainId) (g : Charge), k ∈ chains w 4 → g ∈ members w k →
    g.runId = k.first → 1 < multiplicity w k (key g) → Compensates w k g
  disjointSum : ∀ (r : Nat) (f : Mark → Int), (∀ m ∈ marks r, 0 ≤ f m) →
    ∑ k ∈ chains w r, ∑ m ∈ used w k, f m ≤ ∑ m ∈ marks r, f m
  rowOne : rowPay w 1 ≤ 966
  rowTwo : rowPay w 2 ≤ 7560
  rowThree : rowPay w 3 ≤ 43680
  rowFour : rowPay w 4 ≤ 181440
  balanceFive : (w.length : Int) + H w ≤ 1201452 + rowPay w 5
  lengthFive : (w.length : Int) ≤ 1201452 + rowPay w 5

/-- L5 for an arbitrary free word over seven letters. Freeness is the only hypothesis. -/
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
  budgetThree := fun _ hk => (rank_three_chain hw hk).1
  budgetFour := fun _ hk => rank_four_chain hw hk
  strictOne := fun _ hk => (rank_one_chain hw hk).2
  strictTwo := fun _ hk => (rank_two_chain hw hk).2
  strictThree := fun _ hk => (rank_three_chain hw hk).2
  fourSingle := fun _ _ hk hg ig e => four_single_first hw hk hg ig e
  fourDouble := fun _ _ hk hg ig e => four_double_first hw hk hg ig e
  compensate := fun _ _ hk hg ig rep => compensation hw hk hg ig rep
  disjointSum := fun r f hf => sum_used_le hw r f hf
  rowOne := row_one_le hw
  rowTwo := row_two_le hw
  rowThree := row_three_le hw
  rowFour := row_four_le hw
  balanceFive := balance_five hw
  lengthFive := length_five hw

/-- The universal bounds of the four small rows for one reading of a free word. -/
theorem lower_rows (w : List Letter) (hw : Free 3 w) :
    rowPay w 1 ≤ 966 ∧ rowPay w 2 ≤ 7560 ∧ rowPay w 3 ≤ 43680 ∧ rowPay w 4 ≤ 181440 :=
  ⟨row_one_le hw, row_two_le hw, row_three_le hw, row_four_le hw⟩

theorem row_one_bound (w : List Letter) (hw : Free 3 w) : rowPay w 1 ≤ 966 := row_one_le hw
theorem row_two_bound (w : List Letter) (hw : Free 3 w) : rowPay w 2 ≤ 7560 := row_two_le hw
theorem row_three_bound (w : List Letter) (hw : Free 3 w) : rowPay w 3 ≤ 43680 := row_three_le hw

theorem row_four_bound (w : List Letter) (hw : Free 3 w) : rowPay w 4 ≤ 181440 := row_four_le hw

/-- `|w| + H ≤ 1201452 + P₅` and `|w| ≤ 1201452 + P₅`: only the fifth row remains for L6–L7. -/
theorem five_remains (w : List Letter) (hw : Free 3 w) :
    (w.length : Int) + H w ≤ 1201452 + rowPay w 5 ∧ (w.length : Int) ≤ 1201452 + rowPay w 5 :=
  ⟨balance_five hw, length_five hw⟩

end ZiminF37.L5
