import ZiminF37.L4.Sums
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# L4 · payments of chains and multiplicities of concrete labels

`members w k` are the actual charges of the maximal chain `k`, `used w k` their concrete labels,
`chainPay w k` the sum of their payments. Two actual charges with the same label are equal or lie
in one chain at return indices `p` apart (`key_repeat`, from L3); hence every concrete label is
charged at most twice (`fiber_bound`, `mult_le`) and distinct chains use disjoint labels
(`used_unique`). The payment of a chain is `Σ_{m used} mult(m) α(m)` plus the excess of its entry
over `α` (`pay_split`), which lies between `0` and `β − α` (`entry_bound`).
-/

namespace ZiminF37.L4
open L3

/-- The actual charges of one maximal chain. -/
def members (w : List Letter) (k : ChainId) : Finset Charge := (actual w).filter (·.chain = k)

/-- The concrete labels used by one chain. -/
def used (w : List Letter) (k : ChainId) : Finset Mark := (members w k).image key

/-- The total payment of one chain. -/
def chainPay (w : List Letter) (k : ChainId) : Int := ∑ a ∈ members w k, pay a

/-- The maximal chains of rank `r`. -/
def chains (w : List Letter) (r : Nat) : Finset ChainId := (row w r).image Charge.chain

/-- The charges of a set with a given concrete label. -/
def fiber (s : Finset Charge) (m : Mark) : Finset Charge := s.filter (key · = m)

/-- The number of actual charges of a concrete label. -/
def count (w : List Letter) (m : Mark) : Nat := (fiber (actual w) m).card

/-- The number of charges of a concrete label in one chain. -/
def multiplicity (w : List Letter) (k : ChainId) (m : Mark) : Int := (fiber (members w k) m).card

@[simp] theorem mem_members {w : List Letter} {k : ChainId} {a : Charge} :
    a ∈ members w k ↔ a ∈ scan w ∧ a.chain = k := by
  simp [members]

theorem chain_data {w : List Letter} {k : ChainId} {r : Nat} (hk : k ∈ chains w r) :
    k.rank = r ∧ (members w k).Nonempty := by
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hk
  obtain ⟨ha, hr⟩ := mem_row.mp ha
  exact ⟨(chain_fields ha).2.trans hr, a, mem_members.mpr ⟨ha, rfl⟩⟩

theorem member_rank {w : List Letter} {k : ChainId} {a : Charge} (ha : a ∈ members w k) :
    a.internal.length = k.rank := by
  obtain ⟨hscan, rfl⟩ := mem_members.mp ha
  exact (chain_fields hscan).2.symm

theorem same_piece_index {w : List Letter} {a b : Charge} (x : ChargeOrigin w a)
    (y : ChargeOrigin w b) (hc : a.chain = b.chain) : x.piece = y.piece := by
  have hp := x.chain_fields.1.symm.trans ((congrArg ChainId.pieceId hc).trans y.chain_fields.1)
  have e := x.piece_at
  rw [hp, y.piece_at] at e
  exact (Option.some.inj e).symm

/-- Within a chain a charge is determined by its closing run index. -/
theorem eq_at_index {w : List Letter} {a b : Charge} (ha : a ∈ scan w) (hb : b ∈ scan w)
    (hc : a.chain = b.chain) (hi : a.runId = b.runId) : a = b := by
  obtain ⟨x⟩ := scan_origin ha
  obtain ⟨y⟩ := scan_origin hb
  have step := x.step_at
  rw [same_piece_index x y hc, hi, y.step_at] at step
  have eq := congrArg Step.closing (Option.some.inj step)
  apply charge_eq_of_finalPos ha hb
  rw [x.final_eq, y.final_eq, show x.closing = y.closing from eq.symm]

/-- Every index of a maximal chain carries an actual charge of that chain. -/
theorem chain_at {w : List Letter} {a : Charge} (ha : a ∈ scan w) {j : Nat}
    (lo : a.chain.first ≤ j) (hi : j ≤ a.chain.last) :
    ∃ b ∈ scan w, b.chain = a.chain ∧ b.runId = j := by
  obtain ⟨x⟩ := scan_origin ha
  have H := x.maximal_chain
  obtain ⟨s, hs, rank⟩ := H.members j lo hi
  have smem := List.mem_of_getElem? hs
  have sid : s.runId = j := (step_index hs).1
  cases he : s.transition with
  | first | newLetter => have := x.rank_bounds; simp [Step.rank, he] at rank; omega
  | ret old mid =>
    have len : mid.length = a.internal.length := by simpa [Step.rank, he] using rank
    obtain ⟨b, hb, pid, rid, _, midEq, _⟩ := every_return_charged x.piece_at smem he
    have pos := rid.trans sid
    obtain ⟨y⟩ := scan_origin hb
    have eqJ : y.piece = x.piece := by
      have e := y.piece_at
      rw [pid, x.piece_at] at e
      exact (Option.some.inj e).symm
    have K := y.maximal_chain
    rw [eqJ, midEq, len, pos] at K
    have both := K.unique ⟨lo, hi, H.members, H.before, H.after⟩
    have rankEq := y.chain_fields.2.trans
      ((congrArg List.length midEq).trans (len.trans x.chain_fields.2.symm))
    have pEq := y.chain_fields.1.trans (pid.trans x.chain_fields.1.symm)
    exact ⟨b, hb, ChainId.ext_fields pEq rankEq both.1 both.2, pos⟩

