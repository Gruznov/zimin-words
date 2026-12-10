import ZiminF34.L4.Certified
import ZiminF34.CheckFree

open ZiminF34 ZiminF34.L2 ZiminF34.L3 ZiminF34.L4

set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

private def singletonChain (four : Bool) : Chain := ⟨0,four,false,[false]⟩
private def uniform (w : Bool) : Chain := ⟨0,true,w,List.replicate 6 w⟩
private def oddChain (s : Phase) : Chain := ⟨s,true,true,[false,false,true,false,false,true]⟩
private def evenChain (s : Phase) : Chain := ⟨s,true,true,[true,false,true,true,false,true]⟩
private def tight : Finset Chain := {uniform true,oddChain 0,oddChain 1,oddChain 2}
private def oneLost : Finset Chain := {uniform false,evenChain 0,evenChain 1,evenChain 2}

example : FamilyOK ∅ ∧ loss ∅ = 44 ∧ ends ∅ = 0 := by decide +kernel
example : (L4.pay (singletonChain false),endCount (singletonChain false)) = (1,2) := by decide +kernel
example : (L4.pay (singletonChain true),endCount (singletonChain true)) = (2,2) := by decide +kernel
example : Valid (uniform false) ∧ (trace (uniform false)).count (0,false,false) = 2 := by decide +kernel

-- Two occurrences at distance six, even though no label occurs three times.
private def wrongGap : Chain := ⟨0,true,false,[false,false,false,true,true,false,false]⟩
example : ¬ Valid wrongGap ∧ (∀ t : Token, (trace wrongGap).count t ≤ 2) := by decide +kernel
example : ¬ Valid (⟨0,true,false,List.replicate 7 false⟩ : Chain) ∧
  (trace ⟨0,true,false,List.replicate 7 false⟩).count (0,false,false) = 3 := by decide +kernel
example : ¬ FamilyOK {singletonChain false,singletonChain true} := by decide +kernel
example : FamilyOK tight ∧ loss tight = 0 ∧ ends tight = 0 := by decide +kernel
example : FamilyOK oneLost ∧ loss oneLost = 1 ∧ ends oneLost = 2 := by decide +kernel

-- Remove the necessary (one 11 mark, debt 1, two ends) row from the certificate.
private def missingRow (i : Fin 9) := if i = 4 then shape 0 else shape i
example : withinTable shape (singletonChain true) = true ∧
    withinTable missingRow (singletonChain true) = false := by decide +kernel

example : realFamily [] [0,1,2] = ∅ ∧ tripleLoss [] [0,1,2] = 44 := by decide +kernel
example : realFamily [0,1,0,1,0] [0,1,2] = ∅ := by decide +kernel
example : realFamily [0,1,2,0] [0,1,2] = {singletonChain false} := by decide +kernel
example : realFamily [0,2,1,0] [0,2,1] = {singletonChain false} ∧
    realFamily [0,2,1,0] [0,1,2] = ∅ := by decide +kernel
example : realFamily [1,2,0,1] [0,1,2] = {⟨1,false,false,[false]⟩} := by decide +kernel

private def entryFour : List Letter := [3,0,1,1,2,0,1]
private def entryChain : Chain := ⟨0,true,true,[false,false]⟩
example : Free 3 entryFour := free_of_checkFree (by decide +kernel)
example : realFamily entryFour [0,1,2] = {entryChain} ∧ L4.pay entryChain = 4 ∧
    ends (realFamily entryFour [0,1,2]) = 1 := by decide +kernel
example : (L2.scan entryFour).map (fun a => (a.chain.first,a.chain.last,a.runId)) =
    [(4,5,4),(4,5,5)] := by decide +kernel
example : tripleLoss entryFour [0,1,2] = 40 ∧
    (∑ k ∈ tripleChains entryFour [0,1,2], realEnds entryFour k) = 1 := by decide +kernel

#check @ZiminF34.L4.prefix_valid
#check @ZiminF34.L4.spaced_count
#check @ZiminF34.L4.returns_le
#check @ZiminF34.L4.tokenEquiv
#check @ZiminF34.L4.weight_decode
#check @ZiminF34.L4.literal_decode
#check @ZiminF34.L4.prefix_lower
#check @ZiminF34.L4.verify_sound
#check @ZiminF34.L4.classified
#check @ZiminF34.L4.chain_budget
#check @ZiminF34.L4.family_balance
#check @ZiminF34.L4.low_cover
#check @ZiminF34.L4.zero_ends
#check @ZiminF34.L4.one_ends
#check @ZiminF34.L4.source_row
#check @ZiminF34.L4.real_trace
#check @ZiminF34.L4.transfer_chain
#check @ZiminF34.L4.transfer_family
#check @ZiminF34.L4.real_delta
#check @ZiminF34.L4.missing_agrees
#check @ZiminF34.L4.real_low_ends
#check @ZiminF34.L4.physical_low_ends

