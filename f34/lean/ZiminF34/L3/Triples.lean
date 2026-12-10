import ZiminF34.L3.ChainCosts

namespace ZiminF34.L3
open L2

theorem type_bounds {w k} (hk : k ∈ chains w 2) {m} (hm : m ∈ used w k) :
    (1 ≤ width m 0 ∧ width m 0 ≤ 2) ∧ (1 ≤ width m 1 ∧ width m 1 ≤ 2) := by
  obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hm
  have H := price_two (mem_members.mp ha).1 ((member_rank ha).trans (chain_data hk).1)
  exact ⟨H.1,H.2.1⟩

theorem rho_two_low {w k} (hw : Free 3 w) (hk : k ∈ chains w 2) {m} (hm : m ∈ used w k) :
    wt m - 6 * width m 1 ≤ rhoTwo w k m := by
  have H := type_bounds hk hm
  have le := mul_le_mul_of_nonneg_right (mult_le hw k m) (show 0 ≤ width m 1 by omega)
  dsimp only [rhoTwo]; omega

private theorem reserve_pos (a b : Int) (ha : 1 ≤ a ∧ a ≤ 2) (hb : 1 ≤ b ∧ b ≤ 2) :
    0 ≤ weight a b - 6*b ∧ 3*a ≤ weight a b - 3*b := by
  unfold weight; split_ifs <;> omega

/-- Last column of upper-loss-02 §5 on the first three rotating types. -/
theorem rotating_reserve (p q r : Int) (hp : 1 ≤ p ∧ p ≤ 2) (hq : 1 ≤ q ∧ q ≤ 2)
    (hr : 1 ≤ r ∧ r ≤ 2) :
    3*p ≤ (weight p q - 6*q) + (weight q r - 6*r) + (weight r p - 6*p) := by
  unfold weight; split_ifs <;> omega

theorem chain_two {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 2) :
    0 ≤ deltaTwo w k := by
  obtain ⟨g,hg,ig⟩ := entry_exists hk
  have gm : key g ∈ used w k := Finset.mem_image_of_mem _ hg
  have pos (m) (hm : m ∈ used w k) : 0 ≤ rhoTwo w k m := by
    have H := type_bounds hk hm
    exact (reserve_pos _ _ H.1 H.2).1.trans (rho_two_low hw hk hm)
  have saving : 3 * width (key g) 0 ≤ ∑ m ∈ used w k, rhoTwo w k m := by
    have G := type_bounds hk gm
    by_cases h : multiplicity w k (key g) ≤ 1
    · have e := mul_le_mul_of_nonneg_right h (show 0 ≤ width (key g) 1 by omega)
      have lo := (reserve_pos _ _ G.1 G.2).2
      have S := Finset.single_le_sum pos gm
      change wt (key g) - 3 * _ ≤ _ at S
      change _ ≤ wt (key g) - _ at lo
      omega
    · obtain ⟨d,hd,eq,di⟩ := entry_repeat hw hk hg ig (by omega)
      obtain ⟨y⟩ := scan_origin (mem_members.mp hd).1
      have hi := y.maximal_chain.right
      rw [(mem_members.mp hd).2] at hi
      obtain ⟨b,hb,bi⟩ := member_at hk (i := k.first+1) (by omega) (by omega)
      obtain ⟨c,hc,ci⟩ := member_at hk (i := k.first+2) (by omega) (by omega)
      have bm : key b ∈ used w k := Finset.mem_image_of_mem _ hb
      have cm : key c ∈ used w k := Finset.mem_image_of_mem _ hc
      have gb := different_keys hw hk hg hb (by omega) (by omega)
      have gc := different_keys hw hk hg hc (by omega) (by omega)
      have bc := different_keys hw hk hb hc (by omega) (by omega)
      have sub : {key g, key b, key c} ⊆ used w k := by
        intro m hm; simp only [Finset.mem_insert,Finset.mem_singleton] at hm
        rcases hm with rfl | rfl | rfl <;> assumption
      have S := Finset.sum_le_sum_of_subset_of_nonneg sub (fun m hm _ => pos m hm)
      simp [gb,gc,bc] at S
      have rnk := (chain_data hk).1
      have E := adjacent_width hg hb rnk (by omega)
      have F := adjacent_width hb hc rnk (by omega)
      have K := adjacent_width hc hd rnk (by omega)
      rw [eq] at K
      have R := rotating_reserve _ _ _ G.1 G.2 (type_bounds hk bm).2
      have L₁ := rho_two_low hw hk gm
      have L₂ := rho_two_low hw hk bm
      have L₃ := rho_two_low hw hk cm
      simp only [wt,E,F,← K] at L₁ L₂ L₃
      omega
  have B := two_base hk hg ig
  simp only [rhoTwo,Finset.sum_sub_distrib,← Finset.mul_sum] at saving
  dsimp only [deltaTwo]; omega

end ZiminF34.L3
