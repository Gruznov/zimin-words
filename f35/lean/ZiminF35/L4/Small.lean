import ZiminF35.L4.Costs

namespace ZiminF35.L4
open L3

def doubled (w : List Letter) (k : ChainId) := (used w k).filter (multiplicity w k · = 2)
def smallBeta (r : Nat) (m : Mark) := alpha r m + bonus r m

theorem small_account {w k r g} (hw : Free 3 w) (hk : k ∈ chains w r) (hg : g ∈ members w k)
    (ig : g.runId = k.first) :
    (∑ m ∈ used w k, smallBeta r m) - chainPay w k =
      (smallBeta r (key g) - pay g) + (∑ m ∈ (used w k).erase (key g), bonus r m) -
      ∑ m ∈ doubled w k, alpha r m := by
  have split (m) (hm : m ∈ used w k) :
      multiplicity w k m * alpha r m = alpha r m + (if multiplicity w k m = 2 then alpha r m else 0) := by
    have low := mult_pos hm; have hi := mult_le hw k m
    rcases (show multiplicity w k m = 1 ∨ multiplicity w k m = 2 by omega) with e | e <;> simp [e] <;> omega
  have S := Finset.sum_congr rfl split
  rw [Finset.sum_add_distrib,← Finset.sum_filter] at S
  have E : (∑ m ∈ (used w k).erase (key g), bonus r m) + bonus r (key g) = ∑ m ∈ used w k, bonus r m := Finset.sum_erase_add (used w k) (fun m => bonus r m) (Finset.mem_image_of_mem key hg)
  rw [pay_split hk hg ig]
  simp only [smallBeta,Finset.sum_add_distrib]
  unfold doubled
  omega

theorem small_remainder {w k r g} (hw : Free 3 w) (hk : k ∈ chains w r)
    (hr : r = 1 ∨ r = 2) (hg : g ∈ members w k) :
    (∑ m ∈ doubled w k, alpha r m) ≤ ∑ m ∈ (used w k).erase (key g), bonus r m := by
  have gm : key g ∈ used w k := Finset.mem_image_of_mem _ hg
  have lo (m) (hm : m ∈ used w k) : (if r=1 then (6:Int) else 3) ≤ bonus r m := by
    have x := width_bounds (used_legal hk hm) (i := 0) (by omega)
    rcases hr with rfl|rfl <;> simp [bonus] <;> omega
  have hi (m) (hm : m ∈ doubled w k) : alpha r m ≤ 2 := by
    have legal := used_legal hk (Finset.mem_filter.mp hm).1
    rcases hr with rfl|rfl
    · exact (width_bounds legal (i:=0) (by decide)).2
    · exact (width_bounds legal (i:=1) (by decide)).2
  have L := Finset.sum_le_sum (s := (used w k).erase (key g)) (fun m hm => lo m (Finset.mem_of_mem_erase hm))
  have U := Finset.sum_le_sum hi
  simp only [Finset.sum_const,nsmul_eq_mul,Finset.card_erase_of_mem gm] at L U
  have size : (doubled w k).card ≤ (used w k).card := Finset.card_le_card (Finset.filter_subset _ _ : doubled w k ⊆ used w k)
  by_cases e : (doubled w k).Nonempty
  · obtain ⟨m,hm⟩ := e
    have rep := (Finset.mem_filter.mp hm).2
    have F := period_le_distinct (m:=m) hw hk (by omega)
    rcases hr with rfl | rfl <;> simp at L <;> omega
  · have eq := Finset.not_nonempty_iff_eq_empty.mp e
    rw [eq,Finset.sum_empty]
    apply Finset.sum_nonneg
    intro m hm
    have b := lo m (Finset.mem_of_mem_erase hm)
    split at b <;> omega

theorem small_chain {w k r} (hw : Free 3 w) (hk : k ∈ chains w r) (hr : r=1 ∨ r=2) :
    chainPay w k ≤ ∑ m ∈ used w k, smallBeta r m := by
  obtain ⟨g,hg,ig⟩ := entry_exists hk
  have A := small_account hw hk hg ig
  have B := small_remainder hw hk hr hg
  have C := entry_bound hk hg
  unfold smallBeta at A
  unfold smallBeta
  omega

end ZiminF35.L4
