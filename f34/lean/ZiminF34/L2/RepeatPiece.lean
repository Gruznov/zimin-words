import ZiminF34.L2.ScanSound

namespace ZiminF34.L2

private theorem ChargeOrigin.shape {w a} (o : ChargeOrigin w a) :
    a.label = o.old.letter :: (a.internal.flatMap Run.word ++ [o.old.letter]) := by
  rw [o.label_eq, o.letter_eq]

private theorem ChargeOrigin.repeat_distance {w : List Letter} {a b : Charge}
    (o : ChargeOrigin w a) (o' : ChargeOrigin w b)
    (hw : Free 3 w) (hs : a.start < b.start) (hm : a.label = b.label) :
    b.start = a.finalPos ∨ b.start = a.finalPos + 1 := by
  have ha := o.occurs
  have hb := o'.occurs
  rw [o.shape] at ha
  rw [← hm, o.shape] at hb
  have hd := label_distance hw o.internal_word_nonempty o.no_old_interior hs ha hb
  rw [o.final_position]
  omega

theorem repeat_touching {w : List Letter} {a b : Charge} (hw : Free 3 w)
    (ha : a ∈ scan w) (hb : b ∈ scan w) (hs : a.start < b.start) (hm : a.label = b.label) :
    b.start = a.finalPos ∨ b.start = a.finalPos + 1 := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨o'⟩ := scan_origin hb
  exact o.repeat_distance o' hw hs hm

theorem repeat_same_piece {w : List Letter} {a b : Charge} (hw : Free 3 w)
    (ha : a ∈ scan w) (hb : b ∈ scan w) (hs : a.start < b.start) (hm : a.label = b.label) :
    a.pieceId = b.pieceId := by
  classical
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨o'⟩ := scan_origin hb
  have hend := o.endpoints.2
  have hstart := o'.endpoints.1
  rcases o.repeat_distance o' hw hs hm with he | he
  · rw [he] at hstart
    exact piece_index_unique o.piece_at o'.piece_at hend hstart
  · have hq := o'.occurs
    have hp := o.occurs
    rw [o.shape] at hp
    rw [← hm, o.shape] at hq
    have hfits := hq.fits
    have hbound : b.start < w.length := by simp at hfits; omega
    have hpos : b.start = a.start + (a.internal.flatMap Run.word).length + 2 := by
      rw [he, o.final_position]
    have joint : ∃ J ∈ pieces w, J.Has a.finalPos ∧ J.Has (a.finalPos+1) := by
      by_contra hn
      obtain ⟨r, hr, hlong, hl, hh⟩ := cut_boundary hw (u := a.finalPos) (by omega) hn
      have hleft : r.Has (b.start-1) := by simpa [he] using hl
      have hright : r.Has b.start := by simpa only [he] using hh
      have := label_seam_short o.internal_word_nonempty o.no_old_interior hpos hp hq hr hleft hright
      omega
    obtain ⟨J, hJ, h₁, h₂⟩ := joint
    obtain ⟨j, hj⟩ := List.mem_iff_getElem?.mp hJ
    rw [← he] at h₂
    exact (piece_index_unique o.piece_at hj hend h₁).trans
      (piece_index_unique hj o'.piece_at h₂ hstart)

private theorem run_piece_letter {w : List Letter} {J : Span} {r : Run} {i : Nat}
    (hJ : J ∈ pieces w) (hr : r ∈ pieceRuns w J) (hi : r.Has i) :
    w[i]? = some r.letter := by
  have ho := piece_run_occurs hJ hr
  obtain ⟨hl, hh⟩ := hi
  change i < r.start + r.size at hh
  have hk : i-r.start < r.size := by omega
  have he := occurrence_letterAt ho (i := i-r.start) (by simpa [Run.word] using hk)
  simpa only [show r.start+(i-r.start) = i by omega, Run.word,
    List.getElem?_replicate_of_lt hk] using he

/-- A run immediately before the later opening, if present in its piece,
    repeats one of the internal letters. The earlier copy need not be charged. -/
private theorem ChargeOrigin.previous_interior {w a} (o : ChargeOrigin w a)
    (hw : Free 3 w) {p : Nat} (hp : OccursAt a.label w p) (hlt : p < a.start)
    {left : List Run} {r : Run} (hpre : o.pre = left ++ [r]) :
    r.letter ∈ a.internal.flatMap Run.word := by
  have ht : Tiling o.piece.start none ((w.drop o.piece.start).take o.piece.size)
      (left ++ r :: o.old :: (a.internal ++ o.closing :: o.post)) := by
    simpa [hpre, List.append_assoc] using o.tiling
  have hne := ht.adjacent_ne
  obtain ⟨rcoord, rpos⟩ := ht.run_at
  obtain ⟨oldcoord, oldpos⟩ := o.old_coordinates
  rw [hpre] at oldcoord
  simp only [List.flatMap_append, List.flatMap_cons, List.flatMap_nil, List.append_nil,
    List.length_append, Run.word, List.length_replicate] at oldcoord
  have hr : r ∈ pieceRuns w o.piece := by simp [o.layout, hpre]
  have ho : o.old ∈ pieceRuns w o.piece := by simp [o.layout]
  let D := a.internal.flatMap Run.word
  have hd : 0 < D.length := List.length_pos_iff.mpr o.internal_word_nonempty
  have hlast : D.length-1 < D.length := by omega
  let b := D[D.length-1]'hlast
  have hb : D[D.length-1]? = some b := List.getElem?_eq_getElem hlast
  have eq := o.start_eq
  dsimp only [Span.stop] at eq
  have ha := o.occurs
  rw [o.shape] at hp ha
  have e : r.letter = b := by
    refine label_preceding_letter hw o.internal_word_nonempty o.no_old_interior hlt hp ha hb
        (y := o.old.start-1) (by omega) ?_ hne ?_
    · apply run_piece_letter o.piece_mem hr
      dsimp [Run.Has, Span.Has, Span.stop]
      omega
    · intro i hlo hhi
      apply run_piece_letter o.piece_mem ho
      dsimp [Run.Has, Span.Has, Span.stop]
      omega
  rw [e]
  exact List.mem_of_getElem? hb

theorem ChargeOrigin.later_first {w : List Letter} {a : Charge} (o : ChargeOrigin w a)
    (hw : Free 3 w) {p : Nat} (hp : OccursAt a.label w p) (hlt : p < a.start) :
    a.before = o.old :: a.internal := by
  obtain ⟨stem, hs⟩ := o.suffix
  rcases List.eq_nil_or_concat stem with hz | ⟨xs, r, hr⟩
  · simpa only [hz, List.nil_append] using hs.symm
  · exfalso
    rw [hr, List.concat_eq_append] at hs
    have hb : a.before <:+ o.pre ++ o.old :: a.internal := by
      rw [o.before_eq]
      exact (longest_spec _).1
    obtain ⟨initSeg, hb⟩ := hb
    have hpre : o.pre = (initSeg ++ xs) ++ [r] := by
      apply List.append_cancel_right (bs := o.old :: a.internal)
      rw [← hb, ← hs]
      simp only [List.append_assoc]
    have he := o.previous_interior hw hp hlt hpre
    obtain ⟨s, hmid, hletter⟩ := List.mem_flatMap.mp he
    have eq : r.letter = s.letter := (List.mem_replicate.mp hletter).2
    have hd : (a.before.map Run.letter).Nodup := by
      rw [o.before_eq]
      exact (longest_spec _).2.1
    rw [← hs, List.map_append] at hd
    have hne := (List.pairwise_append.mp hd).2.2 r.letter
        (List.mem_map_of_mem (by simp : r ∈ xs ++ [r]))
        s.letter (List.mem_map_of_mem (List.mem_cons_of_mem _ hmid))
    exact hne eq

/-- A late charge returns to the first position of the actual pre-step
suffix, including when its earlier occurrence was never scanned. -/
theorem later_first {w : List Letter} {a : Charge} (hw : Free 3 w)
    (ha : a ∈ scan w) {p : Nat} (hp : OccursAt a.label w p) (hlt : p < a.start) :
    ∃ old : Run, a.before = old :: a.internal ∧ old.toSpan.stop - 1 = a.start := by
  obtain ⟨o⟩ := scan_origin ha
  exact ⟨o.old, o.later_first hw hp hlt, o.start_eq.symm⟩

end ZiminF34.L2