#print axioms ZiminF34.L4.prefix_guard
#print axioms ZiminF34.L4.verify_sound
#print axioms ZiminF34.L4.verify_node
#print axioms ZiminF34.L4.real_low_ends
#print axioms ZiminF34.L4.physical_low_ends
#print axioms ZiminF34.L4.classified
#print axioms ZiminF34.L4.chain_budget
#print axioms ZiminF34.L4.weights_total
#print axioms ZiminF34.L4.weights_min
#print axioms ZiminF34.L4.family_balance
#print axioms ZiminF34.L4.low_cover
#print axioms ZiminF34.L4.low_family
#print axioms ZiminF34.L4.zero_ends
#print axioms ZiminF34.L4.one_ends
#print axioms ZiminF34.L4.root_0_false_false
#print axioms ZiminF34.L4.root_0_false_true
#print axioms ZiminF34.L4.root_0_true_false
#print axioms ZiminF34.L4.root_0_true_true
#print axioms ZiminF34.L4.root_1_false_false
#print axioms ZiminF34.L4.root_1_false_true
#print axioms ZiminF34.L4.root_1_true_false
#print axioms ZiminF34.L4.root_1_true_true
#print axioms ZiminF34.L4.root_2_false_false
#print axioms ZiminF34.L4.root_2_false_true
#print axioms ZiminF34.L4.root_2_true_false
#print axioms ZiminF34.L4.root_2_true_true
#print axioms ZiminF34.L4.walk_length
#print axioms ZiminF34.L4.walk_take
#print axioms ZiminF34.L4.walk_widths
#print axioms ZiminF34.L4.spaced_prefix
#print axioms ZiminF34.L4.prefix_valid
#print axioms ZiminF34.L4.spaced_count
#print axioms ZiminF34.L4.returns_le
#print axioms ZiminF34.L4.triple_phases
#print axioms ZiminF34.L4.decoded_legal
#print axioms ZiminF34.L4.widths_decode
#print axioms ZiminF34.L4.encode_decode
#print axioms ZiminF34.L4.decode_injective
#print axioms ZiminF34.L4.decode_image
#print axioms ZiminF34.L4.decode_encode
#print axioms ZiminF34.L4.weight_decode
#print axioms ZiminF34.L4.literal_decode
#print axioms ZiminF34.L4.selected_image
#print axioms ZiminF34.L4.selected_injective
#print axioms ZiminF34.L4.entrance
#print axioms ZiminF34.L4.indexed_price
#print axioms ZiminF34.L4.real_payment
#print axioms ZiminF34.L4.real_last
#print axioms ZiminF34.L4.endpoint_counts
#print axioms ZiminF34.L4.prefix_count_bound
#print axioms ZiminF34.L4.delta_formula
#print axioms ZiminF34.L4.prefix_lower
#print axioms ZiminF34.L4.member_interval
#print axioms ZiminF34.L4.returns_pos
#print axioms ZiminF34.L4.indexed_member
#print axioms ZiminF34.L4.selected_spec
#print axioms ZiminF34.L4.hit_eq
#print axioms ZiminF34.L4.token_eq
#print axioms ZiminF34.L4.member_legal
#print axioms ZiminF34.L4.token_decoded
#print axioms ZiminF34.L4.source_row
#print axioms ZiminF34.L4.token_step
#print axioms ZiminF34.L4.walk_phase
#print axioms ZiminF34.L4.walk_from_indices
#print axioms ZiminF34.L4.real_trace
#print axioms ZiminF34.L4.real_valid
#print axioms ZiminF34.L4.real_labels
#print axioms ZiminF34.L4.transfer_chain
#print axioms ZiminF34.L4.real_disjoint
#print axioms ZiminF34.L4.real_injOn
#print axioms ZiminF34.L4.transfer_family
#print axioms ZiminF34.L4.real_delta
#print axioms ZiminF34.L4.missing_agrees
