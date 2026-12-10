import ZiminF34.L5.Ends

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

def Doubled (w : List Letter) (k : ChainId) : Prop :=
  ∀ m ∈ used w k, count w m = 2

def Singleton (w σ : List Letter) (m : Mark) : Prop :=
  m ∈ classMarks 3 σ ∧ count w m = 1 ∧ ∀ q ∈ classMarks 3 σ, q ≠ m → count w q = 2

def debt (w : List Letter) (m : Mark) : Int := (2 - (count w m : Int)) * middleWidth m

theorem middle_bounds {σ m} (hm : m ∈ classMarks 3 σ) :
    middleWidth m = 1 ∨ middleWidth m = 2 := by
  obtain ⟨len, bounds, _⟩ := mem_marks.mp (Finset.mem_filter.mp hm).1
  match he : m.middle with
  | [a,b,c] =>
    have h := bounds b (by simp [he])
    simp [middleWidth,width,he]; omega
  | [] | [_] | [_,_] | _ :: _ :: _ :: _ :: _ => simp [he] at len

theorem debt_nonneg {w : List Letter} (hw : Free 3 w) (m : Mark) : 0 ≤ debt w m := by
  have h := count_le_two hw m
  exact mul_nonneg (by omega) (Int.natCast_nonneg _)

theorem debt_zero_iff {w σ m} (hm : m ∈ classMarks 3 σ) :
    debt w m = 0 ↔ count w m = 2 := by
  rcases middle_bounds hm with h | h <;> simp [debt,h] <;> omega

theorem debt_le_loss {w σ m} (hw : Free 3 w) (hm : m ∈ classMarks 3 σ) :
    debt w m ≤ orderLoss w σ :=
  Finset.single_le_sum (f := debt w) (fun q _ => debt_nonneg hw q) hm

theorem zero_all_doubled {w σ} (hw : Free 3 w) (hd : orderLoss w σ = 0) :
    ∀ m ∈ classMarks 3 σ, count w m = 2 := by
  intro m hm
  have := debt_le_loss hw hm
  have := debt_nonneg hw m
  exact (debt_zero_iff hm).mp (by omega)

theorem used_in_order {w σ k m} (hk : k ∈ orderChains w σ) (hm : m ∈ used w k) :
    m ∈ classMarks 3 σ := by
  obtain ⟨h,ho⟩ := Finset.mem_filter.mp hk
  refine Finset.mem_filter.mpr ⟨used_legal h hm,?_⟩
  obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hm
  exact (chainOrder_eq h ha).symm.trans ho

theorem zero_chain_doubled {w σ k} (hw : Free 3 w) (hd : orderLoss w σ = 0)
    (hk : k ∈ orderChains w σ) : Doubled w k :=
  fun _ hm => zero_all_doubled hw hd _ (used_in_order hk hm)

theorem loss_one_singleton {w σ} (hw : Free 3 w) (hd : orderLoss w σ = 1) :
    ∃ m, Singleton w σ m ∧ middleWidth m = 1 := by
  classical
  have total : ∑ q ∈ classMarks 3 σ, debt w q = 1 := hd
  obtain ⟨m,hm,ne⟩ : ∃ m ∈ classMarks 3 σ, debt w m ≠ 0 := by
    by_contra! h
    exact (by have := Finset.sum_eq_zero h; omega)
  have pay := debt_le_loss hw hm
  have pos := debt_nonneg hw m
  have one : debt w m = 1 := by omega
  have both : count w m = 1 ∧ middleWidth m = 1 := by
    unfold debt at one
    rcases middle_bounds hm with h | h <;> rw [h] at one <;> omega
  refine ⟨m,⟨hm,both.1,?_⟩,both.2⟩
  intro q hq hne
  apply (debt_zero_iff hq).mp
  have pair : ({q,m} : Finset Mark) ⊆ classMarks 3 σ := by simpa [Finset.insert_subset_iff] using And.intro hq hm
  have le := Finset.sum_le_sum_of_subset_of_nonneg (f := debt w) pair (fun p _ _ => debt_nonneg hw p)
  rw [total] at le
  simp [hne,one] at le
  exact le_antisymm (by omega) (debt_nonneg hw q)

theorem singleton_other_doubled {w σ m k l} (hw : Free 3 w) (hs : Singleton w σ m)
    (hk : k ∈ orderChains w σ) (hm : m ∈ used w l) (hne : k ≠ l) : Doubled w k := by
  intro q hq
  apply hs.2.2 _ (used_in_order hk hq)
  rintro rfl
  exact hne (used_unique hw hq hm)

end ZiminF34.L5
