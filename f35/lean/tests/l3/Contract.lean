import ZiminF35.L3.Final

open ZiminF35 ZiminF35.L3

example (w : List (Fin 5)) (hw : Free 3 w) :
    CutSpec w (pieces w) (deleted w) ∧ ScanSpec w (pieces w) (scan w) :=
  ⟨cut_spec w hw,scan_spec w hw⟩

example {w : List (Fin 5)} (hw : Free 3 w) {p : Nat} {a : Charge}
    (h : a ∈ scan w) (old : OccursAt a.label w p) (earlier : p < a.start) :
    ∃ r : Run, a.before = r :: a.internal ∧ r.toSpan.stop - 1 = a.start :=
  later_first hw h old earlier

example {w : List (Fin 5)} (hw : Free 3 w) {a b : Charge}
    (ha : a ∈ scan w) (hb : b ∈ scan w) (hs : a.start < b.start) (hm : a.label = b.label) :
    a.chain = b.chain ∧ a.pieceId = b.pieceId ∧
    b.runId = a.runId + a.internal.length + 1 ∧
    b.internal.map (·.size) = a.internal.map (·.size) := repeat_chain hw ha hb hs hm

example {w : List (Fin 5)} (hw : Free 3 w) {u : Nat} (h : u+1 < w.length)
    (seam : ¬ ∃ J ∈ pieces w, J.Has u ∧ J.Has (u+1)) :
    ∃ r : Run, MaxRun w r ∧ 3 ≤ r.size ∧ r.Has u ∧ r.Has (u+1) :=
  cut_boundary hw h seam
