import ZiminF35.Words

namespace ZiminF35

abbrev Letter := Fin 5

def UnavoidableAt (N : ℕ) : Prop :=
  ∀ w : List Letter, w.length = N → Contains 3 w

def MorphicUnavoidableAt (N : ℕ) : Prop :=
  ∀ w : List Letter, w.length = N → ∃ v, MorphicInstance 3 v ∧ Factor v w

theorem unavoidableAt_iff_morphic (N : ℕ) :
    UnavoidableAt N ↔ MorphicUnavoidableAt N := by
  simp only [UnavoidableAt, MorphicUnavoidableAt, Contains, instance_iff_morphic (show 1 ≤ 3 by decide)]

/-- The ASCII bytes of the accepted word, included at elaboration. -/
def source : String := include_str "word10630.txt"

def decodeLetter : Char → Option Letter
  | 'a' => some 0
  | 'b' => some 1
  | 'c' => some 2
  | 'd' => some 3
  | 'e' => some 4
  | _ => none

def encodeLetter (x : Letter) : Char := Char.ofNat ('a'.toNat + x.val)

def witness : List Letter := source.toList.filterMap decodeLetter

end ZiminF35
