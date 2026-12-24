import ZiminF38.L5.Chains

/-!
# L5 · positions, labels and phases inside one maximal chain

Facts about the actual charges of one maximal chain, stated for an arbitrary rank `r`
(`p = r + 1`), so that later stages can reuse them.

* Within a chain, two charges at return indices less than `p` apart carry different concrete labels
  (`different_keys`); a label charged twice is charged at indices exactly `p` apart (from L5
  `key_repeat`).
* If the first label of a chain is charged twice, its second charge is at index `first + p`
  (`entry_repeat`).
* A chain in which some label is charged twice has at least `p` distinct labels
  (`period_le_distinct`): the `p` consecutive indices starting at the earlier charge carry pairwise
  different labels. The repeat may start at any position of the chain.
* Two consecutive returns of one chain read overlapping windows of actual runs: the internal runs
  of the later one are those of the earlier one shifted by one (`shift_window`), so the internal
  lengths satisfy `width (key b) j = width (key a) (j + 1)` (`adjacent_widths`).
-/

namespace ZiminF38.L5
open L3 L4

/-- The concrete labels charged twice in a chain. -/
def doubled (w : List Letter) (k : ChainId) : Finset Mark :=
  (used w k).filter (multiplicity w k · = 2)

/-- Internal lengths of a legal label are one or two. -/
theorem width_bounds {m : Mark} {r i : Nat} (hm : m ∈ marks r) (hi : i < r) :
    1 ≤ width m i ∧ width m i ≤ 2 := by
  obtain ⟨len, short, _⟩ := mem_marks.mp hm
  have fit : i < m.middle.length := by omega
  have e := short _ (List.getElem_mem fit)
  simp only [width, List.getElem?_eq_getElem fit, Option.map_some, Option.getD_some]
  change 1 ≤ (m.middle[i].2 : Int) ∧ (m.middle[i].2 : Int) ≤ 2
  rcases e with e | e <;> rw [e] <;> decide

theorem member_bounds {w : List Letter} {k : ChainId} {a : Charge} (ha : a ∈ members w k) :
    k.first ≤ a.runId ∧ a.runId ≤ k.last := by
  obtain ⟨hs, rfl⟩ := mem_members.mp ha
  obtain ⟨o⟩ := scan_origin hs
  exact ⟨o.maximal_chain.left, o.maximal_chain.right⟩

theorem mem_used {w : List Letter} {k : ChainId} {a : Charge} (ha : a ∈ members w k) :
    key a ∈ used w k :=
  Finset.mem_image_of_mem _ ha

theorem used_nonempty {w : List Letter} {k : ChainId} {r : Nat} (hk : k ∈ chains w r) :
    1 ≤ (used w k).card :=
  Finset.card_pos.mpr ((chain_data hk).2.image key)

/-- A doubled label is charged at two members of the chain. -/
theorem mult_two {w : List Letter} {k : ChainId} {m : Mark} (hm : 1 < multiplicity w k m) :
    ∃ a ∈ members w k, ∃ b ∈ members w k, a ≠ b ∧ key a = m ∧ key b = m := by
  have size : 1 < (fiber (members w k) m).card := by unfold multiplicity at hm; omega
  obtain ⟨a, ha, b, hb, ne⟩ := Finset.one_lt_card.mp size
  obtain ⟨ha, ae⟩ := Finset.mem_filter.mp ha
  obtain ⟨hb, be⟩ := Finset.mem_filter.mp hb
  exact ⟨a, ha, b, hb, ne, ae, be⟩

/-- Charges of one chain less than `p` returns apart carry different labels. -/
theorem different_keys {w : List Letter} (hw : Free 3 w) {k : ChainId} {r : Nat}
    (hk : k ∈ chains w r) {a b : Charge} (ha : a ∈ members w k) (hb : b ∈ members w k)
    (h : a.runId < b.runId) (near : b.runId ≤ a.runId + r) : key a ≠ key b := by
  intro e
  have r₁ := (member_rank ha).trans (chain_data hk).1
  rcases key_repeat hw (mem_members.mp ha).1 (mem_members.mp hb).1 e with eq | ⟨_, eq | eq⟩
  · subst b; omega
  · omega
  · omega

/-- If the first label of a chain is charged twice, the second charge is `p` returns later. -/
theorem entry_repeat {w : List Letter} (hw : Free 3 w) {k : ChainId} {r : Nat}
    (hk : k ∈ chains w r) {g : Charge} (hg : g ∈ members w k) (ig : g.runId = k.first)
    (rep : 1 < multiplicity w k (key g)) :
    ∃ d ∈ members w k, key d = key g ∧ d.runId = k.first + r + 1 := by
  obtain ⟨a, ha, b, hb, ne, ea, eb⟩ := mult_two rep
  have rank := (member_rank hg).trans (chain_data hk).1
  -- one of the two charges is not `g`
  obtain ⟨d, hd, ed, dg⟩ : ∃ d ∈ members w k, key d = key g ∧ d ≠ g := by
    by_cases e : a = g
    · exact ⟨b, hb, eb, fun h => ne (e.trans h.symm)⟩
    · exact ⟨a, ha, ea, e⟩
  have lo := (member_bounds hd).1
  rcases key_repeat hw (mem_members.mp hg).1 (mem_members.mp hd).1 ed.symm with e | ⟨_, h | h⟩
  · exact (dg e.symm).elim
  · exact ⟨d, hd, ed, by omega⟩
  · omega

