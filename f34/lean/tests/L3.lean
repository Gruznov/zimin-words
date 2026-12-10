import ZiminF34.L3.Certified
import ZiminF34.CheckFree

open ZiminF34 ZiminF34.L2 ZiminF34.L3

set_option maxRecDepth 100000
set_option maxHeartbeats 8000000

private def twoLetter : List Letter := [0,1,0,1,0]
private def aba : Mark := ⟨0,[(1,1)]⟩
private def absent : Mark := ⟨0,[(2,1)]⟩
private def mixed : List Letter := [0,1,2,2,3,0]
private def prices (w : List Letter) :=
  (L2.scan w).map fun a => (a.before.length, a.internal.length, pay a)

-- Empty cut, absent marks, and both endpoint inequalities on an incomplete alphabet.
example : pieces [] = [] ∧ lossZero [] = 48 ∧ lossA [] = 180 := by decide +kernel
example : Free 3 twoLetter := free_of_checkFree (by decide +kernel)
example : count twoLetter aba = 2 ∧ count twoLetter absent = 0 := by decide +kernel
example : (L2.scan twoLetter).map (fun a => (a.chain.first,a.runId,pay a)) =
    [(2,2,1),(2,3,1),(2,4,1)] := by decide +kernel
example : (rowPay twoLetter 1,lossZero twoLetter,lossA twoLetter) = (3,46,175) := by decide +kernel

-- Rank two: the same internal widths (2,1) have different entry prices.
example : prices [0,1,1,2,0] = [(3,2,1)] := by decide +kernel
example : prices [3,0,1,1,2,0,1] = [(4,2,3),(3,2,1)] := by decide +kernel

-- Rank three: (1,2,1) pays two; changing to (2,1,2) pays one.
example : prices mixed = [(4,3,2)] := by decide +kernel
example : prices [0,1,1,2,3,3,0] = [(4,3,1)] := by decide +kernel
example : count mixed ⟨0,[(1,1),(2,2),(3,1)]⟩ = 1 := by decide +kernel
example : tripleLoss mixed [0,1,2] = 44 := by decide +kernel
example : (⟨0,[(1,1),(2,2),(3,1)]⟩ : Mark).order ≠
    (⟨0,[(3,1),(2,2),(1,1)]⟩ : Mark).order := by decide +kernel

-- The individual beta can be exceeded by repeated payments on a single label.
private def repeatedEntry : List Letter := [2,3,0,1,1,0,1,1,0]
example : Free 3 repeatedEntry := free_of_checkFree (by decide +kernel)
example : ((L2.scan repeatedEntry).filter (fun a => a.label == [0,1,1,0])).map pay = [5,2] ∧
    beta ⟨0,[(1,2)]⟩ = 6 := by decide +kernel
example : orderLoss mixed [0,1,2,3] = 94 := by decide +kernel
example : orderLoss mixed [0,3,2,1] = 96 := by decide +kernel
example : missingOne twoLetter = 122 := by decide +kernel

-- Evaluate the actual deficits, retaining every class even for a missing letter.
example : (∑ τ ∈ triples, tripleLoss twoLetter τ) = 352 ∧
    (∑ σ ∈ orders, orderLoss twoLetter σ) = 576 := by
  rw [← triple_balance,← order_balance]
  decide +kernel
example : (∑ τ ∈ triples, tripleLoss mixed τ) = 352 ∧
    (∑ σ ∈ orders, orderLoss mixed σ) = 574 := by
  rw [← triple_balance,← order_balance]
  decide +kernel
example : 1108 - (twoLetter.length : Int) = lossA twoLetter +
    (∑ τ ∈ triples, tripleLoss twoLetter τ) + ∑ σ ∈ orders, orderLoss twoLetter σ := by
  rw [← triple_balance,← order_balance]
  decide +kernel

#check @ZiminF34.L3.new_step_table
#check @ZiminF34.L3.return_equation
#check @ZiminF34.L3.return_positive
#check @ZiminF34.L3.piece_balance
#check @ZiminF34.L3.chain_one
#check @ZiminF34.L3.chain_two
#check @ZiminF34.L3.finite_budgets
#check @ZiminF34.L3.count_literal
#check @ZiminF34.L3.used_iff_charged
#check @ZiminF34.L3.triple_used_iff_charged
#check @ZiminF34.L3.one_decomposition
#check @ZiminF34.L3.two_decomposition
#check @ZiminF34.L3.rank_three_pay
#check @ZiminF34.L3.rank_budgets
#check @ZiminF34.L3.zero_terms_nonneg
#check @ZiminF34.L3.triple_balance
#check @ZiminF34.L3.order_balance
#check @ZiminF34.L3.exact_balance
#check @ZiminF34.L3.balance_with_signs
#check @ZiminF34.L3.free_length_le_1108

