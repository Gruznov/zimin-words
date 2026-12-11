import ZiminF35.L4.Costs

namespace ZiminF35.L4
open L3

def prem (m : Mark) := premium (width m 0) (width m 1) (width m 2)
def residual (w : List Letter) (k : ChainId) (m : Mark) :=
  wt m - 4 * (multiplicity w k m * width m 1)
def delta (w : List Letter) (k : ChainId) :=
  (∑ m ∈ used w k, wt m) - 4 * chainPay w k

theorem premium_pos (a b c : Int) : 1 ≤ premium a b c := by unfold premium; split_ifs <;> decide

theorem singleton_reserve {a b c : Int} (ha : 1 ≤ a ∧ a ≤ 2) (hb : 1 ≤ b ∧ b ≤ 2)
    (hc : 1 ≤ c ∧ c ≤ 2) : 4*a ≤ 4*b + premium a b c := by unfold premium; split_ifs <;> omega

/-- All sixteen cyclic width assignments, in lexicographic coordinates. -/
theorem cyclic_reserve {a b c d : Int} (ha : 1 ≤ a ∧ a ≤ 2) (hb : 1 ≤ b ∧ b ≤ 2)
    (hc : 1 ≤ c ∧ c ≤ 2) (hd : 1 ≤ d ∧ d ≤ 2) :
    4 * max (max a b) (max c d) ≤ premium a b c + premium b c d + premium c d a + premium d a b := by
  rcases (show a = 1 ∨ a = 2 by omega) with rfl|rfl <;>
    rcases (show b = 1 ∨ b = 2 by omega) with rfl|rfl <;>
    rcases (show c = 1 ∨ c = 2 by omega) with rfl|rfl <;>
    rcases (show d = 1 ∨ d = 2 by omega) with rfl|rfl <;> decide

theorem residual_lower {w k} (hw : Free 3 w) (hk : k ∈ chains w 3) {m} (hm : m ∈ used w k) :
    prem m ≤ residual w k m := by
  have B := width_bounds (used_legal hk hm) (i:=1) (by decide)
  have L := mul_le_mul_of_nonneg_right (mult_le hw k m) (show 0 ≤ width m 1 by omega)
  unfold residual wt prem; omega

theorem adjacent_widths {w k a b} (ha : a ∈ members w k) (hb : b ∈ members w k)
    (rank : k.rank = 3) (i : b.runId = a.runId+1) :
    width (key b) 0 = width (key a) 1 ∧ width (key b) 1 = width (key a) 2 := by
  obtain ⟨x⟩ := scan_origin (mem_members.mp ha).1
  obtain ⟨y⟩ := scan_origin (mem_members.mp hb).1
  have shift := shift_window x y ((mem_members.mp hb).2.trans (mem_members.mp ha).2.symm) i
  have len := (member_rank ha).trans rank
  match hx : a.internal with
  | [u,v,t] =>
    rw [hx] at shift
    have H := (List.cons.inj shift).2
    simp [width,key,block,hx,H]
  | [] | [_] | [_,_] | _ :: _ :: _ :: _ :: _ => simp [hx] at len

private theorem delta_lower {w k g} (hk : k ∈ chains w 3) (hg : g ∈ members w k)
    (ig : g.runId = k.first) :
    (∑ m ∈ used w k, residual w k m) - 4*width (key g) 0 ≤ delta w k := by
  have B := entry_bound hk hg
  have E := pay_split hk hg ig
  change pay g - width (key g) 1 ≤ width (key g) 0 at B
  change chainPay w k = (∑ m ∈ used w k, multiplicity w k m * width m 1) + (pay g - width (key g) 1) at E
  unfold delta residual
  rw [Finset.sum_sub_distrib,← Finset.mul_sum]
  omega

