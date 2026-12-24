import ZiminF38.L6.Track

/-! # L6 · matching at distance seven, without assumptions on run widths -/
namespace ZiminF38.L6
open L3 L4 L5

def Twice (w : List Letter) (k : ChainId) : Prop :=
  ∀ m ∈ used w k, multiplicity w k m = 2

namespace Track
variable {w : List Letter} {k : ChainId} (t : Track w k)

theorem partner (two : Twice w k) {i : Nat} (hi : i < span k) :
    ∃ j < span k, i ≠ j ∧ t.mark i = t.mark j := by
  have high : 1 < multiplicity w k (t.mark i) := by
    rw [two _ (t.used_at hi)]; decide
  obtain ⟨a, ha, b, hb, ne, ea, eb⟩ := mult_two high
  obtain ⟨p, hp, rfl⟩ := t.covers ha
  obtain ⟨q, hq, rfl⟩ := t.covers hb
  by_cases e : i = p
  · exact ⟨q,hq,fun h => ne (congrArg t.step (e.symm.trans h)),eb.symm⟩
  · exact ⟨p,hp,e,ea.symm⟩

theorem first_pairs (hw : Free 3 w) (two : Twice w k) {i : Nat} (hi : i < 7)
    (room : i < span k) : i + 7 < span k ∧ t.mark i = t.mark (i+7) := by
  obtain ⟨j,hj,ne,eq⟩ := t.partner two room
  have sep := t.separation hw room hj eq
  have p : j = i+7 := by omega
  exact ⟨by omega, p ▸ eq⟩

include t in
theorem double_count (two : Twice w k) :
    (span k : Int) = 2 * ((used w k).card : Int) := by
  rw [t.count_visits]
  have e : (∑ m ∈ used w k, multiplicity w k m) = ∑ _m ∈ used w k, (2:Int) :=
    Finset.sum_congr rfl two
  rw [e]
  simp [mul_comm]

/- At the right boundary of a hypothetical partial block, i must
pair backwards. Its partner has already paired with i-14. -/
include t in
theorem classify (hw : Free 3 w) (two : Twice w k) :
    span k = 14 ∨ 28 ≤ span k := by
  have room := (t.first_pairs hw two (i := 0) (by decide) t.pos_span).1
  have low := (t.first_pairs hw two (i := 6) (by decide) (by omega)).1
  by_cases big : 28 ≤ span k
  · exact Or.inr big
  left
  by_contra ne
  let i := max 14 (span k - 7)
  have bd : 14 ≤ i ∧ i ≤ 20 ∧ i < span k ∧ span k ≤ i + 7 := by unfold i; omega
  obtain ⟨j,hj,d,e⟩ := t.partner two bd.2.2.1
  have sep := t.separation hw bd.2.2.1 hj e
  have back : j = i-7 := by omega
  have early := t.first_pairs hw two (i := i-14) (by omega) (by omega)
  rw [show i - 14 + 7 = j by omega] at early
  have third := t.separation hw (i := i-14) (by omega) bd.2.2.1 (early.2.trans e.symm)
  omega

theorem used_first_seven (hw : Free 3 w) (two : Twice w k) (n : span k = 14) :
    used w k = (Finset.range 7).image t.mark := by
  ext m
  constructor
  · intro hm
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hm
    obtain ⟨i, hi, rfl⟩ := t.covers ha
    by_cases small : i < 7
    · exact Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr small, rfl⟩
    · have eq := (t.first_pairs hw two (i := i-7) (by omega) (by omega)).2
      rw [show i-7+7=i by omega] at eq
      exact Finset.mem_image.mpr ⟨i-7, Finset.mem_range.mpr (by omega), eq⟩
  · intro hm
    obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hm
    exact t.used_at (by have := Finset.mem_range.mp hi; omega)

theorem sum_first_seven (hw : Free 3 w) (two : Twice w k) (n : span k = 14)
    (f : Mark → Int) : (∑ m ∈ used w k, f m) = ∑ i ∈ Finset.range 7, f (t.mark i) := by
  rw [t.used_first_seven hw two n]
  apply Finset.sum_image
  intro i hi j hj eq
  have a := Finset.mem_range.mp hi
  have b := Finset.mem_range.mp hj
  have sep := t.separation hw (i := i) (j := j) (by omega) (by omega) eq
  omega

end Track
end ZiminF38.L6
