import ZiminF35.L5.Final
open ZiminF35 ZiminF35.L3 ZiminF35.L4 ZiminF35.L5

example (w : List (Fin 5)) (hw : Free 3 w) (τ : List (Fin 5)) (ht : τ ∈ orders) :
    orderLoss w τ = 0 → 4 ≤ orderLoss w.reverse (revOrder τ) := zero_forward hw ht
example (w : List (Fin 5)) (hw : Free 3 w) (τ : List (Fin 5)) (ht : τ ∈ orders) :
    orderLoss w.reverse (revOrder τ) = 0 → 4 ≤ orderLoss w τ := zero_reverse hw ht
example {w τ} (hw : Free 3 w) (ht : τ ∈ orders) (h : orderLoss w τ ≤ 1) :
    ∃ cs : List L2.Chain, (∀ c ∈ cs, c.Legal) ∧ L2.Separate (cs.map L2.Chain.direct) ∧
    L2.union (cs.map L2.Chain.direct)=L2.full ∧ (L2.sumF (cs.map L2.Chain.direct) : Int) ≤ 4*orderLoss w τ ∧
    (L2.sumR (cs.map L2.Chain.direct) : Int) ≤ 4*orderLoss w.reverse (revOrder τ) := ⟨_,transfer hw ht h⟩
example {w k} (h : k ∈ chains w 3) : opposite w.reverse (opposite w k)=k ∧
    marksIn w.reverse (opposite w k)=(marksIn w k).reverse.map reflectMark := ⟨opposite_twice h,marks_opposite h⟩
example {w τ k} (hw : Free 3 w) (h : τ ∈ orders) (low : orderLoss w τ ≤ 1) (hk : k ∈ orderChains w τ) :
    1 ≤ countSteps k ∧ countSteps k ≤ 16 := ((small_loss hw h low).2 k hk).2
example {w k} (h : k ∈ chains w 3) (a : {a // a ∈ members w k}) :
    key (chargeEquiv h a).val = reflectMark (key a.val) := chargeEquiv_mark h a
example {w k} (h : k ∈ chains w 3) (m : Mark) : multiplicity w.reverse (opposite w k) (reflectMark m)=multiplicity w k m := multiplicity_opposite h m
