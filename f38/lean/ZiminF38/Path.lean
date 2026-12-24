import Local

/-! Composition and rotation at record boundaries. An element of α may carry
any address or payload. A permutation below preserves the entire element. -/

namespace ZiminF38.Route

open ZiminF38.Pilot.Local

variable {α : Type*} (src add : α → List Run)

def dst (a : α) : List Run := suffix8 (src a ++ add a)

def Path : List Run → List α → List Run → Prop
  | s, [], t => s = t
  | s, a :: xs, t => s = src a ∧ Path (dst src add a) xs t

def Valid (a : α) : Prop :=
  Window (src a) ∧ Ordinary (src a ++ add a) ∧ Window (dst src add a)

/-- The displacement is the width of the discarded prefix in letters. -/
def trace : List α → List Mark
  | [] => []
  | a :: xs => scan (src a) (add a) ++
      shift (width (src a ++ add a) - width (dst src add a)) (trace xs)

variable {s t u : List Run} {xs ys : List α} {a b : α}

theorem ordinary_window (hw : Window s) : Ordinary s := by
  rintro p x i j q rfl
  have hn := hw.2
  simp [names, List.nodup_append] at hn

/-- The scan decomposes as an ordered list, including multiplicities. -/
theorem scan_path (hp : Path src add s xs t) (hv : ∀ a ∈ xs, Valid src add a)
    (hw : Window s) :
    Ordinary (s ++ xs.flatMap add) ∧ scan s (xs.flatMap add) = trace src add xs := by
  induction xs generalizing s with
  | nil => simpa [scan, trace] using ordinary_window hw
  | cons a xs ih =>
    rw [Path] at hp
    obtain ⟨rfl, hp⟩ := hp
    obtain ⟨_, ho, he⟩ := hv a (by simp)
    obtain ⟨ht, hh⟩ := ih hp (fun b h => hv b (List.mem_cons_of_mem _ h)) he
    have H := join_records (src a) (add a) (dst src add a) (xs.flatMap add) ho ht rfl he
    rw [List.flatMap_cons, trace, ← hh]
    exact H

theorem suffix_prefix (p z : List Run) (h : 8 ≤ z.length) :
    suffix8 (p ++ z) = suffix8 z := by
  unfold suffix8
  rw [List.length_append, show p.length + z.length - 8 = p.length + (z.length - 8) by omega,
    ← List.drop_drop, List.drop_left]

/-- The suffix of the actual run list equals the advertised final window,
including the width bits of all eight runs. -/
theorem suffix_path (hp : Path src add s xs t) (hv : ∀ a ∈ xs, Valid src add a)
    (hw : Window s) : suffix8 (s ++ xs.flatMap add) = t := by
  induction xs generalizing s with
  | nil =>
    rw [Path] at hp
    simpa [suffix8, hw.1] using hp
  | cons a xs ih =>
    rw [Path] at hp
    obtain ⟨rfl, hp⟩ := hp
    have he := (hv a (by simp)).2.2
    have ht := ih hp (fun b h => hv b (List.mem_cons_of_mem _ h)) he
    let p := (src a ++ add a).take ((src a ++ add a).length - 8)
    have e : p ++ dst src add a = src a ++ add a := List.take_append_drop _ _
    rw [List.flatMap_cons, ← List.append_assoc, ← e, List.append_assoc,
      suffix_prefix _ _ (by rw [List.length_append, he.1]; omega), ht]

theorem width_perm (h : xs.Perm ys) : width (xs.flatMap add) = width (ys.flatMap add) := by
  have he : (xs.flatMap add).Perm (ys.flatMap add) := h.flatMap (fun _ _ => .refl _)
  have he' : (emit (xs.flatMap add)).Perm (emit (ys.flatMap add)) :=
    he.flatMap (fun _ _ => .refl _)
  exact he'.length_eq

theorem path_append : Path src add s (xs ++ ys) t ↔
    ∃ m, Path src add s xs m ∧ Path src add m ys t := by
  induction xs generalizing s with
  | nil => simp [Path]
  | cons a xs ih =>
    simp only [List.cons_append, Path, ih]
    constructor
    · rintro ⟨he, m, hx, hy⟩
      exact ⟨m, ⟨he, hx⟩, hy⟩
    · rintro ⟨m, ⟨he, hx⟩, hy⟩
      exact ⟨he, m, hx, hy⟩

