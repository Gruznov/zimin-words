import ZiminF35.L3.Chains
import ZiminF35.L3.LabelCounts
import ZiminF35.L3.ScanEndpoints

namespace ZiminF35.L3

theorem charge_occurrence_card {w : List Letter} (hw : Free 3 w) {a : Charge}
    (ha : a ∈ scan w) : (occurrenceStarts w a.label).card ≤ 2 := by
  obtain ⟨o⟩ := scan_origin ha
  rw [o.label_eq, ← o.letter_eq]
  exact label_card_le_two hw o.internal_word_nonempty o.no_old_interior

theorem charge_final_eq {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    a.finalPos + 1 = a.start + a.label.length := by
  obtain ⟨o⟩ := scan_origin ha
  rw [o.final_position, o.label_eq]
  simp [Nat.add_assoc]

/-- At fixed spelling a starting position identifies the unique charge. -/
theorem charge_eq_of_label_start {w : List Letter} {a b : Charge}
    (ha : a ∈ scan w) (hb : b ∈ scan w) (hm : a.label = b.label) (hs : a.start = b.start) :
    a = b := by
  have ea := charge_final_eq ha
  rw [hm, hs] at ea
  have eb := charge_final_eq hb
  exact charge_eq_of_finalPos ha hb (by omega)

/-- Counts emitted charges themselves, including any repeated values of the label. -/
theorem charges_of_label_le_two {w : List Letter} (hw : Free 3 w) (m : List Letter) :
    ((scan w).filter fun a => a.label == m).length ≤ 2 := by
  let charges := (scan w).filter fun a => a.label == m
  have info {a : Charge} (ha : a ∈ charges) : a ∈ scan w ∧ a.label = m := by
    simpa [charges] using ha
  have ordered : charges.Pairwise (fun a b => a.finalPos < b.finalPos) :=
    (scan_endpoints_strict w).sublist (List.filter_sublist ..)
  have noDup : (charges.map Charge.start).Nodup := by
    apply List.pairwise_map.mpr
    apply List.pairwise_iff_getElem.mpr
    intro i j hi hj hij
    have xi := info (List.getElem_mem (l := charges) hi)
    have xj := info (List.getElem_mem (l := charges) hj)
    have yi := charge_final_eq xi.1
    have yj := charge_final_eq xj.1
    rw [xi.2] at yi
    rw [xj.2] at yj
    have ord := List.pairwise_iff_getElem.mp ordered i j hi hj hij
    omega
  by_cases he : charges = []
  · change charges.length ≤ 2
    simp [he]
  obtain ⟨a, ha⟩ := List.exists_mem_of_ne_nil _ he
  have xi := info ha
  have bound := charge_occurrence_card hw xi.1
  rw [xi.2] at bound
  have sub : (charges.map Charge.start).toFinset ⊆ occurrenceStarts w m := by
    intro i hi
    obtain ⟨a, ha, rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp hi)
    obtain ⟨o⟩ := scan_origin (info ha).1
    exact mem_occurrenceStarts.mpr ((info ha).2 ▸ o.occurs)
  have le := le_trans (Finset.card_le_card sub) bound
  rw [List.toFinset_card_of_nodup noDup, List.length_map] at le
  exact le

def labelsOfChain (w : List Letter) (k : ChainId) : Finset (List Letter) :=
  (((scan w).filter fun a => a.chain == k).map Charge.label).toFinset

@[simp] theorem mem_labelsOfChain {w : List Letter} {k : ChainId} {m : List Letter} :
    m ∈ labelsOfChain w k ↔ ∃ a ∈ scan w, a.chain = k ∧ a.label = m := by
  simp only [labelsOfChain, List.mem_toFinset, List.mem_map, List.mem_filter, beq_iff_eq]
  constructor
  · rintro ⟨a, ⟨ha, hk⟩, hm⟩
    exact ⟨a, ha, hk, hm⟩
  · rintro ⟨a, ha, hk, hm⟩
    exact ⟨a, ⟨ha, hk⟩, hm⟩

theorem chain_labels_disjoint {w : List Letter} (hw : Free 3 w) {k l : ChainId}
    (hne : k ≠ l) : Disjoint (labelsOfChain w k) (labelsOfChain w l) := by
  apply Finset.disjoint_left.mpr
  intro m hm hn
  obtain ⟨a, ha, rfl, ea⟩ := mem_labelsOfChain.mp hm
  obtain ⟨b, hb, rfl, eb⟩ := mem_labelsOfChain.mp hn
  have h := ea.trans eb.symm
  rcases lt_trichotomy a.start b.start with hs | hs | hs
  · exact hne (repeat_chain hw ha hb hs h).1
  · exact hne (congrArg Charge.chain (charge_eq_of_label_start ha hb h hs))
  · exact hne (repeat_chain hw hb ha hs h.symm).1.symm

end ZiminF35.L3
