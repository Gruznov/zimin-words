import ZiminF38.L6.Windows

/-! # L6 · reserves for the ends of the chain -/
namespace ZiminF38.L6
open L3 L4 L5
variable {w : List Letter} {k : ChainId}

def chargeBudget (m : Mark) : Int := 14 * beta 6 m + premium m

def gap (w : List Letter) (k : ChainId) (m : Mark) : Int :=
  2 * beta 6 m - multiplicity w k m * beta 6 m

theorem gap_nonneg (hw : Free 3 w) (hk : k ∈ chains w 6) {m : Mark} (hm : m ∈ used w k) :
    0 ≤ gap w k m := by
  have b := (bounds hk hm).2.2.2.2
  exact sub_nonneg.mpr (mul_le_mul_of_nonneg_right (mult_le hw k m) (by omega))

theorem premium_floor (hk : k ∈ chains w 6) :
    7 * ((used w k).card : Int) ≤ ∑ m ∈ used w k, premium m := by
  have low := Finset.card_nsmul_le_sum (used w k) premium 7 (fun _ hm =>
    weight_min _ (code_lt (valid_used hk hm)))
  rw [nsmul_eq_mul] at low
  rw [mul_comm]; exact low

theorem singleton_saves (hw : Free 3 w) (hk : k ∈ chains w 6)
    (one : ∃ m ∈ used w k, multiplicity w k m = 1) :
    6 ≤ ∑ m ∈ used w k, gap w k m := by
  obtain ⟨m, hm, eq⟩ := one
  have g : 6 ≤ gap w k m := by
    have := (bounds hk hm).2.2.2.2
    rw [gap, eq, one_mul]
    omega
  exact g.trans (Finset.single_le_sum (fun _ h => gap_nonneg hw hk h) hm)

namespace Track
variable (t : Track w k)
include t

/-- With no repeat, all actual visits already fit in the entry prices. -/
theorem singletons (hw : Free 3 w) (no : ¬ (doubled w k).Nonempty) :
    chainPay w k ≤ ∑ m ∈ used w k, beta 6 m := by
  have h : chainPay w k ≤ ∑ a ∈ members w k, beta 6 (key a) := by
    refine Finset.sum_le_sum fun a ha => ?_
    have s := (mem_members.mp ha).1
    have e := (prices_key s).1
    rw [(member_rank ha).trans (chain_data t.chain).1] at e
    rw [e]
    exact (pay_bounds s).1
  rw [group_const] at h
  refine h.trans_eq (Finset.sum_congr rfl fun m hm => ?_)
  have one : multiplicity w k m = 1 := by
    have := mult_pos hm
    by_contra ne
    exact no ((doubled_nonempty hw).2 ⟨m,hm,by omega⟩)
  exact congrArg (· * beta 6 m) one |>.trans (one_mul _)

/-- Every distinct mark receives its premium exactly once. -/
theorem from_ends (enough :
    7 * t.ends ≤ 7 * (∑ m ∈ used w k, gap w k m) + ∑ m ∈ used w k, premium m) :
    14 * chainPay w k ≤ ∑ m ∈ used w k, chargeBudget m := by
  have h := t.pay_twice
  simp only [gap, chargeBudget, Finset.sum_sub_distrib, Finset.sum_add_distrib,
    ← Finset.mul_sum] at enough ⊢
  omega

theorem mixed (hw : Free 3 w) (rep : (doubled w k).Nonempty)
    (one : ∃ m ∈ used w k, multiplicity w k m = 1) :
    14 * chainPay w k ≤ ∑ m ∈ used w k, chargeBudget m := by
  apply t.from_ends
  have cnt := repeat_distinct hw t.chain rep
  have := t.ends_le
  have := premium_floor t.chain
  have := singleton_saves hw t.chain one
  omega

theorem all_double (hw : Free 3 w) (two : Twice w k) :
    14 * chainPay w k ≤ ∑ m ∈ used w k, chargeBudget m := by
  apply t.from_ends
  have pos : 0 ≤ ∑ m ∈ used w k, gap w k m :=
    Finset.sum_nonneg fun _ hm => gap_nonneg hw t.chain hm
  rcases t.classify hw two with short | long
  · have := t.critical hw two short
    omega
  · have := t.double_count two
    have := t.ends_le
    have := premium_floor t.chain
    omega

end Track
end ZiminF38.L6
