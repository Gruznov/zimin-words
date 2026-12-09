import ZiminF33.Certificate.AllPages

/-!
# Every ternary word that avoids `Z₃` has length at most 150

All 6397 rows of the table are checked, so the certificate is valid, and the general length bound gives
`6 + 144 = 150`. The theorems below have no hypotheses about the table or about the word other than the
ones stated; a word need not use all three letters.
-/

namespace ZiminF33

namespace Cert

theorem row_checked {j : ℕ} (hj : j < 6397) : checkRow j = true := by
  refine checkRange_spec (page_checked (j / 256) (by omega)) (by omega) ?_
  rw [pageSize]
  split_ifs <;> omega

/-- The certificate is valid: all 6397 rows and 19191 transitions. -/
theorem cert_valid : cert.Valid where
  source_eq := source_eq
  weight_nonneg := weight_nonneg
  row j := rowValid_of_checkRow (row_checked j.isLt)

end Cert

/-- **Upper bound.** A ternary word that avoids `Z₃` has length at most 150. -/
theorem upper_bound (w : List Letter) (hw : Free 3 w) : w.length ≤ 150 := by
  have h := Cert.cert_valid.length_le Cert.M_satisfiesA1 hw
  rw [Cert.source_potential, show ∑ i, Cert.cert.weight i = 144 from Cert.sum_weight] at h
  omega

/-- The upper bound in terms of nonerasing morphisms. -/
theorem upper_bound_morphic (w : List Letter) (hw : ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w) :
    w.length ≤ 150 :=
  upper_bound w ((free_iff_morphic (by omega)).mpr hw)

/-- Every ternary word of length at least 151 contains `Z₃`. -/
theorem contains_of_length (w : List Letter) (hw : 151 ≤ w.length) : Contains 3 w := by
  by_contra h
  have := upper_bound w h
  omega

/-- The same, written out: a factor `ABACABA` with nonempty `A`, `B`, `C`. -/
theorem exists_ABACABA (w : List Letter) (hw : 151 ≤ w.length) :
    ∃ A B C u v : List Letter, A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧
      w = u ++ (A ++ B ++ A ++ C ++ A ++ B ++ A) ++ v := by
  obtain ⟨z, hz, u, v, rfl⟩ := contains_of_length w hw
  obtain ⟨A, B, C, hA, hB, hC, rfl⟩ := instance_three_iff.mp hz
  exact ⟨A, B, C, u, v, hA, hB, hC, rfl⟩

end ZiminF33
