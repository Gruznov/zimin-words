import ZiminF37.L4.Final

/-! Consumer checks over the original alphabet and the unchanged semantics of L1. -/
open ZiminF37 ZiminF37.L3 ZiminF37.L4

#check (length_balance : ∀ w : List (Fin 7), Free 3 w → LengthBalance w)
#check (rank_six_bound : ∀ w : List (Fin 7), Free 3 w → rowPay w 6 ≤ 967680)
#print axioms ZiminF37.L4.length_balance
#print axioms ZiminF37.L4.rank_six_bound
#print axioms ZiminF37.L4.label_spaces
#print axioms ZiminF37.L4.potential_laws
#print axioms ZiminF37.L4.coarse_length_le

variable (w : List (Fin 7)) (hw : Free 3 w)
include hw

example : (w.length : Int) + H w =
    126 + rowPay w 1 + rowPay w 2 + rowPay w 3 + rowPay w 4 + rowPay w 5 + rowPay w 6 :=
  (length_balance w hw).balanceEq
example : (w.length : Int) + H w = 126 + totalPay w := (length_balance w hw).balanceTotal
example : H w = (14 - ((deleted w).card : Int)) + 14 * (8 - ((pieces w).length : Int)) +
    ((pieces w).map (finalPhi w)).sum + ((pieces w).map (pieceSlack w)).sum :=
  (length_balance w hw).lossTerms
example : 0 ≤ H w := (length_balance w hw).lossNonneg
example : ∀ J ∈ pieces w, 0 ≤ finalPhi w J := (length_balance w hw).finalNonneg
example : ∀ J ∈ pieces w, 0 ≤ pieceSlack w J := (length_balance w hw).slackNonneg
example : ∀ a ∈ scan w, a.before.length < 7 → pay a < beta a.internal.length (key a) :=
  (length_balance w hw).shortPay
example : ∀ a ∈ scan w, a.chain.first < a.runId → pay a = alpha a.internal.length (key a) :=
  (length_balance w hw).laterPay
example : ∀ a ∈ scan w, a.internal.length = 4 →
    (a.before.length = 5 ∧ pay a = width (key a) 2) ∨
    (a.before.length = 6 ∧ pay a = width (key a) 1 + width (key a) 2) ∨
    (a.before.length = 7 ∧ pay a = width (key a) 0 + width (key a) 1 + width (key a) 2) :=
  (length_balance w hw).rankFour
example : ∀ a ∈ scan w, a.internal.length = 5 →
    (a.before.length = 6 ∧ pay a = width (key a) 2) ∨
    (a.before.length = 7 ∧ pay a = width (key a) 1 + width (key a) 2) :=
  (length_balance w hw).rankFive
example : ∀ a ∈ scan w, a.internal.length = 5 → a.chain.first < a.runId →
    a.before.length = 6 ∧ pay a = width (key a) 2 := (length_balance w hw).rankFiveLater
example : ∀ a ∈ scan w, a.internal.length = 6 →
    a.before.length = 7 ∧ pay a = width (key a) 2 := (length_balance w hw).rankSix
example : ∀ m : Mark, (fiber (actual w) m).card ≤ 2 := (length_balance w hw).labelCount
example : ∀ r, ∑ k ∈ chains w r, chainPay w k = rowPay w r := (length_balance w hw).chainSums
example : rowPay w 6 ≤ 967680 := (length_balance w hw).rowSix
example : w.length ≤ 1999158 := (length_balance w hw).coarseLength
omit hw

example : H [] = 126 ∧ ∀ r, rowPay [] r = 0 := empty_balance
example : ∀ r, (marks r).card = (7 : Nat).descFactorial (r + 1) * 2 ^ r := label_spaces.card
example : (marks 6).card = 322560 := card_marks_six
example : ∑ m ∈ marks 6, width m 2 = 483840 := label_spaces.thirdSix
example : ∑ m ∈ marks 5, beta 5 m = 483840 := beta_sum_five
example : ∀ rs : List Run, rs.length = 4 → phiLow rs = phiHigh rs := potential_laws.branchesAgree
