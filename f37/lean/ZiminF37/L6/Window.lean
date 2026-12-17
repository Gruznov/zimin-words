import ZiminF37.L6.Mirror
import ZiminF37.L4.Final

/-!
# L6 · rank-five windows in the two readings

A rank-five window consists of seven runs `a b c d e f g` with the first six letters
distinct and `a.letter = g.letter`. Its closing run has index `j`, counted from zero.
The label retains the outer letter and the complete blocks of the five internal runs.

All five internal runs are strictly inside the piece. Thus `Mirror` preserves their
lengths even when a cut changes the size of an end fragment. In a piece with `n` runs,
the reflected window closes at `n + 5 − j`. Its label has the same outer letter and
internal lengths in reverse order. The middle length is unchanged.

`window_rank`, `charge_of_window` and `window_of_charge` connect the windows with
the actual L3 scan. The construction follows the accepted F36 L6 window argument.
-/

namespace ZiminF37.L6
open L3 L4

/-- Reversing the reading keeps the outer letter and reverses the internal blocks. -/
def reflectMark (m : Mark) : Mark := ⟨m.outer, m.middle.reverse⟩

@[simp] theorem reflectMark_twice (m : Mark) : reflectMark (reflectMark m) = m := by
  simp [reflectMark]

theorem reflectMark_injective : Function.Injective reflectMark := fun m n h => by
  simpa using congrArg reflectMark h

/-- The internal lengths of a reflected rank-five label are reversed. -/
theorem width_reflect {m : Mark} (h : m.middle.length = 5) (i : Nat) (hi : i < 5) :
    width (reflectMark m) i = width m (4 - i) := by
  have e : m.middle.reverse[i]? = m.middle[4 - i]? := by
    apply List.getElem?_reverse'
    omega
  simp only [width, reflectMark, e]

/-- A rank-five window closing at run `j`, with its concrete label. -/
def WindowAt (rs : List Run) (j : Nat) (m : Mark) := ∃ pre a b c d e f g post,
    rs = pre ++ a :: b :: c :: d :: e :: f :: g :: post ∧ j = pre.length + 6 ∧
    Distinct [a, b, c, d, e, f] ∧ a.letter = g.letter ∧ m = ⟨a.letter, [block b, block c, block d, block e, block f]⟩

/-- The scan has a return of rank five at run `j` exactly when there is a window closing at `j`. -/
theorem window_rank {rs j} : (∃ s, (steps rs)[j]? = some s ∧ s.rank = 5) ↔ ∃ m, WindowAt rs j m := by
  constructor
  · rintro ⟨s, h, rank⟩
    obtain ⟨p, a, mid, g, q, layout, idx, len, nd, eq⟩ := (rank_iff_window h (by decide : 0 < 5)).mp rank
    match mid with
    | [b, c, d, e, f] => exact ⟨_, p, a, b, c, d, e, f, g, q, layout, idx, nd, eq, rfl⟩
    | [] | [_] | [_, _] | [_, _, _] | [_, _, _, _] | _ :: _ :: _ :: _ :: _ :: _ :: _ => simp at len
  · rintro ⟨_, p, a, b, c, d, e, f, g, q, rfl, rfl, nd, eq, rfl⟩
    have st := step_at_append (p ++ [a, b, c, d, e, f]) g q
    rw [show (p ++ [a, b, c, d, e, f]).length = p.length + 6 by simp] at st
    rw [show p ++ [a, b, c, d, e, f] ++ g :: q = p ++ a :: b :: c :: d :: e :: f :: g :: q by simp] at st
    exact ⟨_, st, (rank_iff_window st (by decide)).mpr ⟨p, a, [b, c, d, e, f], g, q, rfl, rfl, rfl, nd, eq⟩⟩

/-- Every window of a piece is an actual rank-five charge with that label. -/
theorem charge_of_window {w : List Letter} {pid : Nat} {J : Span} {j : Nat} {m : Mark}
    (hp : (pieces w)[pid]? = some J) (h : WindowAt (pieceRuns w J) j m) :
    ∃ a ∈ scan w, a.pieceId = pid ∧ a.runId = j ∧ a.internal.length = 5 ∧ key a = m := by
  obtain ⟨p, a, b, c, d, e, f, g, q, layout, rfl, nd, eq, rfl⟩ := h
  obtain ⟨z, hz, hpid, hid, hint, -, -, lab⟩ :=
    window_charge (pre := p) (old := a) (mid := [b, c, d, e, f]) (close := g) (post := q) hp layout nd eq
  refine ⟨z, hz, hpid, ?_, by simp [hint], ?_⟩
  · have h' := hid
    simp only [List.length_cons, List.length_nil] at h'
    omega
  · simp [key, lab, hint, block]

/-- Every actual rank-five charge is a window of its piece. -/
theorem window_of_charge {w : List Letter} {a : Charge} (o : ChargeOrigin w a)
    (hr : a.internal.length = 5) : WindowAt (pieceRuns w o.piece) a.runId (key a) := by
  match he : a.internal with
  | [b, c, d, e, f] =>
    refine ⟨o.pre, o.old, b, c, d, e, f, o.closing, o.post, by simpa [he] using o.layout, ?_,
      by simpa [he] using o.distinct, o.letter_eq, ?_⟩
    · have h' := o.run_id
      rw [he] at h'
      simp only [List.length_cons, List.length_nil] at h'
      omega
    · simp [key, o.label_eq, he, block]
  | [] | [_] | [_, _] | [_, _, _] | [_, _, _, _] | _ :: _ :: _ :: _ :: _ :: _ :: _ => simp [he] at hr

