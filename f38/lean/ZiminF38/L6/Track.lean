import ZiminF38.L5.Final

/-! # L6 · ordered returns of a physical rank-six chain -/
namespace ZiminF38.L6
open L3 L4 L5

def span (k : ChainId) : Nat := k.last + 1 - k.first

/-- Only indices i < span k are used. No periodicity is part of this structure. -/
structure Track (w : List Letter) (k : ChainId) where
  chain : k ∈ chains w 6
  step : Nat → Charge
  mem : ∀ i, i < span k → step i ∈ members w k
  pos : ∀ i, i < span k → (step i).runId = k.first + i

variable {w : List Letter} {k : ChainId}

theorem track_exists (hk : k ∈ chains w 6) : Nonempty (Track w k) := by
  obtain ⟨g, hg, _⟩ := entry_exists hk
  have pick (i : Nat) : ∃ a : Charge,
      i < span k → a ∈ members w k ∧ a.runId = k.first + i := by
    by_cases hi : i < span k
    · obtain ⟨a, ha, e⟩ := member_at hk (i := k.first+i) (by omega)
        (by unfold span at hi; omega)
      exact ⟨a, fun _ => ⟨ha,e⟩⟩
    · exact ⟨g, fun h => (hi h).elim⟩
  choose s hs using pick
  exact ⟨hk, s, fun i h => (hs i h).1, fun i h => (hs i h).2⟩

namespace Track
variable (t : Track w k)

def mark (i : Nat) : Mark := key (t.step i)

include t in
theorem pos_span : 0 < span k := by
  obtain ⟨a, h⟩ := (chain_data t.chain).2
  have := member_bounds h
  unfold span
  omega

theorem used_at {i : Nat} (hi : i < span k) : t.mark i ∈ used w k :=
  mem_used (t.mem i hi)


theorem covers {a : Charge} (ha : a ∈ members w k) :
    ∃ i < span k, t.step i = a := by
  have bd := member_bounds ha
  let i := a.runId - k.first
  have hi : i < span k := by unfold span i; omega
  have hm := mem_members.mp (t.mem i hi)
  have he := t.pos i hi
  exact ⟨i, hi, eq_at_index hm.1 (mem_members.mp ha).1
    (hm.2.trans (mem_members.mp ha).2.symm) (by unfold i at *; omega)⟩

theorem index_sum (f : Charge → Int) :
    ∑ i ∈ Finset.range (span k), f (t.step i) = ∑ a ∈ members w k, f a := by
  apply Finset.sum_bij (fun i _ => t.step i)
  · exact fun i hi => t.mem i (Finset.mem_range.mp hi)
  · intro i hi j hj eq
    have e := congrArg Charge.runId eq
    rw [t.pos i (Finset.mem_range.mp hi), t.pos j (Finset.mem_range.mp hj)] at e
    omega
  · intro a ha
    obtain ⟨i, hi, eq⟩ := t.covers ha
    exact ⟨i, Finset.mem_range.mpr hi, eq⟩
  · intros; rfl

theorem grouped (f : Mark → Int) :
    (∑ i ∈ Finset.range (span k), f (t.mark i)) =
      ∑ m ∈ used w k, multiplicity w k m * f m :=
  (t.index_sum (fun a => f (key a))).trans (group_const _ f)

include t in
theorem count_visits : (span k : Int) = ∑ m ∈ used w k, multiplicity w k m := by
  simpa using t.grouped (fun _ => 1)

theorem shift {i j : Nat} (hi : i+1 < span k) (hj : j+1 < 6) :
    width (t.mark (i+1)) j = width (t.mark i) (j+1) := by
  apply adjacent_widths (t.mem i (by omega)) (t.mem _ hi)
  · rw [t.pos _ hi, t.pos i (by omega)]; omega
  · rw [(chain_data t.chain).1]; exact hj

theorem separation (hw : Free 3 w) {i j : Nat} (hi : i < span k) (hj : j < span k)
    (e : t.mark i = t.mark j) : i = j ∨ i + 7 = j ∨ j + 7 = i := by
  have a := t.mem i hi
  have b := t.mem j hj
  have pi := t.pos i hi
  have pj := t.pos j hj
  have ri := (member_rank a).trans (chain_data t.chain).1
  have rj := (member_rank b).trans (chain_data t.chain).1
  rcases key_repeat hw (mem_members.mp a).1 (mem_members.mp b).1 e with eq|⟨_,h|h⟩
  · rw [eq] at pi; omega
  · omega
  · omega

end Track
end ZiminF38.L6
