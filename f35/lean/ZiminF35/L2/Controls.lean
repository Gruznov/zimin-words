import ZiminF35.L2.Examples
import ZiminF35.L2.Result

namespace ZiminF35.L2

private def spacedDec (hist : List Nat) : (xs : List Nat) → Decidable (Spaced hist xs)
  | [] => isTrue trivial
  | k :: ks =>
    letI : Decidable (∀ j, hist[j]? = some k → j = 3) :=
      decidable_of_iff (∀ j : Fin hist.length, hist[j.val]? = some k → j.val = 3) <| by
        constructor
        · intro h j hj
          obtain ⟨bound,_⟩ := List.getElem?_eq_some_iff.mp hj
          exact h ⟨j,bound⟩ hj
        · exact fun h j => h j.val
    letI := spacedDec (k::hist) ks
    inferInstanceAs (Decidable ((_ : Prop) ∧ Spaced (k::hist) ks))

instance (hist ks : List Nat) : Decidable (Spaced hist ks) := spacedDec hist ks
instance (c : Chain) : Decidable c.Legal := by unfold Chain.Legal; infer_instance

private def sepDec : (ps : List Profile) → Decidable (Separate ps)
  | [] => isTrue trivial
  | p :: ps =>
    letI := sepDec ps
    inferInstanceAs (Decidable (p.mask &&& union ps = 0 ∧ Separate ps))

instance (ps : List Profile) : Decidable (Separate ps) := sepDec ps

theorem representatives_legal : representatives.all (fun c => decide c.Legal) = true := by decide +kernel
theorem representatives_match : representatives.map Chain.direct = catalog := by decide +kernel

/-- Two-sided specification, including realizability of every distinct triple. -/
theorem catalog_iff (p : Profile) :
    p ∈ catalog ↔ ∃ c : Chain, c.Legal ∧ c.direct = p ∧ p.f ≤ 4 ∧ p.r ≤ 8 := by
  constructor
  · intro hm
    have budgets : catalog.all (fun p => decide (p.f ≤ 4 ∧ p.r ≤ 8)) = true := by decide +kernel
    have hp := of_decide_eq_true (List.all_eq_true.mp budgets p hm)
    rw [← representatives_match] at hm
    obtain ⟨c,hc,he⟩ := List.mem_map.mp hm
    exact ⟨c,of_decide_eq_true (List.all_eq_true.mp representatives_legal _ hc),he,hp⟩
  · rintro ⟨c,legal,rfl,f,r⟩
    exact (chain_facts legal).2.2.2.2 f r

theorem catalog_size : catalog.length = 73 ∧ catalog.Nodup := by decide +kernel

theorem full_weights :
    (List.range 32 |>.map weightF).sum = 448 ∧ (List.range 32 |>.map weightR).sum = 448 := by
  decide +kernel

theorem zero_sixteen :
    zeroExample.all (fun c => decide c.Legal) = true ∧ Separate (zeroExample.map Chain.direct) ∧
    union (zeroExample.map Chain.direct) = full ∧ sumF (zeroExample.map Chain.direct) = 0 ∧
    sumR (zeroExample.map Chain.direct) = 16 := by decide +kernel

end ZiminF35.L2
