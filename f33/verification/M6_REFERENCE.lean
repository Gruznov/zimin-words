import Mathlib.Algebra.BigOperators.Fin

/-!
Frozen semantic reference for M6, fixed by Astra before the proof export.
Build only in an isolated reference environment. The axioms below are placeholders for statement
comparison, never inputs to the actual proof or its independent kernel check. Every matching actual
root must be a theorem with a proof body. The project definitions and their dependency closure must
match this reference structurally, not merely by their names.
-/

namespace ZiminF33

variable {α : Type*}

def Factor (v w : List α) : Prop := ∃ a b, w = a ++ v ++ b

def zimin : ℕ → List ℕ
  | 0 => []
  | n + 1 => zimin n ++ [n] ++ zimin n

def MorphicInstance (n : ℕ) (w : List α) : Prop :=
  ∃ h : ℕ → List α, (∀ i < n, h i ≠ []) ∧ (zimin n).flatMap h = w

def Instance : ℕ → List α → Prop
  | 0, _ => False
  | 1, w => w ≠ []
  | n + 2, w => ∃ v c, Instance (n + 1) v ∧ c ≠ [] ∧ w = v ++ c ++ v

def Contains (n : ℕ) (w : List α) : Prop := ∃ v, Instance n v ∧ Factor v w

def Free (n : ℕ) (w : List α) : Prop := ¬ Contains n w

abbrev Letter := Fin 3

def UnavoidableAt (N : ℕ) : Prop := ∀ w : List Letter, w.length = N → Contains 3 w

def MorphicUnavoidableAt (N : ℕ) : Prop :=
  ∀ w : List Letter, w.length = N → ∃ v, MorphicInstance 3 v ∧ Factor v w

def witness : List Letter :=
  [0, 0, 1, 1, 2, 2, 0, 0, 1, 1, 2, 2, 0, 0, 1, 1, 2, 2, 2, 2, 2, 2, 1, 1, 0, 0, 0, 0, 0, 0,
   2, 2, 1, 1, 1, 1, 1, 1, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 1, 1, 2, 2, 1, 1, 2, 2, 1, 1,
   0, 2, 1, 1, 0, 2, 1, 1, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 2, 1, 0, 0, 2, 1, 0, 0, 2, 2, 1, 1,
   0, 0, 2, 2, 1, 1, 0, 0, 2, 0, 0, 1, 2, 0, 0, 1, 2, 0, 0, 1, 0, 1, 0, 1, 1, 2, 0, 1, 1, 2,
   0, 1, 1, 2, 1, 2, 1, 2, 2, 0, 1, 2, 2, 0, 1, 2, 2, 0, 2, 2, 1, 0, 2, 2, 1, 0, 2, 2, 1, 1]

axiom witness_length : witness.length = 150
axiom witness_free : Free 3 witness

axiom lower_bound : ∃ w : List Letter, w.length = 150 ∧ Free 3 w
axiom lower_bound_morphic :
  ∃ w : List Letter, w.length = 150 ∧ ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w

axiom upper_bound (w : List Letter) (hw : Free 3 w) : w.length ≤ 150
axiom upper_bound_morphic (w : List Letter)
    (hw : ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w) : w.length ≤ 150

axiom unavoidableAt_iff (N : ℕ) : UnavoidableAt N ↔ 151 ≤ N
axiom morphicUnavoidableAt_iff (N : ℕ) : MorphicUnavoidableAt N ↔ 151 ≤ N
axiom f_3_3 : IsLeast {N | UnavoidableAt N} 151
axiom f_3_3_morphic : IsLeast {N | MorphicUnavoidableAt N} 151
axiom longest_free : IsGreatest {n | ∃ w : List Letter, w.length = n ∧ Free 3 w} 150

end ZiminF33
