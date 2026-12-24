import ZiminF38.Trace

/-! Recover checks for the full list and its exact letter count from checks
on representatives. Each representative has its own expansion size, so
single extra records and entire orbits use the same argument. -/

namespace ZiminF38.Route

open ZiminF38.Pilot.Local

variable {α β : Type*} (expand : α → List β) (src add : β → List Run)

/-- Within-orbit separation and cross-orbit separation cover disjoint cases.
The premises can be established independently of the final route order. -/
theorem expand_valid {xs : List α}
    (each : ∀ q ∈ xs, (∀ a ∈ expand q, Valid src add a ∧ Tight src add a) ∧
      (expand q).Pairwise (Apart src add))
    (pairs : xs.Pairwise (fun q r => ∀ a ∈ expand q, ∀ b ∈ expand r, Apart src add a b)) :
    (∀ a ∈ xs.flatMap expand, Valid src add a) ∧
    (∀ a ∈ xs.flatMap expand, Tight src add a) ∧
    (xs.flatMap expand).Pairwise (Apart src add) := by
  have both : ∀ a ∈ xs.flatMap expand, Valid src add a ∧ Tight src add a := by
    intro a ha
    obtain ⟨q,hq,hm⟩ := List.mem_flatMap.mp ha
    exact (each q hq).1 a hm
  exact ⟨fun a h => (both a h).1, fun a h => (both a h).2,
    List.pairwise_flatMap.mpr ⟨fun q h => (each q h).2, pairs⟩⟩

/-- Count only appended letters. The initial window is charged at the cut. -/
def weight (ys : List β) := width (ys.flatMap add)

theorem weight_append (ys zs : List β) :
    weight add (ys ++ zs) = weight add ys + weight add zs := by
  simp only [weight, List.flatMap_append, width_append]

theorem weight_sum (ys : List β) :
    weight add ys = (ys.map fun a => width (add a)).sum := by
  induction ys with
  | nil => rfl
  | cons a ys ih =>
    simp only [weight, List.flatMap_cons, width_append, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]

theorem weight_const (ys : List β) (c : Nat) (h : ∀ a ∈ ys, width (add a) = c) :
    weight add ys = ys.length * c := by
  have hm : (ys.map fun a => width (add a)) = ys.map fun _ => c := List.map_congr_left h
  rw [weight_sum, hm, List.map_const', List.sum_replicate_nat]

theorem weight_expand (cost : α → Nat) (xs : List α)
    (h : ∀ q a, a ∈ expand q → width (add a) = cost q) :
    weight add (xs.flatMap expand) = (xs.map (fun q => (expand q).length * cost q)).sum := by
  induction xs with
  | nil => rfl
  | cons q xs ih =>
    rw [List.flatMap_cons, weight_append, weight_const add (expand q) (cost q) (h q), ih,
      List.map_cons, List.sum_cons]

/-- The order produced by expansion can differ both from the list of
unspliced loops and from the final path. Both reorderings preserve records. -/
theorem body_of_expansion (a : β) (cost : α → Nat) (qs : List α)
    {s : List Run} {xs : List β} {more : List (List β)}
    (each : ∀ q ∈ qs, (∀ b ∈ expand q, Valid src add b ∧ Tight src add b) ∧
      (expand q).Pairwise (Apart src add))
    (pairs : qs.Pairwise (fun q r => ∀ b ∈ expand q, ∀ c ∈ expand r, Apart src add b c))
    (costOK : ∀ q b, b ∈ expand q → width (add b) = cost q)
    (hp : Path src add s xs s) (closed : ∀ ys ∈ more, ∃ u, Path src add u ys u)
    (hs : Spans src xs more) (ha : a ∈ xs ++ more.flatten)
    (perm : (qs.flatMap expand).Perm (xs ++ more.flatten)) :
    ∃ z, Ordinary z ∧ suffix8 z = src a ∧
      width z = width (src a) + (qs.map (fun q => (expand q).length * cost q)).sum ∧
      Free 3 (emit z) := by
  obtain ⟨hv,ht,sep⟩ := expand_valid expand src add each pairs
  obtain ⟨z,ho,he,hw,hf⟩ := body_of_schedule src add a hp closed hs ha
    (fun b h => hv b (perm.mem_iff.mpr h))
    (fun b h => ht b (perm.mem_iff.mpr h))
    (apart_perm src add perm sep)
  refine ⟨z,ho,he,?_,hf⟩
  rw [hw, ← width_perm add perm, ← weight_expand expand add cost qs costOK]
  rfl

end ZiminF38.Route
