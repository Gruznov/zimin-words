import ZiminF34.L4.Finite0
import ZiminF34.L4.Finite1
import ZiminF34.L4.Finite2

namespace ZiminF34.L4

private theorem root_pass (s : Phase) (f x : Bool) : verify 9 ⟨s,f,x,[]⟩ = true := by
  match s,f,x with
  | 0, false, false => exact root_0_false_false
  | 0, false, true => exact root_0_false_true
  | 0, true, false => exact root_0_true_false
  | 0, true, true => exact root_0_true_true
  | 1, false, false => exact root_1_false_false
  | 1, false, true => exact root_1_false_true
  | 1, true, false => exact root_1_true_false
  | 1, true, true => exact root_1_true_true
  | 2, false, false => exact root_2_false_false
  | 2, false, true => exact root_2_false_true
  | 2, true, false => exact root_2_true_false
  | 2, true, true => exact root_2_true_true

theorem classified (C : Chain) (h : Valid C) :
    4 ≤ delta C ∨ ∃ i : Fin 9, shape i = profile C := by
  obtain ⟨s,f,x,ts⟩ := C
  have H := verify_sound 9 _ (root_pass s f x) ts h
  simpa [within,withinTable] using H

theorem chain_budget (C : Chain) (h : Valid C) : 0 ≤ delta C := by
  rcases classified C h with hi | ⟨i,e⟩
  · omega
  · have H : ∀ i, 0 ≤ (shape i).debt := by decide +kernel
    simpa [e,profile] using H i

theorem weights_total : (∑ m : Token, weight m) = 132 := by decide +kernel
theorem weights_min : ∀ m : Token, 7 ≤ weight m := by decide +kernel

theorem family_balance (F : Finset Chain) (h : FamilyOK F) :
    3 * loss F = (∑ C ∈ F, delta C) + ∑ m ∈ Finset.univ \ F.biUnion labels, weight m := by
  have e := Finset.sum_sdiff (f := weight) (Finset.subset_univ (F.biUnion labels))
  rw [weights_total,Finset.sum_biUnion h.2] at e
  simp only [loss,delta,Finset.sum_sub_distrib,← Finset.mul_sum]
  omega

theorem low_cover {F : Finset Chain} (h : FamilyOK F) (z : loss F ≤ 1) :
    F.biUnion labels = Finset.univ ∧ (∑ C ∈ F, delta C) = 3 * loss F ∧
    ∀ C ∈ F, 0 ≤ delta C ∧ delta C ≤ 3 := by
  have eq := family_balance F h
  have pos := Finset.sum_nonneg (s := F) (fun C hc => chain_budget C (h.1 C hc))
  have cover : F.biUnion labels = Finset.univ := by
    apply Finset.eq_univ_of_forall
    intro m
    by_contra hm
    have mem : m ∈ Finset.univ \ F.biUnion labels := Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,hm⟩
    have S := Finset.single_le_sum (f := weight) (fun i _ => le_trans (by decide : (0:Int) ≤ 7) (weights_min i)) mem
    have := weights_min m
    omega
  simp [cover] at eq
  refine ⟨cover,eq.symm,fun C hc => ⟨chain_budget C (h.1 C hc),?_⟩⟩
  have s := Finset.single_le_sum (fun D hd => chain_budget D (h.1 D hd)) hc
  omega

private theorem inventory {F : Finset Chain} (h : FamilyOK F) (full : F.biUnion labels = Finset.univ)
    (t : Kind) : (∑ C ∈ F, number C t) = 3 := by
  let v (m : Token) : Nat := if m.2 = t then 1 else 0
  have e := Finset.sum_biUnion (f := v) h.2
  rw [full] at e
  have total : (∑ m : Token, v m) = 3 := by
    rcases t with ⟨a,b⟩; cases a <;> cases b <;> decide +kernel
  rw [total] at e
  simpa only [number,Finset.card_filter] using e.symm

private theorem group_profiles {F : Finset Chain} {code : Chain → Fin 9}
    (correct : ∀ C ∈ F, shape (code C) = profile C)
    {M : Type} [AddCommMonoid M] (v : Profile → M) :
    (∑ C ∈ F, v (profile C)) =
      ∑ i : Fin 9, (F.filter (fun C => code C = i)).card • v (shape i) := by
  have e := Finset.sum_fiberwise_of_maps_to (s := F) (t := Finset.univ) (g := code)
    (fun _ _ => Finset.mem_univ _) (fun C => v (profile C))
  rw [← e]
  apply Finset.sum_congr rfl
  intro i _
  rw [← Finset.sum_const]
  apply Finset.sum_congr rfl
  intro C hc
  obtain ⟨hm,eq⟩ := Finset.mem_filter.mp hc
  rw [← correct C hm,eq]

theorem low_family {F : Finset Chain} (h : FamilyOK F) (z : loss F ≤ 1) :
    (loss F = 0 → ends F = 0) ∧ ends F ≤ 2 := by
  obtain ⟨full,debt,each⟩ := low_cover h z
  classical
  have ex (C : Chain) : ∃ i : Fin 9, C ∈ F → shape i = profile C := by
    by_cases hc : C ∈ F
    · obtain hi | ⟨i,e⟩ := classified C (h.1 C hc)
      · have := (each C hc).2; omega
      · exact ⟨i,fun _ => e⟩
    · exact ⟨0,fun h => (hc h).elim⟩
  let code C := (ex C).choose
  have good : ∀ C ∈ F, shape (code C) = profile C := fun C => (ex C).choose_spec
  let n (i : Fin 9) := (F.filter (fun C => code C = i)).card
  have bins {M : Type} [AddCommMonoid M] (v : Profile → M) :
      (∑ C ∈ F, v (profile C)) = ∑ i : Fin 9, n i • v (shape i) := group_profiles good v
  have a := (bins Profile.n11).symm.trans (inventory h full (false,false))
  have b := (bins Profile.n12).symm.trans (inventory h full (false,true))
  have c := (bins Profile.n21).symm.trans (inventory h full (true,false))
  have d := (bins Profile.n22).symm.trans (inventory h full (true,true))
  have e := (bins Profile.debt).symm.trans debt
  have f := bins Profile.tips
  change ends F = _ at f
  simp [Fin.sum_univ_succ,shape,nsmul_eq_mul] at a b c d e f
  omega

theorem zero_ends (F : Finset Chain) (h : FamilyOK F) (z : loss F = 0) : ends F = 0 :=
  (low_family h (by omega)).1 z

theorem one_ends (F : Finset Chain) (h : FamilyOK F) (z : loss F ≤ 1) : ends F ≤ 2 :=
  (low_family h z).2

end ZiminF34.L4
