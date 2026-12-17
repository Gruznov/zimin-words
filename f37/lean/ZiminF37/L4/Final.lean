import ZiminF37.L4.Coarse

/-!
# L4 · exact length balance, payment table, label spaces and the bound for rank six

`length_balance w hw` takes an arbitrary `w : List (Fin 7)` and the single hypothesis
`hw : Free 3 w`. The empty word, incomplete alphabets and words without returns or chains are
included. All objects are the executable functions of L3 (`pieces w`, `deleted w`, `scan w`, the
actual steps of each piece) and the L4 definitions `phi`, `slack`, `pay`, `H`, `rowPay`, `key`.

`potential_laws` and `label_spaces` are word-independent facts about the potential and the finite
label spaces. Field names differ from the global functions they describe.
-/

namespace ZiminF37.L4
open L3

/-- The potential of UPPER.md §2. -/
structure PotentialLaws : Prop where
  emptyTail : phi [] = 14
  branchesAgree : ∀ rs : List Run, rs.length = 4 → phiLow rs = phiHigh rs
  lowBranch : ∀ rs : List Run, 1 ≤ rs.length → rs.length ≤ 4 → phi rs = phiLow rs
  highBranch : ∀ rs : List Run, 4 ≤ rs.length → phi rs = phiHigh rs
  nonneg : ∀ rs : List Run, rs.length ≤ 7 → (∀ r ∈ rs, r.size ≤ 2) → 0 ≤ phi rs
  creditEq : ∀ (mid : List Run) (r : Run), 1 ≤ mid.length → mid.length ≤ 6 →
    credit mid = (r.size : Int) + phi (mid ++ [r])

theorem potential_laws : PotentialLaws where
  emptyTail := phi_nil
  branchesAgree := phi_branches_agree
  lowBranch := phi_eq_low
  highBranch := phi_eq_high
  nonneg := phi_nonneg
  creditEq := fun mid r h₁ h₂ => credit_eq mid r ⟨h₁, h₂⟩

/-- The finite spaces of concrete labels and their weight sums. -/
structure LabelSpaces : Prop where
  card : ∀ r, (marks r).card = (7 : Nat).descFactorial (r + 1) * 2 ^ r
  cards : (marks 1).card = 84 ∧
    (marks 2).card = 840 ∧
    (marks 3).card = 6720 ∧
    (marks 4).card = 40320 ∧
    (marks 5).card = 161280 ∧
    (marks 6).card = 322560
  legal : ∀ (m : Mark) (r : Nat), m ∈ marks r ↔
    m.middle.length = r ∧ (∀ b ∈ m.middle, b.2 = 1 ∨ b.2 = 2) ∧ m.letters.Nodup
  spellInjective : ∀ (m n : Mark) (i j : Nat), m ∈ marks i → n ∈ marks j → m.spell = n.spell →
    m = n
  widthSum : ∀ n i, i < n + 1 →
    ∑ m ∈ marks (n + 1), width m i = ((7 : Nat).descFactorial (n + 1 + 1) : Int) * (2 ^ n * 3)
  alphaSums : ∑ m ∈ marks 1, alpha 1 m = 126 ∧
    ∑ m ∈ marks 2, alpha 2 m = 1260 ∧
    ∑ m ∈ marks 3, alpha 3 m = 10080 ∧
    ∑ m ∈ marks 4, alpha 4 m = 60480 ∧
    ∑ m ∈ marks 5, alpha 5 m = 241920 ∧
    ∑ m ∈ marks 6, alpha 6 m = 483840
  betaSums : ∑ m ∈ marks 1, beta 1 m = 966 ∧
    ∑ m ∈ marks 2, beta 2 m = 7560 ∧
    ∑ m ∈ marks 3, beta 3 m = 43680 ∧
    ∑ m ∈ marks 4, beta 4 m = 181440 ∧
    ∑ m ∈ marks 5, beta 5 m = 483840 ∧
    ∑ m ∈ marks 6, beta 6 m = 483840
  ordinarySums : ∑ m ∈ marks 1, (alpha 1 m + beta 1 m) = 1092 ∧
    ∑ m ∈ marks 2, (alpha 2 m + beta 2 m) = 8820 ∧
    ∑ m ∈ marks 3, (alpha 3 m + beta 3 m) = 53760 ∧
    ∑ m ∈ marks 4, (alpha 4 m + beta 4 m) = 241920 ∧
    ∑ m ∈ marks 5, (alpha 5 m + beta 5 m) = 725760 ∧
    ∑ m ∈ marks 6, (alpha 6 m + beta 6 m) = 967680
  thirdFive : ∑ m ∈ marks 5, width m 2 = 241920
  thirdSix : ∑ m ∈ marks 6, width m 2 = 483840

