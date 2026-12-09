import ZiminF33.Automaton.Telescoping

/-!
# Certificates indexed by rows

The nodes of the certificate are row numbers `j : I`; `decode j` is the automaton state the row stands
for. The run of a word is a definite path of row numbers, and the potential is telescoped along that
path. So `decode` need not be injective: two rows may stand for the same state and have different
potentials. `CertificateData.Valid` and `length_le` stay as they are.
-/

namespace ZiminF33

/-- Certificate data whose nodes are the rows `I` of a table (`I = Fin N` in the application). -/
structure IndexedCertificate {α : Type*} (M : Catalogue α) (I : Type*) where
  source : I
  decode : I → State M
  next : I → α → I
  potential : I → ℤ
  weight : Fin M.size → ℤ

namespace IndexedCertificate

variable {α : Type*} [DecidableEq α] {M : Catalogue α} {I : Type*}

/-- The conditions on one row. The sum runs over the second component of `step`, the set of words
opened by the automaton itself. -/
structure RowValid (C : IndexedCertificate M I) (j : I) : Prop where
  potential_nonneg : 0 ≤ C.potential j
  next_eq : ∀ x, C.decode (C.next j x) = (step M (C.decode j) x).1
  local_ineq : ∀ x,
    1 ≤ C.potential j - C.potential (C.next j x) + ∑ i ∈ (step M (C.decode j) x).2, C.weight i

/-- The conditions on the whole certificate. -/
structure Valid (C : IndexedCertificate M I) : Prop where
  source_eq : C.decode C.source = initialState M
  weight_nonneg : ∀ i, 0 ≤ C.weight i
  row : ∀ j, C.RowValid j

/-- The row reached by a word. -/
def run (C : IndexedCertificate M I) (w : List α) : I := w.foldl C.next C.source

variable {C : IndexedCertificate M I}

omit [DecidableEq α] in
theorem run_concat (C : IndexedCertificate M I) (w : List α) (x : α) :
    C.run (w ++ [x]) = C.next (C.run w) x := by
  simp [run]

/-- The path of row numbers stands for the run of the automaton. -/
theorem Valid.decode_run (hC : C.Valid) (w : List α) : C.decode (C.run w) = ZiminF33.run M w := by
  induction w using List.reverseRecOn with
  | nil => exact hC.source_eq
  | append_singleton w x ih => rw [run_concat, (hC.row _).next_eq, ih, ZiminF33.run_concat]

/-- The sum of the local inequalities along the rows of an arbitrary word, with multiplicities. -/
theorem Valid.telescoping (hC : C.Valid) (w : List α) :
    (w.length : ℤ) ≤ C.potential C.source - C.potential (C.run w) +
      ∑ i, C.weight i * (openingCount M w i : ℤ) := by
  induction w using List.reverseRecOn with
  | nil => simp [run, openingCount, openings, openingsFrom]
  | append_singleton w x ih =>
    have hstep := (hC.row (C.run w)).local_ineq x
    rw [hC.decode_run] at hstep
    have hsum : ∑ i, C.weight i * (openingCount M (w ++ [x]) i : ℤ) =
        ∑ i, C.weight i * (openingCount M w i : ℤ) +
          ∑ i ∈ (step M (ZiminF33.run M w) x).2, C.weight i := by
      simp only [openingCount_concat, Nat.cast_add, mul_add, Finset.sum_add_distrib, Nat.cast_ite,
        Nat.cast_one, Nat.cast_zero, mul_ite, mul_one, mul_zero, Finset.sum_ite_mem,
        Finset.univ_inter]
    rw [hsum, run_concat, List.length_append, List.length_singleton]
    push_cast
    omega

/-- A valid indexed certificate bounds the length of every `Z₃`-free word. -/
theorem Valid.length_le (hM : M.SatisfiesA1) (hC : C.Valid) {w : List α} (hw : Free 3 w) :
    (w.length : ℤ) ≤ C.potential C.source + ∑ i, C.weight i := by
  have h := hC.telescoping w
  have hend := (hC.row (C.run w)).potential_nonneg
  have hsum : ∑ i, C.weight i * (openingCount M w i : ℤ) ≤ ∑ i, C.weight i := by
    refine Finset.sum_le_sum fun i _ => ?_
    have h1 : (openingCount M w i : ℤ) ≤ 1 := by exact_mod_cast one_opening hM hw i
    simpa using mul_le_mul_of_nonneg_left h1 (hC.weight_nonneg i)
  omega

end IndexedCertificate

end ZiminF33
