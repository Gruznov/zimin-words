import ZiminF38.L3.Scan
import ZiminF38.L3.CutShort

namespace ZiminF38.L3

/-- Runs in a tiling begin after exactly the letters spelled by their predecessors. -/
theorem Tiling.run_at {pre : List Run} {r : Run} {post : List Run}
    {p : Nat} {left : Option Letter} {w : List Letter}
    (ht : Tiling p left w (pre ++ r :: post)) :
    r.start = p + (pre.flatMap Run.word).length ∧ 0 < r.size := by
  induction pre generalizing p left w with
  | nil =>
    cases ht with
    | cons hp hd rest => exact ⟨by simp, hp⟩
  | cons s pre ih =>
    cases ht with
    | cons hp hd rest =>
      obtain ⟨e, pos⟩ := ih rest
      exact ⟨by simpa [Run.word, Span.stop, Nat.add_assoc] using e, pos⟩

private theorem tiling_first_diff {p left w} {r : Run} {rs : List Run}
    (ht : Tiling p left w (r :: rs)) : left ≠ some r.letter := by
  cases ht with
  | cons hp hd rest => exact hd

theorem Tiling.adjacent_ne {pre : List Run} {r s : Run} {post : List Run}
    {p : Nat} {left : Option Letter} {w : List Letter}
    (ht : Tiling p left w (pre ++ r :: s :: post)) : r.letter ≠ s.letter := by
  induction pre generalizing p left w with
  | nil =>
    cases ht with
    | cons hp hd rest =>
      simpa using tiling_first_diff rest
  | cons x pre ih =>
    cases ht with
    | cons hp hd rest => exact ih rest

namespace ChargeOrigin

variable {w : List Letter} {a : Charge} (o : ChargeOrigin w a)
include o

theorem piece_mem : o.piece ∈ pieces w := List.mem_of_getElem? o.piece_at

theorem tiling : Tiling o.piece.start none ((w.drop o.piece.start).take o.piece.size)
    (o.pre ++ o.old :: (a.internal ++ o.closing :: o.post)) := by
  rw [← o.layout]
  exact runsFrom_tiling _ _

theorem nonempty_internal : a.internal ≠ [] := by
  intro h
  have ht := o.tiling
  rw [h] at ht
  exact ht.adjacent_ne o.letter_eq

/-- Ranks 1 through 7: the old letter and the internal runs give at most eight distinct letters. -/
theorem rank_bounds : 1 ≤ a.internal.length ∧ a.internal.length ≤ 7 := by
  have h := List.length_pos_iff.mpr o.nonempty_internal
  have hn : ((o.old :: a.internal).map Run.letter).Nodup := o.distinct
  have hl := hn.length_le_card
  simp only [List.length_map, List.length_cons, Letter, Fintype.card_fin] at hl
  omega

theorem internal_short {r : Run} (hr : r ∈ a.internal) : 0 < r.size ∧ r.size ≤ 2 := by
  apply piece_run_short o.piece_mem
  change r ∈ pieceRuns w o.piece
  rw [o.layout]
  simp [hr]

theorem no_old_interior : o.old.letter ∉ a.internal.flatMap Run.word := by
  have hd : o.old.letter ∉ a.internal.map Run.letter :=
    (List.nodup_cons.mp (show (o.old.letter :: a.internal.map Run.letter).Nodup from o.distinct)).1
  intro h
  obtain ⟨r, hr, hm⟩ := List.mem_flatMap.mp h
  have hletter : o.old.letter = r.letter := (List.mem_replicate.mp hm).2
  exact hd (List.mem_map.mpr ⟨r, hr, hletter.symm⟩)

theorem internal_word_nonempty : a.internal.flatMap Run.word ≠ [] := by
  cases h : a.internal with
  | nil => exact False.elim (o.nonempty_internal h)
  | cons r rs =>
    have hp := (o.internal_short (show r ∈ a.internal by simp [h])).1
    simp [Run.word, List.replicate_eq_nil_iff, Nat.ne_of_gt hp]

theorem old_coordinates : o.old.start = o.piece.start + (o.pre.flatMap Run.word).length ∧
    0 < o.old.size := o.tiling.run_at

theorem closing_coordinates :
    o.closing.start = o.piece.start + (o.pre.flatMap Run.word).length + o.old.size +
      (a.internal.flatMap Run.word).length ∧ 0 < o.closing.size := by
  have ht : Tiling o.piece.start none ((w.drop o.piece.start).take o.piece.size)
      ((o.pre ++ o.old :: a.internal) ++ o.closing :: o.post) := by
    simpa only [List.append_assoc, List.cons_append] using o.tiling
  obtain ⟨e, hp⟩ := ht.run_at
  exact ⟨by simpa [Run.word, Nat.add_assoc] using e, hp⟩

theorem final_position : a.finalPos = a.start + (a.internal.flatMap Run.word).length + 1 := by
  obtain ⟨e, hp⟩ := o.old_coordinates
  have f := o.closing_coordinates.1
  rw [o.start_eq, o.final_eq]
  dsimp [Span.stop]
  omega

theorem endpoints : o.piece.Has a.start ∧ o.piece.Has a.finalPos := by
  have h := o.tiling.reconstruct
  have hl := congrArg List.length h
  simp only [List.flatMap_append, List.flatMap_cons, List.length_append, Run.word,
    List.length_replicate] at hl
  have hlen := List.length_take_le o.piece.size (w.drop o.piece.start)
  have hc := o.closing_coordinates
  have ho := o.old_coordinates
  rw [o.start_eq, o.final_eq]
  dsimp [Span.Has, Span.stop]
  omega

theorem occurs : OccursAt a.label w a.start := by
  obtain ⟨oldcoord, oldpos⟩ := o.old_coordinates
  have closepos := o.closing_coordinates.2
  have eold : o.old.word = List.replicate (o.old.size-1) o.old.letter ++ [o.old.letter] := by
    calc o.old.word = List.replicate ((o.old.size-1)+1) o.old.letter := by
          unfold Run.word
          congr 1
          omega
         _ = _ := List.replicate_succ'
  have eclose : o.closing.word = o.closing.letter ::
      List.replicate (o.closing.size-1) o.closing.letter := by
    unfold Run.word
    conv_lhs => rw [show o.closing.size = (o.closing.size-1)+1 by omega]
    rfl
  have rec := o.tiling.reconstruct
  simp only [List.flatMap_append, List.flatMap_cons, eold, eclose] at rec
  have hJ := piece_bounded o.piece_mem
  have hstart : o.piece.start ≤ w.length := by dsimp [Span.stop] at hJ; omega
  refine ⟨(w.take o.piece.start ++ o.pre.flatMap Run.word) ++ List.replicate (o.old.size-1) o.old.letter,
    List.replicate (o.closing.size-1) o.closing.letter ++ o.post.flatMap Run.word ++
      (w.drop o.piece.start).drop o.piece.size, ?_, ?_⟩
  · rw [o.label_eq]
    conv_lhs => rw [← List.take_append_drop o.piece.start w,
      ← List.take_append_drop o.piece.size (w.drop o.piece.start), ← rec]
    simp [List.append_assoc]
  · rw [o.start_eq]
    simp only [List.length_append, List.length_replicate, List.length_take_of_le hstart]
    dsimp [Span.stop]
    omega

end ChargeOrigin

end ZiminF38.L3
