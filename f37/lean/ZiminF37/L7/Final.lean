import ZiminF37.L7.Star
import ZiminF37.L7.Reserve

/-!
# L7 · The unconditional upper bound for seven letters

Each distinct forward label receives two copies of U and one premium.
Combine the physical chain bounds with disjointness and the exact sum
over legal forward labels. The only assumption on the word is freeness.
-/

namespace ZiminF37
namespace L7
open L3 L4 L6

variable {w : List Letter} {k : ChainId}

/-- Cover the whole boundary in each of the four cases. -/
theorem end_cover (hw : Free 3 w) (hk : k ∈ chains w 5) :
    endWeight w k ≤ (∑ m ∈ used w k, unused w k m) + ∑ m ∈ used w k, premium m := by
  have U : 0 ≤ ∑ m ∈ used w k, unused w k m :=
    Finset.sum_nonneg fun _ hm => unused_nonneg hw hk hm
  have G := premium_floor hk
  have E := end_weight_le hk
  by_cases rep : ∃ m ∈ used w k, 1 < multiplicity w k m
  · by_cases single : ∃ m ∈ used w k, multiplicity w k m = 1
    · have := mixed_cover hw hk rep single
      omega
    · by_cases small : (used w k).card < 8
      · have all2 : ∀ m ∈ used w k, multiplicity w k m = 2 := by
          intro m hm
          have low := mult_pos hm
          have high := mult_le hw k m
          have ne : multiplicity w k m ≠ 1 := fun e => single ⟨m, hm, e⟩
          omega
        have := small_cover hw hk all2 small
        omega
      · omega
  · have once : ∀ m ∈ used w k, multiplicity w k m = 1 := by
      intro m hm
      have low := mult_pos hm
      have high : ¬ 1 < multiplicity w k m := fun e => rep ⟨m, hm, e⟩
      omega
    have := no_repeat_cover hw hk once
    omega

/-- Two readings, one budget per distinct physical forward mark. -/
theorem chain_budget (hw : Free 3 w) (hk : k ∈ chains w 5) :
    6 * pairPay w k ≤ ∑ m ∈ used w k, budget m := by
  rw [reserve_identity]
  have := scaled_used hk
  have := end_cover hw hk
  omega

theorem budget_nonneg (m : Mark) (hm : m ∈ marks 5) : 0 ≤ budget m := by
  have := phase_min hm
  have := premium_min hm
  unfold budget
  omega

/-- A missing forward mark can be inserted since its budget is nonnegative. -/
theorem scaled_row (hw : Free 3 w) :
    6 * (rowPay w 5 + rowPay w.reverse 5) ≤ 5040 * 1272 := by
  rw [row_pair, Finset.mul_sum]
  calc
    _ ≤ ∑ k ∈ chains w 5, ∑ m ∈ used w k, budget m :=
        Finset.sum_le_sum fun _ hk => chain_budget hw hk
    _ ≤ ∑ m ∈ marks 5, budget m := L5.sum_used_le hw 5 budget budget_nonneg
    _ = _ := budget_total

theorem paired_five (hw : Free 3 w) : rowPay w 5 + rowPay w.reverse 5 ≤ 1068480 := by
  have := scaled_row hw
  omega

/-- Keep both nonnegative losses visible until the last step. -/
theorem paired_length (hw : Free 3 w) :
    2 * (w.length : Int) + H w + H w.reverse ≤ 3471384 := by
  have R := paired_remains w hw
  rw [← row_pair] at R
  have := paired_five hw
  omega

end L7

/-- Every Z₃-free word over seven letters has at most 1,735,692 letters. -/
theorem upper_bound (w : List Letter) (hw : Free 3 w) : w.length ≤ 1735692 := by
  have := L7.paired_length hw
  have := L4.H_nonneg hw
  have := L4.H_nonneg (L6.free_reverse hw)
  omega

end ZiminF37
