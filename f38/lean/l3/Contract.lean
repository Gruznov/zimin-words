import ZiminF38.L3.Final

/-! Typed applications of the L3 interface to an arbitrary free word over `Fin 8`. Each example
restates the intended type explicitly; elaboration checks that the library theorem has it. -/

open ZiminF38 ZiminF38.L3

example (w : List (Fin 8)) (hw : Free 3 w) : CutScanChains w := cut_scan_chains w hw

-- A. Cut.
example (w : List (Fin 8)) (hw : Free 3 w) :
    (gaps w).length ≤ 8 ∧ (pieces w).length ≤ 9 ∧ (deleted w).card ≤ 16 ∧
      w.length = (deleted w).card + ((pieces w).map Span.size).sum :=
  ⟨(cut_scan_chains w hw).cutCount, (cut_scan_chains w hw).cutSpec.part_count,
    (cut_scan_chains w hw).cutSpec.deletion_count, (cut_scan_chains w hw).cutSpec.accounting⟩

example (w : List (Fin 8)) : pieces w = [] ↔ w = [] := pieces_eq_nil_iff w

example {w : List (Fin 8)} (hw : Free 3 w) {r s : Run} (hr : MaxRun w r) (hs : MaxRun w s)
    (hc : r.letter = s.letter) (h₁ : 3 ≤ r.size) (h₂ : 3 ≤ s.size) : r = s ∧ r.size ≤ 6 :=
  ⟨long_run_unique hw hr hs hc h₁ h₂, maxRun_size_le_six hw hr⟩

example {w : List (Fin 8)} {r : Run} (hr : MaxRun w r) (hl : 3 ≤ r.size) :
    ∃ before J K afters, pieces w = before ++ J :: K :: afters ∧ J.start ≤ r.start ∧
      J.stop = r.start + 2 ∧ K.start = r.start + 2 + (r.size - 4) ∧ r.toSpan.stop ≤ K.stop ∧
      K.start + min (r.size - 2) 2 = r.toSpan.stop :=
  long_run_cut hr hl

example {w : List (Fin 8)} (hw : Free 3 w) {J : Span} (hJ : J ∈ pieces w) {r : Run}
    (hr : r ∈ runsFrom J.start ((w.drop J.start).take J.size)) : 0 < r.size ∧ r.size ≤ 2 :=
  (cut_scan_chains w hw).cutSpec.short_runs J hJ r hr

example {w : List (Fin 8)} (hw : Free 3 w) {J : Span} (hJ : J ∈ pieces w) :
    OccursAt ((w.drop J.start).take J.size) w J.start :=
  (cut_scan_chains w hw).cutSpec.factors J hJ

example {w : List (Fin 8)} (hw : Free 3 w) {u : Nat} (h : u+1 < w.length)
    (seam : ¬ ∃ J ∈ pieces w, J.Has u ∧ J.Has (u+1)) :
    ∃ r : Run, MaxRun w r ∧ 3 ≤ r.size ∧ r.Has u ∧ r.Has (u+1) :=
  cut_boundary hw h seam

-- B. Scan.
example {w : List (Fin 8)} (hw : Free 3 w) {a : Charge} (ha : a ∈ scan w) :
    OccursAt a.label w a.start ∧ 1 ≤ a.internal.length ∧ a.internal.length ≤ 7 :=
  let h := (cut_scan_chains w hw).scanSpec.occurrence a ha
  ⟨h.1, h.2.2.1.1, h.2.2.1.2⟩

example {rs : List Run} {j k : Nat} {s : Step} (hs : (steps rs)[j]? = some s) (hk : 0 < k) :
    s.rank = k ↔ k+1 ≤ j ∧ Distinct ((rs.drop (j-(k+1))).take (k+1)) ∧
      (rs[j-(k+1)]?).map Run.letter = (rs[j]?).map Run.letter :=
  rank_iff_window_index hs hk

