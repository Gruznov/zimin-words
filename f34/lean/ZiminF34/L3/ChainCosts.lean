import ZiminF34.L3.Accounting
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Int

namespace ZiminF34.L3
open L2

def multiplicity (w : List Letter) (k : ChainId) (m : Mark) : Int :=
  (fiber (members w k) m).card

theorem mult_le {w} (hw : Free 3 w) (k : ChainId) (m : Mark) :
    multiplicity w k m ≤ 2 := by
  unfold multiplicity
  exact_mod_cast fiber_bound hw (Finset.filter_subset _ (actual w) : members w k ⊆ actual w) m

theorem entry_repeat {w} (hw : Free 3 w) {k r} (hk : k ∈ chains w r) {g}
    (hg : g ∈ members w k) (ig : g.runId = k.first) (rep : 1 < multiplicity w k (key g)) :
    ∃ d ∈ members w k, key d = key g ∧ d.runId = k.first+r+1 := by
  unfold multiplicity at rep
  have large : 1 < (fiber (members w k) (key g)).card := by exact_mod_cast rep
  obtain ⟨d,hd,ne⟩ : ∃ d ∈ fiber (members w k) (key g), d ≠ g := by
    by_contra hn
    have H (a) (ha : a ∈ fiber (members w k) (key g)) : a = g :=
      Classical.byContradiction fun ne => hn ⟨a,ha,ne⟩
    exact (Nat.not_le_of_lt large) (Finset.card_le_one.mpr (fun x hx y hy => (H x hx).trans (H y hy).symm))
  obtain ⟨hd,eq⟩ := Finset.mem_filter.mp hd
  have hd' := mem_members.mp hd
  have hg' := mem_members.mp hg
  have rank := (member_rank hg).trans (chain_data hk).1
  obtain ⟨z⟩ := scan_origin hd'.1
  have lo := z.maximal_chain.left
  rw [hd'.2] at lo
  rcases key_repeat hw hg'.1 hd'.1 eq.symm with e | ⟨_,h|h⟩
  · exact (ne e.symm).elim
  · exact ⟨d,hd,eq,by omega⟩
  · omega

theorem different_keys {w} (hw : Free 3 w) {a b k r} (hk : k ∈ chains w r)
    (ha : a ∈ members w k) (hb : b ∈ members w k)
    (h : a.runId < b.runId) (near : b.runId ≤ a.runId+r) : key a ≠ key b := by
  intro e
  have r₁ := (member_rank ha).trans (chain_data hk).1
  rcases key_repeat hw (mem_members.mp ha).1 (mem_members.mp hb).1 e with eq | ⟨_,eq|eq⟩
  · subst b; omega
  · omega
  · omega

theorem adjacent_width {w k} {a b} (ha : a ∈ members w k) (hb : b ∈ members w k)
    (rank : k.rank = 2) (i : b.runId = a.runId+1) : width (key b) 0 = width (key a) 1 := by
  obtain ⟨x⟩ := scan_origin (mem_members.mp ha).1
  obtain ⟨y⟩ := scan_origin (mem_members.mp hb).1
  have shift := shift_window x y ((mem_members.mp hb).2.trans (mem_members.mp ha).2.symm) i
  have len := (member_rank ha).trans rank
  have e := congrArg (fun rs : List Run => rs[1]?) shift
  match hx : a.internal with
  | [u,v] =>
    simp [hx] at e
    simp [width,key,block,hx,List.getElem?_map,e]
  | [] | [_] | _ :: _ :: _ :: _ => simp [hx] at len

private theorem chain_base {w : List Letter} {k : ChainId} {g : Charge} (hg : g ∈ members w k)
    (f : Mark → Int) (extra : Int)
    (h : ∀ a ∈ members w k, pay a ≤ f (key a) + if a = g then extra else 0) :
    chainPay w k ≤ (∑ m ∈ used w k, multiplicity w k m * f m) + extra := by
  have le := Finset.sum_le_sum h
  rw [Finset.sum_add_distrib,Finset.sum_ite_eq',if_pos hg, group_const] at le
  exact le

theorem one_base {w k} (hk : k ∈ chains w 1) {g} (hg : g ∈ members w k) (ig : g.runId = k.first) :
    chainPay w k ≤ (∑ m ∈ used w k, multiplicity w k m * width m 0) + 4 := by
  apply chain_base hg (fun m => width m 0) 4
  intro a ha
  have H := price_one (mem_members.mp ha).1 ((member_rank ha).trans (chain_data hk).1)
  split
  · simpa [beta,add_comm] using H.2.2.1
  · rename_i hne
    have ne : a.runId ≠ a.chain.first := by
      intro e
      exact hne (eq_at_index (mem_members.mp ha).1 (mem_members.mp hg).1
        ((mem_members.mp ha).2.trans (mem_members.mp hg).2.symm) (by rwa [(mem_members.mp ha).2,← ig] at e))
    rw [H.2.2.2 ne]; omega

theorem two_base {w k} (hk : k ∈ chains w 2) {g} (hg : g ∈ members w k) (ig : g.runId = k.first) :
    chainPay w k ≤ (∑ m ∈ used w k, multiplicity w k m * width m 1) + width (key g) 0 := by
  apply chain_base hg (fun m => width m 1) (width (key g) 0)
  intro a ha
  have H := price_two (mem_members.mp ha).1 ((member_rank ha).trans (chain_data hk).1)
  by_cases e : a = g
  · subst a; simp only [if_pos rfl]; rw [H.2.2.2.1]; by_cases u : g.before.length = 4 <;> simp [u] <;> omega
  · have ne : a.runId ≠ a.chain.first := by
      intro h
      exact e (eq_at_index (mem_members.mp ha).1 (mem_members.mp hg).1
        ((mem_members.mp ha).2.trans (mem_members.mp hg).2.symm) (by rwa [(mem_members.mp ha).2,← ig] at h))
    rw [if_neg e,H.2.2.2.1,H.2.2.2.2 ne]; simp

def rhoOne (w : List Letter) (k : ChainId) (m : Mark) := beta m - multiplicity w k m * width m 0
def rhoTwo (w : List Letter) (k : ChainId) (m : Mark) := wt m - 3 * (multiplicity w k m * width m 1)
def deltaOne (w : List Letter) (k : ChainId) := (∑ m ∈ used w k, beta m) - chainPay w k
def deltaTwo (w : List Letter) (k : ChainId) := (∑ m ∈ used w k, wt m) - 3 * chainPay w k

theorem rho_one_low {w k} (hw : Free 3 w) (hk : k ∈ chains w 1) {m} (hm : m ∈ used w k) :
    2 ≤ rhoOne w k m := by
  obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hm
  have H := (price_one (mem_members.mp ha).1 ((member_rank ha).trans (chain_data hk).1)).1
  have le := mul_le_mul_of_nonneg_right (mult_le hw k (key a)) (show 0 ≤ width (key a) 0 by omega)
  dsimp only [rhoOne,beta]; omega

theorem chain_one {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 1) :
    0 ≤ deltaOne w k := by
  obtain ⟨g,hg,ig⟩ := entry_exists hk
  have gm : key g ∈ used w k := Finset.mem_image_of_mem _ hg
  have pos (m) (hm : m ∈ used w k) : 0 ≤ rhoOne w k m := le_trans (by decide : (0:Int) ≤ 2) (rho_one_low hw hk hm)
  have saving : 4 ≤ ∑ m ∈ used w k, rhoOne w k m := by
    by_cases h : multiplicity w k (key g) ≤ 1
    · have lo := (price_one (mem_members.mp hg).1 ((member_rank hg).trans (chain_data hk).1)).1.1
      have e := mul_le_mul_of_nonneg_right h (show 0 ≤ width (key g) 0 by omega)
      have := Finset.single_le_sum pos gm
      dsimp only [rhoOne,beta] at this ⊢
      omega
    · obtain ⟨d,hd,_,di⟩ := entry_repeat hw hk hg ig (by omega)
      obtain ⟨y⟩ := scan_origin (mem_members.mp hd).1
      have hi := y.maximal_chain.right
      rw [(mem_members.mp hd).2] at hi
      obtain ⟨b,hb,bi⟩ := member_at hk (i := k.first+1) (by omega) (by omega)
      have bm : key b ∈ used w k := Finset.mem_image_of_mem _ hb
      have ne := different_keys hw hk hg hb (by omega) (by omega)
      have sub : {key g, key b} ⊆ used w k := by intro m hm; simp only [Finset.mem_insert,Finset.mem_singleton] at hm; rcases hm with rfl | rfl <;> assumption
      have S := Finset.sum_le_sum_of_subset_of_nonneg sub (fun m hm _ => pos m hm)
      simp [ne] at S
      have := rho_one_low hw hk gm
      have := rho_one_low hw hk bm
      omega
  have B := one_base hk hg ig
  simp only [rhoOne,Finset.sum_sub_distrib] at saving
  dsimp only [deltaOne]; omega

end ZiminF34.L3
