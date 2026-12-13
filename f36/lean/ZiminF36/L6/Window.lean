import ZiminF36.L6.Mirror
import ZiminF36.L4.Final

/-!
# L6 · rank-four windows in the two readings

A return of rank four closing run `j` of a piece is a window of six consecutive runs
`a b c d e f`, `j` the index of `f`, with `a … e` on distinct letters and `a.letter = f.letter`
(`window_rank`, from the accepted L3 criterion `rank_iff_window`). Its label is
`⟨a.letter, [b, c, d, e]⟩`, the concrete label `x B^b C^c D^d E^e x` with internal lengths
`(b, c, d, e)` in the notation of PROOF.md §4 written `(a, b, c, d)`.

Under `Mirror` the four internal runs are strictly inside the piece, so they keep their blocks; the
window of the reversed piece closes at `n + 4 − j` (`n` runs) and its label is `reflectMark`, the
same outer letter with the internal blocks reversed: `(a, b, c, d) ↦ (d, c, b, a)`
(`mirror_window`). Every window is an actual charge of the scan (`charge_of_window`) and conversely
(`window_of_charge`).

Adapted from `ZiminF35/L5/Window.lean`, where the windows had five runs (rank three) and the
closing index moved to `n + 3 − j`. `charge_of_window` now uses the accepted F36 lemma
`L3.window_charge` instead of repeating its proof.
-/

namespace ZiminF36.L6
open L3 L4

/-- The label read in the opposite direction: same outer letter, internal blocks reversed. -/
def reflectMark (m : Mark) : Mark := ⟨m.outer, m.middle.reverse⟩

@[simp] theorem reflectMark_twice (m : Mark) : reflectMark (reflectMark m) = m := by
  simp [reflectMark]

theorem reflectMark_injective : Function.Injective reflectMark := fun m n h => by
  simpa using congrArg reflectMark h

/-- The internal lengths of a reflected rank-four label are reversed. -/
theorem width_reflect {m : Mark} (h : m.middle.length = 4) (i : Nat) (hi : i < 4) :
    width (reflectMark m) i = width m (3 - i) := by
  have e : m.middle.reverse[i]? = m.middle[3 - i]? := by
    apply List.getElem?_reverse'
    omega
  simp only [width, reflectMark, e]

/-- A rank-four window closing at run `j`, with its concrete label. -/
def WindowAt (rs : List Run) (j : Nat) (m : Mark) := ∃ pre a b c d e f post,
    rs = pre ++ a :: b :: c :: d :: e :: f :: post ∧ j = pre.length + 5 ∧
    Distinct [a, b, c, d, e] ∧ a.letter = f.letter ∧ m = ⟨a.letter, [block b, block c, block d, block e]⟩

/-- The scan has a return of rank four at run `j` exactly when there is a window closing at `j`. -/
theorem window_rank {rs j} : (∃ s, (steps rs)[j]? = some s ∧ s.rank = 4) ↔ ∃ m, WindowAt rs j m := by
  constructor
  · rintro ⟨s, h, rank⟩
    obtain ⟨p, a, mid, f, q, layout, idx, len, nd, eq⟩ := (rank_iff_window h (by decide : 0 < 4)).mp rank
    match mid with
    | [b, c, d, e] => exact ⟨_, p, a, b, c, d, e, f, q, layout, idx, nd, eq, rfl⟩
    | [] | [_] | [_, _] | [_, _, _] | _ :: _ :: _ :: _ :: _ :: _ => simp at len
  · rintro ⟨_, p, a, b, c, d, e, f, q, rfl, rfl, nd, eq, rfl⟩
    have st := step_at_append (p ++ [a, b, c, d, e]) f q
    rw [show (p ++ [a, b, c, d, e]).length = p.length + 5 by simp] at st
    rw [show p ++ [a, b, c, d, e] ++ f :: q = p ++ a :: b :: c :: d :: e :: f :: q by simp] at st
    exact ⟨_, st, (rank_iff_window st (by decide)).mpr ⟨p, a, [b, c, d, e], f, q, rfl, rfl, rfl, nd, eq⟩⟩

/-- Every window of a piece is an actual rank-four charge with that label. -/
theorem charge_of_window {w : List Letter} {pid : Nat} {J : Span} {j : Nat} {m : Mark}
    (hp : (pieces w)[pid]? = some J) (h : WindowAt (pieceRuns w J) j m) :
    ∃ a ∈ scan w, a.pieceId = pid ∧ a.runId = j ∧ a.internal.length = 4 ∧ key a = m := by
  obtain ⟨p, a, b, c, d, e, f, q, layout, rfl, nd, eq, rfl⟩ := h
  obtain ⟨z, hz, hpid, hid, hint, -, -, lab⟩ :=
    window_charge (pre := p) (old := a) (mid := [b, c, d, e]) (close := f) (post := q) hp layout nd eq
  refine ⟨z, hz, hpid, ?_, by simp [hint], ?_⟩
  · have h' := hid
    simp only [List.length_cons, List.length_nil] at h'
    omega
  · simp [key, lab, hint, block]

