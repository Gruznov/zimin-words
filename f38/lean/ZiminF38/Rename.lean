import Local
import Group

/-! Transport of the literal scan along each affine copy of the main path. -/

namespace ZiminF38.Pilot.Group

theorem act_cons (g : G) (r : Run) (s : List Run) :
    act g (r :: s) = (ren g r.1, r.2) :: act g s := rfl

theorem act_append (g : G) (s t : List Run) :
    act g (s ++ t) = act g s ++ act g t := by simp [act]

theorem act_emit (g : G) (s : List Run) :
    Local.emit (act g s) = (Local.emit s).map (ren g) := by
  induction s with
  | nil => rfl
  | cons r s ih =>
    obtain ⟨x,b⟩ := r
    cases b <;> simp [act_cons, Local.extra, ih]

theorem act_width (g : G) (s : List Run) :
    Local.width (act g s) = Local.width s := by simp [Local.width, act_emit]

theorem act_spell (g : G) (k : List Run) :
    Local.spell (act g k) = (Local.spell k).map (ren g) := by
  cases k with
  | nil => rfl
  | cons r s =>
    rw [act_cons, Local.spell, Local.spell, ← act_cons, act_emit, List.map_append]
    rfl

theorem act_suffix8 (g : G) (s : List Run) :
    Local.suffix8 (act g s) = act g (Local.suffix8 s) := by
  simp [Local.suffix8, act]

theorem act_names (g : G) (s : List Run) :
    Local.names (act g s) = (Local.names s).map (ren g) := by
  simp [Local.names, act, Function.comp_def]

theorem act_nodup (g : G) (s : List Run) :
    (Local.names (act g s)).Nodup ↔ (Local.names s).Nodup := by
  rw [act_names, List.nodup_map_iff (permutation g).1]

theorem act_mem (g : G) (s : List Run) (x : F) :
    ren g x ∈ Local.names (act g s) ↔ x ∈ Local.names s := by
  rw [act_names, List.mem_map]
  exact ⟨fun ⟨_,hm,he⟩ => (permutation g).1 he ▸ hm, fun hm => ⟨x,hm,rfl⟩⟩

theorem act_window (g : G) {s : List Run} (h : Local.Window s) :
    Local.Window (act g s) :=
  ⟨by simpa [act] using h.1, (act_nodup g s).mpr h.2⟩

theorem act_ordinary (g : G) {s : List Run} (h : Local.Ordinary s) :
    Local.Ordinary (act g s) := by
  let f := normal (ren g 0) (ren g 1)
  have he : comp f g = 0 := by
    obtain ⟨hx,hy⟩ := normal_spec _ _ (ren_ne g (show (0 : F) ≠ 1 by decide))
    apply unique (show (0 : F) ≠ 1 by decide)
    · rw [closure, leftUnit]; exact hx
    · rw [closure, leftUnit]; exact hy
  intro p x b c q e
  have E := congrArg (act f) e
  rw [← act_comp, he, act_id, act_append, act_cons, act_cons] at E
  exact h _ _ _ _ _ E

theorem act_one (g : G) (s : List Run) (x : F) :
    Local.one (act g s) (ren g x) =
      (Local.one s x).map (fun m => (act g m.1,m.2)) := by
  unfold Local.one
  cases e : Local.nearest s x with
  | none =>
    have H := (Local.nearest_none _ _).mpr
      (mt (act_mem g s x).mp ((Local.nearest_none _ _).mp e))
    rw [H]
    rfl
  | some a =>
    obtain ⟨p,b,m⟩ := a
    obtain ⟨hs,hx⟩ := (Local.nearest_some _ _ _ _ _).mp e
    have H : Local.nearest (act g s) (ren g x) = some (act g p,b,act g m) :=
      (Local.nearest_some _ _ _ _ _).mpr
        ⟨by rw [hs, act_append, act_cons], mt (act_mem g m x).mp hx⟩
    have hn : act g m ≠ [] ↔ m ≠ [] := by simp [act]
    rw [H]
    by_cases hm : m ≠ [] ∧ (Local.names m).Nodup
    · cases b <;> simp [hn, act_nodup, hm.1, hm.2, act_width, act_cons, Local.extra]
    · simp [hn, act_nodup, hm]

