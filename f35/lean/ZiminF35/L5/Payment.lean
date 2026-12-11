import ZiminF35.L5.Ledger

namespace ZiminF35.L5
open L3 L4

theorem code_inj_on {w τ k m n} (hk : k ∈ orderChains w τ) (hm : m ∈ used w k) (hn : n ∈ used w k) (e : code m=code n) : m=n :=
  code_unique (used_legal (order_chain_data hk).1 hm) (used_legal (order_chain_data hk).1 hn) ((mark_order hk hm).trans (mark_order hk hn).symm) e

theorem code_set {w k} (hk : k ∈ chains w 3) : (physical w k).labels.toFinset = (used w k).image code := by
  rw [physical_labels hk,← marks_set hk]; ext; simp

private theorem weight_sum {w τ k} (hk : k ∈ orderChains w τ) (f : Nat → Nat) (g : Mark → Int)
    (eq : ∀ m ∈ used w k, (f (code m):Int)=g m) : (L2.weightSum f (physical w k).labels : Int)=∑ m ∈ used w k, g m := by
  unfold L2.weightSum; rw [code_set (order_chain_data hk).1,Finset.sum_image (fun _ hm _ hn e => code_inj_on hk hm hn e)]
  push_cast; apply Finset.sum_congr rfl; exact eq

theorem physical_weights {w τ k} (hk : k ∈ orderChains w τ) :
    (L2.weightSum L2.weightF (physical w k).labels : Int) = ∑ m ∈ used w k, wt m ∧
    (L2.weightSum L2.weightR (physical w k).labels : Int) = ∑ m ∈ used w.reverse (opposite w k), wt m := by
  have K := (order_chain_data hk).1
  constructor
  · exact weight_sum hk _ _ (fun m hm => (price_code (used_legal K hm)).2.2.2.1)
  · rw [reverse_used K,Finset.sum_image (fun a _ b _ e => by simpa using congrArg reflectMark e)]
    exact weight_sum hk _ _ (fun m hm => (price_code (used_legal K hm)).2.2.2.2)

theorem physical_costs {w τ k} (hk : k ∈ orderChains w τ) (legal : (physical w k).Legal) :
    ((physical w k).direct.f : Int) ≤ delta w k ∧ ((physical w k).direct.r : Int) ≤ delta w.reverse (opposite w k) := by
  have K := (order_chain_data hk).1
  obtain ⟨wf,wr⟩ := physical_weights hk
  obtain ⟨f,r,_⟩ := L2.chain_facts legal
  have M := model_middles K; have V := middle_reverse K
  obtain ⟨F,R⟩ := model_entries K
  have Pf := entry_upper K; have Pr := entry_upper (opposite_chain K)
  unfold L2.Chain.direct delta
  dsimp only
  rw [Int.ofNat_sub f,Int.ofNat_sub r]; push_cast; omega

theorem reflected_start_phase {w k} (hk : k ∈ chains w 3) :
    (address (key (read w.reverse (opposite w k) 0))).1 = -((address (key (read w k 0))).1 + ((countSteps k-1 : Nat):Fin 4)) := by
  have B := chain_bounds hk
  have pos : 0 < countSteps k := by unfold countSteps; omega
  have end' := read_at hk (i:=countSteps k-1) (by omega)
  have start := read_at hk pos
  rw [mirror_read hk (i:=countSteps k-1) (by omega),(mark_reflection (used_legal hk (Finset.mem_image_of_mem key end'.1))).2.1,
    phase_at hk start.1 (by simpa using start.2) _ _ end'.1 end'.2]

end ZiminF35.L5
