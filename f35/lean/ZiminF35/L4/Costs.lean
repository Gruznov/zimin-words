import ZiminF35.L4.Accounting
import ZiminF35.L4.Laws
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Int

namespace ZiminF35.L4
open L3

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

theorem width_bounds {m : Mark} {r i : Nat} (hm : m ∈ marks r) (hi : i < r) :
    1 ≤ width m i ∧ width m i ≤ 2 := by
  obtain ⟨len, short, _⟩ := mem_marks.mp hm
  have fit : i < m.middle.length := by omega
  have e := short _ (List.getElem_mem fit)
  simp only [width, List.getElem?_eq_getElem fit,Option.map_some,Option.getD_some]
  change 1 ≤ (m.middle[i].2 : Int) ∧ (m.middle[i].2 : Int) ≤ 2
  rcases e with e | e <;> rw [e] <;> decide

theorem mult_pos {w k m} (hm : m ∈ used w k) : 1 ≤ multiplicity w k m := by
  obtain ⟨a,ha,e⟩ := Finset.mem_image.mp hm
  have pos := Finset.card_pos.mpr (show (fiber (members w k) m).Nonempty from
    ⟨a,Finset.mem_filter.mpr ⟨ha,e⟩⟩)
  unfold multiplicity; omega

theorem returns_le_twice_distinct {w : List Letter} (hw : Free 3 w) (k : ChainId) :
    (members w k).card ≤ 2 * (used w k).card := by
  have e := Finset.card_eq_sum_card_image key (members w k)
  change _ = ∑ m ∈ used w k, (fiber (members w k) m).card at e
  have h := Finset.sum_le_sum (s := used w k) (fun m _ =>
    fiber_bound hw (Finset.filter_subset _ _ : members w k ⊆ actual w) m)
  rw [e]
  simpa [Nat.mul_comm] using h

theorem pay_split {w r k g} (hk : k ∈ chains w r) (hg : g ∈ members w k)
    (ig : g.runId = k.first) :
    chainPay w k = (∑ m ∈ used w k, multiplicity w k m * alpha r m) +
      (pay g - alpha r (key g)) := by
  have eq (a : Charge) (ha : a ∈ members w k) :
      pay a = alpha r (key a) + if a = g then pay g - alpha r (key g) else 0 := by
    by_cases h : a = g
    · simp [h]
    · have ne : a.runId ≠ a.chain.first := by
        intro e
        exact h (eq_at_index (mem_members.mp ha).1 (mem_members.mp hg).1
          ((mem_members.mp ha).2.trans (mem_members.mp hg).2.symm) (by rwa [(mem_members.mp ha).2,← ig] at e))
      have p := (price_facts (mem_members.mp ha).1).2.2 ne
      rw [(member_rank ha).trans (chain_data hk).1] at p
      simp [h,p]
  have e := Finset.sum_congr rfl eq
  rw [Finset.sum_add_distrib, Finset.sum_ite_eq',if_pos hg, group_const] at e
  exact e

theorem entry_bound {w k r} (hk : k ∈ chains w r) {g} (hg : g ∈ members w k) :
    pay g - alpha r (key g) ≤ bonus r (key g) := by
  have e := (price_facts (mem_members.mp hg).1).2.1
  rw [(member_rank hg).trans (chain_data hk).1] at e
  omega

/-- A repeated mark exposes a complete period of distinct keys, at any position. -/
theorem period_le_distinct {w r k m} (hw : Free 3 w) (hk : k ∈ chains w r)
    (rep : 1 < multiplicity w k m) : r+1 ≤ (used w k).card := by
  classical
  have size : 1 < (fiber (members w k) m).card := by unfold multiplicity at rep; omega
  obtain ⟨a,ha,b,hb,ne⟩ := Finset.one_lt_card.mp size
  obtain ⟨ha,ae⟩ := Finset.mem_filter.mp ha
  obtain ⟨hb,be⟩ := Finset.mem_filter.mp hb
  have ra := (member_rank ha).trans (chain_data hk).1
  have rb := (member_rank hb).trans (chain_data hk).1
  obtain ⟨x⟩ := scan_origin (mem_members.mp ha).1
  obtain ⟨y⟩ := scan_origin (mem_members.mp hb).1
  have xa := x.maximal_chain.left; have xb := x.maximal_chain.right
  have ya := y.maximal_chain.left; have yb := y.maximal_chain.right
  rw [(mem_members.mp ha).2] at xa xb
  rw [(mem_members.mp hb).2] at ya yb
  have room : k.first+r ≤ k.last := by
    rcases key_repeat hw (mem_members.mp ha).1 (mem_members.mp hb).1 (ae.trans be.symm) with eq | ⟨_,eq|eq⟩
    · contradiction
    · omega
    · omega
  have pick (i : Fin (r+1)) : ∃ c ∈ members w k, c.runId = k.first+i.val :=
    member_at hk (by omega) (by have := i.isLt; omega)
  choose c mem idx using pick
  let f (i : Fin (r+1)) : ↥(used w k) := ⟨key (c i), Finset.mem_image_of_mem _ (mem i)⟩
  have inj : Function.Injective f := by
    intro i j e
    have eq : key (c i) = key (c j) := congrArg Subtype.val e
    have ei := idx i; have ej := idx j
    have bi := i.isLt; have bj := j.isLt
    apply Fin.ext
    rcases lt_trichotomy i.val j.val with h|h|h
    · exact (different_keys hw hk (mem i) (mem j) (by omega) (by omega) eq).elim
    · exact h
    · exact (different_keys hw hk (mem j) (mem i) (by omega) (by omega) eq.symm).elim
  simpa using Fintype.card_le_of_injective f inj

end ZiminF35.L4
