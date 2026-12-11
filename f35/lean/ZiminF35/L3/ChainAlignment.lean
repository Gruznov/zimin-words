import ZiminF35.L3.Scan
import ZiminF35.L3.CutShort

namespace ZiminF35.L3

/-- At the left boundary of a tiled interval a matching letter cannot start a
new run. If it occurs again, its start is strictly later. -/
private theorem Tiling.left_boundary {p left w rs} (h : Tiling p left w rs) :
    ∀ r ∈ rs, p ≤ r.start ∧ (left = some r.letter → p < r.start) := by
  induction h with
  | nil => simp
  | @cons s left t ss hs hd ht ih =>
    intro r hr
    rcases List.mem_cons.mp hr with he | hm
    · subst r
      exact ⟨le_rfl, fun e => (hd e).elim⟩
    · have hle := (ih r hm).1
      dsimp [Span.stop] at hle
      exact ⟨by omega, fun _ => by omega⟩

private theorem Tiling.separate_same_letter {p left w rs} (h : Tiling p left w rs) :
    rs.Pairwise (fun a b => a.letter = b.letter → a.toSpan.stop < b.start) := by
  induction h with
  | nil => exact .nil
  | @cons s left t ss hs hd ht ih =>
    exact .cons (fun r hr he => (ht.left_boundary r hr).2 (congrArg some he)) ih

private theorem get_at_cut {xs pre : List Run} {r : Run} {post : List Run}
    (h : xs = pre ++ r :: post) : xs[pre.length]? = some r := by
  rw [h, List.getElem?_append_right (Nat.le_refl pre.length)]
  simp

/-- The closing run of the earlier charge and the opening run of the later
charge coincide. This also fixes the entire indexed run history up to that
run and both lists of succeeding runs, even at a doubled endpoint. -/
theorem origins_align {w : List Letter} {a b : Charge} (X : ChargeOrigin w a)
    (Y : ChargeOrigin w b) (hpiece : X.piece = Y.piece)
    (htouch : b.start = a.finalPos ∨ b.start = a.finalPos + 1)
    (hletter : X.closing.letter = Y.old.letter) :
    X.closing = Y.old ∧ Y.pre = X.pre ++ X.old :: a.internal ∧
      X.post = b.internal ++ Y.closing :: Y.post := by
  let rs := pieceRuns w X.piece
  let A := X.pre ++ X.old :: a.internal
  have hx : rs = A ++ X.closing :: X.post := by
    simpa only [rs, A, List.append_assoc, List.cons_append] using X.layout
  have hy : rs = Y.pre ++ Y.old :: (b.internal ++ Y.closing :: Y.post) := by
    simpa only [rs, hpiece] using Y.layout
  obtain ⟨hi, hri⟩ := List.getElem?_eq_some_iff.mp (get_at_cut hx)
  obtain ⟨hj, hrj⟩ := List.getElem?_eq_some_iff.mp (get_at_cut hy)
  have ht : Tiling X.piece.start none ((w.drop X.piece.start).take X.piece.size) rs :=
    runsFrom_tiling _ _
  have s := List.pairwise_iff_getElem.mp ht.separate_same_letter
  have xp := (ht.run_block X.closing (List.mem_of_getElem? (get_at_cut hx))).1
  have yp := (ht.run_block Y.old (List.mem_of_getElem? (get_at_cut hy))).1
  rw [X.final_eq, Y.start_eq] at htouch
  dsimp [Span.stop] at htouch
  have hlen : A.length = Y.pre.length := by
    rcases lt_trichotomy A.length Y.pre.length with hl | he | hg
    · have e := s A.length Y.pre.length hi hj hl
      rw [hri, hrj] at e
      have hh := e hletter
      dsimp [Span.stop] at hh
      omega
    · exact he
    · have e := s Y.pre.length A.length hj hi hg
      rw [hrj, hri] at e
      have hh := e hletter.symm
      dsimp [Span.stop] at hh
      omega
  obtain ⟨hpre, hpost⟩ := List.append_inj (hx.symm.trans hy) hlen
  have hc := List.cons.inj hpost
  exact ⟨hc.1, hpre.symm, hc.2⟩

end ZiminF35.L3
