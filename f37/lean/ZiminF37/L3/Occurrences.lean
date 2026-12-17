import ZiminF37.Semantics
import ZiminF37.Window

/-!
# L3 · maximal runs and literal label occurrences over seven letters

The upper branch uses only the accepted general semantics: `ZiminF37.Letter = Fin 7`, `Free`,
`OccursAt` and the window lemma. The literal, anchors, certificates and L2 are not imported.
-/

namespace ZiminF37.L3

structure Span where
  start : Nat
  size : Nat
  deriving DecidableEq, Repr

def Span.stop (s : Span) := s.start + s.size
def Span.Has (s : Span) (i : Nat) : Prop := s.start ≤ i ∧ i < s.stop

structure Run extends Span where
  letter : Letter
  deriving DecidableEq, Repr

def Run.Has (r : Run) := r.toSpan.Has

/-- Coordinates are in the original word. The missing right neighbour also
    satisfies the last condition when the run ends at the end of the word. -/
structure MaxRun (w : List Letter) (r : Run) : Prop where
  positive : 0 < r.size
  occurrence : OccursAt (List.replicate r.size r.letter) w r.start
  left : r.start = 0 ∨ w[r.start - 1]? ≠ some r.letter
  right : w[r.start + r.size]? ≠ some r.letter

theorem occurrence_letterAt {α : Type*} {w v : List α} {p i : Nat}
    (h : OccursAt v w p) (hi : i < v.length) : w[p+i]? = v[i]? := by
  obtain ⟨pre, post, rfl, rfl⟩ := h
  rw [List.append_assoc, List.getElem?_append_right (by omega : pre.length ≤ pre.length+i)]
  simpa using List.getElem?_append_left (l₁ := v) (l₂ := post) hi

theorem MaxRun.letterAt {w : List Letter} {r : Run} (hr : MaxRun w r) {i : Nat}
    (hi : r.Has i) : w[i]? = some r.letter := by
  obtain ⟨hl, hh⟩ := hi
  change i < r.start + r.size at hh
  have hoff : i-r.start < r.size := by omega
  have eq := occurrence_letterAt hr.occurrence (i := i-r.start) (by simpa using hoff)
  simpa only [show r.start+(i-r.start) = i by omega, List.getElem?_replicate_of_lt hoff] using eq

/-- A constant interval inside an occurrence of a constant block. -/
private theorem subrun {α : Type*} {w : List α} {a : α} {p n i k : Nat}
    (h : OccursAt (List.replicate n a) w p) (hfit : i+k ≤ n) :
    OccursAt (List.replicate k a) w (p+i) := by
  obtain ⟨pre, post, rfl, rfl⟩ := h
  refine ⟨pre ++ List.replicate i a, List.replicate (n-(i+k)) a ++ post, ?_, by simp⟩
  have split : List.replicate i a ++ List.replicate k a ++ List.replicate (n-(i+k)) a =
      List.replicate n a := by
    simp only [List.replicate_append_replicate]
    congr 1
    omega
  rw [← split]
  simp only [List.append_assoc]

private theorem triple (a : Letter) : Instance 2 (List.replicate 3 a) :=
  instance_two_iff.mpr ⟨[a], [a], by simp, by simp, rfl⟩

theorem maxRun_size_le_six {w : List Letter} (hw : Free 3 w) {r : Run}
    (hr : MaxRun w r) : r.size ≤ 6 := by
  by_contra h
  have h₀ := subrun hr.occurrence (i := 0) (k := 3) (by omega)
  have h₄ := subrun hr.occurrence (i := 4) (k := 3) (by omega)
  have bound := window_bound (n := 2) (by decide) hw (triple r.letter) h₀ h₄
  simp only [Nat.add_zero, List.length_replicate] at bound
  omega

private theorem noLaterLongRun {w : List Letter} (hw : Free 3 w) {r s : Run}
    (hr : MaxRun w r) (hs : MaxRun w s) (hletter : r.letter = s.letter)
    (h₁ : 3 ≤ r.size) (h₂ : 3 ≤ s.size) (hlt : r.start < s.start) : False := by
  have hp := subrun hr.occurrence (i := 0) (k := 3) (by omega)
  have hq := subrun hs.occurrence (i := 0) (k := 3) (by omega)
  rw [← hletter] at hq
  have bound := window_bound (n := 2) (by decide) hw (triple r.letter) hp hq
  simp only [Nat.add_zero, List.length_replicate] at bound
  let i := s.start - 1 - r.start
  have hi : i < r.size := by dsimp [i]; omega
  have he := occurrence_letterAt hr.occurrence (i := i) (by simpa using hi)
  rw [List.getElem?_replicate_of_lt hi, show r.start + i = s.start-1 by dsimp [i]; omega,
    hletter] at he
  rcases hs.left with hz | hne
  · omega
  · exact hne he

theorem longRun_start_unique {w : List Letter} (hw : Free 3 w) {r s : Run}
    (hr : MaxRun w r) (hs : MaxRun w s) (hletter : r.letter = s.letter)
    (h₁ : 3 ≤ r.size) (h₂ : 3 ≤ s.size) : r.start = s.start := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · exact noLaterLongRun hw hr hs hletter h₁ h₂ h
  · exact noLaterLongRun hw hs hr hletter.symm h₂ h₁ h

