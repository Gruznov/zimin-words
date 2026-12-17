import ZiminF37.L7.Table

/-!
# L7 · The full space of rank-five budgets

The checked row number recovers the binary digits of every length type. The
decoder is injective by the index check and then bijective by cardinality.
The L4 product formula accounts separately for the ordered choice of letters.
-/

namespace ZiminF37.L7
open L3 L4 L6

/-- The most significant bit codes the leftmost internal width. -/
def code5 (x : Fin 5 → Bool) : Nat :=
  index (lengthOf (x 0)) (lengthOf (x 1)) (lengthOf (x 2)) (lengthOf (x 3)) (lengthOf (x 4))

def decode5 (n : Fin 32) (i : Fin 5) : Bool := decide (digit n 5 i = 2)

theorem length_decode5 (n : Fin 32) (i : Fin 5) :
    lengthOf (decode5 n i) = digit n 5 i := by
  have E : digit n 5 i = 1 ∨ digit n 5 i = 2 := by unfold digit; omega
  rcases E with h | h <;> simp [lengthOf, decode5, h]

theorem row_spec5 (n : Fin 32) :
    index (digit n 5 0) (digit n 5 1) (digit n 5 2) (digit n 5 3) (digit n 5 4) = n.val ∧
    3 ≤ G (digit n 5 0) (digit n 5 1) (digit n 5 2) (digit n 5 3) (digit n 5 4) := by
  have H := List.all_eq_true.mp rows.2 n.val (List.mem_range.mpr n.isLt)
  unfold rowOK at H
  exact of_decide_eq_true H

theorem code5_decode (n : Fin 32) : code5 (decode5 n) = n.val := by
  simp only [code5, length_decode5]
  exact (row_spec5 n).1

theorem decode5_bijective : Function.Bijective decode5 := by
  refine (Fintype.bijective_iff_injective_and_card _).mpr ⟨?_, by simp [Fintype.card_fun]⟩
  intro i j h
  apply Fin.ext
  rw [← code5_decode i, h, code5_decode]

theorem code5_complete (x : Fin 5 → Bool) : ∃ n : Fin 32, code5 x = n.val ∧ decode5 n = x := by
  obtain ⟨n, rfl⟩ := decode5_bijective.2 x
  exact ⟨n, code5_decode n, rfl⟩

private theorem decoded_width5 (p : Fin (5 + 1) ↪ Letter) (n : Fin 32) (i : Nat) (hi : i < 5) :
    width (toMark (r := 5) (p, decode5 n)) i = (digit n 5 i : Int) :=
  (width_toMark (r := 5) (p, decode5 n) ⟨i, hi⟩).trans
    (congrArg (fun t : Nat => (t : Int)) (length_decode5 n ⟨i, hi⟩))

private theorem decoded_premium5 (p : Fin (5 + 1) ↪ Letter) (n : Fin 32) :
    premium (toMark (r := 5) (p, decode5 n)) =
      (G (digit n 5 0) (digit n 5 1) (digit n 5 2) (digit n 5 3) (digit n 5 4) : Int) := by
  unfold premium bonus5
  rw [decoded_width5 p n 0 (by decide), decoded_width5 p n 1 (by decide),
      decoded_width5 p n 2 (by decide), decoded_width5 p n 3 (by decide),
      decoded_width5 p n 4 (by decide)]
  simp only [Int.toNat_natCast]

theorem premium_min {m : Mark} (hm : m ∈ marks 5) : 3 ≤ premium m := by
  obtain ⟨⟨p, x⟩, -, rfl⟩ := Finset.mem_map.mp hm
  obtain ⟨n, rfl⟩ := decode5_bijective.2 x
  change 3 ≤ premium (toMark (r := 5) (p, decode5 n))
  rw [decoded_premium5]
  exact_mod_cast (row_spec5 n).2

theorem phase_min {m : Mark} (hm : m ∈ marks 5) : 12 ≤ phaseWeight m := by
  have b := L5.width_bounds hm (i := 1) (by decide)
  have c := L5.width_bounds hm (i := 2) (by decide)
  have d := L5.width_bounds hm (i := 3) (by decide)
  unfold phaseWeight
  omega

/-- Every legal label receives the exact table entry for its five lengths. -/
theorem budget_toMark (x : Space 5) : budget (toMark x) = (payment (code5 x.2) : Int) := by
  obtain ⟨p,x⟩ := x
  obtain ⟨n, rfl⟩ := decode5_bijective.2 x
  change budget (toMark (r := 5) (p, decode5 n)) = (payment (code5 (decode5 n)) : Int)
  unfold budget phaseWeight
  rw [code5_decode, decoded_premium5, decoded_width5 p n 1 (by decide),
      decoded_width5 p n 2 (by decide), decoded_width5 p n 3 (by decide)]
  simp only [payment, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat]
  ring

/-- The sum per ordered choice of six distinct letters, still scaled by six. -/
theorem budget_types : (∑ x : Fin 5 → Bool, (payment (code5 x) : Int)) = 1272 := by
  rw [← (Equiv.ofBijective decode5 decode5_bijective).sum_comp
       (fun x => (payment (code5 x) : Int))]
  change (∑ n : Fin 32, (payment (code5 (decode5 n)) : Int)) = 1272
  simp only [code5_decode]
  have E : Finset.range 32 = (List.range 32).toFinset := by ext; simp
  rw [← Nat.cast_sum, Fin.sum_univ_eq_sum_range payment 32, E,
    List.sum_toFinset payment List.nodup_range, sumPayment]
  rfl

theorem budget_total : (∑ m ∈ marks 5, budget m) = 5040 * 1272 := by
  rw [sum_marks, Finset.sum_congr rfl (fun x _ => budget_toMark x),
      sum_space_lengths 5 (fun x => (payment (code5 x) : Int)), budget_types]
  rfl

end ZiminF37.L7
