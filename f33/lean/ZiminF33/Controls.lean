import ZiminF33.Smoke
import ZiminF33.Automaton.Telescoping

/-!
# Controls for M2

First, refutations of the statements obtained by dropping a hypothesis. Second, a complete small
certificate over a one-letter alphabet: it shows that `CertificateData.Valid` can be satisfied, and the
general theorem then gives the exact bound 6. It is not part of the ternary certificate.
-/

namespace ZiminF33.Controls

open Smoke

/-- The non-cube form is needed in `nonCube_overlap`: `aaa` occurs in `aaaa` at `0` and `1`. -/
theorem overlap_needs_nonCube :
    ¬ ∀ (m w : List Letter) (p q : ℕ), A1 m → OccursAt m w p → OccursAt m w q → p < q →
      p + m.length - 1 ≤ q := fun h =>
  absurd (h aaa [0, 0, 0, 0] 0 1 (by decide) (by decide) (by decide) (by decide)) (by decide)

/-- The occurrences must be distinct. -/
theorem overlap_needs_lt :
    ¬ ∀ (m w : List Letter) (p q : ℕ), IsNonCubeForm m → OccursAt m w p → OccursAt m w q → p ≤ q →
      p + m.length - 1 ≤ q := fun h =>
  absurd (h aba aba 0 0 (by decide) (by decide) (by decide) (by decide)) (by decide)

/-- A cube occurs more than twice in a `Z₃`-free word, so `nonCube_not_three` fails for cubes. -/
theorem cube_occurs_four_times :
    Free 3 a6 ∧ OccursAt aaa a6 0 ∧ OccursAt aaa a6 1 ∧ OccursAt aaa a6 2 ∧ OccursAt aaa a6 3 :=
  ⟨a6_free, by decide⟩

/-- Avoidance is needed in `one_opening`. -/
theorem one_opening_needs_free :
    ¬ ∀ (w : List Letter) (i : Fin M.size), openingCount M w i ≤ 1 := fun h =>
  absurd (h a7 iaaa) (by decide)

/-! ### A one-letter certificate -/

/-- The catalogue `{aaa}` over a one-letter alphabet. -/
def U : Catalogue (Fin 1) := .ofList [[0, 0, 0]]

def ust (n : ℕ) (W : Option ℕ) : State U := ⟨List.replicate n 0, fun _ => W⟩

/-- All reachable states: suffix length and age. After expiry at `a⁶` the window reopens. -/
def ustates : List (State U) :=
  [ust 0 none, ust 1 none, ust 2 none, ust 3 (some 2), ust 4 (some 3), ust 5 (some 4), ust 5 none,
   ust 5 (some 2), ust 5 (some 3)]

/-- The potential, read off the suffix length and the age. -/
def upot (s : State U) : ℤ :=
  match s.suffix.length, s.window ⟨0, by decide⟩ with
  | 0, _ => 2
  | 1, _ => 1
  | 2, _ => 0
  | _, some a => 5 - a
  | _, none => 0

instance : DecidableEq (State U) := fun s t =>
  decidable_of_iff (s.suffix = t.suffix ∧ s.window = t.window) State.ext_iff.symm

/-- The certificate with weight `μ` for `aaa`. -/
def ucert (μ : ℤ) : CertificateData U := ⟨{s | s ∈ ustates}, upot, fun _ => μ⟩

/-- The finite conditions, in a form that can be decided. -/
def ucheck (μ : ℤ) : Prop :=
  initialState U ∈ ustates ∧ 0 ≤ μ ∧ ∀ s ∈ ustates, 0 ≤ upot s ∧ ∀ x, (step U s x).1 ∈ ustates ∧
    1 ≤ upot s - upot (step U s x).1 + ∑ _i ∈ (step U s x).2, μ

instance (μ : ℤ) : Decidable (ucheck μ) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))

theorem ucert_valid {μ : ℤ} (h : ucheck μ) : (ucert μ).Valid where
  source_mem := h.1
  closed s hs x := ((h.2.2 s hs).2 x).1
  potential_nonneg s hs := (h.2.2 s hs).1
  weight_nonneg _ := h.2.1
  local_ineq s hs x := ((h.2.2 s hs).2 x).2

theorem ucheck_four : ucheck 4 := by decide

/-- The general theorem applied to the small certificate: `2 + 4 = 6`. -/
theorem unary_bound (w : List (Fin 1)) (hw : Free 3 w) : w.length ≤ 6 := by
  have h := length_le (by decide) (ucert_valid ucheck_four) hw
  have hb : (ucert 4).potential (initialState U) + ∑ i, (ucert 4).weight i = 6 := by decide
  omega

/-- The bound is attained. -/
theorem unary_bound_sharp : ∃ w : List (Fin 1), w.length = 6 ∧ Free 3 w :=
  ⟨List.replicate 6 0, by decide, free_of_length (by decide)⟩

end ZiminF33.Controls
