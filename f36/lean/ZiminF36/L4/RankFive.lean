import ZiminF36.L4.Chains
import Mathlib.Algebra.Order.Ring.Int

/-!
# L4 · the six-letter row: `P₅ ≤ 69120` for every free word

Every return of rank five enters from the full six-run tail and pays the third internal length
`c` of its concrete label (`rank_five_pay`). A concrete label is charged at most twice
(`fiber_bound`, from the L3 bound on label occurrences). Summing `c` over all `23040` concrete
labels of rank five gives `34560` (`sum_c_five`), so `P₅ ≤ 2 · 34560 = 69120`.
-/

namespace ZiminF36.L4
open L3

/-- `P₅ = Σ c` over the actual returns of rank five. -/
theorem row_five_pay (w : List Letter) : rowPay w 5 = ∑ a ∈ row w 5, width (key a) 2 := by
  unfold rowPay
  apply Finset.sum_congr rfl
  intro a ha
  obtain ⟨hs, h5⟩ := mem_row.mp ha
  exact (rank_five_pay hs h5).2

/-- `P₅ = Σ_m n_m c_m` over the concrete labels used in rank five. -/
theorem row_five_grouped (w : List Letter) :
    rowPay w 5 = ∑ m ∈ (row w 5).image key, ((fiber (row w 5) m).card : Int) * width m 2 := by
  rw [row_five_pay, group_const (row w 5) (fun m => width m 2)]

theorem row_five_keys {w : List Letter} : (row w 5).image key ⊆ marks 5 := by
  intro m hm
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hm
  obtain ⟨hs, h5⟩ := mem_row.mp ha
  rw [← h5]
  exact key_mem hs

/-- The universal bound of the six-letter row. -/
theorem rank_five_le {w : List Letter} (hw : Free 3 w) : rowPay w 5 ≤ 69120 := by
  rw [row_five_grouped]
  calc ∑ m ∈ (row w 5).image key, ((fiber (row w 5) m).card : Int) * width m 2
      ≤ ∑ m ∈ (row w 5).image key, 2 * width m 2 := by
        apply Finset.sum_le_sum
        intro m _
        have hf := fiber_bound hw (Finset.filter_subset _ _ : row w 5 ⊆ actual w) m
        have hc : ((fiber (row w 5) m).card : Int) ≤ 2 := by exact_mod_cast hf
        exact mul_le_mul_of_nonneg_right hc (width_nonneg m 2)
    _ ≤ ∑ m ∈ marks 5, 2 * width m 2 := by
        apply Finset.sum_le_sum_of_subset_of_nonneg row_five_keys
        intro m _ _
        have := width_nonneg m 2
        omega
    _ = 69120 := by rw [← Finset.mul_sum, sum_c_five]; decide

end ZiminF36.L4
