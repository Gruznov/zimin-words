import ZiminF37.L7.Table

/-!
# L7 · Coverage on an arbitrary six-tuple

Encode the six lengths in forward order. Omitting position j leaves the
five lengths following j cyclically. The checked table covers every adjacent
pair, including the last and first positions.
-/

namespace ZiminF37.L7

/-- An arbitrary period of six lengths, indexed from zero. -/
def cyclic6 (a b c d e f : Int) (i : Nat) : Int :=
  match i % 6 with
  | 0 => a
  | 1 => b
  | 2 => c
  | 3 => d
  | 4 => e
  | _ => f

/-- The two nested finite checks give the bound at any position of any code. -/
theorem vertex_cover_at {n i : Nat} (hn : n < 64) (hi : i < 6) :
    6 * (vertex n i + vertex n (i+1)) ≤ ((List.range 6).map (projection n)).sum := by
  have H := List.all_eq_true.mp vertices n (List.mem_range.mpr hn)
  unfold vertexOK at H
  exact of_decide_eq_true (List.all_eq_true.mp H i (List.mem_range.mpr hi))

variable {a b c d e f : Int}
  (ha : 1 ≤ a ∧ a ≤ 2) (hb : 1 ≤ b ∧ b ≤ 2) (hc : 1 ≤ c ∧ c ≤ 2)
  (hd : 1 ≤ d ∧ d ≤ 2) (he : 1 ≤ e ∧ e ≤ 2) (hf : 1 ≤ f ∧ f ≤ 2)

include ha hb hc hd he hf

/-- Every legal period has a code in the range checked by the kernel. -/
theorem vertex_code :
    ∃ n < 64, ∀ i, (vertex n i : Int) = cyclic6 a b c d e f i := by
  let n := (32*(a-1) + 16*(b-1) + 8*(c-1) + 4*(d-1) + 2*(e-1) + (f-1)).toNat
  refine ⟨n, by unfold n; omega, ?_⟩
  intro i
  have h : i % 6 < 6 := Nat.mod_lt _ (by decide)
  unfold cyclic6 vertex digit
  generalize i % 6 = t at *
  have ht : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 ∨ t = 5 := by omega
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl <;>
    norm_num [Nat.shiftRight_eq_div_pow] <;> unfold n <;> omega

/-- Six forward projections cover six times any cyclically adjacent sum. -/
theorem vertex_cover_adjacent {i : Nat} (hi : i < 6) :
    6 * (cyclic6 a b c d e f i + cyclic6 a b c d e f (i+1)) ≤
      bonus5 a b c d e + bonus5 b c d e f + bonus5 c d e f a +
      bonus5 d e f a b + bonus5 e f a b c + bonus5 f a b c d := by
  obtain ⟨n, hn, H⟩ := vertex_code ha hb hc hd he hf
  have P (j : Nat) : (projection n j : Int) =
      bonus5 (cyclic6 a b c d e f (j+1)) (cyclic6 a b c d e f (j+2))
        (cyclic6 a b c d e f (j+3)) (cyclic6 a b c d e f (j+4)) (cyclic6 a b c d e f (j+5)) := by
    simp only [← H, bonus5, Int.toNat_natCast]
    rfl
  have E := Int.ofNat_le.mpr (vertex_cover_at hn hi)
  rw [show List.range 6 = [0,1,2,3,4,5] by rfl] at E
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero,
    Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, P, H] at E
  change _ ≤ bonus5 b c d e f + (bonus5 c d e f a + (bonus5 d e f a b +
    (bonus5 e f a b c + (bonus5 f a b c d + bonus5 a b c d e)))) at E
  exact E.trans_eq (by ac_rfl)

/-- The adjacent pair b,c at the endpoints of a fully doubled twelve-return chain. -/
theorem vertex_cover :
    6 * (b + c) ≤ bonus5 a b c d e + bonus5 b c d e f + bonus5 c d e f a +
      bonus5 d e f a b + bonus5 e f a b c + bonus5 f a b c d :=
  vertex_cover_adjacent ha hb hc hd he hf (i := 1) (by decide)

end ZiminF37.L7