theorem member_at {w : List Letter} {k : ChainId} {r : Nat} (hk : k ∈ chains w r) {i : Nat}
    (hl : k.first ≤ i) (hu : i ≤ k.last) : ∃ a ∈ members w k, a.runId = i := by
  obtain ⟨a, ha⟩ := (chain_data hk).2
  obtain ⟨hscan, rfl⟩ := mem_members.mp ha
  obtain ⟨b, hb, hc, hi⟩ := chain_at hscan hl hu
  exact ⟨b, mem_members.mpr ⟨hb, hc⟩, hi⟩

/-- Every chain has an actual entry charge, at its first index. -/
theorem entry_exists {w : List Letter} {k : ChainId} {r : Nat} (hk : k ∈ chains w r) :
    ∃ a ∈ members w k, a.runId = k.first := by
  obtain ⟨a, ha⟩ := (chain_data hk).2
  obtain ⟨ha, e⟩ := mem_members.mp ha
  obtain ⟨x⟩ := scan_origin ha
  exact member_at hk (by rfl) (e ▸ le_trans x.maximal_chain.left x.maximal_chain.right)

/-- Two actual charges with one concrete label are equal or `p` returns apart in one chain. -/
theorem key_repeat {w : List Letter} (hw : Free 3 w) {a b : Charge} (ha : a ∈ scan w)
    (hb : b ∈ scan w) (hm : key a = key b) :
    a = b ∨ (a.chain = b.chain ∧ (b.runId = a.runId + a.internal.length + 1 ∨
                                      a.runId = b.runId + b.internal.length + 1)) := by
  have eq := (spell_key ha).symm.trans ((congrArg Mark.spell hm).trans (spell_key hb))
  rcases lt_trichotomy a.start b.start with h | h | h
  · have H := repeat_chain hw ha hb h eq
    exact Or.inr ⟨H.1, Or.inl H.2.2.1⟩
  · exact Or.inl (charge_eq_of_label_start ha hb eq h)
  · have H := repeat_chain hw hb ha h eq.symm
    exact Or.inr ⟨H.1.symm, Or.inr H.2.2.1⟩

theorem used_legal {w : List Letter} {k : ChainId} {r : Nat} (hk : k ∈ chains w r) {m : Mark}
    (hm : m ∈ used w k) : m ∈ marks r := by
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hm
  simpa only [member_rank ha, (chain_data hk).1] using key_mem (mem_members.mp ha).1

/-- Distinct chains use disjoint sets of concrete labels. -/
theorem used_unique {w : List Letter} (hw : Free 3 w) {k l : ChainId} {m : Mark}
    (hk : m ∈ used w k) (hl : m ∈ used w l) : k = l := by
  obtain ⟨a, ha, h₁⟩ := Finset.mem_image.mp hk
  obtain ⟨b, hb, h₂⟩ := Finset.mem_image.mp hl
  obtain ⟨hscan, rfl⟩ := mem_members.mp ha
  obtain ⟨hscanB, rfl⟩ := mem_members.mp hb
  rcases key_repeat hw hscan hscanB (h₁.trans h₂.symm) with rfl | h
  · rfl
  · exact h.1

/-- At most two actual charges carry one concrete label. -/
theorem fiber_bound {w : List Letter} (hw : Free 3 w) {s : Finset Charge} (hs : s ⊆ actual w)
    (m : Mark) : (fiber s m).card ≤ 2 := by
  let f := (scan w).filter fun a => a.label == m.spell
  have sub : fiber s m ⊆ f.toFinset := by
    intro a ha
    obtain ⟨ha, hm⟩ := Finset.mem_filter.mp ha
    have H := mem_actual.mp (hs ha)
    apply List.mem_toFinset.mpr
    exact List.mem_filter.mpr ⟨H, beq_iff_eq.mpr ((spell_key H).symm.trans (congrArg Mark.spell hm))⟩
  exact (Finset.card_le_card sub).trans
    ((List.toFinset_card_le f).trans (charges_of_label_le_two hw _))

