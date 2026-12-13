import ZiminF36.L6.Interval

/-!
# L6 · the returns of a chain in order, in both readings

`read w k i` is the actual charge of chain `k` closing run `k.first + i`; the chain has
`countSteps k = k.last + 1 − k.first` returns, all of them in `members w k` (`member_count`,
`charges_set`). The returns of `opposite w k` are those of `k` in reverse order:
`read w.reverse (opposite w k) j` carries the reflected label of `read w k i` whenever
`i + j + 1 = countSteps k` (`mirror_read`), and the label sequences satisfy
`marksIn w.reverse (opposite w k) = (marksIn w k).reverse.map reflectMark` (`marks_opposite`).

Adapted from `ZiminF35/L5/Reading.lean` (rank three). `member_count` is ported from
`ZiminF35/L4/RealPhase.lean`; it is stated for every rank.
-/

namespace ZiminF36.L6
open L3 L4

/-- The number of returns of a chain. -/
def countSteps (k : ChainId) := k.last + 1 - k.first

/-- A maximal chain has exactly `last + 1 − first` returns. -/
theorem member_count {w k r} (hk : k ∈ chains w r) : (members w k).card = countSteps k := by
  have eq : (members w k).image Charge.runId = Finset.Icc k.first k.last := by
    ext j
    constructor
    · intro h
      obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp h
      obtain ⟨x⟩ := scan_origin (mem_members.mp ha).1
      exact Finset.mem_Icc.mpr ((mem_members.mp ha).2 ▸ ⟨x.maximal_chain.left, x.maximal_chain.right⟩)
    · intro h
      obtain ⟨l, u⟩ := Finset.mem_Icc.mp h
      exact Finset.mem_image.mpr (member_at hk l u)
  have inj : Set.InjOn Charge.runId (members w k) := fun _ ha _ hb e =>
    eq_at_index (mem_members.mp ha).1 (mem_members.mp hb).1
      ((mem_members.mp ha).2.trans (mem_members.mp hb).2.symm) e
  unfold countSteps
  simpa only [Finset.card_image_of_injOn inj, Nat.card_Icc] using congrArg Finset.card eq

theorem opposite_count {w k} (hk : k ∈ chains w 4) : countSteps (opposite w k) = countSteps k := by
  obtain ⟨B1, B2, B3⟩ := chain_bounds hk
  simp only [opposite, countSteps]
  omega

private def blank : Charge := ⟨0, 0, 0, 0, [], [], [], ⟨0, 0, 0, 0⟩⟩

/-- The return of chain `k` at local index `i` (closing run `k.first + i`). -/
def read (w : List Letter) (k : ChainId) (i : Nat) : Charge :=
  ((scan w).find? fun a => a.chain == k && a.runId == k.first + i).getD blank

/-- The returns of a chain in their order. -/
def charges (w : List Letter) (k : ChainId) := (List.range (countSteps k)).map (read w k)

/-- The labels of the returns of a chain in their order. -/
def marksIn (w : List Letter) (k : ChainId) := (charges w k).map key

theorem read_at {w k r} (hk : k ∈ chains w r) {i} (hi : i < countSteps k) :
    read w k i ∈ members w k ∧ (read w k i).runId = k.first + i := by
  obtain ⟨a, ha, ix⟩ := member_at hk (i := k.first + i) (by omega) (by unfold countSteps at hi; omega)
  have pred : (a.chain == k && a.runId == k.first + i) = true := by simp [(mem_members.mp ha).2, ix]
  unfold read
  cases e : (scan w).find? (fun a => a.chain == k && a.runId == k.first + i) with
  | none => exact ((List.find?_eq_none.mp e) a (mem_members.mp ha).1 pred).elim
  | some b =>
    have hb := List.find?_some e
    simp only [Bool.and_eq_true, beq_iff_eq] at hb
    exact ⟨mem_members.mpr ⟨List.mem_of_find?_eq_some e, hb.1⟩, hb.2⟩

theorem read_unique {w k r} (hk : k ∈ chains w r) {a} (ha : a ∈ members w k) {i}
    (hi : i < countSteps k) (ix : a.runId = k.first + i) : read w k i = a := by
  have A := read_at hk hi
  exact eq_at_index (mem_members.mp A.1).1 (mem_members.mp ha).1
    ((mem_members.mp A.1).2.trans (mem_members.mp ha).2.symm) (A.2.trans ix.symm)

/-- Every return of a chain is read at its own local index. -/
theorem member_index {w k r} (hk : k ∈ chains w r) {a} (ha : a ∈ members w k) :
    a.runId - k.first < countSteps k ∧ k.first ≤ a.runId ∧ read w k (a.runId - k.first) = a := by
  obtain ⟨o⟩ := scan_origin (mem_members.mp ha).1
  have L := o.maximal_chain.left; have H := o.maximal_chain.right
  rw [(mem_members.mp ha).2] at L H
  refine ⟨by unfold countSteps; omega, L, read_unique hk ha (by unfold countSteps; omega) (by omega)⟩

@[simp] theorem marksIn_length (w k) : (marksIn w k).length = countSteps k := by
  simp [marksIn, charges]

@[simp] theorem mark_at {w k i} (h : i < (marksIn w k).length) : (marksIn w k)[i] = key (read w k i) := by
  simp [marksIn, charges]

theorem charges_set {w k r} (hk : k ∈ chains w r) : (charges w k).toFinset = members w k := by
  ext a
  simp only [charges, List.mem_toFinset, List.mem_map, List.mem_range]
  constructor
  · rintro ⟨i, hi, rfl⟩; exact (read_at hk hi).1
  · intro ha
    obtain ⟨h₁, -, h₂⟩ := member_index hk ha
    exact ⟨_, h₁, h₂⟩

theorem charges_nodup {w k r} (hk : k ∈ chains w r) : (charges w k).Nodup := by
  apply (Multiset.toFinset_card_eq_card_iff_nodup (m := (charges w k : Multiset Charge))).mp
  change (charges w k).toFinset.card = (charges w k).length
  rw [charges_set hk, member_count hk]
  simp [charges]

theorem marks_set {w k r} (hk : k ∈ chains w r) : (marksIn w k).toFinset = used w k := by
  unfold used; rw [← charges_set hk]; ext; simp [marksIn]

/-- The return at local index `j` of the opposite chain carries the reflected label of the return
at local index `i` of the chain, whenever `i + j + 1` is the number of returns. -/
theorem mirror_read {w k} (hk : k ∈ chains w 4) {i j} (ij : i + j + 1 = countSteps k) :
    key (read w.reverse (opposite w k) j) = reflectMark (key (read w k i)) := by
  have A := read_at hk (i := i) (by omega)
  obtain ⟨b, hb, idx, keyb⟩ := opposite_member hk A.1
  obtain ⟨B1, B2, B3⟩ := chain_bounds hk
  rw [read_unique (opposite_chain hk) hb (by rw [opposite_count hk]; omega)
    (by simp only [opposite]; unfold countSteps at ij; omega)]
  exact keyb

/-- The labels of the opposite chain are the reflected labels in reverse order. -/
theorem marks_opposite {w k} (hk : k ∈ chains w 4) :
    marksIn w.reverse (opposite w k) = (marksIn w k).reverse.map reflectMark := by
  apply List.ext_getElem
  · simp [opposite_count hk]
  · intro j hj hj'
    simp only [List.getElem_map, List.getElem_reverse, mark_at]
    apply mirror_read hk
    simp only [List.length_map, List.length_reverse, marksIn_length] at hj' ⊢
    omega

end ZiminF36.L6
