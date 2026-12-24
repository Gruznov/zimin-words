import ZiminF38.Transport
import ZiminF38.Spanning

/-! Lift the representative path and its two shared windows to the hypotheses
of Route.glueAll. The expansion order can change but every tagged occurrence
is preserved. -/

namespace ZiminF38.Bridge

open Pilot Local

def lift (xs : List Nat) (g : Group.G) := xs.map (fun x => (x,g))

theorem lift_mem {x : Nat} {xs : List Nat} (h : x ∈ xs) (g : Group.G) :
    (x,g) ∈ lift xs g := List.mem_map.mpr ⟨x,h,rfl⟩

theorem lift_between (s t : Nat → List Run) {w v : List Run} {xs : List Nat}
    (hp : Route.Path s t w xs v) (g : Group.G) :
    Route.Path (input s) (input t) (Group.act g w) (lift xs g) (Group.act g v) := by
  induction xs generalizing w with
  | nil =>
    rw [Route.Path] at hp
    subst w
    rfl
  | cons x xs ih =>
    rw [Route.Path] at hp
    obtain ⟨rfl,hp⟩ := hp
    rw [show lift (x :: xs) g = (x,g) :: lift xs g from rfl, Route.Path]
    refine ⟨rfl, ?_⟩
    change Route.Path _ _ (suffix8 (Group.act g (s x) ++ Group.act g (t x))) _ _
    rw [← Group.act_append, Group.act_suffix8]
    exact ih hp

theorem lift_path (s t : Nat → List Run) {w : List Run} {xs : List Nat}
    (hp : Route.Path s t w xs (Group.act 6 w)) (g : Group.G) :
    Route.Path (input s) (input t) (Group.act g w) (lift xs g)
      (Group.act (Group.comp g 6) w) := by
  rw [Group.act_comp]
  exact lift_between s t hp g

theorem lift_extra (s t : Nat → List Run) {w : List Run} {xs : List Nat}
    (hp : Route.Path s t w xs w) :
    Route.Path (input s) (input t) w (lift xs 0) w := by
  simpa only [Group.act_id] using lift_between s t hp 0

theorem lift_shared (s : Nat → List Run) {xs : List Nat}
    (hs : ∀ z : Group.G, z = 43 ∨ z = 23 → ∃ x ∈ xs, ∃ y ∈ xs, s x = Group.act z (s y))
    (g h : Group.G) (he : h = Group.comp g 43 ∨ h = Group.comp g 23) :
    Route.Meets (input s) (lift xs g) (lift xs h) := by
  have hz : ∃ z : Group.G, (z = 43 ∨ z = 23) ∧ h = Group.comp g z := by
    rcases he with e | e
    · exact ⟨43,.inl rfl,e⟩
    · exact ⟨23,.inr rfl,e⟩
  obtain ⟨z,hz,rfl⟩ := hz
  obtain ⟨x,hx,y,hy,eq⟩ := hs z hz
  refine ⟨_,lift_mem hx g,_,lift_mem hy (Group.comp g z),?_⟩
  change Group.act g (s x) = Group.act (Group.comp g z) (s y)
  rw [eq, Group.act_comp]

theorem lift_attached (s : Nat → List Run) {xs ys : List Nat}
    (hs : ∃ x ∈ xs, ∃ g : Group.G, ∃ y ∈ ys, Group.act g (s x) = s y) :
    Route.Meets (input s) ((List.finRange 56).flatMap (lift xs)) (lift ys 0) := by
  obtain ⟨x,hx,g,y,hy,he⟩ := hs
  have hm : (x,g) ∈ (List.finRange 56).flatMap (lift xs) :=
    List.mem_flatMap.mpr ⟨g,by simp,lift_mem hx g⟩
  refine ⟨_,hm,_,lift_mem hy 0,?_⟩
  change Group.act g (s x) = Group.act 0 (s y)
  rw [he, Group.act_id]

/-- Insert one representative's copies at the fronts of the corresponding
translated paths, preserving the tag even if the same row occurs twice. -/
private theorem distribute (x : Nat) (xs : List Nat) (gs : List Group.G) :
    (gs.map (fun g => (x,g)) ++ gs.flatMap (lift xs)).Perm
      (gs.flatMap (lift (x :: xs))) := by
  induction gs with
  | nil => exact .refl _
  | cons g gs ih =>
    simp only [List.map_cons, List.flatMap_cons, List.cons_append, lift] at ih ⊢
    apply List.Perm.cons
    rw [← List.append_assoc]
    refine List.Perm.trans (List.perm_append_comm.append_right _) ?_
    rw [List.append_assoc]
    exact ih.append_left _

