import ZiminF38.L7.Labels

/-! # L7 · exact totals in thirds (base price) and forty-seconds (premium and budget) -/
namespace ZiminF38.L7
open L3 L4 L5 L6

set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

private theorem reindex {α ι : Type} [Fintype ι] (s : Finset α)
    (e : ι ≃ ↥s) (f : α → Int) : ∑ m ∈ s, f m = ∑ i, f (e i).val := by
  exact (s.sum_attach f).symm.trans (e.sum_comp (fun m => f m.val)).symm

private theorem range_list (f : Nat → Int) (n : Nat) :
    ∑ i ∈ Finset.range n, f i = ((List.range n).map f).sum := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih, List.range_succ, List.map_append, List.sum_append]
    simp

/-- Transport the actual weight through the bijection before evaluating any table. -/
theorem sum_profiles (f : Mark → Int) (g : Nat → Int)
    (h : ∀ a v, f (labelEquiv (a,v)).val = g v.val) :
    ∑ m ∈ marks 6, f m = 40320 * ((List.range 64).map g).sum := by
  rw [reindex (marks 6) labelEquiv f, Fintype.sum_prod_type]
  simp only [h, Finset.sum_const, Finset.card_univ, names_card, nsmul_eq_mul]
  rw [Fin.sum_univ_eq_sum_range g 64, range_list]
  rfl

def priceAt (i : Nat) : Int := firstPrice 6 (L6.decode i)

theorem label_price (a : Names) (v : Fin 64) :
    beta 6 (labelEquiv (a,v)).val = priceAt v.val := by
  simp only [beta, priceAt, firstPrice, label_width a v 1 (by decide),
    label_width a v 2 (by decide), label_width a v 3 (by decide), label_width a v 4 (by decide)]

theorem label_premium (a : Names) (v : Fin 64) :
    premium (labelEquiv (a,v)).val = G v.val := by
  rw [premium, label_code]

theorem profile_base : ((List.range 64).map priceAt).sum = 576 := by decide +kernel
theorem profile_premium : ((List.range 64).map G).sum = 684 := by decide +kernel
theorem profile_budget :
    ((List.range 64).map (fun i => 14 * priceAt i + G i)).sum = 8748 := by decide +kernel

theorem base_total : ∑ m ∈ marks 6, beta 6 m = 23224320 := by
  rw [sum_profiles _ _ label_price, profile_base]
  decide

theorem premium_total : ∑ m ∈ marks 6, premium m = 27578880 := by
  rw [sum_profiles _ _ label_premium, profile_premium]
  decide

theorem budget_total : ∑ m ∈ marks 6, chargeBudget m = 352719360 := by
  simp only [chargeBudget, Finset.sum_add_distrib, ← Finset.mul_sum, base_total, premium_total]
  decide

end ZiminF38.L7
