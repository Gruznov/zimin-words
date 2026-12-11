import ZiminF35.L4.Finite
import ZiminF35.L4.Small
import ZiminF35.L4.RealPhase
import ZiminF35.L4.Reserves

namespace ZiminF35.L4
open L3

def byOrder (w : List Letter) (r : Nat) (τ : List Letter) :=
  (row w r).filter (fun a => (key a).order = τ)
def orderPay (w : List Letter) (τ : List Letter) := ∑ a ∈ byOrder w 3 τ, pay a
def orderChains (w : List Letter) (τ : List Letter) := (byOrder w 3 τ).image Charge.chain
def orderLoss (w : List Letter) (τ : List Letter) := 112 - orderPay w τ
def missingWeight (w : List Letter) (τ : List Letter) :=
  ∑ m ∈ classMarks 3 τ \ (orderChains w τ).biUnion (used w), wt m
theorem order_chain_data {w τ k} (hk : k ∈ orderChains w τ) :
    k ∈ chains w 3 ∧ ∀ a ∈ members w k, a ∈ byOrder w 3 τ := by
  obtain ⟨g,hg,rfl⟩ := Finset.mem_image.mp hk
  obtain ⟨gr,go⟩ := Finset.mem_filter.mp hg
  have hc : g.chain ∈ chains w 3 := Finset.mem_image_of_mem _ gr
  refine ⟨hc,?_⟩
  intro a ha
  obtain ⟨hs,e⟩ := mem_members.mp ha
  exact Finset.mem_filter.mpr ⟨mem_row.mpr ⟨hs,(member_rank ha).trans (chain_data hc).1⟩,
    (chain_order (mem_row.mp gr).1 hs e).trans go⟩

theorem sum_order_chains {w τ} :
    (∑ k ∈ orderChains w τ, chainPay w k) = orderPay w τ := by
  have h := Finset.sum_fiberwise_of_maps_to (s := byOrder w 3 τ) (t := orderChains w τ)
    (g := Charge.chain) (fun _ ha => Finset.mem_image_of_mem _ ha) pay
  unfold orderPay
  rw [← h]
  apply Finset.sum_congr rfl
  intro k hk
  unfold chainPay
  congr 1
  ext a
  exact ⟨fun ha => Finset.mem_filter.mpr ⟨(order_chain_data hk).2 a ha,(mem_members.mp ha).2⟩,
    fun ha => mem_members.mpr ⟨(mem_row.mp (Finset.mem_filter.mp (Finset.mem_filter.mp ha).1).1).1,
      (Finset.mem_filter.mp ha).2⟩⟩

private theorem split_marks {w : List Letter} (hw : Free 3 w) (ks : Finset ChainId)
    (full : Finset Mark) (f : Mark → Int) (h : ∀ k ∈ ks, used w k ⊆ full) :
    (∑ m ∈ full, f m) = (∑ k ∈ ks, ∑ m ∈ used w k, f m) +
      (∑ m ∈ full \ ks.biUnion (used w), f m) := by
  have sub : ks.biUnion (used w) ⊆ full := by
    intro m hm
    obtain ⟨k,hk,hmem⟩ := Finset.mem_biUnion.mp hm
    exact h k hk hmem
  have eq := Finset.sum_sdiff (f := f) sub
  rw [Finset.sum_biUnion (fun _ _ _ _ hne => Finset.disjoint_left.mpr
    (fun _ hm hn => hne (used_unique hw hm hn)))] at eq
  omega

theorem rank_four_pay (w : List Letter) :
    rowPay w 4 = ∑ m ∈ marks 4, (count w m : Int) * middleWidth m := by
  have e := Finset.sum_fiberwise_of_maps_to (s := row w 4) (t := marks 4) (g := key)
    (fun _ h => (mem_row.mp h).2 ▸ key_mem (mem_row.mp h).1) pay
  unfold rowPay
  rw [← e]
  apply Finset.sum_congr rfl
  intro m hm
  have same : fiber (row w 4) m = fiber (actual w) m := by
    ext a
    simp only [fiber,Finset.mem_filter,mem_row,mem_actual]
    refine ⟨fun h => ⟨h.1.1,h.2⟩,fun h => ⟨⟨h.1,?_⟩,h.2⟩⟩
    have eq := congrArg (fun x : Mark => x.middle.length) h.2
    simpa [key,(mem_marks.mp hm).1] using eq
  calc
    _ = ∑ _a ∈ fiber (row w 4) m, middleWidth m := by
      apply Finset.sum_congr rfl
      intro a h
      obtain ⟨hr,he⟩ := Finset.mem_filter.mp h
      rw [← he]
      have e := price4 (mem_row.mp hr).1 (mem_row.mp hr).2
      have p := rank4_table (mem_row.mp hr).1 (mem_row.mp hr).2
      obtain ⟨_,x,y,z,t,hx,_,hp⟩ := p
      simpa [middleWidth,width,key,hx,block] using hp
    _ = _ := by simp [same,count]

