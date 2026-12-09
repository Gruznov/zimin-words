import ZiminF33.Controls
import ZiminF33.Certificate.Indexed

/-!
# An indexed certificate with a repeated state

The one-letter catalogue `{aaa}` again, now with ten rows. Rows 5 and 9 stand for the same state
(suffix `aaaaa`, age 4) and have the potentials 2 and 1. A long word passes first through row 5 and
later through row 9, so no function of the state could replace these potentials.
-/

namespace ZiminF33.Controls

/-- Suffix length, age, potential and next row. -/
def rows : List (ℕ × Option ℕ × ℤ × ℕ) :=
  [(0, none, 3, 1), (1, none, 2, 2), (2, none, 1, 3), (3, some 2, 4, 4), (4, some 3, 3, 5),
   (5, some 4, 2, 6), (5, none, 0, 7), (5, some 2, 3, 8), (5, some 3, 2, 9), (5, some 4, 1, 6)]

def icert : IndexedCertificate U (Fin 10) where
  source := 0
  decode j := ust (rows.get j).1 (rows.get j).2.1
  next j _ := Fin.ofNat' 10 (rows.get j).2.2.2
  potential j := (rows.get j).2.2.1
  weight _ := 4

theorem repeated_state : icert.decode 5 = icert.decode 9 ∧ icert.potential 5 ≠ icert.potential 9 := by
  decide

/-- Both rows lie on the path of one word. -/
theorem both_used : icert.run (List.replicate 5 0) = 5 ∧ icert.run (List.replicate 9 0) = 9 := by
  decide

theorem icert_valid : icert.Valid where
  source_eq := by decide
  weight_nonneg := by decide
  row j := ⟨by revert j; decide, by revert j; decide, by revert j; decide⟩

/-- The bound given by this certificate is `3 + 4 = 7`; the one of `unary_bound` is sharper. -/
theorem icert_bound (w : List (Fin 1)) (hw : Free 3 w) : w.length ≤ 7 := by
  have h := icert_valid.length_le (by decide) hw
  have hb : icert.potential icert.source + ∑ i, icert.weight i = 7 := by decide
  omega

end ZiminF33.Controls
