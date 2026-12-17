import ZiminF37.L6.Reverse
import ZiminF37.L6.Shift

/-!
# L6 · Both readings of one free word

The chain and charge bijections use only the two actual scans. Freeness
is used for the two applications of the L5 bound. All sums count physical
returns, or equivalently use the multiplicities of their marks.
-/

namespace ZiminF37.L6
open L3 L4

/-- The interface of L6 for one word. Field names differ from the global functions they describe. -/
structure Reversal (w : List Letter) : Prop where
  freeReversed : Free 3 w.reverse
  pieceCount : (pieces w.reverse).length = (pieces w).length
  pieceCorr : ∀ pid J, (pieces w)[pid]? = some J → ∃ K,
    (pieces w.reverse)[(pieces w).length - 1 - pid]? = some K ∧
      Mirror (pieceRuns w J) (pieceRuns w.reverse K)
  chainCorr : ∀ k ∈ chains w 5, opposite w k ∈ chains w.reverse 5
  involution : ∀ k ∈ chains w 5, opposite w.reverse (opposite w k) = k
  chainImage : (chains w 5).image (opposite w) = chains w.reverse 5
  chainInj : Set.InjOn (opposite w) (chains w 5)
  chainBij : Set.BijOn (opposite w) (chains w 5) (chains w.reverse 5)
  chainSum : ∀ f : ChainId → Int, ∑ c ∈ chains w.reverse 5, f c = ∑ k ∈ chains w 5, f (opposite w k)
  maximality : ∀ k ∈ chains w 5, ∃ J K, (pieces w)[k.pieceId]? = some J ∧
    (pieces w.reverse)[(opposite w k).pieceId]? = some K ∧
    Mirror (pieceRuns w J) (pieceRuns w.reverse K) ∧
    MaximalRankAt (steps (pieceRuns w J)) 5 k.first k.first k.last ∧
    MaximalRankAt (steps (pieceRuns w.reverse K)) 5 (opposite w k).first (opposite w k).first
      (opposite w k).last
  returnCount : ∀ k ∈ chains w 5, (members w.reverse (opposite w k)).card = (members w k).card ∧
    countSteps (opposite w k) = countSteps k ∧ (members w k).card = countSteps k
  returnCorr : ∀ k ∈ chains w 5, ∀ a ∈ members w k,
    mirrorCharge w k a ∈ members w.reverse (opposite w k) ∧
      (mirrorCharge w k a).runId = runCount w k.pieceId + 5 - a.runId ∧
      key (mirrorCharge w k a) = reflectMark (key a)
  returnInvol : ∀ k ∈ chains w 5, ∀ a ∈ members w k,
    mirrorCharge w.reverse (opposite w k) (mirrorCharge w k a) = a
  returnBij : ∀ k ∈ chains w 5,
    Set.BijOn (mirrorCharge w k) (members w k) (members w.reverse (opposite w k))
  returnSum : ∀ k ∈ chains w 5, ∀ g : Charge → Int,
    ∑ b ∈ members w.reverse (opposite w k), g b = ∑ a ∈ members w k, g (mirrorCharge w k a)
  orderReversed : ∀ k ∈ chains w 5, ∀ i j, i + j + 1 = countSteps k →
    mirrorCharge w k (read w k i) = read w.reverse (opposite w k) j ∧
      key (read w.reverse (opposite w k) j) = reflectMark (key (read w k i))
  labelsReversed : ∀ k ∈ chains w 5,
    marksIn w.reverse (opposite w k) = (marksIn w k).reverse.map reflectMark
  firstLast : ∀ k ∈ chains w 5,
    mirrorCharge w k (read w k 0) = read w.reverse (opposite w k) (countSteps (opposite w k) - 1) ∧
      mirrorCharge w k (read w k (countSteps k - 1)) = read w.reverse (opposite w k) 0
  usedCorr : ∀ k ∈ chains w 5, used w.reverse (opposite w k) = (used w k).image reflectMark ∧
    (used w.reverse (opposite w k)).card = (used w k).card
  multCorr : ∀ k ∈ chains w 5, ∀ m, multiplicity w.reverse (opposite w k) (reflectMark m) =
    multiplicity w k m
  laterPay : ∀ k ∈ chains w 5, ∀ a ∈ members w k, k.first < a.runId →
    a.before.length = 6 ∧ pay a = width (key a) 2
  forwardBonus : ∀ k ∈ chains w 5,
    ((read w k 0).before.length = 6 ∧ entryBonus w k = 0) ∨
      ((read w k 0).before.length = 7 ∧ entryBonus w k = width (key (read w k 0)) 1)
  reverseBonus : ∀ k ∈ chains w 5,
    ((read w.reverse (opposite w k) 0).before.length = 6 ∧ entryBonus w.reverse (opposite w k) = 0) ∨
      ((read w.reverse (opposite w k) 0).before.length = 7 ∧
        entryBonus w.reverse (opposite w k) = width (key (read w k (countSteps k - 1))) 3)
  bonusBounds : ∀ k ∈ chains w 5,
    0 ≤ entryBonus w k ∧ entryBonus w k ≤ width (key (read w k 0)) 1 ∧
      0 ≤ entryBonus w.reverse (opposite w k) ∧
      entryBonus w.reverse (opposite w k) ≤ width (key (read w k (countSteps k - 1))) 3 ∧
      entryBonus w k + entryBonus w.reverse (opposite w k) ≤ 4
  pairExact : ∀ k ∈ chains w 5,
    pairPay w k = 2 * (∑ a ∈ members w k, width (key a) 2) +
      entryBonus w k + entryBonus w.reverse (opposite w k)
  pairUsed : ∀ k ∈ chains w 5,
    pairPay w k = 2 * (∑ m ∈ used w k, multiplicity w k m * width m 2) +
      entryBonus w k + entryBonus w.reverse (opposite w k)
  literalReversed : ∀ k ∈ chains w 5, ∀ a ∈ members w k,
    (mirrorCharge w k a).label = a.label.reverse
  sliding : ∀ k ∈ chains w 5, ∀ i < countSteps k, ∀ j < 5,
    width (key (read w k i)) j = strip w k (i+j)
  scaledIdentity : ∀ k ∈ chains w 5,
    6 * (2 * (∑ a ∈ members w k, width (key a) 2) + width (key (read w k 0)) 1 +
      width (key (read w k (countSteps k - 1))) 3) =
      (∑ a ∈ members w k, phaseWeight (key a)) + endWeight w k
  scaledBound : ∀ k ∈ chains w 5,
    6 * pairPay w k ≤ (∑ a ∈ members w k, phaseWeight (key a)) + endWeight w k
  scaledUsed : ∀ k ∈ chains w 5,
    6 * pairPay w k ≤ (∑ m ∈ used w k, multiplicity w k m * phaseWeight m) + endWeight w k
  endBound : ∀ k ∈ chains w 5,
    endWeight w k ≤ 24
  singletonEnd : ∀ k ∈ chains w 5, countSteps k = 1 →
    endWeight w k = phaseWeight (key (read w k 0))
  singletonTotal : ∀ k ∈ chains w 5, countSteps k = 1 →
    (∑ a ∈ members w k, phaseWeight (key a)) + endWeight w k =
      2 * phaseWeight (key (read w k 0))
  rowIdentity : rowPay w 5 + rowPay w.reverse 5 = ∑ k ∈ chains w 5, pairPay w k
  remainsForward : (w.length : Int) + H w ≤ 1201452 + rowPay w 5 ∧ (w.length : Int) ≤ 1201452 + rowPay w 5
  remainsReverse : (w.reverse.length : Int) + H w.reverse ≤ 1201452 + rowPay w.reverse 5 ∧
    (w.reverse.length : Int) ≤ 1201452 + rowPay w.reverse 5
  pairedRemains : 2 * (w.length : Int) + H w + H w.reverse ≤ 2402904 + ∑ k ∈ chains w 5, pairPay w k