theorem split_at_entry (hp : Path src add s xs t) (ha : a ∈ xs) :
    ∃ p q, xs = p ++ a :: q ∧ Path src add s p (src a) ∧ Path src add (src a) (a :: q) t := by
  obtain ⟨p,q,rfl⟩ := List.mem_iff_append.mp ha
  obtain ⟨m,hp,hq⟩ := (path_append src add).mp hp
  have he : m = src a := by rw [Path] at hq; exact hq.1
  subst m
  exact ⟨p,q,rfl,hp,hq⟩

/-- Cut immediately before the chosen occurrence. The resulting list begins
with that very record. The two copies of a phase never get split. -/
theorem rotate (hp : Path src add s xs s) (ha : a ∈ xs) :
    ∃ q, Path src add (src a) (a :: q) (src a) ∧ (a :: q).Perm xs := by
  obtain ⟨p,q,rfl,hp,hq⟩ := split_at_entry src add hp ha
  exact ⟨q ++ p, (path_append src add (xs := a :: q) (ys := p)).mpr ⟨s,hq,hp⟩,
    List.perm_append_comm (l₁ := a :: q)⟩

/-- Inserting a closed route leaves the original entry available. In particular
there is no uniqueness requirement on the attachment point. -/
theorem insert_loop (hp : Path src add s xs t) (ha : a ∈ xs)
    (hy : Path src add (src a) ys (src a)) :
    ∃ zs, Path src add s zs t ∧ zs.Perm (xs ++ ys) ∧ a ∈ zs := by
  obtain ⟨p,q,rfl,hp,hq⟩ := split_at_entry src add hp ha
  refine ⟨p ++ (ys ++ a :: q), (path_append src add).mpr
    ⟨src a, hp, (path_append src add).mpr ⟨src a, hy, hq⟩⟩, ?_, by simp⟩
  rw [List.append_assoc]
  exact List.perm_append_comm.append_left p

/-- Rotate the second route to a common entry and insert into the first.
If the first route was closed, the result stays based at its original cut. -/
theorem splice (hp : Path src add s xs t) (hy : Path src add u ys u)
    (ha : a ∈ xs) (hb : b ∈ ys) (he : src a = src b) :
    ∃ zs, Path src add s zs t ∧ zs.Perm (xs ++ ys) := by
  obtain ⟨q,hq,hperm⟩ := rotate src add hy hb
  rw [← he] at hq
  obtain ⟨zs, hz, h, _⟩ := insert_loop src add hp ha hq
  exact ⟨zs,hz,h.trans (hperm.append_left xs)⟩

/-- A spanning order only has to name one common entry for each new loop.
Its witness is read against the unpermuted input, independent of all cuts. -/
def Spans : List α → List (List α) → Prop
  | _, [] => True
  | xs, ys :: more =>
    (∃ a ∈ xs, ∃ b ∈ ys, src a = src b) ∧ Spans (xs ++ ys) more

theorem grow {more : List (List α)} {zs : List α} (hp : Path src add s zs t)
    (perm : zs.Perm xs) (closed : ∀ ys ∈ more, ∃ u, Path src add u ys u)
    (hs : Spans src xs more) :
    ∃ w, Path src add s w t ∧ w.Perm (xs ++ more.flatten) := by
  induction more generalizing xs zs with
  | nil => exact ⟨zs, hp, by simpa using perm⟩
  | cons ys more ih =>
    rw [Spans] at hs
    obtain ⟨⟨a, ha, b, hb, he⟩, hs⟩ := hs
    obtain ⟨u, hy⟩ := closed ys (by simp)
    obtain ⟨ws, hw, hwperm⟩ := splice src add hp hy (perm.mem_iff.mpr ha) hb he
    have H := ih hw (hwperm.trans (perm.append_right ys))
      (fun z hz => closed z (List.mem_cons_of_mem _ hz)) hs
    simpa only [List.flatten_cons, List.append_assoc] using H

/-- Glue all scheduled cycles, then cut at any selected tagged input record. -/
theorem assemble {more : List (List α)} (hp : Path src add s xs s)
    (closed : ∀ ys ∈ more, ∃ u, Path src add u ys u)
    (hs : Spans src xs more) (ha : a ∈ xs ++ more.flatten) :
    ∃ q, Path src add (src a) (a :: q) (src a) ∧ (a :: q).Perm (xs ++ more.flatten) := by
  obtain ⟨w, hw, hwperm⟩ := grow src add hp (.refl _) closed hs
  obtain ⟨q, hq, hperm⟩ := rotate src add hw (hwperm.mem_iff.mpr ha)
  exact ⟨q,hq,hperm.trans hwperm⟩

end ZiminF38.Route
