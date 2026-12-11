import ZiminF35.L3.Windows

namespace ZiminF35.L3

theorem charge_four_tail {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (hr : a.internal.length = 4) : a.before.length = 5 := by
  obtain ⟨o⟩ := scan_origin ha
  have lower := o.suffix.length_le
  have upper := longest_length_le_five (o.pre ++ o.old :: a.internal)
  rw [← o.before_eq] at upper
  simp only [List.length_cons,hr] at lower
  omega

/-- All intervening closing steps of a pair of equal charges are in the same
piece and maximal interval, with the same positive rank. -/
theorem repeat_chain_segment {w : List Letter} (hw : Free 3 w) {a b : Charge}
    (ha : a ∈ scan w) (hb : b ∈ scan w) (hs : a.start < b.start)
    (hm : a.label = b.label) :
    ∃ J, (pieces w)[a.pieceId]? = some J ∧ a.pieceId = b.pieceId ∧ a.chain = b.chain ∧
      b.runId = a.runId + a.internal.length + 1 ∧
      ∀ j, a.runId ≤ j → j ≤ b.runId →
        a.chain.first ≤ j ∧ j ≤ a.chain.last ∧
        ∃ s, (steps (pieceRuns w J))[j]? = some s ∧ s.rank = a.internal.length := by
  obtain ⟨ch,pid,dist,_⟩ := repeat_chain hw ha hb hs hm
  obtain ⟨J,hJ,hA,_⟩ := return_chain_unique ha
  obtain ⟨_,_,hB,_⟩ := return_chain_unique hb
  have last := hB.right
  rw [← ch] at last
  refine ⟨J,hJ,pid,ch,dist,?_⟩
  intro j hj hj'
  have l := Nat.le_trans hA.left hj
  have r := Nat.le_trans hj' last
  exact ⟨l,r,hA.members j l r⟩

end ZiminF35.L3
