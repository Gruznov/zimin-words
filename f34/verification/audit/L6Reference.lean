import Mathlib.Algebra.BigOperators.Fin

/- Isolated statement reference for the structural export comparison.
   This module is excluded from all proof and project import paths. -/
namespace ZiminF34
variable {α : Type*}

def Factor (v w : List α) : Prop := ∃ a b, w = a ++ v ++ b
def zimin : ℕ → List ℕ
  | 0 => []
  | n+1 => zimin n ++ [n] ++ zimin n
def MorphicInstance (n : ℕ) (w : List α) : Prop :=
  ∃ h : ℕ → List α, (∀ i < n, h i ≠ []) ∧ (zimin n).flatMap h = w
def Instance : ℕ → List α → Prop
  | 0, _ => False
  | 1, w => w ≠ []
  | n+2, w => ∃ v c, Instance (n+1) v ∧ c ≠ [] ∧ w = v ++ c ++ v
def Contains (n : ℕ) (w : List α) : Prop := ∃ v, Instance n v ∧ Factor v w
def Free (n : ℕ) (w : List α) : Prop := ¬ Contains n w

abbrev Letter := Fin 4
def UnavoidableAt (N : Nat) : Prop := ∀ w : List Letter, w.length = N → Contains 3 w
def MorphicUnavoidableAt (N : Nat) : Prop :=
  ∀ w : List Letter, w.length = N → ∃ v, MorphicInstance 3 v ∧ Factor v w

-- Independent ASCII literal from assembly-01/exact/word1098.txt at 5751cd0.
def source : String := "ccaaddbaaddbaaddbbccccccaadbccaadbccaadbaacdbaacdbaaccddbaaccddbaaccaaddbbddccaabbddccaabbddccaadccaadccabbdccabbdccabccdabccdabccddddddccbbaddccbbaddccbbaadccbbaadccbbacbbacbbaaddcbbaaddcbbaadbbaadbbaadcbaadcbaadcadcadccbadccbadccbbbbbbaaddccbaaddccbaaddccaddccaddccbddccbddccbbabbddcabbddcabbddcbbddcbbddccaccdbaccdbaccdbcadbcadbcaaddbcaaddbcabdcabdcabddccabddccabdaacbdaacbdaacdaacdaaccbccddaddbccaddbccaddbcddabcddabcddaaddbbcaddbbcaddbbccdbbccdbbccabbccabbccaaddaaccbbaaccbbaaccbbddaccbbddaccbbdccbbdccbbdacbbdacbbdaaccbbdaaccbbdabbccddabbccddabbccbbadcbbadcbbadbbccadbbccadbbcbbddaacbbddaacbbddaabddaabddaaccbddaaccbddaaccddaaccddaaccbaccbaccbdaccbdaccbdcbdcbddacbddacbddabbddabbddaacaabbddbbccaaddbbccaaddbbccaaaaaaccddbddccaaccddbccddbccddbbaccddbbaccddbbaabbccdccaabdccaabdccaabaaddcddabddcaabddcaabddccddaabbcddaabbcddaabbaaccdaccdaccddbbcddbbcddbacddbacddbaddcbaddcbaddcaaddcaaddccbbccddacddacddaabccddaabccddaabbdaabbdaabcdaabcdaabcaadbbcaadbbcaadaabbccdaabbccdaabbcaabbcaabbcdabbcdabbcdbbacdbbacdbbaddbbaddbbaacbaacbaaccdbbaaccdbbaaccddccaabccaabccaabbdcaabbdcaabbdbbaacddbbaacddbbaacc"
def decodeLetter : Char → Option Letter
  | 'a' => some 0
  | 'b' => some 1
  | 'c' => some 2
  | 'd' => some 3
  | _ => none
def encodeLetter (x : Letter) : Char := Char.ofNat ('a'.toNat + x.val)
def witness : List Letter := source.toList.filterMap decodeLetter

axiom witness_spelling : witness.map encodeLetter = source.toList
axiom witness_length : witness.length = 1098
axiom witness_free : Free 3 witness
axiom lower_bound : ∃ w : List Letter, w.length = 1098 ∧ Free 3 w
axiom lower_bound_morphic :
    ∃ w : List Letter, w.length = 1098 ∧ ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w
axiom upper_bound (w : List Letter) (hw : Free 3 w) : w.length ≤ 1098
axiom free_prefix (N : Nat) (hN : N ≤ 1098) :
    (witness.take N).length = N ∧ Free 3 (witness.take N)
axiom unavoidableAt_iff (N : Nat) : UnavoidableAt N ↔ 1099 ≤ N
axiom unavoidableAt_iff_morphic (N : Nat) : UnavoidableAt N ↔ MorphicUnavoidableAt N
axiom morphicUnavoidableAt_iff (N : Nat) : MorphicUnavoidableAt N ↔ 1099 ≤ N
axiom f_3_4 : IsLeast {N : Nat | UnavoidableAt N} 1099
axiom f_3_4_morphic : IsLeast {N : Nat | MorphicUnavoidableAt N} 1099

end ZiminF34
