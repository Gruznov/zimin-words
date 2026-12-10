import ZiminF34.L2.ScanSound

namespace ZiminF34.L2

private theorem emitted_endpoint {s : Step} {pid : Nat} {ss : List Step} {a : Charge}
    (h : s.charge pid ss = some a) : a.finalPos = s.closing.start := by
  cases ht : s.transition <;> simp [Step.charge, ht] at h
  subst a
  rfl

theorem piece_endpoints_strict (w : List Letter) (pid : Nat) (J : Span) :
    (pieceCharges w pid J).Pairwise (fun a b => a.finalPos < b.finalPos) := by
  let rs := pieceRuns w J
  have order : rs.Pairwise (fun a b => a.start < b.start) :=
    (runsFrom_tiling _ J.start).ordered_starts
  have hs : (steps rs).Pairwise (fun a b => a.closing.start < b.closing.start) := by
    apply List.pairwise_iff_getElem.mpr
    intro i j hi hj hij
    have hi' : i < rs.length := by simpa [steps] using hi
    have hj' : j < rs.length := by simpa [steps] using hj
    simpa [steps] using List.pairwise_iff_getElem.mp order i j hi' hj' hij
  apply hs.filterMap (Step.charge pid (steps rs))
  intro s t h a ha b hb
  rw [emitted_endpoint ha, emitted_endpoint hb]
  exact h

theorem piece_has_final {w : List Letter} {J : Span} {pid : Nat} {a : Charge}
    (hj : J ∈ pieces w) (ha : a ∈ pieceCharges w pid J) : J.Has a.finalPos := by
  obtain ⟨s, hs, he⟩ := List.mem_filterMap.mp ha
  obtain ⟨i, hi, rfl⟩ := List.exists_of_mem_mapIdx hs
  have hm := List.getElem_mem (l := pieceRuns w J) hi
  obtain ⟨hp, hlo, hhi, _⟩ := piece_run_info hj hm
  rw [emitted_endpoint he]
  exact ⟨hlo, by dsimp [Span.stop] at hhi ⊢; dsimp at *; omega⟩

/-- All charges, including charges in different pieces, have strictly increasing
final source positions. In particular a return occurrence cannot be charged twice. -/
theorem scan_endpoints_strict (w : List Letter) :
    (scan w).Pairwise (fun a b => a.finalPos < b.finalPos) := by
  apply List.pairwise_flatten.mpr
  constructor
  · intro l hl
    obtain ⟨pid, hp, rfl⟩ := List.exists_of_mem_mapIdx hl
    exact piece_endpoints_strict _ _ _
  · apply List.pairwise_iff_getElem.mpr
    intro i j hi hj hij a ha b hb
    have hi' : i < (pieces w).length := by simpa using hi
    have hj' : j < (pieces w).length := by simpa using hj
    simp only [List.getElem_mapIdx] at ha hb
    have h₁ := piece_has_final (List.getElem_mem (l := pieces w) hi') ha
    have h₂ := piece_has_final (List.getElem_mem (l := pieces w) hj') hb
    have hsep := List.pairwise_iff_getElem.mp (pieces_ordered w) i j hi' hj' hij
    exact lt_of_lt_of_le h₁.2 (le_trans hsep h₂.1)

theorem scan_endpoints_nodup (w : List Letter) : ((scan w).map Charge.finalPos).Nodup :=
  List.pairwise_map.mpr ((scan_endpoints_strict w).imp (fun h => Nat.ne_of_lt h))

theorem charge_eq_of_finalPos {w : List Letter} {a b : Charge}
    (ha : a ∈ scan w) (hb : b ∈ scan w) (h : a.finalPos = b.finalPos) : a = b := by
  obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp ha
  obtain ⟨j, hj, rfl⟩ := List.mem_iff_getElem.mp hb
  have order := List.pairwise_iff_getElem.mp (scan_endpoints_strict w)
  rcases lt_trichotomy i j with hl | rfl | hg
  · exact False.elim ((Nat.ne_of_lt (order i j hi hj hl)) h)
  · rfl
  · exact False.elim ((Nat.ne_of_lt (order j i hj hi hg)) h.symm)

end ZiminF34.L2