/-- A chain with a doubled label has at least `p = r + 1` distinct labels. -/
theorem period_le_distinct {w : List Letter} (hw : Free 3 w) {k : ChainId} {r : Nat}
    (hk : k ∈ chains w r) {m : Mark} (rep : 1 < multiplicity w k m) :
    r + 1 ≤ (used w k).card := by
  classical
  obtain ⟨a, ha, b, hb, ne, ae, be⟩ := mult_two rep
  have ra := (member_rank ha).trans (chain_data hk).1
  have xa := member_bounds ha
  have yb := member_bounds hb
  -- the earlier of the two charges starts `p` consecutive returns of the chain
  obtain ⟨s, lo, room⟩ : ∃ s, k.first ≤ s ∧ s + r + 1 ≤ k.last := by
    rcases key_repeat hw (mem_members.mp ha).1 (mem_members.mp hb).1 (ae.trans be.symm) with
      eq | ⟨_, eq | eq⟩
    · exact (ne eq).elim
    · exact ⟨a.runId, xa.1, by omega⟩
    · have rb := (member_rank hb).trans (chain_data hk).1
      exact ⟨b.runId, yb.1, by omega⟩
  have pick (i : Fin (r + 1)) : ∃ c ∈ members w k, c.runId = s + i.val :=
    member_at hk (by omega) (by have := i.isLt; omega)
  choose c mem idx using pick
  let f (i : Fin (r + 1)) : ↥(used w k) := ⟨key (c i), mem_used (mem i)⟩
  have inj : Function.Injective f := by
    intro i j e
    have eq : key (c i) = key (c j) := congrArg Subtype.val e
    have ei := idx i
    have ej := idx j
    have bi := i.isLt
    have bj := j.isLt
    apply Fin.ext
    rcases lt_trichotomy i.val j.val with h | h | h
    · exact (different_keys hw hk (mem i) (mem j) (by omega) (by omega) eq).elim
    · exact h
    · exact (different_keys hw hk (mem j) (mem i) (by omega) (by omega) eq.symm).elim
  simpa using Fintype.card_le_of_injective f inj

/-- A doubled label exists exactly when some label is charged more than once. -/
theorem doubled_nonempty {w : List Letter} (hw : Free 3 w) {k : ChainId} :
    (doubled w k).Nonempty ↔ ∃ m ∈ used w k, 1 < multiplicity w k m := by
  constructor
  · rintro ⟨m, hm⟩
    obtain ⟨hm, e⟩ := Finset.mem_filter.mp hm
    exact ⟨m, hm, by omega⟩
  · rintro ⟨m, hm, e⟩
    have := mult_le hw k m
    exact ⟨m, Finset.mem_filter.mpr ⟨hm, by omega⟩⟩

/-- A chain with a doubled label has at least `p` distinct labels. -/
theorem repeat_distinct {w : List Letter} (hw : Free 3 w) {k : ChainId} {r : Nat}
    (hk : k ∈ chains w r) (hD : (doubled w k).Nonempty) : r + 1 ≤ (used w k).card := by
  obtain ⟨m, -, e⟩ := (doubled_nonempty hw).mp hD
  exact period_le_distinct hw hk e

/-- Consecutive returns of one chain: the window of the later one is the window of the earlier one
shifted by one actual run. -/
theorem shift_window {w : List Letter} {a b : Charge} (x : ChargeOrigin w a)
    (y : ChargeOrigin w b) (hc : b.chain = a.chain) (hj : b.runId = a.runId + 1) :
    y.old :: b.internal = a.internal ++ [x.closing] := by
  have len := y.chain_fields.2.symm.trans ((congrArg ChainId.rank hc).trans x.chain_fields.2)
  have ix := x.run_id
  have iy := y.run_id
  have pr : y.pre.length = (x.pre ++ [x.old]).length := by simp; omega
  have eq := x.layout.symm.trans
    ((congrArg (pieceRuns w) (same_piece_index x y hc.symm)).trans y.layout)
  have eq' : (x.pre ++ [x.old]) ++ (a.internal ++ x.closing :: x.post) =
      y.pre ++ (y.old :: (b.internal ++ y.closing :: y.post)) := by
    simpa [List.append_assoc] using eq
  have preEq := congrArg (List.take y.pre.length) eq'
  simp only [pr, List.take_left] at preEq
  rw [← pr, List.take_left] at preEq
  rw [preEq, List.append_right_inj] at eq'
  have eq'' : (a.internal ++ [x.closing]) ++ x.post =
      (y.old :: b.internal) ++ (y.closing :: y.post) := by simpa [List.append_assoc] using eq'
  have n : (a.internal ++ [x.closing]).length = (y.old :: b.internal).length := by simp [len]
  have take := congrArg (List.take (y.old :: b.internal).length) eq''.symm
  rw [List.take_left, ← n, List.take_left] at take
  exact take

/-- Consecutive returns of one chain of rank `r`: the internal lengths shift by one. -/
theorem adjacent_widths {w : List Letter} {k : ChainId} {a b : Charge} (ha : a ∈ members w k)
    (hb : b ∈ members w k) (hi : b.runId = a.runId + 1) {j : Nat} (hj : j + 1 < k.rank) :
    width (key b) j = width (key a) (j + 1) := by
  obtain ⟨x⟩ := scan_origin (mem_members.mp ha).1
  obtain ⟨y⟩ := scan_origin (mem_members.mp hb).1
  have shift := shift_window x y ((mem_members.mp hb).2.trans (mem_members.mp ha).2.symm) hi
  have len : j + 1 < a.internal.length := by
    have := member_rank ha
    omega
  have e : b.internal[j]? = a.internal[j + 1]? := by
    have h := congrArg (fun l => l[j + 1]?) shift
    simp only [List.getElem?_cons_succ] at h
    rw [h, List.getElem?_append_left len]
  rw [width_key, width_key, e]

end ZiminF38.L5
