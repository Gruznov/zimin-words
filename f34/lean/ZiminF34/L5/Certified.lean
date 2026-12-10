import ZiminF34.L5.Interfaces

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

structure PartitionSpec (w : List Letter) : Prop where
  pair : ∀ σ p, s w σ p = hCount w σ p + eCount w σ p
  local_total : (∑ σ ∈ orders, ∑ p : Fin 2, eCount w σ p) = E w
  attached_total : (∑ σ ∈ orders, ∑ p : Fin 2, hCount w σ p) = ∑ τ ∈ triples, H w τ
  total : (∑ σ ∈ orders, ∑ p : Fin 2, s w σ p) = E w + ∑ τ ∈ triples, H w τ
  row : ∀ σ p, (∑ τ ∈ triples, atHost w σ p τ) = hCount w σ p
  column : ∀ τ, (∑ σ ∈ orders, ∑ p : Fin 2, atHost w σ p τ) = H w τ

structure AddressSpec (w : List Letter) : Prop where
  address : ∀ a ∈ shortEnds w, ∀ t, destination w a = .inr t →
    chainOrder w t.1 = hostAt (chainOrder w a.1) (endLetter w a) ∧
    t ∈ twoEnds w (chainOrder w t.1) ∧ t.1.pieceId = a.1.pieceId ∧ twoIndex t = markedIndex a
  local_injective : ∀ a ∈ shortEnds w, ∀ b ∈ shortEnds w, ∀ r,
    destination w a = .inl r → destination w b = .inl r → a = b
  attached_injective : ∀ a ∈ shortEnds w, ∀ b ∈ shortEnds w, ∀ t,
    destination w a = .inr t → destination w b = .inr t → a = b

structure BlockGeometry (w : List Letter) (k : ChainId) : Prop where
  divisible : 8 ∣ L4.nReturns k
  paired : ∀ b < L4.nReturns k / 8, ∀ r < 4,
    markAt w k (8*b+r) = markAt w k (8*b+r+4)
  links : ∀ b < L4.nReturns k / 8, ∀ s, 1 ≤ s → s ≤ 6 → x w k (8*b+s+4) = x w k (8*b+s)
  fixed : ∀ r m, (r=1 ∨ r=2) → m%4=r → m ≤ L4.nReturns k+r → x w k m = x w k r
  ends : endWidth w (k,.entry) = x w k 1 ∧ endWidth w (k,.exit) = x w k 2
  labels : ∀ b < L4.nReturns k / 8, ∀ r < 4, markAt w k (8*b+r) =
    some (orderMark (chainOrder w k) (letter w k r) (blockFun w k b))
  phases : ∀ c : Letter, ∃ r < 4, letter w k r = c
  agreement : ∀ b < L4.nReturns k / 8, ∀ r, (r=1 ∨ r=2) →
    widthOf (blockFun w k b (letter w k r)) = x w k r

theorem block_geometry {w k} (hw : Free 3 w) (hk : k ∈ chains w 3)
    (hd : Doubled w k) : BlockGeometry w k :=
  ⟨eight_dvd hw hk hd,fun b hb r hr => (physical_pairs hw hk hd hr b (by omega)).2,
    fun _ hb _ lo hi => block_widths hw hk hd hb lo hi,
    fun _ _ hr hm bound => fixed_widths hw hk hd hr hm bound, doubled_ends hw hk hd,
    fun _ hb _ hr => block_mark hw hk hd hb hr,phase_exists hk,
    fun _ hb r hr => doubled_block_ends hw hk hd hb r hr⟩

theorem short_end_account (w : List Letter) (hw : Free 3 w) :
    (E w : Int) ≤ lossA w ∧ PartitionSpec w ∧ AddressSpec w ∧
    (∀ τ ∈ triples, H w τ ≤ L4.ends (L4.realFamily w τ) ∧
      (tripleLoss w τ = 0 → H w τ = 0) ∧ (tripleLoss w τ ≤ 1 → H w τ ≤ 2)) ∧
    ∀ σ ∈ orders, deficit w σ ≤ 2 * orderLoss w σ :=
  ⟨local_bound w hw,
    ⟨pair_partition w,local_partition w,attached_partition w,total_partition w,host_refinement w,host_column w⟩,
    ⟨fun _ ha _ ht => ⟨(host_address hw ha ht).1,attached_short ha ht,attached_run_eq ha ht⟩,
      fun _ ha _ hb _ ea eb => local_inj hw ha hb ea eb,
      fun _ ha _ hb _ ea eb => attached_inj hw ha hb ea eb⟩,
    fun _ ht => low_hosts hw ht,fun _ ho => order_deficit hw ho⟩

end ZiminF34.L5
