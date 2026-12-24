import ZiminF38.L3.Phases

/-!
# L3 · from an arbitrary free eight-letter word to cuts, scans and maximal chains

`cut_scan_chains w hw` takes an arbitrary `w : List (Fin 8)` and the single hypothesis
`hw : Free 3 w`. It makes no assumption that all letters occur, that `w` is nonempty, extremal or
saturated, or that any label occurs. All objects are computed by the same executable functions
`pieces w`, `deleted w`, `gaps w`, `pieceRuns w J`, `steps` and `scan w`.
-/

namespace ZiminF38.L3

/-- The structural package of L3 for one free word. Field names differ from the global
functions they describe, so that `scan`, `pieces` and the theorems keep their meaning inside. -/
structure CutScanChains (w : List Letter) : Prop where
  cutSpec : CutSpec w (pieces w) (deleted w)
  cutCount : (gaps w).length ≤ 8
  piecesPositive : ∀ J ∈ pieces w, 0 < J.size
  piecesNil : pieces w = [] ↔ w = []
  runBound : ∀ r : Run, MaxRun w r → r.size ≤ 6
  longUnique : ∀ r s : Run, MaxRun w r → MaxRun w s → r.letter = s.letter →
    3 ≤ r.size → 3 ≤ s.size → r = s
  longCut : ∀ r : Run, MaxRun w r → 3 ≤ r.size → ∃ before J K afters,
    pieces w = before ++ J :: K :: afters ∧ J.start ≤ r.start ∧ J.stop = r.start + 2 ∧
    K.start = r.start + 2 + (r.size - 4) ∧ r.toSpan.stop ≤ K.stop ∧
    K.start + min (r.size - 2) 2 = r.toSpan.stop
  scanSpec : ScanSpec w (pieces w) (scan w)
  windowIff : ∀ J ∈ pieces w, ∀ j k s, (steps (pieceRuns w J))[j]? = some s → 0 < k →
    (s.rank = k ↔ k+1 ≤ j ∧ Distinct (((pieceRuns w J).drop (j-(k+1))).take (k+1)) ∧
      ((pieceRuns w J)[j-(k+1)]?).map Run.letter = ((pieceRuns w J)[j]?).map Run.letter)
  windowCharge : ∀ pid J, (pieces w)[pid]? = some J → ∀ pre old mid close post,
    pieceRuns w J = pre ++ old :: (mid ++ close :: post) → Distinct (old :: mid) →
    old.letter = close.letter → ∃ a ∈ scan w, a.pieceId = pid ∧
      a.runId = pre.length + 1 + mid.length ∧ a.internal = mid ∧ a.start = old.toSpan.stop - 1 ∧
      a.finalPos = close.start ∧ a.label = old.letter :: (mid.flatMap Run.word ++ [close.letter])
  inside : ∀ a ∈ scan w, ∃ J, (pieces w)[a.pieceId]? = some J ∧
    ∀ u, a.start ≤ u → u ≤ a.finalPos → J.Has u
  occurrencesNodup : ((scan w).map fun a => (a.label, a.start)).Nodup
  labelDistance : ∀ a ∈ scan w, ∀ p q, p < q → OccursAt a.label w p → OccursAt a.label w q →
    q = p + a.label.length - 1 ∨ q = p + a.label.length
  labelStarts : ∀ a ∈ scan w, (occurrenceStarts w a.label).card ≤ 2
  labelCharges : ∀ m : List Letter, ((scan w).filter fun a => a.label == m).length ≤ 2
  repeats : ∀ a ∈ scan w, ∀ b ∈ scan w, a.start < b.start → a.label = b.label →
    RepeatFacts w a b
  cyclic : ∀ a ∈ scan w, ∀ b ∈ scan w, a.start < b.start → a.label = b.label →
    CyclicPhases w a b
  disjointLabels : ∀ k l : ChainId, k ≠ l → Disjoint (labelsOfChain w k) (labelsOfChain w l)
  chainFields : ∀ a ∈ scan w, a.chain.pieceId = a.pieceId ∧ a.chain.rank = a.internal.length
  tails : ∀ a ∈ scan w, a.internal.length + 1 ≤ a.before.length ∧ a.before.length ≤ 8 ∧
    (a.chain.first < a.runId → a.before.length = a.internal.length + 1)
  windows : ∀ a ∈ scan w, ChargeWindows w a

/-- L3 for an arbitrary free word over eight letters. Freeness is the only hypothesis. -/
theorem cut_scan_chains (w : List Letter) (hw : Free 3 w) : CutScanChains w where
  cutSpec := cut_spec w hw
  cutCount := gaps_length_le_eight hw
  piecesPositive := fun _ h => piece_positive h
  piecesNil := pieces_eq_nil_iff w
  runBound := fun _ hr => maxRun_size_le_six hw hr
  longUnique := fun _ _ hr hs hc hl hl' => long_run_unique hw hr hs hc hl hl'
  longCut := fun _ hr hl => long_run_cut hr hl
  scanSpec := scan_spec w hw
  windowIff := fun _ _ _ _ _ hs hk => rank_iff_window_index hs hk
  windowCharge := fun _ _ hJ _ _ _ _ _ layout hd hc => window_charge hJ layout hd hc
  inside := fun _ ha => charge_in_piece ha
  occurrencesNodup := scan_occurrences_nodup w
  labelDistance := fun _ ha _ _ hpq hp hq => charge_label_distance hw ha hpq hp hq
  labelStarts := fun _ ha => charge_occurrence_card hw ha
  labelCharges := charges_of_label_le_two hw
  repeats := fun _ ha _ hb hs hm => repeat_facts hw ha hb hs hm
  cyclic := fun _ ha _ hb hs hm => cyclic_phases hw ha hb hs hm
  disjointLabels := fun _ _ hne => chain_labels_disjoint hw hne
  chainFields := fun _ ha => chain_fields ha
  tails := fun _ ha => charge_tail ha
  windows := fun _ ha => charge_windows ha

end ZiminF38.L3
