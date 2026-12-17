import ZiminF37.L6.Final

/-! Public L6 interface tested on the accepted alphabet and literal charges of the original scan. -/
open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6

#check (reversal_package : ∀ w : List (Fin 7), Free 3 w → Reversal w)
#check (opposite_bijOn : ∀ w : List (Fin 7), Set.BijOn (opposite w) (chains w 5) (chains w.reverse 5))
#print axioms ZiminF37.L6.reversal_package
#print axioms ZiminF37.L6.opposite_bijOn
#print axioms ZiminF37.L6.scaled_identity
#print axioms ZiminF37.L6.scaled_pair_le
#print axioms ZiminF37.L6.paired_remains

variable (w : List (Fin 7)) (hw : Free 3 w)
include hw

example : Free 3 w.reverse := (reversal_package w hw).freeReversed
example : (pieces w.reverse).length = (pieces w).length := (reversal_package w hw).pieceCount
example : ∀ k ∈ chains w 5, opposite w.reverse (opposite w k) = k := (reversal_package w hw).involution
example : ∀ k ∈ chains w 5, Set.BijOn (mirrorCharge w k) (members w k)
    (members w.reverse (opposite w k)) := (reversal_package w hw).returnBij
example : ∀ k ∈ chains w 5, ∀ a ∈ members w k,
    (mirrorCharge w k a).label = a.label.reverse := (reversal_package w hw).literalReversed
example : ∀ k ∈ chains w 5, marksIn w.reverse (opposite w k) = (marksIn w k).reverse.map reflectMark :=
  (reversal_package w hw).labelsReversed
example : ∀ k ∈ chains w 5, ∀ m,
    multiplicity w.reverse (opposite w k) (reflectMark m) = multiplicity w k m :=
  (reversal_package w hw).multCorr
example : ∀ k ∈ chains w 5, ∀ i < countSteps k, ∀ j < 5,
    width (key (read w k i)) j = strip w k (i+j) := (reversal_package w hw).sliding
example : ∀ k ∈ chains w 5,
    chainPay w k + chainPay w.reverse (opposite w k) = 2 * (∑ a ∈ members w k, width (key a) 2)
      + entryBonus w k + entryBonus w.reverse (opposite w k) := (reversal_package w hw).pairExact
example : ∀ k ∈ chains w 5,
    6 * (2 * (∑ a ∈ members w k, width (key a) 2) + width (key (read w k 0)) 1 +
      width (key (read w k (countSteps k - 1))) 3) =
      (∑ a ∈ members w k, 3 * (2 * width (key a) 2 + width (key a) 1 + width (key a) 3)) +
      3 * (width (key (read w k 0)) 1 + width (key (read w k 0)) 2 +
        width (key (read w k (countSteps k - 1))) 2 + width (key (read w k (countSteps k - 1))) 3) :=
  (reversal_package w hw).scaledIdentity
example : ∀ k ∈ chains w 5, 6 * pairPay w k ≤ (∑ a ∈ members w k, phaseWeight (key a)) + endWeight w k :=
  (reversal_package w hw).scaledBound
example : ∀ k ∈ chains w 5,
    6 * pairPay w k ≤ (∑ m ∈ used w k, multiplicity w k m * phaseWeight m) + endWeight w k :=
  (reversal_package w hw).scaledUsed
example : ∀ k ∈ chains w 5, endWeight w k ≤ 24 := (reversal_package w hw).endBound
example : ∀ k ∈ chains w 5, countSteps k = 1 → endWeight w k = phaseWeight (key (read w k 0)) :=
  (reversal_package w hw).singletonEnd
example : ∀ k ∈ chains w 5, countSteps k = 1 →
    (∑ a ∈ members w k, phaseWeight (key a)) + endWeight w k = 2 * phaseWeight (key (read w k 0)) :=
  (reversal_package w hw).singletonTotal
example : rowPay w 5 + rowPay w.reverse 5 = ∑ k ∈ chains w 5, pairPay w k :=
  (reversal_package w hw).rowIdentity
example : 2 * (w.length : Int) + H w + H w.reverse ≤ 2402904 + ∑ k ∈ chains w 5, pairPay w k :=
  (reversal_package w hw).pairedRemains
