import ZiminF35.L5.Masks
import ZiminF35.L5.Correspondence

namespace ZiminF35.L5
open L3 L4

theorem opposite_orders {w τ} (ht : τ ∈ orders) : (orderChains w τ).image (opposite w) = orderChains w.reverse (revOrder τ) := by
  ext k; constructor
  · rintro h; obtain ⟨l,hl,rfl⟩ := Finset.mem_image.mp h; exact opposite_order hl
  · intro h
    have H := opposite_order h
    rw [List.reverse_reverse,(reverse_order_mem ht).2.1] at H
    exact Finset.mem_image.mpr ⟨_,H,by simpa using opposite_twice (order_chain_data h).1⟩

private theorem cost_sum (w τ) (f : L2.Profile → Nat) :
    ((((family w τ).map L2.Chain.direct).map f).sum : Int) = ∑ k ∈ orderChains w τ, (f (physical w k).direct : Int) := by
  unfold family; rw [List.map_map,List.map_map]
  let ks := chainList w τ
  let cost := fun k => f (physical w k).direct
  have cast (s : List ChainId) : ((s.map cost).sum : Int) = (s.map (fun k => (cost k : Int))).sum := by
    induction s with
    | nil => simp
    | cons a s ih => simp [ih]
  change ((ks.map cost).sum : Int) = _
  rw [cast,sum_nodup _ (chainList_nodup w τ)]; simp [ks,cost,chainList_set]

theorem transfer {w : List (Fin 5)} (hw : Free 3 w) {τ} (ht : τ ∈ orders) (low : orderLoss w τ ≤ 1) :
    let cs := family w τ
    let ps := cs.map L2.Chain.direct
    (∀ c ∈ cs, c.Legal) ∧ L2.Separate ps ∧ L2.union ps = L2.full ∧
    (L2.sumF ps : Int) ≤ 4 * orderLoss w τ ∧ (L2.sumR ps : Int) ≤ 4 * orderLoss w.reverse (revOrder τ) := by
  dsimp only
  have legal (k) (hk : k ∈ orderChains w τ) := physical_legal hw (order_chain_data hk).1 ((small_loss hw ht low).2 k hk).2.2
  refine ⟨?_,separate_family hw τ,full_family hw ht low,?_,?_⟩
  · intro c hc
    obtain ⟨k,hk,rfl⟩ := List.mem_map.mp hc
    exact legal _ (chainList_mem.mp hk)
  · unfold L2.sumF; rw [cost_sum,quarter_decomposition hw ht]
    have c := Finset.sum_le_sum (s:=orderChains w τ) (fun k hk => (physical_costs hk (legal k hk)).1)
    have := missing_nonneg w τ; omega
  · unfold L2.sumR; rw [cost_sum,quarter_decomposition (free_reverse hw) (reverse_order_mem ht).1,← opposite_orders ht,
      Finset.sum_image (fun a ha b hb e => by simpa [opposite_twice (order_chain_data ha).1,opposite_twice (order_chain_data hb).1] using congrArg (opposite w.reverse) e)]
    have c := Finset.sum_le_sum (s:=orderChains w τ) (fun k hk => (physical_costs hk (legal k hk)).2)
    have := missing_nonneg w.reverse (revOrder τ); omega

theorem zero_forward {w : List (Fin 5)} (hw : Free 3 w) {τ} (ht : τ ∈ orders) (zero : orderLoss w τ=0) :
    4 ≤ orderLoss w.reverse (revOrder τ) := by
  obtain ⟨legal,sep,full,f,r⟩ := transfer hw ht (by omega)
  have cut := L2.cover_zero (family w τ) legal sep full (by omega)
  omega

theorem zero_reverse {w : List (Fin 5)} (hw : Free 3 w) {τ} (ht : τ ∈ orders) (zero : orderLoss w.reverse (revOrder τ)=0) :
    4 ≤ orderLoss w τ := by simpa [(reverse_order_mem ht).2.1] using zero_forward (free_reverse hw) (reverse_order_mem ht).1 zero

end ZiminF35.L5
