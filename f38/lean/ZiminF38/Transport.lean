import ZiminF38.Trace
import ZiminF38.Rename

/-! Lift a single verified record to its affine copies. The main records
use all 56 maps. Insertions retain only their original label and position. -/

namespace ZiminF38.Bridge

open Pilot Local

def input (s : Nat → List Run) (a : Nat × Group.G) :=
  Group.act a.2 (s a.1)

def copies (base : Nat → Bool) (x : Nat) : List (Nat × Group.G) :=
  if base x then (List.finRange 56).map (fun g => (x,g)) else [(x,0)]

theorem copies_mem {base : Nat → Bool} {x : Nat} {a : Nat × Group.G}
    (m : a ∈ copies base x) : a.1 = x ∧ (base x = false → a.2 = 0) := by
  unfold copies at m
  split at m
  · obtain ⟨_,_,rfl⟩ := List.mem_map.mp m
    exact ⟨rfl, by simp_all⟩
  · obtain rfl := List.mem_singleton.mp m
    exact ⟨rfl, fun _ => rfl⟩

theorem copies_count (base : Nat → Bool) (x : Nat) :
    (copies base x).length = if base x then 56 else 1 := by
  unfold copies
  split <;> simp

theorem copy_valid (s t : Nat → List Run) {x : Nat} (h : Route.Valid s t x)
    (g : Group.G) : Route.Valid (input s) (input t) (x,g) := by
  obtain ⟨hs,ho,hd⟩ := h
  refine ⟨Group.act_window g hs, ?_, ?_⟩
  · change Ordinary (Group.act g (s x) ++ Group.act g (t x))
    rw [← Group.act_append]
    exact Group.act_ordinary g ho
  · change Window (suffix8 (Group.act g (s x) ++ Group.act g (t x)))
    rw [← Group.act_append, Group.act_suffix8]
    exact Group.act_window g hd

theorem act_injective (g : Group.G) : Function.Injective (Group.act g) := by
  intro k l e
  induction k generalizing l with
  | nil =>
    cases l with
    | nil => rfl
    | cons => rw [Group.act_cons] at e; cases e
  | cons a k ih =>
    cases l with
    | nil => rw [Group.act_cons] at e; cases e
    | cons b l =>
      obtain ⟨h,hh⟩ := List.cons.inj e
      obtain ⟨hx,hb⟩ := Prod.mk.inj h
      exact congrArg₂ List.cons (Prod.ext ((Group.permutation g).1 hx) hb) (ih hh)

theorem copy_tight (s t : Nat → List Run) {x : Nat} (h : Route.Tight s t x)
    (g : Group.G) : Route.Tight (input s) (input t) (x,g) := by
  intro k i j hi hj
  obtain ⟨p,hp,rfl⟩ := Group.act_scan_mem.mp hi
  obtain ⟨q,hq,e⟩ := Group.act_scan_mem.mp hj
  have E := act_injective g e
  subst q
  rw [Group.act_spell, List.length_map]
  exact h p i j hp hq

theorem copy_apart (s t : Nat → List Run) {x : Nat}
    (h : ∀ k l i j, (k,i) ∈ scan (s x) (t x) → (l,j) ∈ scan (s x) (t x) →
      Group.norm k = Group.norm l → k = l) {g f : Group.G} (hne : g ≠ f) :
    Route.Apart (input s) (input t) (x,g) (x,f) := by
  intro k i j hi hj
  obtain ⟨p,hp,ep⟩ := Group.act_scan_mem.mp hi
  obtain ⟨q,hq,eq⟩ := Group.act_scan_mem.mp hj
  have e : Group.act g p = Group.act f q := ep.trans eq.symm
  have he := h p q i j hp hq (Group.scan_orbit_eq hp hq (congrArg spell e))
  subst q
  exact hne (Group.scan_unique hp e)

theorem copies_apart (s t : Nat → List Run) (base : Nat → Bool) {x : Nat}
    (h : base x = true → ∀ k l i j,
      (k,i) ∈ scan (s x) (t x) → (l,j) ∈ scan (s x) (t x) →
      Group.norm k = Group.norm l → k = l) :
    (copies base x).Pairwise (Route.Apart (input s) (input t)) := by
  unfold copies
  split
  · rename_i hb
    rw [List.pairwise_map]
    have hn : (List.finRange 56).Nodup := by decide +kernel
    exact List.Pairwise.imp (fun d => copy_apart s t (h hb) d) hn
  · simp

end ZiminF38.Bridge
