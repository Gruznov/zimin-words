import ZiminF36.L6.Views

/-!
# L6 · the actual L3 piece between two long runs

`view_piece` reads the actual piece `(pieces w)[countLong (before l)]` of the L3 cut: its runs are
exactly `clipped l m r`, the short middle `m` with the right fragment of the left long run and the
left fragment of the right long run. Only the two tips depend on the reading direction.

Ported from `ZiminF35/L5/Pieces.lean`; `shape` is replaced by `L4.block`.
-/

namespace ZiminF36.L6
open L3 L4

@[simp] theorem render_append (xs ys : List Block) : render (xs ++ ys) = render xs ++ render ys :=
  List.flatMap_append ..

private def outsideL : Side → List Letter
  | none => []
  | some (s, b) => render s ++ List.replicate (2 + (b.2 - 4)) b.1

private def outsideR : Side → List Letter
  | none => []
  | some (s, b) => List.replicate (b.2 - 2) b.1 ++ render s.reverse

private theorem left_word (l : Side) (h : sideLong l) :
    render (before l) = outsideL l ++ render (leftTip l) := by
  obtain _ | ⟨s, ⟨a, n⟩⟩ := l
  · rfl
  · change 3 ≤ n at h
    simp [before, outsideL, leftTip, render, List.flatMap_append, List.append_assoc,
      ← List.replicate_add, show 2 + (n - 4) + (n - (2 + (n - 4))) = n by omega]

private theorem right_word (r : Side) (h : sideLong r) :
    render (before r).reverse = render (rightTip r) ++ outsideR r := by
  obtain _ | ⟨s, ⟨a, n⟩⟩ := r
  · rfl
  · change 3 ≤ n at h
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 2 := ⟨n - 2, by omega⟩
    simp [List.replicate_succ, before, outsideR, rightTip, render, List.append_assoc, ← List.replicate_add]

private def startAfter (p : Nat) (gs : List Span) := (gs.getLast?.map Span.stop).getD p
private def endBefore (f : Nat) (gs : List Span) := (gs.head?.map Span.start).getD f

private theorem lookup_between (A B : List Span) (p f : Nat) :
    let x := startAfter p A
    (between f p (A ++ B))[A.length]? = some ⟨x, endBefore f B - x⟩ := by
  induction A generalizing p with
  | nil => cases B <;> rfl
  | cons g gs ih =>
    change (between f g.stop (gs ++ B))[gs.length]? = _
    rw [ih]
    cases gs with
    | nil => rfl
    | cons b bs =>
      have hn : (b :: bs).getLast? ≠ none := by simp
      cases e : (b :: bs).getLast? <;> simp_all [startAfter]

private theorem left_cursor (l : Side) (h : sideLong l) :
    startAfter 0 (gapsAt 0 (before l)) = (outsideL l).length := by
  obtain _ | ⟨s, ⟨a, n⟩⟩ := l
  · rfl
  · change 3 ≤ n at h
    rw [before, gapsAt_append]
    simp [gapsAt, outsideL, place, runGaps, h, startAfter, gap, Span.stop, Nat.add_assoc]

private theorem right_endpoint (r : Side) (h : sideLong r) (p : Nat) :
    endBefore (p + (render (before r).reverse).length) (gapsAt p (before r).reverse) =
      p + (render (rightTip r)).length := by
  obtain _ | ⟨s, ⟨a, n⟩⟩ := r
  · simp [before, rightTip, gapsAt, runGaps, place, render, endBefore]
  · change 3 ≤ n at h
    simp [before, List.reverse_append, gapsAt, runGaps, place, rightTip, endBefore, gap, h, render]

private def far : Side → List Block | none => [] | some (s, _) => s

private theorem good_clipped {l m r} (h : Good (raw l m r)) (hl : sideLong l) : Good (clipped l m r) := by
  have sub : (raw l m r).map Prod.fst = (far l).map Prod.fst ++ (clipped l m r).map Prod.fst ++
      (far r).reverse.map Prod.fst := by
    cases l with
    | none => cases r <;> simp [raw, before, clipped, leftTip, rightTip, far, List.append_assoc]
    | some l => cases r <;> simp [raw, before, clipped, leftTip, rightTip, far, List.append_assoc]
  refine ⟨?_, h.2.infix ⟨_, _, by simpa [List.append_assoc] using sub.symm⟩⟩
  intro b hb
  simp only [clipped, List.mem_append] at hb
  rcases hb with (hx | hm) | hx
  · obtain _ | ⟨s, ⟨a, n⟩⟩ := l
    · simp [leftTip] at hx
    · simp [leftTip] at hx; change 3 ≤ n at hl; subst b; dsimp; omega
  · exact h.1 b (by simp [raw, hm])
  · cases r <;> simp [rightTip] at hx
    subst b; exact Nat.zero_lt_succ _

/-- Read the actual L3 piece selected by the number of preceding long runs. Only its two tips can
be clipped. The core retains all original letters and widths. -/
theorem view_piece {w : List Letter} (ne : w ≠ []) {l m r} (eq : original w = raw l m r)
    (hl : sideLong l) (hr : sideLong r) (short : ∀ b ∈ m, b.2 < 3) :
    ∃ J, (pieces w)[countLong (before l)]? = some J ∧ (pieceRuns w J).map block = clipped l m r := by
  obtain ⟨good, W⟩ := original_spec w
  rw [eq] at good W
  let x := (outsideL l).length
  let y := (render (clipped l m r)).length
  have full : w = outsideL l ++ render (clipped l m r) ++ outsideR r := by
    rw [← W, raw, clipped]
    simp only [render_append, left_word l hl, right_word r hr, List.append_assoc]
  have t := (tiling_form (runsFrom_tiling w 0)).2.2.1
  have G : gaps w = gapsAt 0 (original w) := congrArg runGaps t.symm
  let p := (render (before l)).length + (render m).length
  let A := gapsAt 0 (before l)
  let B := gapsAt p (before r).reverse
  have split : gaps w = A ++ B := by
    rw [G, eq, raw, gapsAt_append, gapsAt_append, gapsAt_short short]
    simp [A, B, p]
  have endEq : endBefore w.length B = x + y := by
    have wl : w.length = p + (render (before r).reverse).length := by
      simp [← W, raw, p, Nat.add_assoc]
    rw [wl, right_endpoint r hr]
    simp [x, y, p, clipped, left_word l hl, Nat.add_assoc]
  have nth := lookup_between A B 0 w.length
  change (between _ _ _)[A.length]? = _ at nth
  rw [show A.length = countLong (before l) from gapsAt_count .., show startAfter 0 A = x from
    left_cursor l hl, endEq] at nth
  refine ⟨⟨x, y⟩, ?_, ?_⟩
  · simpa [pieces, List.isEmpty_iff, ne, split] using nth
  · have cut : (w.drop x).take y = render (clipped l m r) := by
      rw [full]
      simp [x, y, List.append_assoc]
    change (runsFrom x ((w.drop x).take y)).map block = _
    rw [cut, runs_render _ (good_clipped good hl), block_place]

end ZiminF36.L6
