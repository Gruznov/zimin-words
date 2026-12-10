import ZiminF34.L3.Triples

namespace ZiminF34.L3
open L2

def byOrder (w : List Letter) (r : Nat) (τ : List Letter) :=
  (row w r).filter (fun a => (key a).order = τ)
def triplePay (w : List Letter) (τ : List Letter) := ∑ a ∈ byOrder w 2 τ, pay a
def tripleChains (w : List Letter) (τ : List Letter) := (byOrder w 2 τ).image Charge.chain
def tripleLoss (w : List Letter) (τ : List Letter) := 44 - triplePay w τ
def missingOne (w : List Letter) :=
  ∑ m ∈ marks 1 \ (chains w 1).biUnion (used w), beta m
def missingTwo (w : List Letter) (τ : List Letter) :=
  ∑ m ∈ classMarks 2 τ \ (tripleChains w τ).biUnion (used w), wt m
def orderLoss (w : List Letter) (σ : List Letter) :=
  ∑ m ∈ classMarks 3 σ, (2 - (count w m : Int)) * middleWidth m

theorem triple_chain_data {w τ k} (hk : k ∈ tripleChains w τ) :
    k ∈ chains w 2 ∧ ∀ a ∈ members w k, a ∈ byOrder w 2 τ := by
  obtain ⟨g,hg,rfl⟩ := Finset.mem_image.mp hk
  obtain ⟨gr,go⟩ := Finset.mem_filter.mp hg
  have hc : g.chain ∈ chains w 2 := Finset.mem_image_of_mem _ gr
  refine ⟨hc,?_⟩
  intro a ha
  obtain ⟨hs,e⟩ := mem_members.mp ha
  exact Finset.mem_filter.mpr ⟨mem_row.mpr ⟨hs,(member_rank ha).trans (chain_data hc).1⟩,
    (chain_order (mem_row.mp gr).1 hs e).trans go⟩

theorem sum_triple_chains {w τ} :
    (∑ k ∈ tripleChains w τ, chainPay w k) = triplePay w τ := by
  have h := Finset.sum_fiberwise_of_maps_to (s := byOrder w 2 τ) (t := tripleChains w τ)
    (g := Charge.chain) (fun _ ha => Finset.mem_image_of_mem _ ha) pay
  unfold triplePay
  rw [← h]
  apply Finset.sum_congr rfl
  intro k hk
  unfold chainPay
  congr 1
  ext a
  exact ⟨fun ha => Finset.mem_filter.mpr ⟨(triple_chain_data hk).2 a ha,(mem_members.mp ha).2⟩,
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

theorem one_decomposition (w : List Letter) (hw : Free 3 w) :
    132 - rowPay w 1 = (∑ k ∈ chains w 1, deltaOne w k) + missingOne w := by
  have h := split_marks hw (chains w 1) (marks 1) beta (fun _ hk _ hm => used_legal hk hm)
  rw [finite_budgets.2.2.2.2.2.1] at h
  simp only [deltaOne,Finset.sum_sub_distrib,sum_chains]
  unfold missingOne
  omega

theorem two_decomposition (w : List Letter) (hw : Free 3 w) {τ : List Letter} (ht : τ ∈ triples) :
    3 * tripleLoss w τ = (∑ k ∈ tripleChains w τ, deltaTwo w k) + missingTwo w τ := by
  have h := split_marks hw (tripleChains w τ) (classMarks 2 τ) wt (by
    intro k hk m hm
    have H := triple_chain_data hk
    refine Finset.mem_filter.mpr ⟨used_legal H.1 hm,?_⟩
    obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hm
    exact (Finset.mem_filter.mp (H.2 a ha)).2)
  rw [(finite_budgets.2.2.2.2.2.2.1 τ ht).2] at h
  simp only [deltaTwo,Finset.sum_sub_distrib,← Finset.mul_sum,sum_triple_chains]
  unfold tripleLoss missingTwo
  omega

theorem one_loss_nonneg (w : List Letter) (hw : Free 3 w) : 0 ≤ 132 - rowPay w 1 := by
  rw [one_decomposition w hw]
  apply add_nonneg (Finset.sum_nonneg fun _ hk => chain_one hw hk)
  exact Finset.sum_nonneg fun _ _ => add_nonneg (by decide) (Int.natCast_nonneg _)

