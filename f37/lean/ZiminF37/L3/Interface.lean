import ZiminF37.L3.ReturnIndex
import ZiminF37.L3.WindowCharge

/-!
# L3 · interface definitions

The empty word, the combined facts about two charges of one label and the real-window package of a
charge. `ZiminF37.L3.Final` collects them for an arbitrary free word.
-/

namespace ZiminF37.L3

/-- The empty word has no pieces; a nonempty word has at least one. -/
theorem pieces_eq_nil_iff (w : List Letter) : pieces w = [] ↔ w = [] := by
  cases w with
  | nil => simp [pieces]
  | cons c t =>
    simp only [pieces, List.isEmpty_cons, Bool.false_eq_true, if_false, reduceCtorEq, iff_false]
    intro h
    have := congrArg List.length h
    rw [between_length] at this
    simp at this

theorem scan_nil : scan ([] : List Letter) = [] := by
  simp [scan, pieces]

/-- Two charges of one label `m`, the earlier one first. The letter distance, the run-index
distance and the return-index distance are stated separately. -/
abbrev RepeatFacts (w : List Letter) (a b : Charge) : Prop :=
  (b.start = a.start + a.label.length - 1 ∨ b.start = a.start + a.label.length) ∧
  a.pieceId = b.pieceId ∧ a.chain = b.chain ∧
  b.runId = a.runId + (a.internal.length + 1) ∧
  b.internal.map (fun r => r.size) = a.internal.map (fun r => r.size) ∧
  (∃ J, (pieces w)[a.pieceId]? = some J ∧ (∀ u, a.start ≤ u → u ≤ b.finalPos → J.Has u) ∧
    ∀ j, a.runId ≤ j → j ≤ b.runId → a.chain.first ≤ j ∧ j ≤ a.chain.last ∧
      ∃ s, (steps (pieceRuns w J))[j]? = some s ∧ s.rank = a.internal.length) ∧
  (∃ i, (scan w)[i]? = some a ∧ (scan w)[i + (a.internal.length + 1)]? = some b ∧
    ∀ t, t ≤ a.internal.length + 1 → ∃ c, (scan w)[i+t]? = some c ∧ c ∈ scan w ∧
      c.pieceId = a.pieceId ∧ c.runId = a.runId + t ∧ c.chain = a.chain) ∧
  a.internal.length + 1 ≤ (labelsOfChain w a.chain).card

theorem repeat_facts {w : List Letter} (hw : Free 3 w) {a b : Charge}
    (ha : a ∈ scan w) (hb : b ∈ scan w) (hs : a.start < b.start) (hm : a.label = b.label) :
    RepeatFacts w a b := by
  obtain ⟨ch, pid, ids, sizes⟩ := repeat_chain hw ha hb hs hm
  obtain ⟨J, hJ, inside⟩ := repeat_no_cut hw ha hb hs hm
  obtain ⟨J', hJ', -, -, -, segs⟩ := repeat_chain_segment hw ha hb hs hm
  have hJJ : J' = J := Option.some.inj (hJ'.symm.trans hJ)
  rw [hJJ] at segs
  obtain ⟨-, -, -, -, -, card⟩ := repeat_phases hw ha hb hs hm
  exact ⟨repeat_letter_distance hw ha hb hs hm, pid, ch, by omega, sizes,
    ⟨J, hJ, inside, segs⟩, repeat_return_index hw ha hb hs hm, card⟩

/-- The real windows of the chain of a charge, as in `charge_windows`. -/
abbrev ChargeWindows (w : List Letter) (a : Charge) : Prop :=
  ∃ J, (pieces w)[a.pieceId]? = some J ∧
    let rs := pieceRuns w J
    let k := a.internal.length
    let lo := a.chain.first
    let hi := a.chain.last
    let n := hi+1-lo
    let band := rankBand rs k lo hi
    lo ≤ a.runId ∧ a.runId ≤ hi ∧ 0 < n ∧ band.length = n+(k-1) ∧
    (∀ r ∈ band, 0 < r.size ∧ r.size ≤ 2) ∧
    (∀ t, t < n → ∃ s old, (steps rs)[lo+t]? = some s ∧
      s.transition = .ret old ((band.drop t).take k) ∧
      rs[lo+t-(k+1)]? = some old ∧ rs[lo+t]? = some s.closing ∧
      k+1 ≤ s.before.length ∧ s.before.length ≤ 7 ∧ (0 < t → s.before.length = k+1)) ∧
    Distinct ((rs.drop (lo-(k+1))).take (k+1)) ∧
    ∀ d, lo-(k+1)+d ≤ hi →
      (rs[lo-(k+1)+d]?).map Run.letter = (rs[lo-(k+1)+d%(k+1)]?).map Run.letter

end ZiminF37.L3