theorem label_spaces : LabelSpaces where
  card := card_marks
  cards := ⟨card_marks_one, card_marks_two, card_marks_three, card_marks_four, card_marks_five, card_marks_six⟩
  legal := fun _ _ => mem_marks
  spellInjective := fun _ _ _ _ hm hn h => legal_spell_injective hm hn h
  widthSum := sum_width
  alphaSums := ⟨alpha_sum_one, alpha_sum_two, alpha_sum_three, alpha_sum_four, alpha_sum_five, alpha_sum_six⟩
  betaSums := ⟨beta_sum_one, beta_sum_two, beta_sum_three, beta_sum_four, beta_sum_five, beta_sum_six⟩
  ordinarySums := ⟨ab_sum_one, ab_sum_two, ab_sum_three, ab_sum_four, ab_sum_five, ab_sum_six⟩
  thirdFive := sum_c_five
  thirdSix := sum_c_six

/-- The L4 package for one free word. -/
structure LengthBalance (w : List Letter) : Prop where
  potential : PotentialLaws
  labels : LabelSpaces
  balanceEq : (w.length : Int) + H w =
    126 + rowPay w 1 + rowPay w 2 + rowPay w 3 + rowPay w 4 + rowPay w 5 + rowPay w 6
  balanceTotal : (w.length : Int) + H w = 126 + totalPay w
  rankSplit : totalPay w = rowPay w 1 + rowPay w 2 + rowPay w 3 + rowPay w 4 + rowPay w 5 + rowPay w 6
  lossTerms : H w = (14 - ((deleted w).card : Int)) + 14 * (8 - ((pieces w).length : Int)) +
    ((pieces w).map (finalPhi w)).sum + ((pieces w).map (pieceSlack w)).sum
  deletionNonneg : 0 ≤ 14 - ((deleted w).card : Int)
  pieceNonneg : 0 ≤ 14 * (8 - ((pieces w).length : Int))
  finalNonneg : ∀ J ∈ pieces w, 0 ≤ finalPhi w J
  slackNonneg : ∀ J ∈ pieces w, 0 ≤ pieceSlack w J
  lossNonneg : 0 ≤ H w
  pieceEq : ∀ J ∈ pieces w, ∀ pid, (J.size : Int) =
    14 - finalPhi w J - pieceSlack w J + ((pieceCharges w pid J).map pay).sum
  stepStates : ∀ J ∈ pieces w, ∀ j,
    (longest ((pieceRuns w J).take j)).length ≤ 7 ∧
    (∀ r ∈ longest ((pieceRuns w J).take j), 0 < r.size ∧ r.size ≤ 2) ∧
    0 ≤ phi (longest ((pieceRuns w J).take j))
  firstLoss : ∀ J ∈ pieces w, ∀ s ∈ steps (pieceRuns w J), s.transition = .first →
    s.before = [] ∧ slack s = 0
  newLoss : ∀ J ∈ pieces w, ∀ s ∈ steps (pieceRuns w J), s.transition = .newLetter →
    1 ≤ s.before.length ∧ s.before.length ≤ 6 ∧
    (s.before.length ≤ 3 → slack s = 2 - lastSize s.before) ∧
    (4 ≤ s.before.length → slack s = 0)
  stepAccount : ∀ J ∈ pieces w, ∀ s ∈ steps (pieceRuns w J), ∀ pid all,
    net s = ((s.charge pid all).map pay).getD 0 - slack s
  realPay : ∀ a ∈ scan w, ∃ J old closing, (pieces w)[a.pieceId]? = some J ∧
    (steps (pieceRuns w J))[a.runId]? = some ⟨a.runId, closing, a.before, .ret old a.internal⟩ ∧
    longest ((pieceRuns w J).take (a.runId + 1)) = a.internal ++ [closing] ∧
    pay a = (closing.size : Int) - phi a.before + phi (a.internal ++ [closing])
  table1 : ∀ a ∈ scan w, a.internal.length = 1 →
    ∃ x, a.internal = [x] ∧
      ((a.before.length = 2 ∧ pay a = (x.size : Int)) ∨
       (a.before.length = 3 ∧ pay a = 2 + (x.size : Int)) ∨
       (a.before.length = 4 ∧ pay a = 4 + (x.size : Int)) ∨
       (a.before.length = 5 ∧ pay a = 4 + tailLen a.before 4 + x.size) ∨
       (a.before.length = 6 ∧ pay a = 4 + tailLen a.before 4 + tailLen a.before 5 + x.size) ∨
       (a.before.length = 7 ∧
          pay a = 4 + tailLen a.before 4 + tailLen a.before 5 + tailLen a.before 6 + x.size))
  table2 : ∀ a ∈ scan w, a.internal.length = 2 →
    ∃ x y, a.internal = [x, y] ∧
      ((a.before.length = 3 ∧ pay a = (y.size : Int)) ∨
       (a.before.length = 4 ∧ pay a = 2 + (y.size : Int)) ∨
       (a.before.length = 5 ∧ pay a = 2 + (x.size : Int) + y.size) ∨
       (a.before.length = 6 ∧ pay a = 2 + tailLen a.before 4 + x.size + y.size) ∨
       (a.before.length = 7 ∧
          pay a = 2 + tailLen a.before 4 + tailLen a.before 5 + x.size + y.size))
  table3 : ∀ a ∈ scan w, a.internal.length = 3 →
    ∃ x y z, a.internal = [x, y, z] ∧
      ((a.before.length = 4 ∧ pay a = (z.size : Int)) ∨
       (a.before.length = 5 ∧ pay a = (y.size : Int) + z.size) ∨
       (a.before.length = 6 ∧ pay a = (x.size : Int) + y.size + z.size) ∨
       (a.before.length = 7 ∧ pay a = tailLen a.before 4 + x.size + y.size + z.size))
  table4 : ∀ a ∈ scan w, a.internal.length = 4 →
    ∃ x y z t, a.internal = [x, y, z, t] ∧
      ((a.before.length = 5 ∧ pay a = (z.size : Int)) ∨
       (a.before.length = 6 ∧ pay a = (y.size : Int) + z.size) ∨
       (a.before.length = 7 ∧ pay a = (x.size : Int) + y.size + z.size))
  table5 : ∀ a ∈ scan w, a.internal.length = 5 →
    ∃ x y z t u, a.internal = [x, y, z, t, u] ∧
      ((a.before.length = 6 ∧ pay a = (z.size : Int)) ∨
       (a.before.length = 7 ∧ pay a = (y.size : Int) + z.size))
  table6 : ∀ a ∈ scan w, a.internal.length = 6 →
    ∃ x y z t u v, a.internal = [x, y, z, t, u, v] ∧
      a.before.length = 7 ∧ pay a = (z.size : Int)
  priceBounds : ∀ a ∈ scan w,
    alpha a.internal.length (key a) ≤ pay a ∧ pay a ≤ beta a.internal.length (key a) ∧
    (a.before.length = a.internal.length + 1 → pay a = alpha a.internal.length (key a))
  laterPay : ∀ a ∈ scan w, a.chain.first < a.runId → pay a = alpha a.internal.length (key a)
  shortPay : ∀ a ∈ scan w, a.before.length < 7 → pay a < beta a.internal.length (key a)
  rankFour : ∀ a ∈ scan w, a.internal.length = 4 →
    (a.before.length = 5 ∧ pay a = width (key a) 2) ∨
      (a.before.length = 6 ∧ pay a = width (key a) 1 + width (key a) 2) ∨
      (a.before.length = 7 ∧ pay a = width (key a) 0 + width (key a) 1 + width (key a) 2)
  rankFourLater : ∀ a ∈ scan w, a.internal.length = 4 → a.chain.first < a.runId →
    a.before.length = 5 ∧ pay a = width (key a) 2
  rankFive : ∀ a ∈ scan w, a.internal.length = 5 →
    (a.before.length = 6 ∧ pay a = width (key a) 2) ∨
      (a.before.length = 7 ∧ pay a = width (key a) 1 + width (key a) 2)
  rankFiveLater : ∀ a ∈ scan w, a.internal.length = 5 → a.chain.first < a.runId →
    a.before.length = 6 ∧ pay a = width (key a) 2
  rankSix : ∀ a ∈ scan w, a.internal.length = 6 →
    a.before.length = 7 ∧ pay a = width (key a) 2
  labelOf : ∀ a ∈ scan w, key a ∈ marks a.internal.length ∧ (key a).spell = a.label ∧
    ∀ i, width (key a) i = ((a.internal[i]?).map fun r => (r.size : Int)).getD 0
  labelCount : ∀ m : Mark, (fiber (actual w) m).card ≤ 2
  chainsDisjoint : ∀ (k l : ChainId) (m : Mark), m ∈ used w k → m ∈ used w l → k = l
  chainSums : ∀ r, ∑ k ∈ chains w r, chainPay w k = rowPay w r
  chainSplit : ∀ (r : Nat) (k : ChainId) (g : Charge), k ∈ chains w r → g ∈ members w k →
    g.runId = k.first →
    chainPay w k = (∑ m ∈ used w k, multiplicity w k m * alpha r m) + (pay g - alpha r (key g))
  entryBound : ∀ a ∈ scan w, 0 ≤ pay a - alpha a.internal.length (key a) ∧
    pay a - alpha a.internal.length (key a) ≤
      beta a.internal.length (key a) - alpha a.internal.length (key a)
  multiplicityBound : ∀ k m, multiplicity w k m ≤ 2
  rowSix : rowPay w 6 ≤ 967680
  rowOrdinary : ∀ r, rowPay w r ≤ ∑ m ∈ marks r, (alpha r m + beta r m)
  coarseLength : w.length ≤ 1999158

