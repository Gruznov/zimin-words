import ZiminF37.Semantics

namespace ZiminF37

/-- Least significant digit first. The count preserves high zero digits. -/
def unpackLetters : Nat → Nat → List Letter
  | 0, _ => []
  | n + 1, code =>
      ⟨code % 7, Nat.mod_lt _ (by decide)⟩ :: unpackLetters n (code / 7)

/-- An independent character interpretation of the same numeral. -/
def unpackChars : Nat → Nat → List Char
  | 0, _ => []
  | n + 1, code =>
      Char.ofNat (97 + code % 7) :: unpackChars n (code / 7)

theorem unpack_spelling (n code : Nat) :
    (unpackLetters n code).map encodeLetter = unpackChars n code := by
  induction n generalizing code with
  | zero => rfl
  | succ n ih =>
    simp only [unpackLetters, List.map_cons, unpackChars, ih] <;> rfl

theorem unpack_length (n code : Nat) : (unpackLetters n code).length = n := by
  induction n generalizing code with
  | zero => rfl
  | succ n ih => simp only [unpackLetters, List.length_cons, ih]

inductive PackedTree where
  | leaf (count code : Nat)
  | join (left right : PackedTree)

namespace PackedTree

def word : PackedTree → List Letter
  | leaf n code => unpackLetters n code
  | join left right => left.word ++ right.word

def chars : PackedTree → List Char
  | leaf n code => unpackChars n code
  | join left right => left.chars ++ right.chars

def count : PackedTree → Nat
  | leaf n _ => n
  | join left right => left.count + right.count

/-- A leaf has a unique, positive-width encoding, with no discarded high digit. -/
def canonical : PackedTree → Bool
  | leaf n code => decide (0 < n ∧ n ≤ 32 ∧ code < 7 ^ n)
  | join left right => left.canonical && right.canonical

theorem word_join (l r : PackedTree) : (join l r).word = l.word ++ r.word := rfl

theorem spelling (t : PackedTree) : t.word.map encodeLetter = t.chars := by
  induction t with
  | leaf n code => exact unpack_spelling n code
  | join left right hl hr =>
    simp only [word_join, chars, List.map_append, hl, hr]

theorem word_length (t : PackedTree) : t.word.length = t.count := by
  induction t with
  | leaf n code => exact unpack_length n code
  | join left right hl hr =>
    simp only [word_join, count, List.length_append, hl, hr]

end PackedTree
end ZiminF37