/-- The reversed word of a free word is free. -/
theorem free_reversed (w : List Letter) (hw : Free 3 w) : Free 3 w.reverse := free_reverse hw

/-- L5 for the reversed word: `|w| + H(w.reverse) ≤ 1201452 + P₅(w.reverse)`. -/
theorem remains_reverse (w : List Letter) (hw : Free 3 w) :
    (w.reverse.length : Int) + H w.reverse ≤ 1201452 + rowPay w.reverse 5 ∧
      (w.reverse.length : Int) ≤ 1201452 + rowPay w.reverse 5 :=
  L5.five_remains w.reverse (free_reverse hw)

/-- Both readings together: `2|w| + H(w) + H(w.reverse) ≤ 2402904 + Σ_{k ∈ chains w 5} Q(k)`. -/
theorem paired_remains (w : List Letter) (hw : Free 3 w) :
    2 * (w.length : Int) + H w + H w.reverse ≤ 2402904 + ∑ k ∈ chains w 5, pairPay w k := by
  have F := (L5.five_remains w hw).1
  have R := (remains_reverse w hw).1
  have E := row_pair w
  rw [List.length_reverse] at R
  linarith

/-- The L6 package for an arbitrary free seven-letter word. -/
theorem reversal_package (w : List Letter) (hw : Free 3 w) : Reversal w where
  freeReversed := free_reverse hw
  pieceCount := pieces_reverse_length w
  pieceCorr := fun _ _ h => piece_mirror h
  chainCorr := fun _ hk => opposite_chain hk
  involution := fun _ hk => opposite_twice hk
  chainImage := chains_opposite w
  chainInj := opposite_injOn w
  chainBij := opposite_bijOn w
  chainSum := sum_chains_opposite w
  maximality := fun _ hk => opposite_maximal hk
  returnCount := fun _ hk => ⟨members_card_opposite hk, opposite_count hk, member_count hk⟩
  returnCorr := fun _ hk _ ha => mirror_facts hk ha
  returnInvol := fun _ hk _ ha => mirror_involutive hk ha
  returnBij := fun _ hk => mirror_bijOn hk
  returnSum := fun _ hk g => sum_opposite_members hk g
  orderReversed := fun _ hk _ _ ij => ⟨mirror_index hk ij, mirror_read hk ij⟩
  labelsReversed := fun _ hk => marks_opposite hk
  firstLast := fun _ hk => ⟨mirror_first hk, mirror_last hk⟩
  usedCorr := fun _ hk => ⟨used_opposite hk, used_card_opposite hk⟩
  multCorr := fun _ hk m => multiplicity_opposite hk m
  laterPay := fun _ hk _ ha hl => later_pay hk ha hl
  forwardBonus := fun _ hk => entry_bonus hk
  reverseBonus := fun _ hk => reverse_bonus hk
  bonusBounds := fun _ hk => bonus_bounds hk
  pairExact := fun _ hk => pair_pay hk
  pairUsed := fun _ hk => pair_pay_used hk
  literalReversed := fun _ hk _ ha => mirror_literal hk ha
  sliding := fun _ hk _ hi _ hj => coord_strip hk hi hj
  scaledIdentity := fun _ hk => scaled_identity hk
  scaledBound := fun _ hk => scaled_pair_le hk
  scaledUsed := fun _ hk => scaled_used hk
  endBound := fun _ hk => end_weight_le hk
  singletonEnd := fun _ _ hn => end_singleton hn
  singletonTotal := fun _ hk => singleton_identity hk
  rowIdentity := row_pair w
  remainsForward := L5.five_remains w hw
  remainsReverse := remains_reverse w hw
  pairedRemains := paired_remains w hw

end ZiminF37.L6
