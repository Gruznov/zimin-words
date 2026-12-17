import ZiminF37.L6.Payment
import ZiminF37.L5.Final

/-!
# L6 · Sliding widths and the scaled identity

Use the physical order of returns, retaining all occurrences of repeated
marks. The two shifts b → c and c → d telescope separately, leaving both
boundary terms even when the first and last returns coincide.
-/

namespace ZiminF37.L6
open L3 L4

theorem spell_reflect (m : Mark) : (reflectMark m).spell = m.spell.reverse := by
  change m.outer :: (render m.middle.reverse ++ [m.outer]) =
    (m.outer :: (render m.middle ++ [m.outer])).reverse
  simp [render_reverse]

theorem mirror_literal {w k} (hk : k ∈ chains w 5) {a} (ha : a ∈ members w k) :
    (mirrorCharge w k a).label = a.label.reverse := by
  obtain ⟨hb, -, E⟩ := mirror_facts hk ha
  rw [← spell_key (mem_members.mp hb).1, E, spell_reflect, spell_key (mem_members.mp ha).1]

theorem steps_pos {w k} (hk : k ∈ chains w 5) : 0 < countSteps k := by
  obtain ⟨B1, B2, B3⟩ := chain_bounds hk
  unfold countSteps
  omega

/-- Coordinate j of the i-th return, with both indices starting at zero. -/
def coord (w : List Letter) (k : ChainId) (j i : Nat) : Int := width (key (read w k i)) j

theorem coord_next {w k} (hk : k ∈ chains w 5) {i j}
    (hi : i + 1 < countSteps k) (hj : j + 1 < 5) :
    coord w k j (i + 1) = coord w k (j + 1) i := by
  obtain ⟨ha, ra⟩ := read_at hk (i := i) (by omega)
  obtain ⟨hb, rb⟩ := read_at hk hi
  exact L5.adjacent_widths ha hb (by rw [ra, rb, Nat.add_assoc]) (by rw [(chain_data hk).1]; exact hj)

/-- The first four widths followed by the last width of every return.
Only the N+4 positions indexed from 0 to N+3 are used. -/
def strip (w : List Letter) (k : ChainId) (t : Nat) : Int :=
  if t < 4 then coord w k t 0 else coord w k 4 (t - 4)

theorem coord_strip {w k} (hk : k ∈ chains w 5) {i j} (hi : i < countSteps k) (hj : j < 5) :
    coord w k j i = strip w k (i + j) := by
  induction i generalizing j with
  | zero =>
    by_cases h : j < 4
    · simp [strip, h]
    · have : j = 4 := by omega
      simp [strip, this]
  | succ i ih =>
    by_cases h : j = 4
    · simp [strip, h]
    · rw [coord_next hk hi (by omega), ih (by omega) (by omega)]
      congr 1
      omega

theorem sum_coord {w k} (hk : k ∈ chains w 5) (j : Nat) :
    (∑ i ∈ Finset.range (countSteps k), coord w k j i) =
      ∑ a ∈ members w k, width (key a) j := by
  apply Finset.sum_bij (fun i _ => read w k i)
  · exact fun i hi => (read_at hk (Finset.mem_range.mp hi)).1
  · intro i hi l hl e
    have H := (read_at hk (Finset.mem_range.mp hi)).2
    rw [e, (read_at hk (Finset.mem_range.mp hl)).2] at H
    omega
  · intro a ha
    obtain ⟨lt, -, eq⟩ := member_index hk ha
    exact ⟨_, Finset.mem_range.mpr lt, eq⟩
  · intros; rfl

private theorem sum_shift (f g : Nat → Int) (n : Nat) (h : ∀ i < n, f (i+1) = g i) :
    (∑ i ∈ Finset.range (n+1), f i) + g n = (∑ i ∈ Finset.range (n+1), g i) + f 0 := by
  rw [Finset.sum_range_succ' f n, Finset.sum_range_succ g n]
  have E : (∑ i ∈ Finset.range n, f (i+1)) = ∑ i ∈ Finset.range n, g i :=
    Finset.sum_congr rfl fun i hi => h i (Finset.mem_range.mp hi)
  rw [E]
  omega

theorem width_shift {w k} (hk : k ∈ chains w 5) {j : Nat} (hj : j + 1 < 5) :
    (∑ a ∈ members w k, width (key a) j) + coord w k (j+1) (countSteps k - 1) =
      (∑ a ∈ members w k, width (key a) (j+1)) + coord w k j 0 := by
  have P := steps_pos hk
  have E := sum_shift (coord w k j) (coord w k (j+1)) (countSteps k - 1)
    (fun i hi => coord_next hk (by omega) hj)
  rw [show countSteps k - 1 + 1 = countSteps k by omega, sum_coord hk, sum_coord hk] at E
  exact E

theorem scaled_identity {w k} (hk : k ∈ chains w 5) :
    6 * (2 * (∑ a ∈ members w k, width (key a) 2) + width (key (read w k 0)) 1 +
      width (key (read w k (countSteps k - 1))) 3) =
      (∑ a ∈ members w k, phaseWeight (key a)) + endWeight w k := by
  have B := width_shift hk (j := 1) (by decide)
  have C := width_shift hk (j := 2) (by decide)
  norm_num [coord] at B C
  simp only [phaseWeight, endWeight, Finset.sum_add_distrib, ← Finset.mul_sum]
  linarith

theorem scaled_pair_le {w k} (hk : k ∈ chains w 5) :
    6 * pairPay w k ≤ (∑ a ∈ members w k, phaseWeight (key a)) + endWeight w k := by
  rw [← scaled_identity hk, pair_pay hk]
  obtain ⟨-, u, -, v, -⟩ := bonus_bounds hk
  omega

theorem scaled_used {w k} (hk : k ∈ chains w 5) :
    6 * pairPay w k ≤ (∑ m ∈ used w k, multiplicity w k m * phaseWeight m) + endWeight w k := by
  have E : (∑ a ∈ members w k, phaseWeight (key a)) =
      ∑ m ∈ used w k, multiplicity w k m * phaseWeight m := group_const (members w k) phaseWeight
  rw [← E]
  exact scaled_pair_le hk

theorem end_weight_le {w k} (hk : k ∈ chains w 5) : endWeight w k ≤ 24 := by
  have P := steps_pos hk
  have F := (mem_members.mp (first_mem hk).1).1
  have L := (mem_members.mp (read_at hk (i := countSteps k - 1) (by omega)).1).1
  unfold endWeight
  have := width_range F 1
  have := width_range F 2
  have := width_range L 2
  have := width_range L 3
  omega

theorem end_singleton {w : List Letter} {k} (hn : countSteps k = 1) :
    endWeight w k = phaseWeight (key (read w k 0)) := by
  unfold endWeight phaseWeight
  rw [hn, Nat.sub_self]
  omega

theorem singleton_identity {w k} (hk : k ∈ chains w 5) (hn : countSteps k = 1) :
    (∑ a ∈ members w k, phaseWeight (key a)) + endWeight w k =
      2 * phaseWeight (key (read w k 0)) := by
  obtain ⟨a, h⟩ := Finset.card_eq_one.mp ((member_count hk).trans hn)
  have H := (first_mem hk).1
  rw [h, Finset.mem_singleton] at H
  rw [h, Finset.sum_singleton, end_singleton hn, H, two_mul]

end ZiminF37.L6
