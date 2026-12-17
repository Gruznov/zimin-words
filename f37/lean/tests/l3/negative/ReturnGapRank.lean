import ZiminF37.L3.Final

open ZiminF37 ZiminF37.L3

example {w : List (Fin 7)} (hw : Free 3 w) {a b : Charge} (ha : a ∈ scan w) (hb : b ∈ scan w)
    (hs : a.start < b.start) (hm : a.label = b.label) :
    ∃ i, (scan w)[i]? = some a ∧ (scan w)[i + a.internal.length]? = some b ∧
      ∀ t, t ≤ a.internal.length + 1 → ∃ c, (scan w)[i+t]? = some c ∧ c ∈ scan w ∧
        c.pieceId = a.pieceId ∧ c.runId = a.runId + t ∧ c.chain = a.chain :=
  repeat_return_index hw ha hb hs hm
