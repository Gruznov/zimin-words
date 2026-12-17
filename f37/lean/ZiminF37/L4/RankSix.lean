import ZiminF37.L4.Chains
import Mathlib.Algebra.Order.Ring.Int

/-!
# L4 · the seven-letter row: `P₆ ≤ 967680` for every free word

Every return of rank six enters from the full seven-run tail and pays the third internal length
`c` of its concrete label (`rank_six_pay`). A concrete label is charged at most twice
(`fiber_bound`, from the L3 bound on label occurrences). Summing `c` over all `322560` concrete
labels of rank six gives `483840` (`sum_c_six`), so `P₆ ≤ 2 · 483840 = 967680`.
-/

namespace ZiminF37.L4
open L3

/-- `P₆ = Σ c` over the actual returns of rank six. -/
theorem row_six_pay (w : List Letter) : rowPay w 6 = ∑ a ∈ row w 6, width (key a) 2 := by
  unfold rowPay
  apply Finset.sum_congr rfl
  intro a ha
  obtain ⟨hs, h6⟩ := mem_row.mp ha
  exact (rank_six_pay hs h6).2

/-- `P₆ = Σ_m n_m c_m` over the concrete labels used in rank six. -/
theorem row_six_grouped (w : List Letter) :
    rowPay w 6 = ∑ m ∈ (row w 6).image key, ((fiber (row w 6) m).card : Int) * width m 2 := by
  rw [row_six_pay, group_const (row w 6) (fun m => width m 2)]

theorem row_six_keys {w : List Letter} : (row w 6).image key ⊆ marks 6 := by
  intro m hm
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hm
  obtain ⟨hs, h6⟩ := mem_row.mp ha
  rw [← h6]
  exact key_mem hs

/-- The universal bound of the seven-letter row. -/
theorem rank_six_le {w : List Letter} (hw : Free 3 w) : rowPay w 6 ≤ 967680 := by
  rw [row_six_grouped]
  calc ∑ m ∈ (row w 6).image key, ((fiber (row w 6) m).card : Int) * width m 2
      ≤ ∑ m ∈ (row w 6).image key, 2 * width m 2 := by
        apply Finset.sum_le_sum
        intro m _
        have hf := fiber_bound hw (Finset.filter_subset _ _ : row w 6 ⊆ actual w) m
        have hc : ((fiber (row w 6) m).card : Int) ≤ 2 := by exact_mod_cast hf
        exact mul_le_mul_of_nonneg_right hc (width_nonneg m 2)
    _ ≤ ∑ m ∈ marks 6, 2 * width m 2 := by
        apply Finset.sum_le_sum_of_subset_of_nonneg row_six_keys
        intro m _ _
        have := width_nonneg m 2
        omega
    _ = 967680 := by rw [← Finset.mul_sum, sum_c_six]; decide

end ZiminF37.L4
