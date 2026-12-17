import ZiminF37.L7.Space
import ZiminF37.L7.Doubles

/-!
# L7 · Unused copies and premiums

Subtract one U per actual return from the two copies budgeted for each
distinct forward mark. A mark of multiplicity one leaves a full copy.
-/

namespace ZiminF37.L7
open L3 L4 L6

variable {w : List Letter} {k : ChainId}

def unused (w : List Letter) (k : ChainId) (m : Mark) : Int :=
  (2 - multiplicity w k m) * phaseWeight m

/-- Transfer a bound without expanding the finite label space. -/
private theorem on_used {r : Nat} (f : Mark → Int) (z : Int)
    (low : ∀ m ∈ marks r, z ≤ f m) (hk : k ∈ chains w r) {m : Mark} (hm : m ∈ used w k) :
    z ≤ f m := low m (used_legal hk hm)

theorem used_phase (hk : k ∈ chains w 5) {m : Mark} (hm : m ∈ used w k) :
    12 ≤ phaseWeight m := on_used (r := 5) phaseWeight 12 (fun _ => phase_min) hk hm

theorem used_premium (hk : k ∈ chains w 5) {m : Mark} (hm : m ∈ used w k) :
    3 ≤ premium m := on_used (r := 5) premium 3 (fun _ => premium_min) hk hm

theorem unused_nonneg (hw : Free 3 w) (hk : k ∈ chains w 5) {m : Mark} (hm : m ∈ used w k) :
    0 ≤ unused w k m :=
  mul_nonneg (sub_nonneg.mpr (mult_le hw k m)) (le_trans (by decide : (0 : Int) ≤ 12)
    (used_phase hk hm))

theorem unused_single {m : Mark} (h : multiplicity w k m = 1) :
    unused w k m = phaseWeight m := by simp [unused, h]

theorem premium_floor (hk : k ∈ chains w 5) :
    3 * ((used w k).card : Int) ≤ ∑ m ∈ used w k, premium m := by
  calc
    _ = ∑ _m ∈ used w k, (3 : Int) := by rw [Finset.sum_const, nsmul_eq_mul, mul_comm]
    _ ≤ _ := Finset.sum_le_sum fun m hm => used_premium hk hm

theorem reserve_identity (w : List Letter) (k : ChainId) :
    (∑ m ∈ used w k, budget m) =
      (∑ m ∈ used w k, multiplicity w k m * phaseWeight m) +
      (∑ m ∈ used w k, unused w k m) + ∑ m ∈ used w k, premium m := by
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro m _
  unfold budget unused
  ring

/-- A singly used mark leaves at least twelve, even in a chain with repeats. -/
theorem one_unused (hw : Free 3 w) (hk : k ∈ chains w 5)
    {m : Mark} (hm : m ∈ used w k) (h : multiplicity w k m = 1) :
    12 ≤ ∑ p ∈ used w k, unused w k p := by
  calc
    _ ≤ phaseWeight m := used_phase hk hm
    _ = unused w k m := (unused_single h).symm
    _ ≤ _ := Finset.single_le_sum (fun _ hp => unused_nonneg hw hk hp) hm

/-- If all marks occur once, the first and last unused copies cover E.
When there is just one return the two ends are charged to the same copy. -/
theorem no_repeat_cover (hw : Free 3 w) (hk : k ∈ chains w 5)
    (once : ∀ m ∈ used w k, multiplicity w k m = 1) :
    endWeight w k ≤ ∑ m ∈ used w k, unused w k m := by
  have pos := steps_pos hk
  let a := read w k 0
  let b := read w k (countSteps k - 1)
  have ha : a ∈ members w k := (first_mem hk).1
  have hb : b ∈ members w k := (read_at hk (i := countSteps k - 1) (by omega)).1
  have fa : key a ∈ used w k := L5.mem_used ha
  have fb : key b ∈ used w k := L5.mem_used hb
  by_cases hn : countSteps k = 1
  · rw [end_singleton hn, ← unused_single (once (key a) fa)]
    exact Finset.single_le_sum (fun _ hp => unused_nonneg hw hk hp) fa
  have ne : key b ≠ key a := by
    intro e
    have H := once (key a) fa
    unfold multiplicity at H
    have card : (fiber (members w k) (key a)).card ≤ 1 := by omega
    have E : a = b := Finset.card_le_one.mp card a
      (Finset.mem_filter.mpr ⟨ha, rfl⟩) b (Finset.mem_filter.mpr ⟨hb, e⟩)
    have ia : a.runId = k.first := (first_mem hk).2
    have ib : b.runId = k.first + (countSteps k - 1) :=
      (read_at hk (i := countSteps k - 1) (by omega)).2
    rw [E, ib] at ia
    omega
  have R : unused w k (key b) ≤ ∑ m ∈ (used w k).erase (key a), unused w k m :=
    Finset.single_le_sum (fun _ hp => unused_nonneg hw hk (Finset.mem_of_mem_erase hp))
      (Finset.mem_erase.mpr ⟨ne, fb⟩)
  rw [← Finset.sum_erase_add _ _ fa]
  have A := used_phase hk fa
  have B := used_phase hk fb
  rw [unused_single (once _ fb)] at R
  rw [unused_single (once _ fa)]
  have := end_weight_le hk
  omega

/-- With both a repeat and a singleton, the reserve is at least 12 + 6·3. -/
theorem mixed_cover (hw : Free 3 w) (hk : k ∈ chains w 5)
    (rep : ∃ m ∈ used w k, 1 < multiplicity w k m)
    (single : ∃ m ∈ used w k, multiplicity w k m = 1) :
    30 ≤ (∑ m ∈ used w k, unused w k m) + ∑ m ∈ used w k, premium m := by
  obtain ⟨_, _, h⟩ := rep
  obtain ⟨_, hm, hs⟩ := single
  have := L5.period_le_distinct hw hk h
  have := premium_floor hk
  have := one_unused hw hk hm hs
  omega

end ZiminF37.L7
