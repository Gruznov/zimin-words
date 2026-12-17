import ZiminF37.L6.Final

/-!
# L7 · Rigidity of short fully doubled chains

Read each charge at its zero-based index in the physical chain. By the
repeat theorem for free words, the only other occurrence of a rank-five
label is exactly six positions away. If every label occurs twice, each
of the first six returns is paired to the right. At length 14 the only candidate
partner of index 12 is already paired with index 0.
-/

namespace ZiminF37.L7
open L3 L4 L6

/-- An equal pair of keys is either the very same return or a repeat at distance six. -/
theorem same_key_indices {w : List Letter} (hw : Free 3 w) {k : ChainId}
    (hk : k ∈ chains w 5) {i j : Nat} (hi : i < countSteps k) (hj : j < countSteps k)
    (eq : key (read w k i) = key (read w k j)) :
    i = j ∨ j = i + 6 ∨ i = j + 6 := by
  obtain ⟨ha, ia⟩ := read_at hk hi
  obtain ⟨hb, ib⟩ := read_at hk hj
  have ra := (member_rank ha).trans (chain_data hk).1
  have rb := (member_rank hb).trans (chain_data hk).1
  rcases key_repeat hw (mem_members.mp ha).1 (mem_members.mp hb).1 eq with e | ⟨_, e⟩
  · rw [e] at ia
    omega
  · omega

/-- Every index in a fully doubled chain has a distinct partner. -/
private theorem partner {w : List Letter} (hw : Free 3 w) {k : ChainId}
    (hk : k ∈ chains w 5) (all2 : ∀ m ∈ used w k, multiplicity w k m = 2)
    {i : Nat} (hi : i < countSteps k) :
    ∃ j < countSteps k, key (read w k i) = key (read w k j) ∧ (j = i + 6 ∨ i = j + 6) := by
  have rep := all2 _ (L5.mem_used (read_at hk hi).1)
  obtain ⟨a, ha, b, hb, ne, ea, eb⟩ := L5.mult_two (lt_of_lt_of_eq (by decide : (1 : Int) < 2) rep.symm)
  obtain ⟨d, hd, ed, diff⟩ :
      ∃ d ∈ members w k, key d = key (read w k i) ∧ d ≠ read w k i := by
    by_cases h : a = read w k i
    · exact ⟨b, hb, eb, fun e => ne (h.trans e.symm)⟩
    · exact ⟨a, ha, ea, h⟩
  obtain ⟨hj, -, lookup⟩ := member_index hk hd
  have eq := ed.symm.trans (congrArg key lookup.symm)
  refine ⟨_, hj, eq, ?_⟩
  apply (same_key_indices hw hk hi hj eq).resolve_left
  intro e
  exact diff (lookup.symm.trans (congrArg (read w k) e.symm))

/-- Indices 0 through 5 can only be paired to the right. -/
theorem first_six_pairs {w : List Letter} (hw : Free 3 w) {k : ChainId}
    (hk : k ∈ chains w 5) (all2 : ∀ m ∈ used w k, multiplicity w k m = 2)
    (room : 6 ≤ countSteps k) (i : Nat) (hi : i < 6) :
    key (read w k i) = key (read w k (i+6)) := by
  obtain ⟨j, -, eq, hj⟩ := partner hw hk all2 (i := i) (by omega)
  rwa [show i + 6 = j by omega]

/-- At length 14, index 12 would have to repeat index 6, which already repeats index 0. -/
theorem not_fourteen {w : List Letter} (hw : Free 3 w) {k : ChainId}
    (hk : k ∈ chains w 5) (all2 : ∀ m ∈ used w k, multiplicity w k m = 2) :
    countSteps k ≠ 14 := by
  intro hn
  have first := first_six_pairs hw hk all2 (by omega) 0 (by decide)
  obtain ⟨j, hj, eq, gap⟩ := partner hw hk all2 (i := 12) (by omega)
  have mid : j = 0 + 6 := by omega
  rw [mid] at eq
  have := same_key_indices hw hk (by omega) (by omega) (first.trans eq.symm)
  omega

/-- Count actual returns by their fibers over the distinct labels. -/
theorem count_doubled {w : List Letter} {k : ChainId} (hk : k ∈ chains w 5)
    (all2 : ∀ m ∈ used w k, multiplicity w k m = 2) :
    countSteps k = 2 * (used w k).card := by
  have h := Finset.card_eq_sum_card_image key (members w k)
  change _ = ∑ m ∈ used w k, (fiber (members w k) m).card at h
  rw [← member_count hk, h]
  calc
    _ = ∑ _m ∈ used w k, (2 : Nat) := by
      apply Finset.sum_congr rfl
      intro m hm
      have e := all2 m hm
      unfold multiplicity at e
      omega
    _ = 2 * (used w k).card := by simp [Nat.mul_comm]

/-- Below eight distinct labels, full doubling forces precisely two identical
blocks of six returns with pairwise distinct labels in the first block. -/
theorem small_doubled {w : List Letter} (hw : Free 3 w) {k : ChainId} (hk : k ∈ chains w 5)
    (all2 : ∀ m ∈ used w k, multiplicity w k m = 2) (small : (used w k).card < 8) :
    countSteps k = 12 ∧ (∀ i < 6, key (read w k i) = key (read w k (i+6))) ∧
      Set.InjOn (fun i => key (read w k i)) (↑(Finset.range 6) : Set Nat) := by
  have rep := all2 _ (L5.mem_used (first_mem hk).1)
  have low := L5.period_le_distinct hw hk (lt_of_lt_of_eq (by decide : (1 : Int) < 2) rep.symm)
  have count := count_doubled hk all2
  have skip := not_fourteen hw hk all2
  have hn : countSteps k = 12 := by omega
  refine ⟨hn, first_six_pairs hw hk all2 (by omega), ?_⟩
  intro i hi j hj eq
  have bi : i < 6 := Finset.mem_range.mp hi
  have bj : j < 6 := Finset.mem_range.mp hj
  have := same_key_indices hw hk (i := i) (j := j) (by omega) (by omega) eq
  omega

end ZiminF37.L7
