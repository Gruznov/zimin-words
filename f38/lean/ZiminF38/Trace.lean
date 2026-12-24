import ZiminF38.Path
import ZiminF38.Separation

/-! A record owns the marks whose right endpoints are in its appendage.
Reordering records changes their shifts. It still translates both occurrences
of any repeated key by the same number of letters. -/

namespace ZiminF38.Route

open ZiminF38.Pilot.Local

variable {α : Type*} (src add : α → List Run)

/-- All occurrences of each key in this record overlap or touch. -/
def Tight (a : α) : Prop :=
  ∀ k i j, (k,i) ∈ scan (src a) (add a) → (k,j) ∈ scan (src a) (add a) →
    j ≤ i + (spell k).length

/-- Two records have no key in common. -/
def Apart (a b : α) : Prop :=
  ∀ k i j, (k,i) ∈ scan (src a) (add a) → (k,j) ∈ scan (src b) (add b) → False

variable {xs ys : List α} {k : List Run} {i j : Nat}

theorem apart_symm {a b : α} (ha : Apart src add a b) : Apart src add b a :=
  fun key u v hu hv => ha key v u hv hu

theorem apart_perm (hp : List.Perm xs ys) (ha : xs.Pairwise (Apart src add)) :
    ys.Pairwise (Apart src add) :=
  hp.pairwise ha (apart_symm src add)

private theorem before_shift {d : Nat} {ms : List Mark} (h : (k,i) ∈ shift d ms) :
    ∃ u, (k,u) ∈ ms ∧ i = d + u := by
  obtain ⟨⟨t,u⟩, hm, e⟩ := List.mem_map.mp h
  change (t,d + u) = (k,i) at e
  cases e
  exact ⟨u, hm, rfl⟩

/-- Every key in the trace has an owner, even when its start lies in an
earlier record. -/
theorem trace_origin (m : (k,i) ∈ trace src add xs) :
    ∃ a ∈ xs, ∃ u, (k,u) ∈ scan (src a) (add a) := by
  induction xs generalizing i with
  | nil => simp [trace] at m
  | cons a xs ih =>
    rw [trace, List.mem_append] at m
    rcases m with h | h
    · exact ⟨a, List.mem_cons_self, i, h⟩
    · obtain ⟨u, hu, _⟩ := before_shift h
      obtain ⟨b, hb, hv⟩ := ih hu
      exact ⟨b, List.mem_cons_of_mem _ hb, hv⟩

/-- Starts in different records are never compared using local offsets.
Cross-record key disjointness rules out both mixed cases. -/
theorem tight_trace (ht : ∀ a ∈ xs, Tight src add a) (ha : xs.Pairwise (Apart src add))
    (hi : (k,i) ∈ trace src add xs) (hj : (k,j) ∈ trace src add xs) :
    j ≤ i + (spell k).length := by
  induction xs generalizing i j with
  | nil => simp [trace] at hi
  | cons a xs ih =>
    obtain ⟨apart, rest⟩ := List.pairwise_cons.mp ha
    have cross {u v d : Nat} (hu : (k,u) ∈ scan (src a) (add a))
        (hv : (k,v) ∈ shift d (trace src add xs)) : False := by
      obtain ⟨_, hm, _⟩ := before_shift hv
      obtain ⟨b, hb, t, hm'⟩ := trace_origin src add hm
      exact apart b hb k u t hu hm'
    rw [trace, List.mem_append] at hi hj
    rcases hi with h | h <;> rcases hj with g | g
    · exact ht a List.mem_cons_self k i j h g
    · exact (cross h g).elim
    · exact (cross g h).elim
    · obtain ⟨u, hu, rfl⟩ := before_shift h
      obtain ⟨v, hv, rfl⟩ := before_shift g
      have hh := ih (fun b hb => ht b (List.mem_cons_of_mem _ hb)) rest hu hv
      rw [Nat.add_assoc]
      exact Nat.add_le_add_left hh _

variable {s t : List Run}

/-- The assembled ordinary body is free. The first call composes the local
scans. The second uses injectivity of spelling on valid scanner keys to turn
the start bound into separation of all minimal factors. -/
theorem free_path (hp : Path src add s xs t) (hw : Window s)
    (hv : ∀ a ∈ xs, Valid src add a) (ht : ∀ a ∈ xs, Tight src add a)
    (ha : xs.Pairwise (Apart src add)) :
    Free 3 (emit (s ++ xs.flatMap add)) := by
  obtain ⟨ho, hscan⟩ := scan_path src add hp hv hw
  apply free_of_scan ho hw
  rw [hscan]
  exact fun _ _ _ => tight_trace src add ht ha

/-- A new ordering needs a path proof, but the per-record and pairwise
conditions transfer unchanged, including multiplicities. -/
theorem free_perm_path (hp : Path src add s ys t) (hw : Window s) (hperm : xs.Perm ys)
    (hv : ∀ a ∈ xs, Valid src add a) (ht : ∀ a ∈ xs, Tight src add a)
    (ha : xs.Pairwise (Apart src add)) :
    Free 3 (emit (s ++ ys.flatMap add)) :=
  free_path src add hp hw
    (fun a h => hv a (hperm.mem_iff.mpr h))
    (fun a h => ht a (hperm.mem_iff.mpr h))
    (apart_perm src add hperm ha)

/-- Assemble the schedule and cut the resulting cycle at the selected
record. The total counts the cut window once and charges each appendage
exactly once, regardless of the order produced by splicing. -/
theorem body_of_schedule (a : α) {more : List (List α)} (hp : Path src add s xs s)
    (closed : ∀ ys ∈ more, ∃ u, Path src add u ys u)
    (hs : Spans src xs more) (ha : a ∈ xs ++ more.flatten)
    (hv : ∀ b ∈ xs ++ more.flatten, Valid src add b)
    (ht : ∀ b ∈ xs ++ more.flatten, Tight src add b)
    (hsep : (xs ++ more.flatten).Pairwise (Apart src add)) :
    ∃ z, Ordinary z ∧ suffix8 z = src a ∧
      width z = width (src a) + width ((xs ++ more.flatten).flatMap add) ∧
      Free 3 (emit z) := by
  obtain ⟨q,hq,perm⟩ := assemble src add hp closed hs ha
  have hw := (hv a ha).1
  have valid : ∀ b ∈ a :: q, Valid src add b := fun b h => hv b (perm.mem_iff.mp h)
  refine ⟨src a ++ (a :: q).flatMap add, (scan_path src add hq valid hw).1,
    suffix_path src add hq valid hw, ?_, free_perm_path src add hq hw perm.symm hv ht hsep⟩
  rw [width_append, width_perm add perm]

end ZiminF38.Route
