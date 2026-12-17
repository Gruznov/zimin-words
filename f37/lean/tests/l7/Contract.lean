import ZiminF37.L7.Final

/-! Exact target and intermediate results stated independently of the proof bodies. -/
open ZiminF37 ZiminF37.L3 ZiminF37.L4 ZiminF37.L6 ZiminF37.L7

#check (ZiminF37.upper_bound : ∀ w : List (Fin 7), Free 3 w → w.length ≤ 1735692)
#print axioms ZiminF37.upper_bound
#print axioms ZiminF37.L7.chain_budget
#print axioms ZiminF37.L7.scaled_row
#print axioms ZiminF37.L7.budget_total
#print axioms ZiminF37.L7.small_cover

example : values.length = 32 ∧ (List.range 32).all rowOK = true := rows
example : values.sum = 120 := sumG
example : (List.range 64).all vertexOK = true := vertices
example : Function.Bijective decode5 := decode5_bijective
example : ∀ x : Fin 5 → Bool, ∃ n : Fin 32, code5 x = n.val ∧ decode5 n = x := code5_complete
example : ∀ n i, n < 64 → i < 6 →
    6 * (vertex n i + vertex n (i+1)) ≤ ((List.range 6).map (projection n)).sum :=
  fun _ _ hn hi => vertex_cover_at hn hi
example : (∑ x : Fin 5 → Bool, (payment (code5 x) : Int)) = 1272 := budget_types
example : (∑ m ∈ marks 5, budget m) = 5040 * 1272 := budget_total
example : ∀ m ∈ marks 5, 3 ≤ premium m := fun _ h => premium_min h
example : ∀ m ∈ marks 5, 12 ≤ phaseWeight m := fun _ h => phase_min h

variable (w : List (Fin 7)) (hw : Free 3 w)
include hw

example : ∀ k ∈ chains w 5, (∀ m ∈ used w k, multiplicity w k m = 2) → countSteps k ≠ 14 :=
  fun _ hk all2 => not_fourteen hw hk all2
example : ∀ k ∈ chains w 5, (∀ m ∈ used w k, multiplicity w k m = 2) → (used w k).card < 8 →
    countSteps k = 12 ∧ ∀ i < 6, key (read w k i) = key (read w k (i+6)) :=
  fun _ hk h s => ⟨(small_doubled hw hk h s).1, (small_doubled hw hk h s).2.1⟩
example : ∀ k ∈ chains w 5, (∀ m ∈ used w k, multiplicity w k m = 2) → (used w k).card < 8 →
    endWeight w k ≤ ∑ m ∈ used w k, premium m := fun _ hk => small_cover hw hk
example : ∀ k ∈ chains w 5, endWeight w k ≤
    (∑ m ∈ used w k, (2 - multiplicity w k m) * phaseWeight m) + ∑ m ∈ used w k, premium m :=
  fun _ hk => end_cover hw hk
example : ∀ k ∈ chains w 5, 6 * (chainPay w k + chainPay w.reverse (opposite w k)) ≤
    ∑ m ∈ used w k, (2 * phaseWeight m + premium m) := fun _ hk => chain_budget hw hk
example : 6 * (rowPay w 5 + rowPay w.reverse 5) ≤ 5040 * 1272 := scaled_row hw
example : rowPay w 5 + rowPay w.reverse 5 ≤ 1068480 := paired_five hw
example : 2 * (w.length : Int) + H w + H w.reverse ≤ 3471384 := paired_length hw
example : w.length ≤ 1735692 := ZiminF37.upper_bound w hw
