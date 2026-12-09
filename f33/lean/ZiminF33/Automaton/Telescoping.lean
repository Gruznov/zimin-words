import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Int
import ZiminF33.Automaton.OneOpening

/-!
# Telescoping (Lemma 3.6)

The sum runs over the steps of the word, so a transition or an opening that is used several times is
counted several times: `telescoping` holds for every word and keeps the numbers `openingCount`.
Only `length_le` uses that the word is `Z₃`-free. No assumption on the number of openings is made.
-/

namespace ZiminF33

variable {α : Type*} [DecidableEq α] {M : Catalogue α} {C : CertificateData M}

/-- The path of a word stays in a closed set of states. -/
theorem CertificateData.Valid.run_mem (hC : C.Valid) (w : List α) : run M w ∈ C.states := by
  induction w using List.reverseRecOn with
  | nil => exact hC.source_mem
  | append_singleton w x ih => rw [run_concat]; exact hC.closed _ ih x

/-- The sum of the local inequalities along an arbitrary word, with multiplicities. -/
theorem telescoping (hC : C.Valid) (w : List α) :
    (w.length : ℤ) ≤ C.potential (initialState M) - C.potential (run M w) +
      ∑ i, C.weight i * (openingCount M w i : ℤ) := by
  induction w using List.reverseRecOn with
  | nil => simp [run, runFrom, openingCount, openings, openingsFrom]
  | append_singleton w x ih =>
    have hstep := hC.local_ineq _ (hC.run_mem w) x
    have hsum : ∑ i, C.weight i * (openingCount M (w ++ [x]) i : ℤ) =
        ∑ i, C.weight i * (openingCount M w i : ℤ) + ∑ i ∈ (step M (run M w) x).2, C.weight i := by
      simp only [openingCount_concat, Nat.cast_add, mul_add, Finset.sum_add_distrib, Nat.cast_ite,
        Nat.cast_one, Nat.cast_zero, mul_ite, mul_one, mul_zero, Finset.sum_ite_mem,
        Finset.univ_inter]
    rw [hsum, run_concat, List.length_append, List.length_singleton]
    push_cast
    omega

/-- **Lemma 3.6.** A valid certificate bounds the length of every `Z₃`-free word by the potential of
the source plus the sum of the weights. -/
theorem length_le (hM : M.SatisfiesA1) (hC : C.Valid) {w : List α} (hw : Free 3 w) :
    (w.length : ℤ) ≤ C.potential (initialState M) + ∑ i, C.weight i := by
  have h := telescoping hC w
  have hend := hC.potential_nonneg _ (hC.run_mem w)
  have hsum : ∑ i, C.weight i * (openingCount M w i : ℤ) ≤ ∑ i, C.weight i := by
    refine Finset.sum_le_sum fun i _ => ?_
    have h1 : (openingCount M w i : ℤ) ≤ 1 := by exact_mod_cast one_opening hM hw i
    simpa using mul_le_mul_of_nonneg_left h1 (hC.weight_nonneg i)
  omega

end ZiminF33
