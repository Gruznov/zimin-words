import ZiminF38.Path
import Group

/-! A spanning order for all 56 renamed paths. First join the paths in
pairs using the terminal translation. Then use only the two actual
overlaps, translated through the affine action. All cuts are at entries. -/

namespace ZiminF38.Route

open ZiminF38.Pilot.Group

variable {α : Type*} (src add : α → List Run)

def Meets (xs ys : List α) : Prop :=
  ∃ a ∈ xs, ∃ b ∈ ys, src a = src b

def pair (g : G) : List G := [g, comp g 6]

/-- Seed with the cycle of 0. Each listed representative contributes a pair. -/
def nextPairs : List G :=
  [45, 14, 55, 25, 35, 20, 39, 16, 4, 41, 10, 40, 11, 50, 24, 34, 31, 37,
    18, 7, 22, 3, 46, 15, 49, 27, 52]

def edges : List G → List G → Bool
  | _, [] => true
  | seen, g :: gs =>
      (seen.any fun i => (pair g).contains (comp i 43) || (pair g).contains (comp i 23)) &&
      edges (seen ++ pair g) gs

set_option maxHeartbeats 0 in
theorem terminal_involution : ∀ g : G, comp (comp g 6) 6 = g := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem pair_coverage : ((0 :: nextPairs).flatMap pair).Perm (List.finRange 56) := by
  decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem pair_links : edges (pair 0) nextPairs = true := by decide +kernel

variable (walk : G → List α) (base : G → List Run)

def circuit (g : G) : List α := (pair g).flatMap walk

theorem close_pair (hp : ∀ g, Path src add (base g) (walk g) (base (comp g 6))) (g : G) :
    Path src add (base g) (circuit walk g) (base g) := by
  have hb := hp (comp g 6)
  rw [terminal_involution] at hb
  simp only [circuit, pair, List.flatMap_cons, List.flatMap_nil, List.append_nil]
  exact (path_append src add).mpr ⟨_, hp g, hb⟩

theorem edges_span
    (shared : ∀ g h : G, h = comp g 43 ∨ h = comp g 23 → Meets src (walk g) (walk h))
    {seen rest : List G} (h : edges seen rest = true) :
    Spans src (seen.flatMap walk) (rest.map (circuit walk)) := by
  induction rest generalizing seen with
  | nil => simp [Spans]
  | cons g gs ih =>
    rw [edges, Bool.and_eq_true] at h
    obtain ⟨hh, ht⟩ := h
    rw [List.map_cons, Spans]
    refine ⟨?_, ?_⟩
    · obtain ⟨i, hi, hlink⟩ := List.any_eq_true.mp hh
      have ex : ∃ j ∈ pair g, j = comp i 43 ∨ j = comp i 23 := by
        rw [Bool.or_eq_true] at hlink
        rcases hlink with hx | hx
        · exact ⟨_, List.contains_iff_mem.mp hx, Or.inl rfl⟩
        · exact ⟨_, List.contains_iff_mem.mp hx, Or.inr rfl⟩
      obtain ⟨j,hj,hij⟩ := ex
      obtain ⟨a,ha,b,hb,he⟩ := shared i j hij
      exact ⟨a, List.mem_flatMap.mpr ⟨i,hi,ha⟩, b, List.mem_flatMap.mpr ⟨j,hj,hb⟩, he⟩
    · simpa only [List.flatMap_append, circuit] using ih ht

/-- All 56 paths form one closed route with the full tagged multiplicities.
No equality with a prescribed order of the records is needed. -/
theorem glue56
    (hp : ∀ g, Path src add (base g) (walk g) (base (comp g 6)))
    (shared : ∀ g h : G, h = comp g 43 ∨ h = comp g 23 → Meets src (walk g) (walk h)) :
    ∃ zs, Path src add (base 0) zs (base 0) ∧ zs.Perm ((List.finRange 56).flatMap walk) := by
  have closed : ∀ ys ∈ nextPairs.map (circuit walk), ∃ u, Path src add u ys u := by
    intro ys h
    obtain ⟨g,_,rfl⟩ := List.mem_map.mp h
    exact ⟨_, close_pair src add walk base hp g⟩
  have hs := edges_span src walk shared pair_links
  obtain ⟨zs, hz, perm⟩ := grow src add (close_pair src add walk base hp 0) (.refl _) closed hs
  have hperm : (((0 :: nextPairs).flatMap pair).flatMap walk).Perm ((List.finRange 56).flatMap walk) :=
    pair_coverage.flatMap (fun _ _ => .refl _)
  rw [List.flatMap_assoc, List.flatMap_cons] at hperm
  have he : (nextPairs.map (circuit walk)).flatten = nextPairs.flatMap (circuit walk) := by
    rw [List.flatMap_def]
  rw [he] at perm
  exact ⟨zs, hz, perm.trans hperm⟩

/-- Having an entry on the main route for each insertion suffices. No
condition on distinctness of those entries or loop order is imposed. -/
theorem attached_span {xs : List α} {more : List (List α)}
    (attached : ∀ ys ∈ more, Meets src xs ys) : Spans src xs more := by
  induction more generalizing xs with
  | nil => trivial
  | cons ys more ih =>
    rw [Spans]
    refine ⟨attached ys (by simp), ih ?_⟩
    intro zs hz
    obtain ⟨a, ha, b, hb, he⟩ := attached zs (List.mem_cons_of_mem _ hz)
    exact ⟨a, List.mem_append_left _ ha, b, hb, he⟩

theorem glueAll
    (hp : ∀ g, Path src add (base g) (walk g) (base (comp g 6)))
    (shared : ∀ g h : G, h = comp g 43 ∨ h = comp g 23 → Meets src (walk g) (walk h))
    (extra : List (List α))
    (closed : ∀ xs ∈ extra, ∃ u, Path src add u xs u)
    (attached : ∀ xs ∈ extra, Meets src ((List.finRange 56).flatMap walk) xs)
    {a : α} (ha : a ∈ (List.finRange 56).flatMap walk ++ extra.flatten) :
    ∃ q, Path src add (src a) (a :: q) (src a) ∧
      (a :: q).Perm ((List.finRange 56).flatMap walk ++ extra.flatten) := by
  obtain ⟨_, hz, perm⟩ := glue56 src add walk base hp shared
  obtain ⟨_, hw, p⟩ := grow src add hz perm closed (attached_span src attached)
  obtain ⟨q,hq,pq⟩ := rotate src add hw (p.mem_iff.mpr ha)
  exact ⟨q,hq,pq.trans p⟩

end ZiminF38.Route
