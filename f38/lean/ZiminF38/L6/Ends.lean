import ZiminF38.L6.Track
import ZiminF38.L6.Table

/-! # L6 · telescoping the ordered visits before forgetting multiplicity -/
namespace ZiminF38.L6
open L3 L4 L5

def B (m : Mark) : Int := width m 1 + width m 2 + width m 3
def C (m : Mark) : Int := width m 2 + width m 3 + width m 4

theorem beta_eq (m : Mark) : beta 6 m = B m + C m := rfl
theorem alpha_eq (m : Mark) : alpha 6 m = C m := rfl

variable {w : List Letter} {k : ChainId}

theorem valid_used {r : Nat} (hk : k ∈ chains w r) {m : Mark} (hm : m ∈ used w k) :
    Valid r (width m) := fun _ hi => width_bounds (used_legal hk hm) hi

theorem bounds (hk : k ∈ chains w 6) {m : Mark} (hm : m ∈ used w k) :
    3 ≤ B m ∧ B m ≤ 6 ∧ 3 ≤ C m ∧ C m ≤ 6 ∧ 6 ≤ beta 6 m := by
  have v := valid_used hk hm
  have a := v 1 (by decide)
  have b := v 2 (by decide)
  have c := v 3 (by decide)
  have d := v 4 (by decide)
  rw [beta_eq]
  unfold B C
  omega

namespace Track
variable (t : Track w k)

theorem shift_B {i : Nat} (hi : i+1 < span k) :
    B (t.mark (i+1)) = C (t.mark i) := by
  unfold B C
  rw [t.shift hi (j := 1) (by decide), t.shift hi (j := 2) (by decide),
      t.shift hi (j := 3) (by decide)]

theorem telescope :
    (∑ i ∈ Finset.range (span k), B (t.mark i)) + C (t.mark (span k - 1)) =
    (∑ i ∈ Finset.range (span k), C (t.mark i)) + B (t.mark 0) := by
  have len := t.pos_span
  generalize he : span k = n
  cases n with
  | zero => omega
  | succ n =>
    rw [Finset.sum_range_succ' (fun i => B (t.mark i)),
        Finset.sum_range_succ (fun i => C (t.mark i)), Nat.add_sub_cancel]
    have eq : (∑ i ∈ Finset.range n, B (t.mark (i+1))) =
        ∑ i ∈ Finset.range n, C (t.mark i) := by
      exact Finset.sum_congr rfl fun i hi => t.shift_B (by
        have := Finset.mem_range.mp hi
        omega)
    rw [eq]
    omega

theorem pay_le :
    chainPay w k ≤ B (t.mark 0) + ∑ i ∈ Finset.range (span k), C (t.mark i) := by
  have e : (t.step 0).runId = k.first := t.pos 0 t.pos_span
  have h := chain_le_split t.chain (t.mem 0 t.pos_span) e
  rw [← t.grouped (alpha 6)] at h
  change chainPay w k ≤ (∑ i ∈ Finset.range (span k), C (t.mark i)) +
    (B (t.mark 0) + C (t.mark 0) - C (t.mark 0)) at h
  omega

def ends : Int := B (t.mark 0) + C (t.mark (span k - 1))

theorem ends_le : t.ends ≤ 12 := by
  have b := bounds t.chain (t.used_at t.pos_span)
  have c := bounds t.chain (t.used_at (i := span k - 1) (by have := t.pos_span; omega))
  unfold ends
  omega

theorem pay_twice :
    2 * chainPay w k ≤ (∑ m ∈ used w k, multiplicity w k m * beta 6 m) + t.ends := by
  rw [← t.grouped (beta 6)]
  simp only [beta_eq, Finset.sum_add_distrib, ends]
  have := t.pay_le
  have := t.telescope
  omega

end Track
end ZiminF38.L6