theorem perm_main (base : Nat → Bool) {xs : List Nat}
    (h : ∀ x ∈ xs, base x = true) :
    (xs.flatMap (copies base)).Perm ((List.finRange 56).flatMap (lift xs)) := by
  induction xs with
  | nil => simp [lift]
  | cons x xs ih =>
    have hh := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    rw [List.flatMap_cons]
    have he : copies base x = (List.finRange 56).map (fun g => (x,g)) :=
      if_pos (h x List.mem_cons_self)
    rw [he]
    exact (hh.append_left _).trans (distribute x xs _)

theorem perm_extra (base : Nat → Bool) {xs : List Nat}
    (h : ∀ x ∈ xs, base x = false) : (xs.flatMap (copies base)).Perm (lift xs 0) := by
  induction xs with
  | nil => exact .refl _
  | cons x xs ih =>
    have hx : copies base x = [(x,0)] := by simp [copies,h x List.mem_cons_self]
    rw [List.flatMap_cons, hx]
    exact List.Perm.cons _ (ih (fun y hy => h y (List.mem_cons_of_mem _ hy)))

theorem perm_expansion (base : Nat → Bool) {main : List Nat} {extras : List (List Nat)}
    (hm : ∀ a ∈ main, base a = true) (he : ∀ a ∈ extras.flatten, base a = false) :
    ((main ++ extras.flatten).flatMap (copies base)).Perm
      ((List.finRange 56).flatMap (lift main) ++ (extras.map (fun ys => lift ys 0)).flatten) := by
  have E : lift extras.flatten 0 = (extras.map (fun ys => lift ys 0)).flatten := by
    clear he
    induction extras with
    | nil => rfl
    | cons ys zs ih =>
      simp only [lift, List.flatten_cons, List.map_append, List.map_cons] at ih ⊢
      rw [ih]
  rw [List.flatMap_append, ← E]
  exact (perm_main base hm).append (perm_extra base he)

/-- The input certificate consists of a single representative path, its two
overlaps, and a list of attached closed walks. All renamed copies and every
occurrence of each insertion survive the final cut at record x. -/
theorem lift_assemble (s t : Nat → List Run) (base : Nat → Bool)
    {main : List Nat} {extras : List (List Nat)} {w : List Run} {x : Nat}
    (hm : ∀ a ∈ main, base a = true) (he : ∀ a ∈ extras.flatten, base a = false)
    (hp : Route.Path s t w main (Group.act 6 w))
    (hs : ∀ z : Group.G, z = 43 ∨ z = 23 → ∃ a ∈ main, ∃ b ∈ main, s a = Group.act z (s b))
    (closed : ∀ ys ∈ extras, ∃ u, Route.Path s t u ys u)
    (attached : ∀ ys ∈ extras, ∃ a ∈ main, ∃ g : Group.G, ∃ b ∈ ys, Group.act g (s a) = s b)
    (hx : x ∈ main) :
    ∃ q, Route.Path (input s) (input t) (s x) ((x,0) :: q) (s x) ∧
      ((x,0) :: q).Perm ((main ++ extras.flatten).flatMap (copies base)) := by
  let more := extras.map (fun ys => lift ys 0)
  have hc : ∀ ys ∈ more, ∃ u, Route.Path (input s) (input t) u ys u := by
    intro ys hy
    obtain ⟨zs,hz,rfl⟩ := List.mem_map.mp hy
    obtain ⟨u,hu⟩ := closed zs hz
    exact ⟨u,lift_extra s t hu⟩
  have ha : ∀ ys ∈ more, Route.Meets (input s) ((List.finRange 56).flatMap (lift main)) ys := by
    intro ys hy
    obtain ⟨zs,hz,rfl⟩ := List.mem_map.mp hy
    exact lift_attached s (attached zs hz)
  have hcut : (x,0) ∈ (List.finRange 56).flatMap (lift main) ++ more.flatten :=
    List.mem_append_left _ (List.mem_flatMap.mpr ⟨0,by simp,lift_mem hx 0⟩)
  obtain ⟨q,hq,pq⟩ := Route.glueAll (input s) (input t) (lift main) (fun g => Group.act g w)
    (lift_path s t hp) (lift_shared s hs) more hc ha hcut
  rw [show input s (x,0) = s x from Group.act_id _] at hq
  exact ⟨q,hq,pq.trans (perm_expansion base hm he).symm⟩

end ZiminF38.Bridge
