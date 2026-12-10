import ZiminF34.L5.Capacity

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

private theorem card_fibers {α β : Type} [DecidableEq α] [DecidableEq β] (S : Finset α)
    (T : Finset β) (f : α → β) (maps : ∀ a ∈ S, f a ∈ T) :
    (∑ b ∈ T, (S.filter (f · = b)).card) = S.card := by
  simpa using Finset.sum_fiberwise_of_maps_to maps (fun _ => (1:Nat))

private theorem sum_pair_filter (w : List Letter) (p : EndId → Prop) [DecidablePred p] :
    (∑ σ ∈ orders, ∑ i : Fin 2, ((pairEnds w σ i).filter p).card) =
      ((shortEnds w).filter p).card := by
  let S := (shortEnds w).filter p
  let cls (a : EndId) := chainOrder w a.1
  have maps (a : EndId) (ha : a ∈ S) : cls a ∈ orders :=
    chainOrder_mem (Finset.mem_product.mp (Finset.mem_filter.mp (Finset.mem_filter.mp ha).1).1).1
  rw [← card_fibers S orders cls maps]
  apply Finset.sum_congr rfl
  intro σ _
  let f (a : EndId) := pairOf σ (endLetter w a)
  rw [← card_fibers (S.filter (cls · = σ)) Finset.univ f (fun _ _ => Finset.mem_univ _)]
  apply Finset.sum_congr rfl
  intro i _
  congr 1
  ext a
  simp [pairEnds,S,cls,f,and_assoc,and_comm,and_left_comm]

theorem local_partition (w : List Letter) : (∑ σ ∈ orders, ∑ p : Fin 2, eCount w σ p) = E w :=
  sum_pair_filter w (fun a => receiver w a = none)

theorem host_legal {w a τ} (ha : a ∈ shortEnds w) (addr : receiver w a = some τ) : τ ∈ triples := by
  cases hd : destination w a with
  | inl r => simp [receiver,hd] at addr
  | inr t =>
    have e : chainOrder w t.1 = τ := by simpa [receiver,hd] using addr
    rw [← e]
    obtain ⟨k,side⟩ := a
    exact (chain_triple (attached_chain (Finset.mem_product.mp (Finset.mem_filter.mp ha).1).1 hd)).2

private theorem host_fibers (w : List Letter) (S : Finset EndId) (sub : S ⊆ shortEnds w) :
    (∑ τ ∈ triples, (S.filter (fun a => receiver w a = some τ)).card) =
      (S.filter fun a => receiver w a ≠ none).card := by
  let T := S.filter fun a => receiver w a ≠ none
  let f (a : EndId) := (receiver w a).getD []
  have ok (a) (ha : a ∈ T) : ∃ τ, receiver w a = some τ ∧ τ ∈ triples := by
    obtain ⟨as,ne⟩ := Finset.mem_filter.mp ha
    cases e : receiver w a with
    | none => exact (ne e).elim
    | some τ => exact ⟨τ,rfl,host_legal (sub as) e⟩
  have map (a) (ha : a ∈ T) : f a ∈ triples := by
    obtain ⟨τ,e,h⟩ := ok a ha
    simpa [f,e] using h
  rw [← card_fibers T triples f map]
  apply Finset.sum_congr rfl
  intro τ _
  congr 1
  ext a
  cases e : receiver w a <;> simp [T,f,e]

theorem attached_partition (w : List Letter) :
    (∑ σ ∈ orders, ∑ p : Fin 2, hCount w σ p) = ∑ τ ∈ triples, H w τ :=
  (sum_pair_filter w (fun a => receiver w a ≠ none)).trans
    (host_fibers w (shortEnds w) (fun _ h => h)).symm

theorem total_partition (w : List Letter) :
    (∑ σ ∈ orders, ∑ p : Fin 2, s w σ p) = E w + ∑ τ ∈ triples, H w τ := by
  simp only [pair_partition,Finset.sum_add_distrib,local_partition,attached_partition,add_comm]

theorem host_refinement (w σ : List Letter) (i : Fin 2) :
    ∑ τ ∈ triples, atHost w σ i τ = hCount w σ i :=
  host_fibers w (pairEnds w σ i) (Finset.filter_subset _ _)

theorem host_column (w τ : List Letter) :
    (∑ σ ∈ orders, ∑ p : Fin 2, atHost w σ p τ) = H w τ :=
  sum_pair_filter w (fun a => receiver w a = some τ)

end ZiminF34.L5
