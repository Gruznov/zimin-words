import ZiminF34.L5.Widths

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

theorem member_card {w k} (hk : k ∈ chains w 3) : (members w k).card = L4.nReturns k := by
  let f (a : Charge) := a.runId-k.first
  have within {a : Charge} (ha : a ∈ members w k) := L4.member_interval ha
  have onto : (members w k).image f = Finset.range (L4.nReturns k) := by
    ext i
    constructor
    · rintro h
      obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp h
      apply Finset.mem_range.mpr
      have := within ha
      unfold f L4.nReturns; omega
    · intro hi
      obtain ⟨a,ha,ix⟩ := member_offset hk (Finset.mem_range.mp hi)
      exact Finset.mem_image.mpr ⟨a,ha,by simp [f,ix]⟩
  have inj : Set.InjOn f (↑(members w k)) := by
    intro a ha b hb eq
    have := within ha
    have := within hb
    dsimp [f] at eq
    exact eq_at_index (mem_members.mp ha).1 (mem_members.mp hb).1
      ((mem_members.mp ha).2.trans (mem_members.mp hb).2.symm) (by omega)
  simpa [Finset.card_image_of_injOn inj] using congrArg Finset.card onto

theorem order_total (w σ : List Letter) :
    (∑ k ∈ orderChains w σ, L4.nReturns k) = ∑ m ∈ classMarks 3 σ, count w m := by
  let R := byOrder w 3 σ
  have memR {a : Charge} : a ∈ R ↔ a ∈ actual w ∧ key a ∈ classMarks 3 σ := by
    simp only [R,byOrder,classMarks,Finset.mem_filter,mem_row,mem_actual]
    constructor
    · rintro ⟨⟨ha,rank⟩,ord⟩
      exact ⟨ha,rank ▸ key_mem ha,ord⟩
    · rintro ⟨ha,legal,ord⟩
      exact ⟨⟨ha,by simpa [key] using (mem_marks.mp legal).1⟩,ord⟩
  have memC {a : Charge} : a ∈ R ↔ a ∈ actual w ∧ a.chain ∈ orderChains w σ := by
    constructor
    · intro ha
      obtain ⟨rowA,ord⟩ := Finset.mem_filter.mp ha
      obtain ⟨scanA,rank⟩ := mem_row.mp rowA
      have hk : a.chain ∈ chains w 3 := Finset.mem_image_of_mem _ rowA
      exact ⟨mem_actual.mpr scanA,Finset.mem_filter.mpr ⟨hk,
        (chainOrder_eq hk (mem_members.mpr ⟨scanA,rfl⟩)).trans ord⟩⟩
    · rintro ⟨ha,hk⟩
      exact memR.mpr ⟨ha,used_in_order hk (Finset.mem_image_of_mem _ (mem_members.mpr ⟨mem_actual.mp ha,rfl⟩))⟩
  have C := Finset.sum_fiberwise_of_maps_to (s := R) (t := orderChains w σ)
    (g := Charge.chain) (fun _ ha => (memC.mp ha).2) (fun _ => (1:Nat))
  have M := Finset.sum_fiberwise_of_maps_to (s := R) (t := classMarks 3 σ)
    (g := key) (fun _ ha => (memR.mp ha).2) (fun _ => (1:Nat))
  simp at C M
  have totalMarks : (∑ m ∈ classMarks 3 σ, count w m) = R.card := by
    rw [← M]
    apply Finset.sum_congr rfl
    intro m hm
    unfold count fiber
    congr 1
    ext a
    simp only [Finset.mem_filter,memR]
    aesop
  rw [totalMarks]
  refine Eq.trans ?_ C
  apply Finset.sum_congr rfl
  intro k hk
  rw [← member_card (Finset.mem_filter.mp hk).1]
  congr 1
  ext a
  simp only [members,Finset.mem_filter,memC]
  aesop

/-- Count the order directly: 31 double charges and one single charge.
This avoids assuming how many complete blocks the other chains contain. -/
theorem singleton_length {w σ m k} (hw : Free 3 w) (ho : σ ∈ orders)
    (hs : Singleton w σ m) (hk : k ∈ orderChains w σ) (hm : m ∈ used w k) :
    L4.nReturns k % 8 = 7 := by
  classical
  have total := order_total w σ
  have D := Finset.sum_erase_add (classMarks 3 σ) (count w) hs.1
  have left : ∑ q ∈ (classMarks 3 σ).erase m, count w q =
      ((classMarks 3 σ).erase m).card * 2 := by
    calc
      _ = ∑ _q ∈ (classMarks 3 σ).erase m, 2 := Finset.sum_congr rfl fun _ h =>
        hs.2.2 _ (Finset.mem_erase.mp h).2 (Finset.mem_erase.mp h).1
      _ = _ := by simp
  rw [left,Finset.card_erase_of_mem hs.1,finite_budgets.2.2.2.2.2.2.2.1 σ ho,hs.2.1] at D
  have other : 8 ∣ ∑ l ∈ (orderChains w σ).erase k, L4.nReturns l := by
    apply Finset.dvd_sum
    intro l hl
    have H := Finset.mem_erase.mp hl
    exact eight_dvd hw (Finset.mem_filter.mp H.2).1 (singleton_other_doubled hw hs H.2 hm H.1)
  have cut := Finset.sum_erase_add (orderChains w σ) L4.nReturns hk
  omega