/-- Every occurrence keeps its original start in letters, including those
starting inside the input window. The order and multiplicities are preserved. -/
theorem act_scan (g : G) (s t : List Run) :
    Local.scan (act g s) (act g t) =
      (Local.scan s t).map (fun m => (act g m.1,m.2)) := by
  induction t generalizing s with
  | nil => rfl
  | cons r t ih =>
    rw [act_cons, Local.scan, Local.scan, List.map_append, act_one, ← ih, act_append]
    rfl

theorem scan_names {s t k : List Run} {i : Nat} (m : (k,i) ∈ Local.scan s t) :
    (Local.names k).Nodup := by
  obtain ⟨_,_,_,hn⟩ := Local.scan_valid m
  exact hn

/-- A scan key starts with distinct names even without any global hypotheses. -/
theorem scan_pair {s t k : List Run} {i : Nat} (m : (k,i) ∈ Local.scan s t) :
    ∃ (a b : Run) (q : List Run), k = a :: b :: q ∧ a.1 ≠ b.1 := by
  have hn := scan_names m
  induction t generalizing s with
  | nil => simp [Local.scan] at m
  | cons r t ih =>
    rw [Local.scan, List.mem_append] at m
    rcases m with m | m
    · unfold Local.one at m
      cases he : Local.nearest s r.1 with
      | none => simp [he] at m
      | some a =>
        obtain ⟨p,b,u⟩ := a
        by_cases h : u ≠ [] ∧ (Local.names u).Nodup
        · simp [he, h] at m
          obtain ⟨rfl, _⟩ := m
          cases u with
          | nil => exact (h.1 rfl).elim
          | cons v l =>
            refine ⟨_,_,_,rfl,?_⟩
            exact fun e => (List.nodup_cons.mp hn).1 (List.mem_cons.mpr (.inl e))
        · simp [he,h] at m
    · exact ih m

theorem scan_orbit (g : G) {s t k : List Run} {i : Nat}
    (m : (k,i) ∈ Local.scan s t) : norm (act g k) = norm k := by
  obtain ⟨_,_,q,rfl,d⟩ := scan_pair m
  exact orbit_invariant g d q

theorem scan_unique {g h : G} {s t k : List Run} {i : Nat}
    (m : (k,i) ∈ Local.scan s t) (e : act g k = act h k) : g = h := by
  obtain ⟨a,b,q,rfl,d⟩ := scan_pair m
  have hh := List.cons.inj e
  exact unique d (congrArg Prod.fst hh.1) (congrArg Prod.fst (List.cons.inj hh.2).1)

/-- Recover the unrenamed occurrence without searching again. -/
theorem act_scan_mem {g : G} {s t l : List Run} {i : Nat} :
    (l,i) ∈ Local.scan (act g s) (act g t) ↔
      ∃ k, (k,i) ∈ Local.scan s t ∧ act g k = l := by
  rw [act_scan, List.mem_map]
  constructor
  · rintro ⟨⟨k,j⟩,m,e⟩
    obtain ⟨he,hj⟩ := Prod.mk.inj e
    exact ⟨k, hj ▸ m, he⟩
  · rintro ⟨k,m,rfl⟩
    exact ⟨(k,i),m,rfl⟩

/-- Coincident literal labels in any two copies must collide already at
the level of normalized representative keys. This includes the mixed case
of a main record and an untranslated insertion by setting h to zero. -/
theorem scan_orbit_eq {g h : G} {s t u v k l : List Run} {i j : Nat}
    (m : (k,i) ∈ Local.scan s t) (n : (l,j) ∈ Local.scan u v)
    (e : Local.spell (act g k) = Local.spell (act h l)) :
    norm k = norm l := by
  have E := Local.spell_injective ((act_nodup g k).mpr (scan_names m))
    ((act_nodup h l).mpr (scan_names n)) e
  rw [← scan_orbit g m, E, scan_orbit h n]

theorem scan_copy_iff {g h : G} {s t k : List Run} {i : Nat}
    (m : (k,i) ∈ Local.scan s t) :
    Local.spell (act g k) = Local.spell (act h k) ↔ g = h := by
  constructor
  · intro e
    exact scan_unique m (Local.spell_injective ((act_nodup g k).mpr (scan_names m))
      ((act_nodup h k).mpr (scan_names m)) e)
  · rintro rfl
    rfl

end ZiminF38.Pilot.Group
