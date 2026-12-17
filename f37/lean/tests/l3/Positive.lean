import ZiminF37.L3.Final
open ZiminF37 ZiminF37.L3

example {w : List (Fin 7)} (hw : Free 3 w) {a b : Charge} (ha : a ∈ scan w) (hb : b ∈ scan w)
    (hs : a.start < b.start) (hm : a.label = b.label) :
    a.internal.length + 1 ≤ (labelsOfChain w a.chain).card :=
  ((cut_scan_chains w hw).repeats a ha b hb hs hm).2.2.2.2.2.2.2

example {w : List (Fin 7)} (hw : Free 3 w) {a : Charge} (ha : a ∈ scan w) :
    a.internal.length ≤ 6 :=
  ((cut_scan_chains w hw).scanSpec.occurrence a ha).2.2.1.2

example {w : List (Fin 7)} {a : Charge} (ha : a ∈ scan w) (hr : a.internal.length = 5)
    (later : a.chain.first < a.runId) : a.before.length = 6 :=
  charge_five_tail_later ha hr later

example {w : List (Fin 7)} {a : Charge} (ha : a ∈ scan w) (hr : a.internal.length = 5) :
    a.before.length = 6 ∨ a.before.length = 7 :=
  charge_five_tail ha hr

example {rs : List Run} {i lo hi : Nat} (hc : MaximalRankAt (steps rs) 4 i lo hi) :
    (rankFourBand rs lo hi).length = (hi+1-lo)+3 :=
  (rank_four_windows hc).2.1

example {w : List (Fin 7)} (hw : Free 3 w) {a b : Charge} (ha : a ∈ scan w) (hb : b ∈ scan w)
    (hs : a.start < b.start) (hm : a.label = b.label) :
    ∃ i, (scan w)[i]? = some a ∧ (scan w)[i + (a.internal.length + 1)]? = some b ∧
      ∀ t, t ≤ a.internal.length + 1 → ∃ c, (scan w)[i+t]? = some c ∧ c ∈ scan w ∧
        c.pieceId = a.pieceId ∧ c.runId = a.runId + t ∧ c.chain = a.chain :=
  repeat_return_index hw ha hb hs hm

example {w : List (Fin 7)} (hw : Free 3 w) {r : Run} (hr : MaxRun w r) :
    r.size ≤ 6 :=
  (cut_scan_chains w hw).runBound r hr

example {w : List (Fin 7)} (hw : Free 3 w) :
    (pieces w).length ≤ 8 :=
  (cut_scan_chains w hw).cutSpec.part_count

example {w : List (Fin 7)} (hw : Free 3 w) {a b : Charge} (ha : a ∈ scan w) (hb : b ∈ scan w)
    (hs : a.start < b.start) (hm : a.label = b.label) :
    b.start = a.start + a.label.length - 1 ∨ b.start = a.start + a.label.length :=
  ((cut_scan_chains w hw).repeats a ha b hb hs hm).1

example : ∀ w : List (Fin 7), Free 3 w → CutScanChains w :=
  cut_scan_chains
