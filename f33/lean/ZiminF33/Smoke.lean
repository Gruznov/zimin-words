import ZiminF33.Window
import ZiminF33.Automaton.Step

/-!
# Small closed examples

The catalogue consists of two words of `data/statcert_S0_int.mu`: `aaa` (weight 8) and `aba`
(weight 3). It fixes the meaning of the transition on the boundary cases and is not a check of the
certificate.
-/

namespace ZiminF33.Smoke

def aaa : List Letter := [0, 0, 0]
def aba : List Letter := [0, 1, 0]
def a6 : List Letter := [0, 0, 0, 0, 0, 0]
def a7 : List Letter := [0, 0, 0, 0, 0, 0, 0]
def abaaba : List Letter := [0, 1, 0, 0, 1, 0]

def M : Catalogue Letter := .ofList [aaa, aba]

/-- The index of `aaa`. -/
def iaaa : Fin M.size := ⟨0, by decide⟩
/-- The index of `aba`. -/
def iaba : Fin M.size := ⟨1, by decide⟩

theorem word_iaaa : M.word iaaa = aaa := rfl
theorem word_iaba : M.word iaba = aba := rfl

/-! ### The two words -/

theorem M_satisfiesA1 : M.SatisfiesA1 := by decide

theorem aaa_cube : IsCube aaa := ⟨0, rfl⟩
theorem aaa_instance : Instance 2 aaa := (show A1 aaa by decide).instance_two

/-- `aba` is a non-cube; (A1) says nothing about periods. -/
theorem aba_nonCube : IsNonCubeForm aba ∧ ¬ IsCube aba := by decide
theorem aba_instance : Instance 2 aba := (show A1 aba by decide).instance_two

/-! ### `a⁶`: four occurrences, one opening -/

theorem a6_free : Free 3 a6 := free_of_length (by decide)

/-- `aaa` occurs in `a⁶` exactly at `0, 1, 2, 3`. -/
theorem a6_occurrences (p : ℕ) : OccursAt aaa a6 p ↔ p ≤ 3 := by
  constructor
  · intro h
    have := h.fits
    simp only [aaa, a6, List.length_cons, List.length_nil] at this
    omega
  · exact (by decide : ∀ q ≤ 3, OccursAt aaa a6 q) p

theorem a6_openingCount : openingCount M a6 iaaa = 1 := by decide

/-- Step 3 opens `aaa`. After steps 3, 4, 5 its age is 2, 3, 4. -/
theorem a6_ages :
    iaaa ∈ (step M (run M (a6.take 2)) 0).2 ∧
    (run M (a6.take 3)).window iaaa = some 2 ∧
    (run M (a6.take 4)).window iaaa = some 3 ∧
    (run M (a6.take 5)).window iaaa = some 4 := by decide

/-- At step 6 `aaa` occurs once more, its window expires and nothing is opened. -/
theorem a6_step6 :
    OccursAt aaa a6 3 ∧ (run M a6).window iaaa = none ∧
    (openings M a6)[5]? = some ∅ := by decide

/-! ### `a⁷`: the second opening and `Z₃` -/

theorem a7_step7 :
    iaaa ∈ (step M (run M (a7.take 6)) 0).2 ∧ (run M a7).window iaaa = some 2 := by decide

theorem a7_openingCount : openingCount M a7 iaaa = 2 := by decide

/-- `a⁷ = ABACABA` with `A = B = C = a`. -/
theorem a7_instance : Instance 3 a7 :=
  instance_three_iff.mpr ⟨[0], [0], [0], by decide, by decide, by decide, rfl⟩

theorem a7_contains : Contains 3 a7 := ⟨a7, a7_instance, [], [], rfl⟩

/-! ### `abaaba`: closing and expiry coincide -/

theorem abaaba_free : Free 3 abaaba := free_of_length (by decide)

/-- Before step 6 the window of `aba` has age `4 = 2|m| - 2`. The repeat at step 6 removes it and
opens nothing. -/
theorem abaaba_step6 :
    (run M (abaaba.take 5)).window iaba = some 4 ∧ OccursAt aba abaaba 3 ∧
    (run M abaaba).window iaba = none ∧ (openings M abaaba)[5]? = some ∅ := by decide

theorem abaaba_openingCount : openingCount M abaaba iaba = 1 := by decide

/-! ### The boundary distance -/

/-- Distance exactly `|v|` is allowed: the strict inequality of `separated_occurrences` cannot be
weakened. -/
theorem touching_copies :
    ¬ ∀ (v w : List Letter) (p q : ℕ), Instance 2 v → OccursAt v w p → OccursAt v w q →
      p + v.length ≤ q → Contains 3 w := fun h =>
  a6_free (h aaa a6 0 3 aaa_instance (by decide) (by decide) (by decide))

end ZiminF33.Smoke
