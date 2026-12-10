import ZiminF34.L6.Physical

namespace ZiminF34.L6
open L3 L5

theorem demand_identity (w : List Letter) :
    (∑ i ∈ allEdges, clip (s w i.1 i.2)) = 24 - ∑ σ ∈ orders, deficit w σ := by
  rw [allEdges,Finset.sum_product]
  calc
    _ = ∑ σ ∈ orders, (4 - deficit w σ) := by
      apply Finset.sum_congr rfl
      intro σ _
      unfold deficit clip
      dsimp only
      omega
    _ = _ := by
      have card : orders.card = 6 := finite_budgets.2.2.2.2.1
      rw [Finset.sum_sub_distrib]
      simp [card,nsmul_eq_mul]

theorem remove_local (w : List Letter) :
    (∑ i ∈ allEdges, clip (s w i.1 i.2)) ≤
      (∑ i ∈ allEdges, clip (hCount w i.1 i.2)) + (E w : Int) := by
  have point (i : Edge) (_ : i ∈ allEdges) :
      clip (s w i.1 i.2) ≤ clip (hCount w i.1 i.2) + (eCount w i.1 i.2 : Int) := by
    rw [pair_partition]
    have := (clip_removal (hCount w i.1 i.2) (eCount w i.1 i.2)).2
    omega
  have init := Finset.sum_le_sum point
  have e : (∑ i ∈ allEdges, (eCount w i.1 i.2 : Int)) = (E w : Int) := by
    have h : (∑ i ∈ allEdges, eCount w i.1 i.2) = E w := by
      rw [allEdges,Finset.sum_product]
      exact local_partition w
    exact_mod_cast h
  rwa [Finset.sum_add_distrib,e] at init

theorem loss_ten (w : List Letter) (hw : Free 3 w) : 10 ≤ 1108 - (w.length : Int) := by
  obtain ⟨balance,nonneg,_,_⟩ := balance_with_signs w hw
  have demand := demand_identity w
  have removal := remove_local w
  have capacity := attached_total w hw
  have localPayment := local_bound w hw
  have pairs := Finset.sum_le_sum (s := orders) (fun σ hσ => order_deficit (w := w) (σ := σ) hw hσ)
  rw [← Finset.mul_sum] at pairs
  omega

end ZiminF34.L6
