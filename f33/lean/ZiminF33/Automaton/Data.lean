import ZiminF33.Words

/-!
# Condition (A1), catalogues, states and certificate data

Everything is stated for a decidable alphabet; the certificate itself uses `Letter = Fin 3`.
A catalogue is an arbitrary finite indexed family of words. Nothing here assumes that it contains
all minimal `Z₂`-instances.
-/

namespace ZiminF33

/-- The ternary alphabet; `a, b, c` of the data files are `0, 1, 2`. -/
abbrev Letter := Fin 3

section A1

variable {α : Type*}

/-- `m = xxx`. -/
def IsCube (m : List α) : Prop := ∃ x, m = [x, x, x]

/-- The non-cube form of (A1): `m = xBx` with `B` nonempty and `x` not in `B`. -/
def IsNonCubeForm (m : List α) : Prop := ∃ x B, B ≠ [] ∧ x ∉ B ∧ m = x :: (B ++ [x])

/-- Condition (A1). -/
def A1 (m : List α) : Prop := (IsCube m ∨ IsNonCubeForm m) ∧ m.length ≤ 6

theorem IsCube.not_nonCubeForm {m : List α} (h : IsCube m) : ¬ IsNonCubeForm m := by
  obtain ⟨x, rfl⟩ := h
  rintro ⟨y, B, -, hy, h⟩
  obtain ⟨rfl, h⟩ := List.cons.inj h
  have hB : B = [x] := (List.append_inj' (s₁ := [x]) (t₁ := [x]) h rfl).1.symm
  simp [hB] at hy

theorem A1.instance_two {m : List α} (h : A1 m) : Instance 2 m := by
  obtain ⟨⟨x, rfl⟩ | ⟨x, B, hB, -, rfl⟩, -⟩ := h
  · exact ⟨[x], [x], by simp [Instance], by simp, rfl⟩
  · exact ⟨[x], B, by simp [Instance], hB, by simp⟩

theorem A1.three_le_length {m : List α} (h : A1 m) : 3 ≤ m.length := by
  have := h.instance_two.two_pow_le
  omega

variable [DecidableEq α]

/-- Boolean test for cubes, used by the transition. -/
def isCube : List α → Bool
  | [x, y, z] => x = y && y = z
  | _ => false

/-- Boolean test for the non-cube form. -/
def isNonCubeForm : List α → Bool
  | [] => false
  | x :: t => t.dropLast ≠ [] && t.getLast? = some x && x ∉ t.dropLast

theorem isCube_iff {m : List α} : isCube m = true ↔ IsCube m := by
  constructor
  · intro h
    match m, h with
    | [x, y, z], h =>
      simp only [isCube, Bool.and_eq_true, decide_eq_true_eq] at h
      exact ⟨x, by rw [← h.2, ← h.1]⟩
  · rintro ⟨x, rfl⟩
    simp [isCube]

theorem isNonCubeForm_iff {m : List α} : isNonCubeForm m = true ↔ IsNonCubeForm m := by
  constructor
  · intro h
    match m, h with
    | x :: t, h =>
      simp only [isNonCubeForm, Bool.and_eq_true, decide_eq_true_eq] at h
      exact ⟨x, t.dropLast, h.1.1, h.2, by rw [List.dropLast_append_getLast? x h.1.2]⟩
  · rintro ⟨x, B, hB, hx, rfl⟩
    simp [isNonCubeForm, hB, hx]

instance (m : List α) : Decidable (IsCube m) := decidable_of_iff _ isCube_iff
instance (m : List α) : Decidable (IsNonCubeForm m) := decidable_of_iff _ isNonCubeForm_iff
instance (m : List α) : Decidable (A1 m) := inferInstanceAs (Decidable (_ ∧ _))

end A1

/-- A finite indexed family of words. -/
structure Catalogue (α : Type*) where
  size : ℕ
  word : Fin size → List α

namespace Catalogue

variable {α : Type*}

def ofList (l : List (List α)) : Catalogue α := ⟨l.length, l.get⟩

/-- Every word of the catalogue satisfies (A1). -/
def SatisfiesA1 (M : Catalogue α) : Prop := ∀ i, A1 (M.word i)

instance [DecidableEq α] (M : Catalogue α) : Decidable M.SatisfiesA1 :=
  inferInstanceAs (Decidable (∀ _, _))

end Catalogue

/-- A state: the remembered suffix and, for every catalogue word, the age of its open window, or
`none` if the window is absent. Ages are natural numbers; `windowStep_cast` and `age_bounds` in
`Automaton/Step.lean` relate them to the integer ages of Definition 3.2. -/
@[ext]
structure State {α : Type*} (M : Catalogue α) where
  suffix : List α
  window : Fin M.size → Option ℕ

/-- The numerical data of a certificate. Values are integers: nonnegativity is condition (A3) and
has to be proved, not built into the type. -/
structure CertificateData {α : Type*} (M : Catalogue α) where
  states : Set (State M)
  potential : State M → ℤ
  weight : Fin M.size → ℤ

end ZiminF33
