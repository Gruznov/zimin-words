import ZiminF34.L2.Occurrences

namespace ZiminF34.L2

/-- All starts in the source word, including occurrences that the scan never charges. -/
def occurrenceStarts (w m : List Letter) : Finset Nat :=
  (Finset.range (w.length + 1)).filter (OccursAt m w)

@[simp] theorem mem_occurrenceStarts {w m : List Letter} {p : Nat} :
    p ∈ occurrenceStarts w m ↔ OccursAt m w p := by
  simp only [occurrenceStarts, Finset.mem_filter, Finset.mem_range]
  exact ⟨And.right, fun h => ⟨by have := h.fits; omega, h⟩⟩

theorem label_card_le_two {w D : List Letter} {c : Letter} (hw : Free 3 w)
    (hn : D ≠ []) (hc : c ∉ D) :
    (occurrenceStarts w (c :: (D ++ [c]))).card ≤ 2 := by
  by_contra! h
  obtain ⟨x, y, z, hx, hy, hz, hxy, hxz, hyz⟩ := Finset.two_lt_card_iff.mp h
  simp only [mem_occurrenceStarts] at hx hy hz
  have no3 := @label_no_three w D c hw hn hc
  rcases lt_or_gt_of_ne hxy with a | a
  · rcases lt_or_gt_of_ne hyz with b | b
    · exact no3 a b hx hy hz
    · rcases lt_or_gt_of_ne hxz with c | c
      · exact no3 c b hx hz hy
      · exact no3 c a hz hx hy
  · rcases lt_or_gt_of_ne hxz with b | b
    · exact no3 a b hy hx hz
    · rcases lt_or_gt_of_ne hyz with c | c
      · exact no3 c b hy hz hx
      · exact no3 c a hz hy hx

end ZiminF34.L2