private theorem at_offset {α β} (pre rest : List α) (f : α → β) (i : Nat) :
    ((pre ++ rest).map f)[pre.length + i]? = (rest.map f)[i]? := by
  rw [List.map_append, List.getElem?_append_right (by simp)]
  simp

private theorem opposite_layout {xs ys} (H : Mirror xs ys) {pre a b c d e f g post}
    (layout : xs = pre ++ a :: b :: c :: d :: e :: f :: g :: post) :
    ∃ u v x y z s t r q, ys = u ++ v :: x :: y :: z :: s :: t :: r :: q ∧ u.length = post.length ∧
      v.letter = g.letter ∧ block x = block f ∧ block y = block e ∧ block z = block d ∧
      block s = block c ∧ block t = block b ∧ r.letter = a.letter := by
  have len := H.length_eq
  rw [layout] at len
  simp only [List.length_append, List.length_cons] at len
  let u := ys.take post.length
  have hu : u.length = post.length := by simp [u]; omega
  have split : ys = u ++ ys.drop post.length := (List.take_append_drop ..).symm
  have size := List.length_drop (i := post.length) (l := ys)
  match eq : ys.drop post.length with
  | v :: x :: y :: z :: s :: t :: r :: q =>
    rw [eq] at split
    refine ⟨u, v, x, y, z, s, t, r, q, split, hu, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · have h := H.letter_at (i := pre.length + 6) (j := u.length + 0) (by simp [layout]; omega)
      rw [layout, split, at_offset, at_offset] at h
      exact Option.some.inj h
    · have h := H.inside (pre.length + 5) (u.length + 1) (by simp [layout]; omega) (by omega) (by omega)
      rw [layout, split, at_offset, at_offset] at h
      exact Option.some.inj h
    · have h := H.inside (pre.length + 4) (u.length + 2) (by simp [layout]; omega) (by omega) (by omega)
      rw [layout, split, at_offset, at_offset] at h
      exact Option.some.inj h
    · have h := H.inside (pre.length + 3) (u.length + 3) (by simp [layout]; omega) (by omega) (by omega)
      rw [layout, split, at_offset, at_offset] at h
      exact Option.some.inj h
    · have h := H.inside (pre.length + 2) (u.length + 4) (by simp [layout]; omega) (by omega) (by omega)
      rw [layout, split, at_offset, at_offset] at h
      exact Option.some.inj h
    · have h := H.inside (pre.length + 1) (u.length + 5) (by simp [layout]; omega) (by omega) (by omega)
      rw [layout, split, at_offset, at_offset] at h
      exact Option.some.inj h
    · have h := H.letter_at (i := pre.length + 0) (j := u.length + 6) (by simp [layout]; omega)
      rw [layout, split, at_offset, at_offset] at h
      exact Option.some.inj h
  | [] | [_] | [_, _] | [_, _, _] | [_, _, _, _] | [_, _, _, _, _] | [_, _, _, _, _, _] => simp [eq] at size; omega

/-- A window of one reading is a window of the other, closing at the mirrored index, with the
reflected label. -/
theorem mirror_window {xs ys : List Run} {j : Nat} {m : Mark} (H : Mirror xs ys)
    (h : WindowAt xs j m) : WindowAt ys (xs.length + 5 - j) (reflectMark m) := by
  obtain ⟨p, a, b, c, d, e, f, g, q, L, idx, nd, ag, rfl⟩ := h
  obtain ⟨u, v, x, y, z, s, t, r, q', M, ulen, vg, xf, ye, zd, sc, tb, ra⟩ := opposite_layout H L
  have xl := congrArg Prod.fst xf
  have yl := congrArg Prod.fst ye
  have zl := congrArg Prod.fst zd
  have sl := congrArg Prod.fst sc
  have tl := congrArg Prod.fst tb
  change x.letter = f.letter at xl
  change y.letter = e.letter at yl
  change z.letter = d.letter at zl
  change s.letter = c.letter at sl
  change t.letter = b.letter at tl
  refine ⟨u, v, x, y, z, s, t, r, q', M, by simp [L, idx, ulen]; omega, ?_, by rw [vg, ← ag, ra], ?_⟩
  · unfold Distinct at nd ⊢
    have e1 : [v, x, y, z, s, t].map Run.letter = a.letter :: ([b, c, d, e, f].map Run.letter).reverse := by
      simp [vg, ← ag, xl, yl, zl, sl, tl]
    rw [e1]
    obtain ⟨n1, n2⟩ := List.nodup_cons.mp (show (a.letter :: [b, c, d, e, f].map Run.letter).Nodup from nd)
    exact List.nodup_cons.mpr ⟨fun h => n1 (List.mem_reverse.mp h), List.nodup_reverse.mpr n2⟩
  · simp [reflectMark, xf, ye, zd, sc, tb, vg, ag]

theorem window_range {rs j m} (h : WindowAt rs j m) : 6 ≤ j ∧ j < rs.length := by
  obtain ⟨p, a, b, c, d, e, f, g, q, rfl, rfl, -⟩ := h
  refine ⟨by omega, ?_⟩
  simp only [List.length_append, List.length_cons]
  omega

end ZiminF37.L6