example {w : List (Fin 8)} {pid : Nat} {J : Span} (hJ : (pieces w)[pid]? = some J)
    {pre : List Run} {old : Run} {mid : List Run} {close : Run} {post : List Run}
    (layout : pieceRuns w J = pre ++ old :: (mid ++ close :: post))
    (hd : Distinct (old :: mid)) (hc : old.letter = close.letter) :
    ∃ a ∈ scan w, a.pieceId = pid ∧ a.runId = pre.length + 1 + mid.length ∧ a.internal = mid ∧
      a.start = old.toSpan.stop - 1 ∧ a.finalPos = close.start ∧
      a.label = old.letter :: (mid.flatMap Run.word ++ [close.letter]) :=
  window_charge hJ layout hd hc

example {w : List (Fin 8)} {a : Charge} (ha : a ∈ scan w) {u : Nat}
    (hl : a.start ≤ u) (hr : u ≤ a.finalPos) : u ∉ deleted w :=
  charge_not_deleted ha hl hr

example (w : List (Fin 8)) : ((scan w).map fun a => (a.label, a.start)).Nodup :=
  scan_occurrences_nodup w

example {w : List (Fin 8)} (hw : Free 3 w) {p : Nat} {a : Charge}
    (h : a ∈ scan w) (old : OccursAt a.label w p) (earlier : p < a.start) :
    ∃ r : Run, a.before = r :: a.internal ∧ r.toSpan.stop - 1 = a.start :=
  later_first hw h old earlier

-- C. Repeated labels.
example {w : List (Fin 8)} (hw : Free 3 w) {a b : Charge} (ha : a ∈ scan w) (hb : b ∈ scan w)
    (hs : a.start < b.start) (hm : a.label = b.label) :
    (b.start = a.start + a.label.length - 1 ∨ b.start = a.start + a.label.length) ∧
      b.runId = a.runId + (a.internal.length + 1) ∧ a.chain = b.chain ∧
      a.internal.length + 1 ≤ (labelsOfChain w a.chain).card :=
  let h := (cut_scan_chains w hw).repeats a ha b hb hs hm
  ⟨h.1, h.2.2.2.1, h.2.2.1, h.2.2.2.2.2.2.2⟩

example {w : List (Fin 8)} (hw : Free 3 w) {a b : Charge} (ha : a ∈ scan w) (hb : b ∈ scan w)
    (hs : a.start < b.start) (hm : a.label = b.label) :
    ∃ i, (scan w)[i]? = some a ∧ (scan w)[i + (a.internal.length + 1)]? = some b ∧
      ∀ t, t ≤ a.internal.length + 1 → ∃ c, (scan w)[i+t]? = some c ∧ c ∈ scan w ∧
        c.pieceId = a.pieceId ∧ c.runId = a.runId + t ∧ c.chain = a.chain :=
  repeat_return_index hw ha hb hs hm

example {w : List (Fin 8)} (hw : Free 3 w) (m : List (Fin 8)) :
    ((scan w).filter fun a => a.label == m).length ≤ 2 :=
  (cut_scan_chains w hw).labelCharges m

example {w : List (Fin 8)} (hw : Free 3 w) {k l : ChainId} (hne : k ≠ l) :
    Disjoint (labelsOfChain w k) (labelsOfChain w l) :=
  (cut_scan_chains w hw).disjointLabels k l hne

-- D. Chains, tails and windows.
example {w : List (Fin 8)} {a : Charge} (ha : a ∈ scan w) (hr : a.internal.length = 4) :
    a.before.length = 5 ∨ a.before.length = 6 ∨ a.before.length = 7 ∨ a.before.length = 8 :=
  charge_four_tail ha hr

example {w : List (Fin 8)} {a : Charge} (ha : a ∈ scan w) (hr : a.internal.length = 4)
    (later : a.chain.first < a.runId) : a.before.length = 5 :=
  charge_four_tail_later ha hr later

example {w : List (Fin 8)} {a : Charge} (ha : a ∈ scan w) (hr : a.internal.length = 5) :
    a.before.length = 6 ∨ a.before.length = 7 ∨ a.before.length = 8 :=
  charge_five_tail ha hr