theorem count_le_two {w : List Letter} (hw : Free 3 w) (m : Mark) : count w m ≤ 2 :=
  fiber_bound hw (fun _ h => h) m

theorem small_budget {w r} (hw : Free 3 w) (hr : r = 1 ∨ r = 2) :
    rowPay w r ≤ ∑ m ∈ marks r, smallBeta r m := by
  have B := split_marks hw (chains w r) (marks r) (smallBeta r) (fun _ hk _ hm => used_legal hk hm)
  have S := Finset.sum_le_sum (s := chains w r) (fun _ hk => small_chain hw hk hr)
  rw [sum_chains] at S
  have positive (m : Mark) : 0 ≤ smallBeta r m := by
    rcases hr with rfl | rfl <;> simp [smallBeta,alpha,bonus,width] <;> omega
  have nonneg := Finset.sum_nonneg (s := marks r \ (chains w r).biUnion (used w)) (fun m _ => positive m)
  omega

theorem row_one_le {w} (hw : Free 3 w) : rowPay w 1 ≤ 300 := by
  rw [← finite_one]
  simpa [smallBeta,alpha,bonus,beta,add_comm] using small_budget hw (Or.inl rfl : 1=1 ∨ 1=2)

theorem row_two_le {w} (hw : Free 3 w) : rowPay w 2 ≤ 1200 := by
  rw [← finite_two]
  simpa [smallBeta,alpha,bonus,betaTwo,add_comm,add_left_comm,add_assoc] using small_budget hw (Or.inr rfl : 2=1 ∨ 2=2)

theorem row_four_le {w} (hw : Free 3 w) : rowPay w 4 ≤ 5760 := by
  rw [rank_four_pay, ← finite_four]
  apply Finset.sum_le_sum
  intro m _
  apply mul_le_mul_of_nonneg_right _ (Int.natCast_nonneg _)
  exact_mod_cast count_le_two hw m

theorem row_three_partition (w : List Letter) : rowPay w 3 = ∑ τ ∈ orders, orderPay w τ := by
  have e := Finset.sum_fiberwise_of_maps_to (s := row w 3) (t := orders)
    (g := fun a => (key a).order) (by
      intro a ha
      obtain ⟨hs,hr⟩ := mem_row.mp ha
      exact Finset.mem_image_of_mem _ (hr ▸ key_mem hs)) pay
  exact e.symm

theorem quarter_decomposition {w τ} (hw : Free 3 w) (ht : τ ∈ orders) :
    4 * orderLoss w τ = missingWeight w τ + ∑ k ∈ orderChains w τ, delta w k := by
  have h := split_marks hw (orderChains w τ) (classMarks 3 τ) wt (by
    intro k hk m hm
    have H := order_chain_data hk
    refine Finset.mem_filter.mpr ⟨used_legal H.1 hm,?_⟩
    obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hm
    exact (Finset.mem_filter.mp (H.2 a ha)).2)
  rw [(class_card_weight ht).2] at h
  simp only [delta,Finset.sum_sub_distrib,← Finset.mul_sum,sum_order_chains]
  unfold orderLoss missingWeight
  omega

theorem missing_nonneg (w : List Letter) (τ : List Letter) : 0 ≤ missingWeight w τ := by
  apply Finset.sum_nonneg
  intro m _
  have P := premium_pos (width m 0) (width m 1) (width m 2)
  unfold wt width at *
  omega

theorem delta_nonneg {w k} (hw : Free 3 w) (hk : k ∈ chains w 3) : 0 ≤ delta w k := by
  obtain ⟨g,hg,ig⟩ := entry_exists hk
  have D := chain_reserve hw hk hg ig
  by_cases h : multiplicity w k (key g) ≤ 1
  · exact (D.1 h).1
  · exact (D.2 (by omega)).1

theorem order_loss_nonneg {w τ} (hw : Free 3 w) (ht : τ ∈ orders) : 0 ≤ orderLoss w τ := by
  have eq := quarter_decomposition hw ht
  have M := missing_nonneg w τ
  have D := Finset.sum_nonneg (s := orderChains w τ) fun _ hk => delta_nonneg hw (order_chain_data hk).1
  omega

theorem order_pay_le {w τ} (hw : Free 3 w) (ht : τ ∈ orders) : orderPay w τ ≤ 112 := by
  have H := order_loss_nonneg hw ht
  unfold orderLoss at H
  omega

end ZiminF35.L4