theorem chain_reserve {w k g} (hw : Free 3 w) (hk : k ∈ chains w 3) (hg : g ∈ members w k)
    (ig : g.runId = k.first) :
    let F : Int := (used w k).card
    (multiplicity w k (key g) ≤ 1 → 0 ≤ delta w k ∧ F ≤ delta w k + 1) ∧
    (1 < multiplicity w k (key g) → 0 ≤ delta w k ∧ F ≤ delta w k + 4) := by
  dsimp only
  have gm : key g ∈ used w k := Finset.mem_image_of_mem _ hg
  have legal := used_legal hk gm
  have A := width_bounds legal (i:=0) (by decide)
  have B := width_bounds legal (i:=1) (by decide)
  have C := width_bounds legal (i:=2) (by decide)
  have pos (m) (hm : m ∈ used w k) : 0 ≤ residual w k m - 1 := by
    have e := residual_lower hw hk hm
    have p : 1 ≤ prem m := premium_pos ..
    omega
  have total : (∑ m ∈ used w k, (residual w k m - 1)) =
      (∑ m ∈ used w k, residual w k m) - ((used w k).card : Int) := by simp [Finset.sum_sub_distrib]
  have budget := delta_lower hk hg ig
  constructor
  · intro single
    have mult : multiplicity w k (key g) = 1 := le_antisymm single (mult_pos gm)
    have S := Finset.single_le_sum pos gm
    rw [total] at S
    have R : 4*width (key g) 0 ≤ residual w k (key g) := by
      have P := singleton_reserve A B C
      unfold residual wt; rw [mult,one_mul]; omega
    have F := Finset.card_pos.mpr (show (used w k).Nonempty from ⟨_,gm⟩)
    constructor <;> omega
  · intro rep
    obtain ⟨z,hz,eq,zi⟩ := entry_repeat hw hk hg ig rep
    obtain ⟨o⟩ := scan_origin (mem_members.mp hz).1
    have last := o.maximal_chain.right
    rw [(mem_members.mp hz).2] at last
    obtain ⟨b,hb,bi⟩ := member_at hk (i:=k.first+1) (by omega) (by omega)
    obtain ⟨c,hc,ci⟩ := member_at hk (i:=k.first+2) (by omega) (by omega)
    obtain ⟨d,hd,di⟩ := member_at hk (i:=k.first+3) (by omega) (by omega)
    have bm : key b ∈ used w k := Finset.mem_image_of_mem _ hb
    have cm : key c ∈ used w k := Finset.mem_image_of_mem _ hc
    have dm : key d ∈ used w k := Finset.mem_image_of_mem _ hd
    have gb := different_keys hw hk hg hb (by omega) (by omega)
    have gc := different_keys hw hk hg hc (by omega) (by omega)
    have gd := different_keys hw hk hg hd (by omega) (by omega)
    have bc := different_keys hw hk hb hc (by omega) (by omega)
    have bd := different_keys hw hk hb hd (by omega) (by omega)
    have cd := different_keys hw hk hc hd (by omega) (by omega)
    have sub : {key g,key b,key c,key d} ⊆ used w k := by
      intro m hm
      simp only [Finset.mem_insert,Finset.mem_singleton] at hm
      rcases hm with rfl|rfl|rfl|rfl <;> assumption
    have S := Finset.sum_le_sum_of_subset_of_nonneg sub (fun m hm _ => pos m hm)
    rw [total] at S
    simp [gb,gc,gd,bc,bd,cd] at S
    have rank := (chain_data hk).1
    obtain ⟨b0,b1⟩ := adjacent_widths hg hb rank (by omega)
    obtain ⟨c0,c1⟩ := adjacent_widths hb hc rank (by omega)
    obtain ⟨d0,d1⟩ := adjacent_widths hc hd rank (by omega)
    obtain ⟨z0,z1⟩ := adjacent_widths hd hz rank (by omega)
    rw [eq] at z0 z1
    have P := cyclic_reserve A B C (width_bounds (used_legal hk bm) (i:=2) (by decide))
    have cover : 4 * width (key g) 0 ≤ prem (key g) + prem (key b) + prem (key c) + prem (key d) := by
      unfold prem
      have wrap : width (key c) 2 = width (key g) 0 := d1.symm.trans z0.symm
      simp only [b0,b1,c0,c1,d0,d1,wrap,← z1]
      omega
    have Lg := residual_lower hw hk gm; have Lb := residual_lower hw hk bm
    have Lc := residual_lower hw hk cm; have Ld := residual_lower hw hk dm
    have F := period_le_distinct (m:=key g) hw hk rep
    constructor <;> omega

end ZiminF35.L4
