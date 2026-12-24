import ZiminF38.L4.Balance

/-!
# L4 · from freeness to a bound by the seven actual rows

The signed payments, all four losses and the upper allowances are in
thirds. The proof does not extend cyclic widths beyond a single repeat.
-/
namespace ZiminF38.L4
open L3

theorem length_le_rows (w : List Letter) (hw : Free 3 w) :
    3 * (w.length : Int) ≤
      480 + rowPay w 1 + rowPay w 2 + rowPay w 3 + rowPay w 4 +
      rowPay w 5 + rowPay w 6 + rowPay w 7 := by
  have eq := source_balance w
  have h := H_nonneg hw
  omega

theorem row_le_allowances (w : List Letter) (r : Nat) :
    rowPay w r ≤ ∑ a ∈ row w r, allowance a := by
  unfold rowPay
  have bound (s : Finset Charge) (hs : ∀ a ∈ s, pay w a ≤ allowance a) :
      (∑ a ∈ s, pay w a) ≤ ∑ a ∈ s, allowance a := by
    induction s using Finset.induction_on with
    | empty => simp
    | @insert a s ha ih =>
      rw [Finset.sum_insert ha, Finset.sum_insert ha]
      have h := hs a (by simp)
      have t := ih fun b hb => hs b (by simp [hb])
      omega
  exact bound _ fun _ ha => pay_le_allowance (mem_row.mp ha).1

structure LengthBalance (w : List Letter) : Prop where
  balance : 3 * (w.length : Int) + H w = 480 + totalPay w
  losses : 0 ≤ deletionLoss w ∧ 0 ≤ pieceLoss w ∧ 0 ≤ finalLoss w ∧ 0 ≤ slackLoss w
  piecesExact : ∀ pid J, (pieces w)[pid]? = some J →
    3 * (J.size : Int) =
      terminal w J - pieceSlack w J + ((pieceCharges w pid J).map (pay w)).sum
  states : ∀ J ∈ pieces w, ∀ i : Nat,
    let rs := longest ((pieceRuns w J).take i)
    0 ≤ potential rs ∧ potential rs ≤ 6 * (rs.length : Int) ∧ rs.length ≤ 8
  fresh : ∀ J ∈ pieces w, ∀ s ∈ steps (pieceRuns w J),
    s.transition = .first ∨ s.transition = .newLetter → net s ≤ 0
  later : ∀ a ∈ scan w, a.chain.first < a.runId → ∃ old : Run, a.before = old :: a.internal
  prices : ∀ a ∈ scan w, pay w a ≤ beta3 (sizes a.internal) ∧
    (a.chain.first < a.runId → pay w a ≤ alpha3 (sizes a.internal))
  rows : ∀ r, rowPay w r ≤ ∑ a ∈ row w r, allowance a
  total : 3 * (w.length : Int) ≤
    480 + rowPay w 1 + rowPay w 2 + rowPay w 3 + rowPay w 4 +
    rowPay w 5 + rowPay w 6 + rowPay w 7

theorem length_balance (w : List Letter) (hw : Free 3 w) : LengthBalance w where
  balance := source_balance_total w
  losses := H_terms_nonneg hw
  piecesExact := fun _ _ hj => piece_balance hj
  states := fun _ hj i => state_bounds hj i
  fresh := fun _ hj _ hs hf => fresh_nonpos hj hs hf
  later := fun _ ha h => later_entry ha h
  prices := fun _ ha => pay_bounds ha
  rows := row_le_allowances w
  total := length_le_rows w hw

end ZiminF38.L4
