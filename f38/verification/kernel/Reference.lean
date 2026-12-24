import ZiminF38.Semantics

/- Standalone type specification. Compile in an empty library with only Words
and Semantics from the project. No proof module is in its search path. -/
namespace ZiminF38

def ExplicitAt (N : Nat) : Prop :=
  ∀ w : List Letter, w.length = N → ∃ A B C : List Letter,
    A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧ Factor (A ++ B ++ A ++ C ++ A ++ B ++ A) w

end ZiminF38

namespace Ref
open ZiminF38

def lower_bound : Prop :=
  ∃ w : List (Fin 8), w.length = 27595656 ∧ Free 3 w

def lower_bound_morphic : Prop :=
  ∃ w : List Letter, w.length = 27595656 ∧ ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w

def free_prefix : Prop :=
  ∃ w : List Letter, w.length = 27595656 ∧
      ∀ N : Nat, N ≤ 27595656 → (w.take N).length = N ∧ Free 3 (w.take N)

def upper_bound : Prop :=
  ∀ w : List Letter, Free 3 w → w.length ≤ 27595656

def free_length_iff : Prop :=
  ∀ N : Nat, (∃ w : List Letter, w.length = N ∧ Free 3 w) ↔ N ≤ 27595656

def longest_free : Prop :=
  IsGreatest {N : Nat | ∃ w : List Letter, w.length = N ∧ Free 3 w} 27595656

def unavoidableAt_iff_morphic : Prop :=
  ∀ N : Nat, UnavoidableAt N ↔ MorphicUnavoidableAt N

def L7.unavoidable : Prop :=
  UnavoidableAt 27595657

def unavoidableAt_iff : Prop :=
  ∀ N : Nat, UnavoidableAt N ↔ 27595657 ≤ N

def morphicUnavoidableAt_iff : Prop :=
  ∀ N : Nat, MorphicUnavoidableAt N ↔ 27595657 ≤ N

def explicitAt_iff : Prop :=
  ∀ N : Nat, ExplicitAt N ↔ 27595657 ≤ N

def f_3_8 : Prop :=
  IsLeast {N : Nat | UnavoidableAt N} 27595657

def f_3_8_morphic : Prop :=
  IsLeast {N : Nat | MorphicUnavoidableAt N} 27595657

def f_3_8_explicit : Prop :=
  IsLeast {N : Nat | ExplicitAt N} 27595657

end Ref