/-- Every actual rank-four charge is a window of its piece. -/
theorem window_of_charge {w : List Letter} {a : Charge} (o : ChargeOrigin w a)
    (hr : a.internal.length = 4) : WindowAt (pieceRuns w o.piece) a.runId (key a) := by
  match he : a.internal with
  | [b, c, d, e] =>
    refine ⟨o.pre, o.old, b, c, d, e, o.closing, o.post, by simpa [he] using o.layout, ?_,
      by simpa [he] using o.distinct, o.letter_eq, ?_⟩
    · have h' := o.run_id
      rw [he] at h'
      simp only [List.length_cons, List.length_nil] at h'
      omega
    · simp [key, o.label_eq, he, block]
  | [] | [_] | [_, _] | [_, _, _] | _ :: _ :: _ :: _ :: _ :: _ => simp [he] at hr

private theorem at_offset {α β} (pre rest : List α) (f : α → β) (i : Nat) :
    ((pre ++ rest).map f)[pre.length + i]? = (rest.map f)[i]? := by
  rw [List.map_append, List.getElem?_append_right (by simp)]
  simp

private theorem opposite_layout {xs ys} (H : Mirror xs ys) {pre a b c d e f post}
    (layout : xs = pre ++ a :: b :: c :: d :: e :: f :: post) :
    ∃ u v x y z s t q, ys = u ++ v :: x :: y :: z :: s :: t :: q ∧ u.length = post.length ∧
      v.letter = f.letter ∧ block x = block e ∧ block y = block d ∧ block z = block c ∧
      block s = block b ∧ t.letter = a.letter := by
  have len := H.length_eq
  rw [layout] at len
  simp only [List.length_append, List.length_cons] at len
  let u := ys.take post.length
  have hu : u.length = post.length := by simp [u]; omega
  have split : ys = u ++ ys.drop post.length := (List.take_append_drop ..).symm
  have size := List.length_drop (i := post.length) (l := ys)
  match eq : ys.drop post.length with
  | v :: x :: y :: z :: s :: t :: q =>
    rw [eq] at split
    refine ⟨u, v, x, y, z, s, t, q, split, hu, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · have h := H.letter_at (i := pre.length + 5) (j := u.length + 0) (by simp [layout]; omega)
      rw [layout, split, at_offset, at_offset] at h
      exact Option.some.inj h
    · have h := H.inside (pre.length + 4) (u.length + 1) (by simp [layout]; omega) (by omega) (by omega)
      rw [layout, split, at_offset, at_offset] at h
      exact Option.some.inj h
    · have h := H.inside (pre.length + 3) (u.length + 2) (by simp [layout]; omega) (by omega) (by omega)
      rw [layout, split, at_offset, at_offset] at h
      exact Option.some.inj h
    · have h := H.inside (pre.length + 2) (u.length + 3) (by simp [layout]; omega) (by omega) (by omega)
      rw [layout, split, at_offset, at_offset] at h
      exact Option.some.inj h
    · have h := H.inside (pre.length + 1) (u.length + 4) (by simp [layout]; omega) (by omega) (by omega)
      rw [layout, split, at_offset, at_offset] at h
      exact Option.some.inj h
    · have h := H.letter_at (i := pre.length + 0) (j := u.length + 5) (by simp [layout]; omega)
      rw [layout, split, at_offset, at_offset] at h
      exact Option.some.inj h
  | [] | [_] | [_, _] | [_, _, _] | [_, _, _, _] | [_, _, _, _, _] => simp [eq] at size; omega

/-- A window of one reading is a window of the other, closing at the mirrored index, with the
reflected label. -/
theorem mirror_window {xs ys : List Run} {j : Nat} {m : Mark} (H : Mirror xs ys)
    (h : WindowAt xs j m) : WindowAt ys (xs.length + 4 - j) (reflectMark m) := by
  obtain ⟨p, a, b, c, d, e, f, q, L, idx, nd, af, rfl⟩ := h
  obtain ⟨u, v, x, y, z, s, t, q', M, ulen, vf, xe, yd, zc, sb, ta⟩ := opposite_layout H L
  have xl := congrArg Prod.fst xe; have yl := congrArg Prod.fst yd
  have zl := congrArg Prod.fst zc; have sl := congrArg Prod.fst sb
  change x.letter = e.letter at xl; change y.letter = d.letter at yl
  change z.letter = c.letter at zl; change s.letter = b.letter at sl
  refine ⟨u, v, x, y, z, s, t, q', M, by simp [L, idx, ulen]; omega, ?_, by rw [vf, ← af, ta], ?_⟩
  · unfold Distinct at nd ⊢
    have e1 : [v, x, y, z, s].map Run.letter = a.letter :: ([b, c, d, e].map Run.letter).reverse := by
      simp [vf, ← af, xl, yl, zl, sl]
    rw [e1]
    obtain ⟨n1, n2⟩ := List.nodup_cons.mp (show (a.letter :: [b, c, d, e].map Run.letter).Nodup from nd)
    exact List.nodup_cons.mpr ⟨fun h => n1 (List.mem_reverse.mp h), List.nodup_reverse.mpr n2⟩
  · simp [reflectMark, xe, yd, zc, sb, vf, af]

theorem window_range {rs j m} (h : WindowAt rs j m) : 5 ≤ j ∧ j < rs.length := by
  obtain ⟨p, a, b, c, d, e, f, q, rfl, rfl, -⟩ := h
  refine ⟨by omega, ?_⟩
  simp only [List.length_append, List.length_cons]
  omega

end ZiminF36.L6
