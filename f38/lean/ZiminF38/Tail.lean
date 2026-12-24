import ZiminF38.Separation
import SeamsData

/-!
The closing window occurs once in the length accounting. A minimal return
ending in the extension cannot start to its left. Within the final 160 letters
the only minima are triples. Each letter contributes four consecutive starts.
-/
namespace ZiminF38.Tail

open Pilot.Local

def opening : List Run :=
  [(0,true),(1,true),(2,true),(3,true),(4,true),(5,true),(6,true),(7,true)]

def extension : List Letter :=
  (Pilot.Seams.literalTail.drop 16).map (fun n => ⟨n % 8, Nat.mod_lt _ (by decide)⟩)

def ending := emit opening ++ extension

theorem opening_length : (emit opening).length = 16 := by decide +kernel
theorem opening_window : Window opening := by
  constructor <;> decide +kernel
theorem extension_length : extension.length = 144 := by decide +kernel
theorem ending_length : ending.length = 160 := by
  rw [ending, List.length_append, opening_length, extension_length]

theorem literal_ending : ending.map Fin.val = Pilot.Seams.literalTail := by decide +kernel

/-- Either there is no further x or a triple intervenes before its first return. -/
private def shield (x : Letter) : List Letter → Bool
  | [] => true
  | y :: ys =>
    if y = x then false
    else if ys.take 2 = [y,y] then true
    else shield x ys

private def blocked : List Letter → Bool
  | [] => true
  | x :: xs => (xs.head? == some x || shield x xs) && blocked xs

private theorem shield_fails {x : Letter} {b : List Letter} (c : List Letter)
    (hx : x ∉ b) (hg : ¬ Gap b) : shield x (b ++ x :: c) = false := by
  induction b with
  | nil => simp [shield]
  | cons y ys ih =>
    obtain ⟨hne,hn⟩ := not_or.mp (mt List.mem_cons.mpr hx)
    obtain ⟨ht,hy⟩ := not_or.mp (mt (gap_cons y ys).mpr hg)
    have h : (ys ++ x :: c).take 2 ≠ [y,y] := by
      cases ys with
      | nil => simp [hne]
      | cons a t =>
        cases t with
        | nil => simp [hne]
        | cons d t =>
          intro e
          simp at e
          exact ht (by simp [e.2])
    rw [List.cons_append, shield, if_neg (Ne.symm hne), if_neg h]
    exact ih hn hy

private theorem blocked_suffix (p w : List Letter)
    (h : blocked (p ++ w) = true) : blocked w = true := by
  induction p with
  | nil => exact h
  | cons y ys ih =>
    rw [List.cons_append, blocked] at h
    rw [Bool.and_eq_true] at h
    exact ih h.2

private theorem ending_blocked : blocked ending = true := by decide +kernel

theorem ending_minimal {v : List Letter} (hm : Minimal v) (hf : Factor v ending) :
    ∃ x, v = [x,x,x] := by
  rcases minimal_cases hm with hl | h
  · obtain ⟨x, b, hb, hx, hg, rfl⟩ := literal_iff.mp hl
    obtain ⟨a,c,e⟩ := hf
    have hc := ending_blocked
    rw [e, List.append_assoc] at hc
    have hd := blocked_suffix _ _ hc
    rw [List.cons_append, List.append_assoc, List.singleton_append, blocked,
        shield_fails c hx hg] at hd
    cases b with
    | nil => contradiction
    | cons y ys =>
      have hn : y ≠ x := fun hy => hx (by simp [hy])
      simp [hn] at hd
  · exact h

def first (x : Letter) : Nat := 14 + 18 * ((x.val + 1) % 8)

private theorem checked_triples : ∀ i : Fin 160, ∀ x : Letter,
    (ending.drop i.val).take 3 = [x,x,x] → first x ≤ i.val ∧ i.val ≤ first x + 3 := by
  decide +kernel

