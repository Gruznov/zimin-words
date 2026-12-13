import Mathlib.Algebra.BigOperators.Fin

/-!
Independent specification, outside the project library. The constants for future statements
are declarations of target TYPES in this isolated environment. No project imports are allowed.
The external audit requires actual theorems (with proof bodies) for each current root; it
reconstructs the concrete data behind source and witness separately.
-/
namespace ZiminF36
variable {α : Type*}

def OccursAt (v w : List α) (p : Nat) : Prop :=
  ∃ a b, w = a ++ v ++ b ∧ a.length = p

def Factor (v w : List α) : Prop := ∃ a b, w = a ++ v ++ b

def zimin : Nat → List Nat
  | 0 => []
  | n+1 => zimin n ++ [n] ++ zimin n

def MorphicInstance (n : Nat) (w : List α) : Prop :=
  ∃ h : Nat → List α, (∀ i < n, h i ≠ []) ∧ (zimin n).flatMap h = w

def Instance : Nat → List α → Prop
  | 0, _ => False
  | 1, w => w ≠ []
  | n+2, w => ∃ v c, Instance (n+1) v ∧ c ≠ [] ∧ w = v ++ c ++ v

def Contains (n : Nat) (w : List α) : Prop := ∃ v, Instance n v ∧ Factor v w
def Free (n : Nat) (w : List α) : Prop := ¬ Contains n w

abbrev Letter := Fin 6
def encodeLetter (x : Letter) : Char := Char.ofNat ('a'.toNat + x.val)
def UnavoidableAt (N : Nat) : Prop := ∀ w : List Letter, w.length = N → Contains 3 w
def MorphicUnavoidableAt (N : Nat) : Prop :=
  ∀ w : List Letter, w.length = N → ∃ v, MorphicInstance 3 v ∧ Factor v w

axiom source : String
axiom witness : List Letter

-- Twelve public target types fixed by the accepted plan.
axiom witness_spelling : witness.map encodeLetter = source.toList
axiom witness_length : witness.length = 125274
axiom witness_free : Free 3 witness
axiom lower_bound : ∃ w : List Letter, w.length = 125274 ∧ Free 3 w
axiom lower_bound_morphic :
    ∃ w : List Letter, w.length = 125274 ∧ ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w
axiom free_prefix (N : Nat) (hN : N ≤ 125274) :
    (witness.take N).length = N ∧ Free 3 (witness.take N)
axiom upper_bound (w : List Letter) (hw : Free 3 w) : w.length ≤ 125274
axiom unavoidableAt_iff_morphic (N : Nat) : UnavoidableAt N ↔ MorphicUnavoidableAt N
axiom unavoidableAt_iff (N : Nat) : UnavoidableAt N ↔ 125275 ≤ N
axiom morphicUnavoidableAt_iff (N : Nat) : MorphicUnavoidableAt N ↔ 125275 ≤ N
axiom f_3_6 : IsLeast {N : Nat | UnavoidableAt N} 125275
axiom f_3_6_morphic : IsLeast {N : Nat | MorphicUnavoidableAt N} 125275

-- Local L1 statements with both recursive and morphic readings of the same seven factors.
axiom contains_iff_explicit (w : List α) :
    Contains 3 w ↔ ∃ A B C : List α, A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧
      Factor (A ++ B ++ A ++ C ++ A ++ B ++ A) w
axiom morphic_iff_explicit (w : List α) :
    (∃ v, MorphicInstance 3 v ∧ Factor v w) ↔
      ∃ A B C : List α, A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧
        Factor (A ++ B ++ A ++ C ++ A ++ B ++ A) w

section Certificate
variable [DecidableEq α]

def through (x : α) : List α → Option (List α)
  | [] => none
  | y :: t => if y = x then some [y] else (through x t).map (y :: ·)

def firstBlock : List α → Option (List α)
  | x :: y :: t => (through x t).map (fun r => x :: y :: r)
  | _ => none

def covered (anchor : List α → Nat) : Nat → List α → Bool
  | _, [] => true
  | i, x :: t =>
    (match firstBlock (x :: t) with
      | none => true
      | some b => decide (anchor b ≤ i ∧ i ≤ anchor b + b.length)) &&
    covered anchor (i + 1) t

axiom free_of_covered {w : List α} (anchor : List α → Nat)
    (h : covered anchor 0 w = true) : Free 3 w

end Certificate

namespace Controls
axiom empty_free : Free 3 ([] : List Letter)
axiom six_a_free : Free 3 ([0,0,0,0,0,0] : List Letter)
axiom seven_a_morphic : MorphicInstance 3 ([0,0,0,0,0,0,0] : List Letter)
axiom abaaba_touching :
    OccursAt ([0,1,0] : List Letter) [0,1,0,0,1,0] 0 ∧
    OccursAt ([0,1,0] : List Letter) [0,1,0,0,1,0] 3 ∧
    Free 3 ([0,1,0,0,1,0] : List Letter)
axiom abacaba_separated : Contains 3 ([0,1,0,2,0,1,0] : List Letter)
axiom abcabdabcab_morphic : MorphicInstance 3 ([0,1,2,0,1,3,0,1,2,0,1] : List Letter)
axiom alphabet_encoding :
    ([0,1,2,3,4,5] : List Letter).map encodeLetter = ['a','b','c','d','e','f']
end Controls

end ZiminF36