#print axioms ZiminF34.L3.mem_actual
#print axioms ZiminF34.L3.mem_members
#print axioms ZiminF34.L3.mem_row
#print axioms ZiminF34.L3.chain_data
#print axioms ZiminF34.L3.member_rank
#print axioms ZiminF34.L3.member_at
#print axioms ZiminF34.L3.entry_exists
#print axioms ZiminF34.L3.used_legal
#print axioms ZiminF34.L3.used_unique
#print axioms ZiminF34.L3.fiber_bound
#print axioms ZiminF34.L3.group_const
#print axioms ZiminF34.L3.sum_chains
#print axioms ZiminF34.L3.scan_nodup
#print axioms ZiminF34.L3.rank_partition
#print axioms ZiminF34.L3.source_balance
#print axioms ZiminF34.L3.final_phi_nonneg
#print axioms ZiminF34.L3.piece_slack_nonneg
#print axioms ZiminF34.L3.zero_terms_nonneg
#print axioms ZiminF34.L3.lossA_nonneg
#print axioms ZiminF34.L3.signed_balance
#print axioms ZiminF34.L3.balance_with_signs
#print axioms ZiminF34.L3.exact_balance
#print axioms ZiminF34.L3.free_length_le_1108
#print axioms ZiminF34.L3.used_iff_charged
#print axioms ZiminF34.L3.triple_used_iff_charged
#print axioms ZiminF34.L3.mult_le
#print axioms ZiminF34.L3.entry_repeat
#print axioms ZiminF34.L3.different_keys
#print axioms ZiminF34.L3.adjacent_width
#print axioms ZiminF34.L3.one_base
#print axioms ZiminF34.L3.two_base
#print axioms ZiminF34.L3.rho_one_low
#print axioms ZiminF34.L3.chain_one
#print axioms ZiminF34.L3.finite_budgets
#print axioms ZiminF34.L3.same_piece_index
#print axioms ZiminF34.L3.eq_at_index
#print axioms ZiminF34.L3.chain_at
#print axioms ZiminF34.L3.shift_window
#print axioms ZiminF34.L3.cycle_shift
#print axioms ZiminF34.L3.adjacent_order
#print axioms ZiminF34.L3.chain_order
#print axioms ZiminF34.L3.key_repeat
#print axioms ZiminF34.L3.key_outer
#print axioms ZiminF34.L3.spell_key
#print axioms ZiminF34.L3.mem_blocks
#print axioms ZiminF34.L3.mem_marks
#print axioms ZiminF34.L3.key_mem
#print axioms ZiminF34.L3.legal_spell_injective
#print axioms ZiminF34.L3.count_literal
#print axioms ZiminF34.L3.triple_chain_data
#print axioms ZiminF34.L3.sum_triple_chains
#print axioms ZiminF34.L3.one_decomposition
#print axioms ZiminF34.L3.two_decomposition
#print axioms ZiminF34.L3.one_loss_nonneg
#print axioms ZiminF34.L3.triple_loss_nonneg
#print axioms ZiminF34.L3.triple_balance
#print axioms ZiminF34.L3.rank_three_pay
#print axioms ZiminF34.L3.count_le_two
#print axioms ZiminF34.L3.order_loss_nonneg
#print axioms ZiminF34.L3.order_balance
#print axioms ZiminF34.L3.rank_budgets
#print axioms ZiminF34.L3.phi_nonneg
#print axioms ZiminF34.L3.credit_eq
#print axioms ZiminF34.L3.state_after
#print axioms ZiminF34.L3.nonreturn_slack
#print axioms ZiminF34.L3.local_account
#print axioms ZiminF34.L3.chain_fields
#print axioms ZiminF34.L3.short_before
#print axioms ZiminF34.L3.entry_state
#print axioms ZiminF34.L3.price_one
#print axioms ZiminF34.L3.price_two
#print axioms ZiminF34.L3.price_three
#print axioms ZiminF34.L3.steps_snoc
#print axioms ZiminF34.L3.net_telescope
#print axioms ZiminF34.L3.widths_eq_length
#print axioms ZiminF34.L3.piece_balance
#print axioms ZiminF34.L3.rank_one_table
#print axioms ZiminF34.L3.new_step_table
#print axioms ZiminF34.L3.return_equation
#print axioms ZiminF34.L3.return_positive
#print axioms ZiminF34.L3.type_bounds
#print axioms ZiminF34.L3.rho_two_low
#print axioms ZiminF34.L3.rotating_reserve
#print axioms ZiminF34.L3.chain_two
