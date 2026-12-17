import ZiminF37.L7.Vertex
import ZiminF37.L7.Doubles

/-!
# L7 · The six projections of a fully doubled chain

The six pairs of five-wide windows imply ten width equalities.
They identify both boundary terms with the same adjacent sum and turn
the first six actual, distinct marks into projections of one period.
All widths and all premiums are taken in the forward reading.
-/

namespace ZiminF37.L7
open L3 L4 L6

variable {w : List Letter} {k : ChainId}

theorem read_width (hk : k ∈ chains w 5) {i j : Nat} (hi : i < countSteps k) (hj : j < 5) :
    width (key (read w k i)) j = strip w k (i+j) := coord_strip hk hi hj

theorem strip_period (hk : k ∈ chains w 5) (hn : countSteps k = 12)
    (pairs : ∀ i < 6, key (read w k i) = key (read w k (i+6))) (t : Nat) (ht : t < 10) :
    strip w k (t+6) = strip w k t := by
  let i := min t 5
  let j := t - i
  have hi : i < 6 := by unfold i; omega
  have hj : j < 5 := by unfold j i; omega
  have ij : i + j = t := by unfold j i; omega
  have E := congrArg (fun m => width m j) (pairs i hi)
  change width (key (read w k i)) j = width (key (read w k (i+6))) j at E
  rw [read_width hk (by omega) hj, read_width hk (by omega) hj,
    ij, show i + 6 + j = t + 6 by omega] at E
  exact E.symm

theorem star_end (hk : k ∈ chains w 5) (hn : countSteps k = 12)
    (period : ∀ t < 10, strip w k (t+6) = strip w k t) :
    endWeight w k = 6 * (strip w k 1 + strip w k 2) := by
  unfold endWeight
  rw [hn, show (12 : Nat) - 1 = 11 by rfl]
  have F := @read_width w k hk 0
  have L := @read_width w k hk 11
  rw [F (j := 1) (by omega) (by decide), F (j := 2) (by omega) (by decide),
      L (j := 2) (by omega) (by decide), L (j := 3) (by omega) (by decide)]
  change 3 * (strip w k 1 + strip w k 2 + strip w k (7+6) + strip w k (8+6)) = _
  rw [period 7 (by decide), period 8 (by decide)]
  change 3 * (strip w k 1 + strip w k 2 + strip w k (1+6) + strip w k (2+6)) = _
  rw [period 1 (by decide), period 2 (by decide)]
  omega

theorem premium_strip (hk : k ∈ chains w 5) {i : Nat} (hi : i < countSteps k) :
    premium (key (read w k i)) = bonus5 (strip w k i) (strip w k (i+1))
      (strip w k (i+2)) (strip w k (i+3)) (strip w k (i+4)) := by
  unfold premium
  rw [read_width hk hi (by decide), read_width hk hi (by decide),
    read_width hk hi (by decide), read_width hk hi (by decide), read_width hk hi (by decide)]
  rfl

theorem strip_legal (hk : k ∈ chains w 5) {i : Nat} (hi : i < countSteps k) :
    1 ≤ strip w k i ∧ strip w k i ≤ 2 := by
  have eq : width (key (read w k i)) 0 = strip w k i := read_width hk hi (by decide)
  rw [← eq]
  exact L5.used_width hk (L5.mem_used (read_at hk hi).1) (by decide)

theorem star_six (hk : k ∈ chains w 5) (hn : countSteps k = 12)
    (period : ∀ t < 10, strip w k (t+6) = strip w k t) :
    endWeight w k ≤ ∑ i ∈ Finset.range 6, premium (key (read w k i)) := by
  have legal (i : Nat) (hi : i < 6) : 1 ≤ strip w k i ∧ strip w k i ≤ 2 :=
    strip_legal hk (i := i) (by omega)
  have P := vertex_cover (legal 0 (by decide)) (legal 1 (by decide)) (legal 2 (by decide))
    (legal 3 (by decide)) (legal 4 (by decide)) (legal 5 (by decide))
  rw [star_end hk hn period]
  rw [Finset.sum_range_succ _ 5, Finset.sum_range_succ _ 4, Finset.sum_range_succ _ 3,
    Finset.sum_range_succ _ 2, Finset.sum_range_succ _ 1, Finset.sum_range_one]
  rw [premium_strip hk (by omega), premium_strip hk (by omega), premium_strip hk (by omega),
    premium_strip hk (by omega), premium_strip hk (by omega), premium_strip hk (by omega)]
  norm_num only
  have h6 : strip w k 6 = strip w k 0 := period 0 (by decide)
  have h7 : strip w k 7 = strip w k 1 := period 1 (by decide)
  have h8 : strip w k 8 = strip w k 2 := period 2 (by decide)
  have h9 : strip w k 9 = strip w k 3 := period 3 (by decide)
  rw [h6, h7, h8, h9]
  exact P

theorem premium_nonneg (m : Mark) : 0 ≤ premium m := Int.ofNat_nonneg _

/-- Count a premium once per distinct forward label, never once per occurrence. -/
theorem small_cover (hw : Free 3 w) (hk : k ∈ chains w 5)
    (all2 : ∀ m ∈ used w k, multiplicity w k m = 2) (small : (used w k).card < 8) :
    endWeight w k ≤ ∑ m ∈ used w k, premium m := by
  obtain ⟨hn, pairs, inj⟩ := small_doubled hw hk all2 small
  have sub : (Finset.range 6).image (fun i => key (read w k i)) ⊆ used w k := by
    intro m hm
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hm
    have := Finset.mem_range.mp hi
    exact L5.mem_used (read_at hk (i := i) (by omega)).1
  refine le_trans (star_six hk hn (strip_period hk hn pairs)) ?_
  have S := Finset.sum_le_sum_of_subset_of_nonneg sub (f := premium) (fun m _ _ => premium_nonneg m)
  rwa [Finset.sum_image inj] at S

end ZiminF37.L7