theorem triple_bounds {i : Nat} {x : Letter} (h : OccursAt [x,x,x] ending i) :
    first x ≤ i ∧ i ≤ first x + 3 := by
  have hi := h.fits
  rw [ending_length] at hi
  simp at hi
  exact checked_triples ⟨i, by omega⟩ x (occursAt_iff_take_drop.mp h).2

theorem ending_separated : Separated ending := by
  intro v i j hm hi hj
  obtain ⟨x, rfl⟩ := ending_minimal hm hi.factor
  exact (triple_bounds hj).2.trans (Nat.add_le_add_right (triple_bounds hi).1 3)

/-- A minimum crossing both ends of a full opening would contain an
interior occurrence of its endpoint letter. All remaining occurrences
lie either in the old body or in the 160-letter suffix. -/
theorem split_minimum {p v : List Letter} {i : Nat} (hm : Minimal v)
    (h : OccursAt v ((p ++ emit opening) ++ extension) i) :
    OccursAt v (p ++ emit opening) i ∨
    p.length ≤ i ∧ OccursAt v ending (i - p.length) := by
  obtain ⟨a,c,e,rfl⟩ := h
  by_cases hc : extension.length ≤ c.length
  · obtain ⟨d,_,he⟩ := cut e hc
    exact .inl ⟨a,d,he,rfl⟩
  have he : p ++ ending = a ++ (v ++ c) := by
    simpa only [ending, List.append_assoc] using e
  have hl := congrArg List.length he
  simp only [List.length_append] at hl
  by_cases ha : p.length ≤ a.length
  · obtain ⟨d,hd,had⟩ := cut he.symm (by rw [List.length_append]; omega)
    refine .inr ⟨ha,?_⟩
    exact ⟨d,c,by simpa only [List.append_assoc] using hd,by rw [had, List.length_append]; omega⟩
  obtain ⟨x,b,hb,rfl⟩ := hm.1
  have eq : p ++ ending = (a ++ [x]) ++ (b ++ x :: c) := by simpa using he
  obtain ⟨d,hd,_⟩ := cut eq (by
    simp only [List.length_cons, List.length_append, List.length_nil] at hl ⊢
    omega)
  have ex : b ++ (x :: c) = (d ++ emit opening) ++ extension := by
    simpa only [ending,List.append_assoc] using hd
  obtain ⟨z,_,hz⟩ := cut ex (by rw [List.length_cons]; omega)
  have hn : b ≠ [x] := by
    intro heq
    have hl := congrArg List.length (hz.symm.trans heq)
    simp only [List.length_append, opening_length, List.length_cons, List.length_nil] at hl
    omega
  have hx : x ∈ emit opening := (mem_emit _ _).mpr (opening_window.covered x)
  exact ((minimal_iff hb hn).mp hm).1 (by rw [hz]; simp [hx]) |>.elim

/-- Only the last eight runs of the body are prescribed. -/
theorem append_free {s : List Run} (ho : Ordinary s) (hw : suffix8 s = opening)
    (hf : Free 3 (emit s)) : Free 3 (emit s ++ extension) := by
  let p := emit (s.take (s.length - 8))
  have he : emit s = p ++ emit opening := by
    unfold p
    rw [← hw, ← emit_append, suffix8, List.take_append_drop]
  have ht := ordinary_no_triple ho
  rw [he] at hf ht ⊢
  apply free_of_separated
  intro v i j hm hi hj
  rcases split_minimum hm hi with hi | ⟨hpi,hi⟩ <;>
    rcases split_minimum hm hj with hj | ⟨hpj,hj⟩
  · exact separated_of_free hf v i j hm hi hj
  · obtain ⟨x,rfl⟩ := ending_minimal hm hj.factor
    exact (ht x hi.factor).elim
  · obtain ⟨x,rfl⟩ := ending_minimal hm hi.factor
    exact (ht x hj.factor).elim
  · have hbound := ending_separated v _ _ hm hi hj
    omega

end ZiminF38.Tail