theorem triple_loss_nonneg {w τ} (hw : Free 3 w) (ht : τ ∈ triples) : 0 ≤ tripleLoss w τ := by
  have h := two_decomposition w hw ht
  have a := Finset.sum_nonneg (s := tripleChains w τ) (fun _ hk => chain_two hw (triple_chain_data hk).1)
  have b : 0 ≤ missingTwo w τ := by
    apply Finset.sum_nonneg
    intro m _
    unfold wt weight
    split_ifs <;> decide
  omega

theorem triple_balance (w : List Letter) : 352 - rowPay w 2 = ∑ τ ∈ triples, tripleLoss w τ := by
  have e := Finset.sum_fiberwise_of_maps_to (s := row w 2) (t := triples)
    (g := fun a => (key a).order) (by
      intro a ha
      obtain ⟨hs,hr⟩ := mem_row.mp ha
      exact Finset.mem_image_of_mem _ (hr ▸ key_mem hs)) pay
  change (∑ τ ∈ triples, triplePay w τ) = rowPay w 2 at e
  simp [tripleLoss,Finset.sum_sub_distrib,e,finite_budgets.2.2.2.1]

theorem rank_three_pay (w : List Letter) :
    rowPay w 3 = ∑ m ∈ marks 3, (count w m : Int) * middleWidth m := by
  have e := Finset.sum_fiberwise_of_maps_to (s := row w 3) (t := marks 3) (g := key)
    (fun _ h => (mem_row.mp h).2 ▸ key_mem (mem_row.mp h).1) pay
  unfold rowPay
  rw [← e]
  apply Finset.sum_congr rfl
  intro m hm
  have same : fiber (row w 3) m = fiber (actual w) m := by
    ext a
    simp only [fiber,Finset.mem_filter,mem_row,mem_actual]
    refine ⟨fun h => ⟨h.1.1,h.2⟩,fun h => ⟨⟨h.1,?_⟩,h.2⟩⟩
    have eq := congrArg (fun x : Mark => x.middle.length) h.2
    simpa [key,(mem_marks.mp hm).1] using eq
  calc
    _ = ∑ _a ∈ fiber (row w 3) m, middleWidth m := by
      apply Finset.sum_congr rfl
      intro a h
      obtain ⟨hr,he⟩ := Finset.mem_filter.mp h
      rw [← he]
      exact (price_three (mem_row.mp hr).1 (mem_row.mp hr).2).1
    _ = _ := by simp [same,count]

theorem count_le_two {w : List Letter} (hw : Free 3 w) (m : Mark) : count w m ≤ 2 :=
  fiber_bound hw (fun _ h => h) m

theorem order_loss_nonneg {w : List Letter} (hw : Free 3 w) (σ : List Letter) :
    0 ≤ orderLoss w σ := by
  apply Finset.sum_nonneg
  intro m _
  have h := count_le_two hw m
  exact mul_nonneg (by omega) (Int.natCast_nonneg _)

theorem order_balance (w : List Letter) : 576 - rowPay w 3 = ∑ σ ∈ orders, orderLoss w σ := by
  have e := Finset.sum_fiberwise_of_maps_to (s := marks 3) (t := orders) (g := Mark.order)
    (fun _ h => Finset.mem_image_of_mem _ h) (fun m => (2 - (count w m : Int)) * middleWidth m)
  change (∑ σ ∈ orders, orderLoss w σ) = _ at e
  rw [e,rank_three_pay]
  simp only [sub_mul,Finset.sum_sub_distrib,finite_budgets.2.2.2.2.2.2.2.2]

theorem rank_budgets (w : List Letter) (hw : Free 3 w) :
    rowPay w 1 ≤ 132 ∧ rowPay w 2 ≤ 352 ∧ rowPay w 3 ≤ 576 := by
  have h₁ := one_loss_nonneg w hw
  have h₂ := Finset.sum_nonneg (s := triples) fun _ h => triple_loss_nonneg hw h
  have h₃ := Finset.sum_nonneg (s := orders) fun σ _ => order_loss_nonneg hw σ
  rw [← triple_balance] at h₂
  rw [← order_balance] at h₃
  omega

end ZiminF34.L3
