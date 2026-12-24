import ZiminF38.L3.CutGeometry
import ZiminF38.L3.ScanSpec
import ZiminF38.L3.ChainLabels

namespace ZiminF38.L3

/-- All indices of the actual chain of a charge have the stated letter period:
the closing run repeats the letter one period earlier. The stored pre-state
is the actual longest suffix, including at the first return. -/
theorem charge_chain_profile {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    ∃ J, (pieces w)[a.pieceId]? = some J ∧
      ∀ j, a.chain.first ≤ j → j ≤ a.chain.last →
        let rs := pieceRuns w J
        let k := a.internal.length
        ∃ s, (steps rs)[j]? = some s ∧ s.rank = k ∧ k+1 ≤ j ∧
          (rs[j-(k+1)]?).map Run.letter = (rs[j]?).map Run.letter ∧
          s.before = longest (rs.take j) ∧ k+1 ≤ s.before.length ∧ s.before.length ≤ 8 ∧
          (a.chain.first < j → s.before.length = k+1) := by
  obtain ⟨J, hJ, hchain, _⟩ := return_chain_unique ha
  obtain ⟨o⟩ := scan_origin ha
  exact ⟨J, hJ, chain_period_and_states hchain o.rank_bounds.1⟩

/-- The compact package in the form inherited from the seven-letter interface, with the eight-letter
bounds. The full eight-letter interface is `cut_scan_chains` in `ZiminF38.L3.Final`. Freeness is its
only hypothesis. -/
theorem cut_scan_chains_basic (w : List Letter) (hw : Free 3 w) :
    CutSpec w (pieces w) (deleted w) ∧ ScanSpec w (pieces w) (scan w) ∧
    (∀ a ∈ scan w, (occurrenceStarts w a.label).card ≤ 2) ∧
    (∀ m : List Letter, ((scan w).filter fun a => a.label == m).length ≤ 2) ∧
    (∀ a ∈ scan w, ∀ b ∈ scan w, a.start < b.start → a.label = b.label →
      a.chain = b.chain ∧ a.pieceId = b.pieceId ∧
      b.runId = a.runId + a.internal.length + 1 ∧
      b.internal.map (fun r => r.size) = a.internal.map (fun r => r.size)) ∧
    (∀ k l, k ≠ l → Disjoint (labelsOfChain w k) (labelsOfChain w l)) :=
  ⟨cut_spec w hw, scan_spec w hw, fun _ => charge_occurrence_card hw, charges_of_label_le_two hw,
   fun _ ha _ hb => repeat_chain hw ha hb, fun _ _ => chain_labels_disjoint hw⟩

end ZiminF38.L3