example {w : List (Fin 8)} {a : Charge} (ha : a ∈ scan w) (hr : a.internal.length = 3) :
    (a.before.length = 4 ∨ a.before.length = 5 ∨ a.before.length = 6 ∨ a.before.length = 7 ∨ a.before.length = 8) ∧
      (a.chain.first < a.runId → a.before.length = 4) :=
  ⟨charge_three_tail ha hr, charge_three_tail_later ha hr⟩

example {w : List (Fin 8)} (hw : Free 3 w) {a : Charge} (ha : a ∈ scan w) :
    ChargeWindows w a :=
  (cut_scan_chains w hw).windows a ha

example {rs : List Run} {k i lo hi : Nat} (hc : MaximalRankAt (steps rs) k i lo hi)
    (hk : 0 < k) :
    let p := k+1
    let base := lo-p
    Distinct ((rs.drop base).take p) ∧
      ∀ d, base + d ≤ hi → (rs[base+d]?).map Run.letter = (rs[base+d%p]?).map Run.letter :=
  chain_phase hc hk

example {w : List (Fin 8)} (hw : Free 3 w) {a b : Charge} (ha : a ∈ scan w) (hb : b ∈ scan w)
    (hs : a.start < b.start) (hm : a.label = b.label) :
    ∃ J, (pieces w)[a.pieceId]? = some J ∧
      Distinct (((pieceRuns w J).drop a.runId).take (a.internal.length + 1)) ∧
      (∀ t, t ≤ a.internal.length → ∃ c ∈ scan w, c.chain = a.chain ∧ c.pieceId = a.pieceId ∧
        c.runId = a.runId + t ∧ c.internal.length = a.internal.length ∧
        c.label.getLast? = ((pieceRuns w J)[a.runId + t]?).map Run.letter) ∧
      (∀ t t', t ≤ a.internal.length → t' ≤ a.internal.length →
        (a.runId + t - (a.chain.first - (a.internal.length + 1))) % (a.internal.length + 1) =
          (a.runId + t' - (a.chain.first - (a.internal.length + 1))) % (a.internal.length + 1) →
        t = t') ∧
      a.internal.length + 1 ≤ (labelsOfChain w a.chain).card :=
  repeat_phases hw ha hb hs hm

example {w : List (Fin 8)} {a : Charge} (ha : a ∈ scan w) (hr : a.internal.length = 5)
    (later : a.chain.first < a.runId) : a.before.length = 6 :=
  charge_five_tail_later ha hr later

example {w : List (Fin 8)} {a : Charge} (ha : a ∈ scan w) (hr : a.internal.length = 6) :
    a.before.length = 7 ∨ a.before.length = 8 :=
  charge_six_tail ha hr

example (w : List (Fin 8)) (hw : Free 3 w) (J : Span) (h : J ∈ pieces w) :
    0 < J.size :=
  (cut_scan_chains w hw).piecesPositive J h

example {rs : List Run} {i lo hi : Nat} (hc : MaximalRankAt (steps rs) 4 i lo hi) :
    let n := hi+1-lo
    let band := rankFourBand rs lo hi
    0 < n ∧ band.length = n+3 ∧
      ∀ t, t < n → ∃ s old, (steps rs)[lo+t]? = some s ∧
        s.transition = .ret old ((band.drop t).take 4) :=
  rank_four_windows hc

example {w : List (Fin 8)} {a : Charge} (ha : a ∈ scan w) (hr : a.internal.length = 6)
    (later : a.chain.first < a.runId) : a.before.length = 7 :=
  charge_six_tail_later ha hr later

example {w : List (Fin 8)} {a : Charge} (ha : a ∈ scan w) (hr : a.internal.length = 7) :
    a.before.length = 8 := charge_seven_tail ha hr

example {w : List (Fin 8)} (hw : Free 3 w) {a b : Charge} (ha : a ∈ scan w) (hb : b ∈ scan w)
    (hs : a.start < b.start) (hm : a.label = b.label) : CyclicPhases w a b :=
  (cut_scan_chains w hw).cyclic a ha b hb hs hm

#check (cut_scan_chains : ∀ w : List (Fin 8), Free 3 w → CutScanChains w)
#print axioms ZiminF38.L3.cut_scan_chains
