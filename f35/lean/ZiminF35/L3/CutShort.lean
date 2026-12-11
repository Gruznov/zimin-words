import ZiminF35.L3.Cut

namespace ZiminF35.L3

/-- Decompose at an emitted run, retaining the coordinate of its first letter. -/
theorem Tiling.run_block {p left w rs} (h : Tiling p left w rs) :
    ∀ r ∈ rs, 0 < r.size ∧ ∃ pre post, w = pre ++ r.word ++ post ∧
      p + pre.length = r.start := by
  induction h with
  | nil => simp
  | @cons s left tail ss hs hd ht ih =>
    intro r hr
    rcases List.mem_cons.mp hr with he | hm
    · subst r
      exact ⟨hs, [], tail, rfl, by simp⟩
    · obtain ⟨hp, pre, post, he, hpos⟩ := ih r hm
      refine ⟨hp, s.word ++ pre, post, ?_, ?_⟩
      · rw [he]
        simp only [List.append_assoc]
      · simp only [List.length_append, Run.word, List.length_replicate]
        dsimp [Span.stop] at hpos
        omega

/-- Every in-range source position belongs to an emitted run. -/
theorem Tiling.covers_letter {p left w rs} (h : Tiling p left w rs) {i : Nat}
    (hlo : p ≤ i) (hhi : i < p + w.length) : ∃ r ∈ rs, r.Has i := by
  induction h with
  | nil => simp at hhi; omega
  | @cons r left tail rs hp hd ht ih =>
    by_cases hr : i < r.toSpan.stop
    · exact ⟨r, List.mem_cons_self, hlo, hr⟩
    · have htail : i < r.toSpan.stop + tail.length := by
        simp only [List.length_append, Run.word, List.length_replicate] at hhi
        dsimp [Span.stop]
        omega
      obtain ⟨s, hs, hi⟩ := ih (by omega) htail
      exact ⟨s, List.mem_cons_of_mem _ hs, hi⟩

/-- All three coordinate systems agree: the emitted run, the selected slice,
and the full original word. -/
theorem piece_run_info {w : List Letter} {J : Span} {r : Run}
    (hJ : J ∈ pieces w) (hr : r ∈ runsFrom J.start ((w.drop J.start).take J.size)) :
    0 < r.size ∧ J.start ≤ r.start ∧ r.toSpan.stop ≤ J.stop ∧
      OccursAt r.word w r.start := by
  have bound := piece_bounded hJ
  change J.start + J.size ≤ w.length at bound
  let v := (w.drop J.start).take J.size
  obtain ⟨hp, pre, post, he, hstart⟩ := (runsFrom_tiling v J.start).run_block r hr
  have vlen : v.length = J.size := by
    simp [v, List.length_take, List.length_drop, Nat.min_eq_left (by omega : J.size ≤ w.length - J.start)]
  have lens := congrArg List.length he
  simp only [List.length_append, Run.word, List.length_replicate, vlen] at lens
  have hv : OccursAt v w J.start := piece_factor hJ
  obtain ⟨a, b, hab, ha⟩ := hv
  refine ⟨hp, by omega, by dsimp [Span.stop]; omega, a ++ pre, post ++ b, ?_, ?_⟩
  · rw [hab, he]
    simp only [List.append_assoc]
  · simpa only [List.length_append, ha] using hstart

theorem piece_run_occurs {w : List Letter} {J : Span} {r : Run}
    (hJ : J ∈ pieces w) (hr : r ∈ runsFrom J.start ((w.drop J.start).take J.size)) :
    OccursAt r.word w r.start := (piece_run_info hJ hr).2.2.2

private theorem run_block_letter {w : List Letter} {r : Run} (h : OccursAt r.word w r.start)
    (k : Nat) (hk : k < r.size) : w[r.start + k]? = some r.letter := by
  have he := occurrence_letterAt h (i := k) (by simpa [Run.word] using hk)
  simpa only [Run.word, List.getElem?_replicate_of_lt hk] using he

/-- A constant block of the original word, wholly inside a single piece, has
length at most two. This includes blocks which are not maximal in the piece. -/
theorem piece_constant_bound {w : List Letter} {J : Span} {r : Run}
    (hJ : J ∈ pieces w) (hlo : J.start ≤ r.start) (hhi : r.toSpan.stop ≤ J.stop)
    (ho : OccursAt r.word w r.start) : r.size ≤ 2 := by
  by_contra hn
  have hp : 0 < r.size := by omega
  have hfit := ho.fits
  simp only [Run.word, List.length_replicate] at hfit
  obtain ⟨s, hs, hcenter⟩ := (runsFrom_tiling w 0).covers_letter
    (i := r.start + 1) (Nat.zero_le _) (by omega)
  obtain ⟨hleft, hright⟩ := hcenter
  change r.start + 1 < s.start + s.size at hright
  have hm := maximal_of_mem_runs hs
  have h₀ : w[r.start]? = some r.letter := by simpa using run_block_letter ho 0 hp
  have h₁ := run_block_letter ho 1 (by omega)
  have h₂ := run_block_letter ho 2 (by omega)
  have hc : s.letter = r.letter := Option.some.inj
    ((hm.letterAt (i := r.start+1) ⟨hleft, hright⟩).symm.trans h₁)
  have hle : s.start ≤ r.start := by
    by_contra hn'
    rcases hm.left with hz | hne
    · omega
    · exact hne (by rwa [show s.start - 1 = r.start by omega, hc])
  have hlt : r.start + 2 < s.start + s.size := by
    by_contra hn'
    exact hm.right (by rwa [show s.start + s.size = r.start + 2 by omega, hc])
  have hlong : 3 ≤ s.size := by omega
  have hg : gap s ∈ gaps w := List.mem_map.mpr ⟨s, List.mem_filter.mpr ⟨hs, by simpa using hlong⟩, rfl⟩
  have side := pieces_avoid_gap hJ hg
  dsimp [gap, Span.stop] at hhi side
  omega

/-- Apply the interval bound to every emitted maximal run, in original coordinates. -/
theorem piece_run_short {w : List Letter} {J : Span} {r : Run}
    (hJ : J ∈ pieces w) (hr : r ∈ runsFrom J.start ((w.drop J.start).take J.size)) :
    0 < r.size ∧ r.size ≤ 2 := by
  obtain ⟨hp, hlo, hhi, ho⟩ := piece_run_info hJ hr
  exact ⟨hp, piece_constant_bound hJ hlo hhi ho⟩

structure CutSpec (w : List Letter) (Js : List Span) (D : Finset Nat) : Prop
    extends CutPartition w Js D where
  short_runs : ∀ J ∈ Js, ∀ r ∈ runsFrom J.start ((w.drop J.start).take J.size),
    0 < r.size ∧ r.size ≤ 2

theorem cut_spec (w : List Letter) (hw : Free 3 w) : CutSpec w (pieces w) (deleted w) :=
  ⟨cut_partition w hw, fun _ hJ _ hr => piece_run_short hJ hr⟩

end ZiminF35.L3