theorem singleton_index_unique {w m a b} (hm : count w m = 1)
    (ha : a ∈ scan w) (hb : b ∈ scan w) (ea : key a = m) (eb : key b = m) : a = b := by
  have h : (fiber (actual w) m).card ≤ 1 := Nat.le_of_eq hm
  exact Finset.card_le_one.mp h a (Finset.mem_filter.mpr ⟨mem_actual.mpr ha,ea⟩)
    b (Finset.mem_filter.mpr ⟨mem_actual.mpr hb,eb⟩)

theorem unaffected_pairs {w σ m k a} (hw : Free 3 w) (hs : Singleton w σ m)
    (hk : k ∈ orderChains w σ) (ha : a ∈ members w k) (ea : key a = m)
    {r : Nat} (hr : r < 4) (ne : (a.runId-k.first)%4 ≠ r) :
    ∀ b, 8*b+r < L4.nReturns k → 8*b+r+4 < L4.nReturns k ∧
      markAt w k (8*b+r) = markAt w k (8*b+r+4) := by
  have h := (Finset.mem_filter.mp hk).1
  apply progression_pairs hr (fun _ hi _ hj lt eq => mark_spacing hw h hi hj lt eq)
  intro i hi ri
  apply doubled_partner hw h hi
  intro q hq iq
  apply hs.2.2 _ (used_in_order hk (Finset.mem_image_of_mem _ hq))
  intro e
  have same := singleton_index_unique hs.2.1 (mem_members.mp ha).1 (mem_members.mp hq).1 ea e
  subst q
  exact ne (by omega)

theorem singleton_geometry {w σ m k a} (hw : Free 3 w) (ho : σ ∈ orders)
    (hs : Singleton w σ m) (hk : k ∈ orderChains w σ)
    (ha : a ∈ members w k) (ea : key a = m) :
    L4.nReturns k % 8 = 7 ∧ (a.runId - k.first) % 4 = 3 ∧
    (endWidth w (k,.entry) : Int) = middleWidth m ∧
    (endWidth w (k,.exit) : Int) = middleWidth m := by
  let n := L4.nReturns k
  let i := a.runId-k.first
  have h := (Finset.mem_filter.mp hk).1
  have lengthMod : n % 8 = 7 := singleton_length hw ho hs hk (ea ▸ Finset.mem_image_of_mem _ ha)
  have pos := L4.member_interval ha
  have ix : a.runId = k.first+i := by dsimp [i]; omega
  have inside : i < n := by dsimp [n,i,L4.nReturns]; omega
  have classMod : i%4=3 := by
    by_contra ne
    have H := (unaffected_pairs hw hs hk ha ea (r := 3) (by decide) ne (n/8)
      (by change 8*(n/8)+3 < n; omega)).1
    change 8*(n/8)+3+4 < n at H
    omega
  let B := n/8+1
  have step (b : Nat) (hb : b < B) :
      x w k (8*b+1+4) = x w k (8*b+1) ∧ x w k (8*b+1+8) = x w k (8*b+1+4) := by
    have hi0 : 8*b+0 < n := by dsimp [B] at hb; omega
    have hi2 : 8*b+2 < n := by dsimp [B] at hb; omega
    obtain ⟨j0,p0⟩ := unaffected_pairs hw hs hk ha ea (r := 0) (by decide)
      (by change i%4≠0; omega) b hi0
    obtain ⟨j2,p2⟩ := unaffected_pairs hw hs hk ha ea (r := 2) (by decide)
      (by change i%4≠2; omega) b hi2
    have v0 := (same_widths h hi0 j0 p0 (t := 0) (by decide)).symm
    have v2 := (same_widths h hi2 j2 p2 (t := 2) (by decide)).symm
    constructor
    · convert v0 using 1 <;> congr 1 <;> omega
    · convert v2 using 1 <;> congr 1 <;> omega
  have get (t : Nat) (ht : t%4=1) (le : t ≤ n+2) : x w k t = x w k 1 := by
    have z := propagate step (t/4) (by dsimp [B]; omega)
    convert z using 1 <;> congr 1 <;> omega
  have mid := row_widths h ha ix 1 (by decide)
  rw [ea] at mid
  change middleWidth m = (x w k (i+1+1) : Int) at mid
  rw [get _ (by omega) (by omega)] at mid
  obtain ⟨entry,ex⟩ := end_widths h
  have ex' := ex.trans (get (n+2) (by omega) (by omega))
  exact ⟨lengthMod,classMod,by rw [entry,mid],by rw [ex',mid]⟩

end ZiminF34.L5
