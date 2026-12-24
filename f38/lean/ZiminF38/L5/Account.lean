import ZiminF38.L5.Prices
import Mathlib.Algebra.Order.Ring.Int

/-!
# L5 · accounting for the unique entry

Only the allowances split exactly. An actual payment can be strictly
smaller, including at a later return. Group all visits by concrete key
and correct exactly one visit of the entry key.
-/

namespace ZiminF38.L5
open L3 L4

theorem allowance_split {w : List Letter} {r : Nat} {k : ChainId} {g : Charge}
    (hk : k ∈ chains w r) (hg : g ∈ members w k) (ig : g.runId = k.first) :
    (∑ a ∈ members w k, allowance a) =
      (∑ m ∈ used w k, multiplicity w k m * alpha r m) +
      (beta r (key g) - alpha r (key g)) := by
  have eq (a : Charge) (ha : a ∈ members w k) :
      allowance a = alpha r (key a) + if a = g then beta r (key g) - alpha r (key g) else 0 := by
    have e := prices_key (mem_members.mp ha).1
    rw [(member_rank ha).trans (chain_data hk).1] at e
    unfold allowance
    rw [← e.1, ← e.2, (mem_members.mp ha).2]
    by_cases h : a = g
    · subst a
      rw [if_pos ig, if_pos rfl]
      omega
    · have ne : a.runId ≠ k.first := by
        intro id
        exact h (eq_at_index (mem_members.mp ha).1 (mem_members.mp hg).1
          ((mem_members.mp ha).2.trans (mem_members.mp hg).2.symm) (id.trans ig.symm))
      rw [if_neg ne, if_neg h, add_zero]
  have e := Finset.sum_congr rfl eq
  rw [Finset.sum_add_distrib, Finset.sum_ite_eq', if_pos hg, group_const] at e
  exact e

theorem chain_le_split {w : List Letter} {r : Nat} {k : ChainId} {g : Charge}
    (hk : k ∈ chains w r) (hg : g ∈ members w k) (ig : g.runId = k.first) :
    chainPay w k ≤ (∑ m ∈ used w k, multiplicity w k m * alpha r m) +
      (beta r (key g) - alpha r (key g)) := by
  rw [← allowance_split hk hg ig]
  exact Finset.sum_le_sum fun _ ha => pay_le_allowance (mem_members.mp ha).1

/-- An unvisited key has no part in this sum. The entry correction is
removed from its own term, even if a different key is the repeated one. -/
theorem residue {w : List Letter} {r : Nat} {k : ChainId} {g : Charge}
    (hk : k ∈ chains w r) (hg : g ∈ members w k) (ig : g.runId = k.first) :
    (∑ m ∈ used w k, beta r m) - (∑ a ∈ members w k, allowance a) =
      (∑ m ∈ (used w k).erase (key g), (beta r m - multiplicity w k m * alpha r m)) -
        (multiplicity w k (key g) - 1) * alpha r (key g) := by
  have eq := Finset.add_sum_erase (used w k)
    (fun m => beta r m - multiplicity w k m * alpha r m) (mem_used hg)
  rw [Finset.sum_sub_distrib (s := used w k)] at eq
  rw [allowance_split hk hg ig, sub_mul, one_mul]
  simp only at eq
  omega

end ZiminF38.L5
