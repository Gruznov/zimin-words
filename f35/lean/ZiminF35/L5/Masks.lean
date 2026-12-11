import ZiminF35.L5.Payment
import ZiminF35.L5.Deficit

namespace ZiminF35.L5
open L3 L4

private theorem bits_test (hist : List Nat) {k : Nat} (hk : k < 32) :
    (L2.bits hist).getLsbD k = true ↔ k ∈ hist := by
  induction hist with
  | nil => simp [L2.bits]
  | cons j js ih =>
    simp [L2.bits,L2.bit,BitVec.getLsbD_or,ih,hk]
    have hh : (L2.bits js)[k] = true ↔ k ∈ js := by simpa [hk] using ih
    rw [hh, show (j ≤ k ∧ k - j = 0) ↔ k = j by omega]

theorem mask_spec {w k} (hk : k ∈ chains w 3) {i : Nat} (hi : i<32) :
    (physical w k).direct.mask.getLsbD i=true ↔ ∃ m ∈ used w k, code m=i := by
  change (L2.bits _).getLsbD _ = _ ↔ _
  rw [bits_test _ hi,← List.mem_toFinset,code_set hk,Finset.mem_image]

def chainList (w : List Letter) (τ : List Letter) :=
  (((scan w).filter (fun a => a.internal.length == 3 && (key a).order == τ)).map Charge.chain).dedup

@[simp] theorem chainList_mem {w τ k} : k ∈ chainList w τ ↔ k ∈ orderChains w τ := by
  simp [chainList,orderChains,byOrder,Finset.mem_image,List.mem_map,Finset.mem_filter,List.mem_filter,and_assoc]

theorem chainList_set (w τ) : (chainList w τ).toFinset = orderChains w τ := by ext; simp

theorem chainList_nodup (w τ) : (chainList w τ).Nodup := List.nodup_dedup _

def family (w : List Letter) (τ : List Letter) := (chainList w τ).map (physical w)

private theorem disjoint_masks {w τ k l} (hw : Free 3 w) (hk : k ∈ orderChains w τ) (hl : l ∈ orderChains w τ) (ne : k ≠ l) :
    (physical w k).direct.mask &&& (physical w l).direct.mask = 0 := by
  apply BitVec.eq_of_getLsbD_eq; intro i hi
  rw [BitVec.getLsbD_and,show (0:L2.Mask).getLsbD i = false by simp [BitVec.getLsbD]]
  cases h : (physical w k).direct.mask.getLsbD i <;> cases j : (physical w l).direct.mask.getLsbD i <;> try rfl
  obtain ⟨m,hm,em⟩ := (mask_spec (order_chain_data hk).1 hi).mp h
  obtain ⟨n,hn,en⟩ := (mask_spec (order_chain_data hl).1 hi).mp j
  have eq := code_unique (used_legal (order_chain_data hk).1 hm) (used_legal (order_chain_data hl).1 hn) ((mark_order hk hm).trans (mark_order hl hn).symm) (em.trans en.symm)
  exact (ne (used_unique hw hm (eq ▸ hn))).elim

theorem separate_family {w} (hw : Free 3 w) (τ : List Letter) : L2.Separate ((family w τ).map L2.Chain.direct) := by
  rw [L2.separate_iff_pairwise,family,List.pairwise_map,List.pairwise_map]
  exact (chainList_nodup w τ).imp_of_mem (fun ha hb ne => disjoint_masks hw (chainList_mem.mp ha) (chainList_mem.mp hb) ne)

private theorem member_union {p : L2.Profile} {ps : List L2.Profile} (hp : p ∈ ps) {i : Nat} (hi : p.mask.getLsbD i=true) : (L2.union ps).getLsbD i=true := by
  induction ps with
  | nil => simp at hp
  | cons a ps ih =>
    simp only [L2.union,BitVec.getLsbD_or,Bool.or_eq_true]; rcases List.mem_cons.mp hp with rfl|h
    · exact Or.inl hi
    · exact Or.inr (ih h)

theorem full_family {w τ} (hw : Free 3 w) (ht : τ ∈ orders) (low : orderLoss w τ ≤ 1) : L2.union ((family w τ).map L2.Chain.direct) = L2.full := by
  have F : ∀ i : Fin 32, L2.full.getLsbD i.val = true := by decide +kernel
  apply BitVec.eq_of_getLsbD_eq; intro i hi; rw [F ⟨i,hi⟩]
  obtain ⟨u,eu⟩ := number_onto ⟨i,hi⟩
  obtain ⟨k,hk,hm⟩ := (small_loss hw ht low).1 _ (address_spec ht u).1
  have mask := (mask_spec (order_chain_data hk).1 hi).mpr ⟨_,hm,by simpa [code,(address_spec ht u).2] using eu⟩
  exact member_union (List.mem_map_of_mem (f:=L2.Chain.direct) (List.mem_map_of_mem (f:=physical w) (chainList_mem.mpr hk))) mask

end ZiminF35.L5