/-- Starts of a return label can touch or share their single endpoint. -/
theorem label_distance {w D : List Letter} {c : Letter} (hw : Free 3 w)
    (hn : D ≠ []) (hc : c ∉ D) {p q : Nat} (hlt : p < q)
    (hp : OccursAt (c :: (D ++ [c])) w p)
    (hq : OccursAt (c :: (D ++ [c])) w q) :
    q = p + D.length + 1 ∨ q = p + D.length + 2 := by
  have hv : Instance 2 (c :: (D ++ [c])) :=
    instance_two_iff.mpr ⟨[c], D, by simp, hn, by simp⟩
  have upper := window_bound (n := 2) (by decide) hw hv hp hq
  simp only [List.length_cons, List.length_append, List.length_nil] at upper
  have lower : p + D.length < q := by
    by_contra h
    let i := q-p-1
    have hi : i < D.length := by dsimp [i]; omega
    have he := occurrence_letterAt hp (i := i+1) (by simp; omega)
    have hfirst := occurrence_letterAt hq (i := 0) (by simp)
    simp only [Nat.add_zero, List.getElem?_cons_zero] at hfirst
    rw [show p + (i+1) = q by dsimp [i]; omega, hfirst, List.getElem?_cons_succ,
      List.getElem?_append_left hi] at he
    exact hc (List.mem_of_getElem? he.symm)
  omega

theorem label_no_three {w D : List Letter} {c : Letter} (hw : Free 3 w)
    (hn : D ≠ []) (hc : c ∉ D) {p q r : Nat} (hpq : p < q) (hqr : q < r)
    (hp : OccursAt (c :: (D ++ [c])) w p) (hq : OccursAt (c :: (D ++ [c])) w q)
    (hr : OccursAt (c :: (D ++ [c])) w r) : False := by
  have h₁ := label_distance hw hn hc hpq hp hq
  have h₂ := label_distance hw hn hc hqr hq hr
  have h₃ := label_distance hw hn hc (lt_trans hpq hqr) hp hr
  have hd := List.length_pos_iff.mpr hn
  omega

theorem label_inner_at {w D : List Letter} {c : Letter} {p i : Nat}
    (hp : OccursAt (c :: (D ++ [c])) w p) (hi : i < D.length) :
    w[p + 1 + i]? = D[i]? := by
  have he := occurrence_letterAt hp (i := i+1) (by simp; omega)
  rw [show p + 1 + i = p + (i+1) by omega]
  simpa only [List.getElem?_cons_succ, List.getElem?_append_left hi] using he

theorem label_close_at {w D : List Letter} {c : Letter} {p : Nat}
    (hp : OccursAt (c :: (D ++ [c])) w p) : w[p + D.length + 1]? = some c := by
  have he := occurrence_letterAt hp (i := D.length+1) (by simp)
  simpa [Nat.add_assoc, List.getElem?_append_right (Nat.le_refl D.length)] using he

/-- In both repeat configurations the closest non-`c` letter before the
    later opening is the last letter of the earlier copy's interior. -/
theorem label_preceding_letter {w D : List Letter} {c a b : Letter}
    (hw : Free 3 w) (hn : D ≠ []) (hc : c ∉ D) {p q y : Nat} (hpq : p < q)
    (hp : OccursAt (c :: (D ++ [c])) w p) (hq : OccursAt (c :: (D ++ [c])) w q)
    (hb : D[D.length-1]? = some b) (hy : y < q) (ha : w[y]? = some a)
    (hne : a ≠ c) (hbetween : ∀ i, y < i → i < q → w[i]? = some c) : a = b := by
  have hd := List.length_pos_iff.mpr hn
  have last := label_inner_at hp (i := D.length-1) (by omega)
  rw [show p + 1 + (D.length-1) = p + D.length by omega, hb] at last
  have hbc : b ≠ c := fun he => hc (he ▸ List.mem_of_getElem? hb)
  have distance := label_distance hw hn hc hpq hp hq
  have eq : y = p + D.length := by
    rcases lt_trichotomy y (p + D.length) with h | h | h
    · have hmid := hbetween _ h (by omega)
      exact (hbc (Option.some.inj (last.symm.trans hmid))).elim
    · exact h
    · have hy' : y = p + D.length + 1 := by omega
      rw [hy', label_close_at hp] at ha
      exact (hne (Option.some.inj ha.symm)).elim
  rw [eq] at ha
  exact Option.some.inj (ha.symm.trans last)

/-- Adjacent copies meet in two equal letters. The neighbours immediately
    outside this pair belong to the interiors of the two copies. -/
theorem label_seam_short {w D : List Letter} {c : Letter} {p q : Nat}
    (hn : D ≠ []) (hc : c ∉ D) (hpos : q = p + D.length + 2)
    (hp : OccursAt (c :: (D ++ [c])) w p) (hq : OccursAt (c :: (D ++ [c])) w q)
    {r : Run} (hr : MaxRun w r) (hleft : r.Has (q-1)) (hright : r.Has q) :
    r.size ≤ 2 := by
  have hd := List.length_pos_iff.mpr hn
  have he := occurrence_letterAt hq (i := 0) (by simp)
  have opening : w[q]? = some c := by simpa using he
  have hletter : r.letter = c := Option.some.inj ((hr.letterAt hright).symm.trans opening)
  have prev := label_inner_at hp (i := D.length-1) (by omega)
  have next := label_inner_at hq (i := 0) hd
  rw [show p + 1 + (D.length-1) = q-2 by omega] at prev
  rw [Nat.add_zero] at next
  have outside : ¬r.Has (q-2) ∧ ¬r.Has (q+1) := by
    constructor
    · intro h
      rw [hr.letterAt h, hletter] at prev
      exact hc (List.mem_of_getElem? prev.symm)
    · intro h
      rw [hr.letterAt h, hletter] at next
      exact hc (List.mem_of_getElem? next.symm)
  simp only [Run.Has, Span.Has, Span.stop] at hleft hright outside
  omega

end ZiminF37.L3
