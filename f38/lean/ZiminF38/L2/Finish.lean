import ZiminF38.L2.Leg

/-!
The source witnesses for the two overlaps, the cut and each insertion
refer to the same primary list. Only the eight-run equalities and inventory
joins need computation when assembling the tree of closed walks.
-/

namespace ZiminF38.L2
open Pilot Bridge Local

theorem attachment {main : List Nat} {s t : Nat} (h : Has main s) (g : Group.G)
    (eq : Group.act g (runs 8 s) = runs 8 t) :
    ∃ a ∈ main, ∃ g : Group.G, Group.act g (src a) = runs 8 t := by
  obtain ⟨a,ma,ha⟩ := h
  exact ⟨a,ma,g,by rw [ha,eq]⟩

theorem cut_at {main : List Nat} {s : Nat} (h : Has main s) (eq : runs 8 s = Tail.opening) :
    ∃ x ∈ main, src x = Tail.opening := by
  obtain ⟨x,mx,hx⟩ := h
  exact ⟨x,mx,hx.trans eq⟩

theorem overlap {main : List Nat} {s t : Nat} (x : Has main s) (y : Has main t)
    (z : Group.G) (eq : runs 8 s = Group.act z (runs 8 t)) :
    ∃ x ∈ main, ∃ y ∈ main, src x = Group.act z (src y) := by
  obtain ⟨a,ma,ha⟩ := x
  obtain ⟨b,mb,hb⟩ := y
  exact ⟨a,ma,b,mb,by rw [ha,hb,eq]⟩

theorem both_overlaps {main : List Nat}
    (a : ∃ x ∈ main, ∃ y ∈ main, src x = Group.act 43 (src y))
    (b : ∃ x ∈ main, ∃ y ∈ main, src x = Group.act 23 (src y)) :
    ∀ z : Group.G, z = 43 ∨ z = 23 → ∃ x ∈ main, ∃ y ∈ main, src x = Group.act z (src y) := by
  rintro z (rfl | rfl)
  · exact a
  · exact b

/-- The order within each walk and the multiplicity of walks are retained.
The attachment condition allows distinct walks at the same window. -/
structure Loops (main : List Nat) (xs : List (List Nat)) (inv : Packed.Inventory)
    (w : Nat) : Prop where
  cert : Certified xs.flatten inv
  mode : ∀ a ∈ xs.flatten, base a = false
  closed : ∀ ys ∈ xs, ∃ u, Route.Path src add u ys u
  attached : ∀ ys ∈ xs, ∃ a ∈ main, ∃ g : Group.G, ∃ b ∈ ys,
    Group.act g (src a) = src b
  weight : total xs.flatten = w

theorem one_loop {main xs : List Nat} {inv : Packed.Inventory} {s w : Nat}
    (l : Leg xs inv false s s w) (hne : xs ≠ [])
    (attach : ∃ a ∈ main, ∃ g : Group.G, Group.act g (src a) = runs 8 s) :
    Loops main [xs] inv w := by
  have e : [xs].flatten = xs := by simp
  constructor
  · rw [e]; exact l.cert
  · rw [e]; exact l.mode
  · intro ys hy
    rw [List.mem_singleton.mp hy]
    exact ⟨_,l.path⟩
  · intro ys hy
    rw [List.mem_singleton.mp hy]
    obtain ⟨a,ma,g,hg⟩ := attach
    cases xs with
    | nil => exact (hne rfl).elim
    | cons b bs =>
      have hp := l.path
      rw [Route.Path] at hp
      exact ⟨a,ma,g,b,List.mem_cons_self,hg.trans hp.1⟩
  · rw [e]; exact l.weight

theorem loops_join {main : List Nat} {xs ys : List (List Nat)}
    {a c inv : Packed.Inventory} {u w : Nat}
    (l : Loops main xs a u) (r : Loops main ys c w)
    (hc : Packed.check (Packed.join a c) inv = true) :
    Loops main (xs ++ ys) inv (u+w) := by
  constructor
  · rw [List.flatten_append]
    exact certify_join l.cert r.cert hc
  · rw [List.flatten_append]
    exact fun x hx => (List.mem_append.mp hx).elim (l.mode x) (r.mode x)
  · exact fun z hz => (List.mem_append.mp hz).elim (l.closed z) (r.closed z)
  · exact fun z hz => (List.mem_append.mp hz).elim (l.attached z) (r.attached z)
  · rw [List.flatten_append, total_append, l.weight, r.weight]

/-- Supply the three finite premises of L1, all for the very same lists. -/
theorem finish {main : List Nat} {xs : List (List Nat)} {a c inv : Packed.Inventory}
    {s t u w : Nat} (l : Leg main a true s t u) (r : Loops main xs c w)
    (hc : Packed.check (Packed.join a c) inv = true)
    (term : runs 8 t = Group.act 6 (runs 8 s))
    (meets : ∀ z : Group.G, z = 43 ∨ z = 23 →
      ∃ x ∈ main, ∃ y ∈ main, src x = Group.act z (src y))
    (cut : ∃ x ∈ main, src x = Tail.opening) (hw : u+w = 27595496) :
    ∃ w : List (Fin 8), w.length = 27595656 ∧ Free 3 w := by
  apply lower_of_certificate (main := main) (extras := xs) (certify_join l.cert r.cert hc)
  · exact ⟨l.mode, r.mode, ⟨runs 8 s, term ▸ l.path⟩, meets, r.closed, r.attached, cut⟩
  · rw [total_append, l.weight, r.weight, hw]

end ZiminF38.L2