/-- The number of actual charges of a legal label equals the number of charges spelling it. -/
theorem count_literal (w : List Letter) {m : Mark} {r : Nat} (hm : m ∈ marks r) :
    count w m = ((scan w).filter fun a => a.label == m.spell).length := by
  let xs := (scan w).filter fun a => a.label == m.spell
  have same : fiber (actual w) m = xs.toFinset := by
    ext a
    simp only [xs, List.mem_toFinset, List.mem_filter, beq_iff_eq, fiber, Finset.mem_filter,
      mem_actual]
    refine ⟨fun h => ⟨h.1, (spell_key h.1).symm.trans (congrArg Mark.spell h.2)⟩, ?_⟩
    exact fun h => ⟨h.1, legal_spell_injective (key_mem h.1) hm ((spell_key h.1).trans h.2)⟩
  unfold count
  rw [same]
  exact List.toFinset_card_of_nodup ((scan_nodup w).filter _)

theorem group_const (s : Finset Charge) (f : Mark → Int) :
    (∑ a ∈ s, f (key a)) = ∑ m ∈ s.image key, ((fiber s m).card : Int) * f m := by
  have h := Finset.sum_fiberwise_of_maps_to (s := s) (t := s.image key)
    (g := key) (fun a ha => Finset.mem_image_of_mem _ ha) (fun a => f (key a))
  rw [← h]
  apply Finset.sum_congr rfl
  intro m _
  calc
    _ = ∑ _a ∈ fiber s m, f m := Finset.sum_congr rfl fun a ha =>
      congrArg f (Finset.mem_filter.mp ha).2
    _ = _ := by simp

/-- `P_r` is the sum of the payments of the chains of rank `r`. -/
theorem sum_chains {w : List Letter} {r : Nat} : (∑ k ∈ chains w r, chainPay w k) = rowPay w r := by
  have h := Finset.sum_fiberwise_of_maps_to (s := row w r) (t := chains w r) (g := Charge.chain)
    (fun _ ha => Finset.mem_image_of_mem _ ha) pay
  unfold rowPay
  rw [← h]
  apply Finset.sum_congr rfl
  intro k hk
  unfold chainPay
  congr 1
  ext a
  simp only [mem_members, Finset.mem_filter, mem_row]
  constructor
  · intro hm
    exact ⟨⟨hm.1, (member_rank (mem_members.mpr hm)).trans (chain_data hk).1⟩, hm.2⟩
  · exact fun h => ⟨h.1.1, h.2⟩

theorem mult_le {w : List Letter} (hw : Free 3 w) (k : ChainId) (m : Mark) :
    multiplicity w k m ≤ 2 := by
  unfold multiplicity
  exact_mod_cast fiber_bound hw (Finset.filter_subset _ (actual w) : members w k ⊆ actual w) m

theorem mult_pos {w : List Letter} {k : ChainId} {m : Mark} (hm : m ∈ used w k) :
    1 ≤ multiplicity w k m := by
  obtain ⟨a, ha, e⟩ := Finset.mem_image.mp hm
  have pos := Finset.card_pos.mpr (show (fiber (members w k) m).Nonempty from
    ⟨a, Finset.mem_filter.mpr ⟨ha, e⟩⟩)
  unfold multiplicity; omega

/-- A chain has at most twice as many returns as distinct labels. -/
theorem returns_le_twice_distinct {w : List Letter} (hw : Free 3 w) (k : ChainId) :
    (members w k).card ≤ 2 * (used w k).card := by
  have e := Finset.card_eq_sum_card_image key (members w k)
  change _ = ∑ m ∈ used w k, (fiber (members w k) m).card at e
  have h := Finset.sum_le_sum (s := used w k) (fun m _ =>
    fiber_bound hw (Finset.filter_subset _ _ : members w k ⊆ actual w) m)
  rw [e]
  simpa [Nat.mul_comm] using h

/-- The payment of a chain: every return pays `α` of its label, and the entry `g` adds
`pay g − α`. -/
theorem pay_split {w : List Letter} {r : Nat} {k : ChainId} {g : Charge} (hk : k ∈ chains w r)
    (hg : g ∈ members w k) (ig : g.runId = k.first) :
    chainPay w k = (∑ m ∈ used w k, multiplicity w k m * alpha r m) +
      (pay g - alpha r (key g)) := by
  have eq (a : Charge) (ha : a ∈ members w k) :
      pay a = alpha r (key a) + if a = g then pay g - alpha r (key g) else 0 := by
    by_cases h : a = g
    · simp [h]
    · have ne : a.runId ≠ a.chain.first := by
        intro e
        exact h (eq_at_index (mem_members.mp ha).1 (mem_members.mp hg).1
          ((mem_members.mp ha).2.trans (mem_members.mp hg).2.symm)
          (by rwa [(mem_members.mp ha).2, ← ig] at e))
      have p := pay_of_ne_first (mem_members.mp ha).1 ne
      rw [(member_rank ha).trans (chain_data hk).1] at p
      simp [h, p]
  have e := Finset.sum_congr rfl eq
  rw [Finset.sum_add_distrib, Finset.sum_ite_eq', if_pos hg, group_const] at e
  exact e

end ZiminF37.L4
