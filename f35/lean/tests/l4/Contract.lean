import ZiminF35.L4.Final
open ZiminF35 ZiminF35.L3 ZiminF35.L4

example (w : List (Fin 5)) (hw : Free 3 w) : w.length ≤ 10690 := free_length_le_10690 w hw
example {w τ} (hw : Free 3 w) (ht : τ ∈ orders) :
    0 ≤ orderLoss w τ ∧ 4 * (112 - orderPay w τ) =
      missingWeight w τ + ∑ k ∈ orderChains w τ, delta w k :=
  ⟨order_loss_nonneg hw ht,quarter_decomposition hw ht⟩
example {w k g} (hw : Free 3 w) (hk : k ∈ chains w 3) (hg : g ∈ members w k)
    (hi : g.runId = k.first) (single : multiplicity w k (key g) ≤ 1) :
    ((used w k).card : Int) ≤ delta w k + 1 := ((chain_reserve hw hk hg hi).1 single).2
example {w k g} (hw : Free 3 w) (hk : k ∈ chains w 3) (hg : g ∈ members w k)
    (hi : g.runId = k.first) (twice : 1 < multiplicity w k (key g)) :
    ((used w k).card : Int) ≤ delta w k + 4 := ((chain_reserve hw hk hg hi).2 twice).2
example {w k} (hw : Free 3 w) (hk : k ∈ chains w 3) :
    k.last + 1 - k.first ≤ 2 * (used w k).card := (member_count hk) ▸ returns_le_twice_distinct hw k
example {w k g} (hk : k ∈ chains w 3) (hg : g ∈ members w k) (ig : g.runId = k.first)
    {t a} (ha : a ∈ members w k) (ia : a.runId = k.first+t) :
    (address (key a)).1 = (address (key g)).1 + (t : Fin 4) := phase_at hk hg ig t a ha ia