/-- L4 for an arbitrary free word over seven letters. Freeness is the only hypothesis. -/
theorem length_balance (w : List Letter) (hw : Free 3 w) : LengthBalance w where
  potential := potential_laws
  labels := label_spaces
  balanceEq := source_balance w
  balanceTotal := source_balance_total w
  rankSplit := rank_partition w
  lossTerms := rfl
  deletionNonneg := (H_terms_nonneg hw).1
  pieceNonneg := (H_terms_nonneg hw).2.1
  finalNonneg := fun _ hJ => final_phi_nonneg hJ
  slackNonneg := fun _ hJ => piece_slack_nonneg hJ
  lossNonneg := H_nonneg hw
  pieceEq := fun _ hJ pid => piece_balance hJ pid
  stepStates := fun _ hJ j => state_facts hJ j
  firstLoss := fun _ _ _ hs h => first_slack hs h
  newLoss := fun _ _ _ hs h => new_slack hs h
  stepAccount := fun _ hJ _ hs pid all => local_account hJ hs pid all
  realPay := fun _ ha => pay_real ha
  table1 := fun _ ha h => rank_one_table ha h
  table2 := fun _ ha h => rank_two_table ha h
  table3 := fun _ ha h => rank_three_table ha h
  table4 := fun _ ha h => rank_four_table ha h
  table5 := fun _ ha h => rank_five_table ha h
  table6 := fun _ ha h => rank_six_table ha h
  priceBounds := fun _ ha => price_facts ha
  laterPay := fun _ ha hl => pay_later ha hl
  rankFour := fun _ ha h => rank_four_pay ha h
  rankFourLater := fun _ ha h hl => rank_four_later ha h hl
  rankFive := fun _ ha h => rank_five_pay ha h
  shortPay := fun _ ha hk => pay_lt_beta_of_short_tail ha hk
  rankFiveLater := fun _ ha h hl => rank_five_later ha h hl
  rankSix := fun _ ha h => rank_six_pay ha h
  labelOf := fun a ha => ⟨key_mem ha, spell_key ha, width_key a⟩
  labelCount := fun m => fiber_bound hw (Finset.Subset.refl _) m
  chainsDisjoint := fun _ _ _ hk hl => used_unique hw hk hl
  chainSums := fun _ => sum_chains
  chainSplit := fun _ _ _ hk hg ig => pay_split hk hg ig
  entryBound := fun _ ha => entry_bound ha
  multiplicityBound := fun k m => mult_le hw k m
  rowSix := rank_six_le hw
  rowOrdinary := fun r => row_le hw r
  coarseLength := coarse_length_le hw

/-- The universal bound of the seven-letter row, `P₆ ≤ 2 · 483840 = 967680`. -/
theorem rank_six_bound (w : List Letter) (hw : Free 3 w) : rowPay w 6 ≤ 967680 :=
  rank_six_le hw

/-- The empty word: `H = 126` and no payments. -/
theorem empty_balance : H [] = 126 ∧ ∀ r, rowPay [] r = 0 := ⟨H_nil, rowPay_nil⟩

end ZiminF37.L4
