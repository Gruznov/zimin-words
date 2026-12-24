import ZiminF38.L6.Pairs
import ZiminF38.L6.Ends
import ZiminF38.L6.Cover

/-! # L6 · recover the physical widths in the fourteen-return case

Return i (zero-based) reads x(i+1) through x(i+6). Positions 1–13
are first coordinates of actual windows. The last window supplies
positions 14–19. No length of an unobserved exterior run is inferred.
-/
namespace ZiminF38.L6.Track
open L3 L4 L5
variable {w : List Letter} {k : ChainId} (t : Track w k)

def x (i : Nat) : Int :=
  if i ≤ 13 then width (t.mark (i-1)) 0 else width (t.mark 13) (i-14)

theorem read_x (n : span k = 14) (i j : Nat) (hi : i < 14) (hj : j < 6) :
    width (t.mark i) j = t.x (i+j+1) := by
  induction j generalizing i with
  | zero =>
    by_cases h : i = 13
    · subst i; rfl
    · rw [x, if_pos (by omega), show i+0+1-1=i by omega]
  | succ j ih =>
    by_cases h : i = 13
    · subst i
      rw [x, if_neg (by omega), show 13+j.succ+1-14=j.succ by omega]
    · rw [← t.shift (i := i) (j := j) (by omega) (by omega),
          ih (i+1) (by omega) (by omega), show i+1+j+1=i+j.succ+1 by omega]

/-- Equality only on the twelve justified pairs of internal positions. -/
theorem period_x (hw : Free 3 w) (two : Twice w k) (n : span k = 14)
    (s : Nat) (lo : 1 ≤ s) (hi : s ≤ 12) : t.x s = t.x (s+7) := by
  let i := min 6 (s-1)
  let j := s-1-i
  have bi : i < 7 := by unfold i; omega
  have bj : j < 6 := by unfold j i; omega
  have eq := (t.first_pairs hw two bi (by omega)).2
  calc
    t.x s = width (t.mark i) j := by
      rw [t.read_x n i j (by omega) bj, show i+j+1=s by unfold j i; omega]
    _ = width (t.mark (i+7)) j := by rw [eq]
    _ = t.x (s+7) := by
      rw [t.read_x n (i+7) j (by omega) bj, show i+7+j+1=s+7 by unfold j i; omega]

/-- Omitted coordinate at phase zero is x₇. -/
def lengths (i : Nat) : Int := if i = 0 then t.x 7 else t.x i

theorem lengths_valid (n : span k = 14) : Valid 7 t.lengths := by
  intro i hi
  let j := if i = 0 then 7 else i
  have bd : 1 ≤ j ∧ j ≤ 7 := by unfold j; split <;> omega
  have eq : t.lengths i = t.x j := by unfold lengths j; split <;> rfl
  rw [eq, x, if_pos (by omega)]
  exact valid_used t.chain (t.used_at (by omega)) 0 (by decide)

theorem cycle_x (hw : Free 3 w) (two : Twice w k) (n : span k = 14)
    (s : Nat) (lo : 1 ≤ s) (hi : s ≤ 19) : t.x s = t.lengths (s%7) := by
  by_cases a : s ≤ 7
  · by_cases eq : s = 7
    · subst s; rfl
    · rw [lengths, Nat.mod_eq_of_lt (by omega), if_neg (by omega)]
  have first := t.period_x hw two n (s-7) (by omega) (by omega)
  rw [show s-7+7=s by omega] at first
  rw [← first]
  by_cases b : s ≤ 14
  · unfold lengths
    split <;> congr 1 <;> omega
  · have second := t.period_x hw two n (s-14) (by omega) (by omega)
    rw [show s-14+7=s-7 by omega] at second
    rw [← second, lengths, if_neg (by omega), show s%7=s-14 by omega]

theorem windows (hw : Free 3 w) (two : Twice w k) (n : span k = 14)
    (i j : Nat) (hi : i < 14) (hj : j < 6) :
    width (t.mark i) j = projection t.lengths i j := by
  rw [t.read_x n i j hi hj, t.cycle_x hw two n (i+j+1) (by omega) (by omega)]
  rfl

theorem endpoints (hw : Free 3 w) (two : Twice w k) (n : span k = 14) :
    B (t.mark 0) = t.x 2 + t.x 3 + t.x 4 ∧
    C (t.mark 13) = t.x 2 + t.x 3 + t.x 4 := by
  constructor
  · unfold B
    rw [t.read_x n 0 1 (by decide) (by decide), t.read_x n 0 2 (by decide) (by decide),
        t.read_x n 0 3 (by decide) (by decide)]
  · unfold C
    rw [t.windows hw two n 13 2 (by decide) (by decide),
        t.windows hw two n 13 3 (by decide) (by decide),
        t.windows hw two n 13 4 (by decide) (by decide)]
    rfl

theorem premium_eq (hw : Free 3 w) (two : Twice w k) (n : span k = 14) :
    (∑ m ∈ used w k, premium m) = incident t.lengths := by
  rw [t.sum_first_seven hw two n]
  have e : (∑ i ∈ Finset.range 7, premium (t.mark i)) =
      ∑ i ∈ Finset.range 7, edge t.lengths i := by
    refine Finset.sum_congr rfl fun i hi => congrArg G (code_congr ?_)
    exact fun j hj => t.windows hw two n i j (by have := Finset.mem_range.mp hi; omega) hj
  rw [e]
  simp [Finset.sum_range_succ, incident]

theorem critical (hw : Free 3 w) (two : Twice w k) (n : span k = 14) :
    7 * t.ends ≤ ∑ m ∈ used w k, premium m := by
  obtain ⟨b,c⟩ := t.endpoints hw two n
  rw [t.premium_eq hw two n, ends, n, b, show 14-1 = (13:Nat) by decide, c]
  have h := cover (t.lengths_valid n) 2 (by decide)
  change 14 * (t.x 2 + t.x 3 + t.x 4) ≤ incident t.lengths at h
  omega

end ZiminF38.L6.Track
