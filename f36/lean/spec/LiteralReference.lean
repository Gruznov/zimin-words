import L1Reference

/- The decoder audited by the independent reader. The count is significant: the
   top zeroes of a base-six numeral denote real copies of the letter a. -/
namespace ZiminF36

def unpackLetters : Nat → Nat → List Letter
  | 0, _ => []
  | n+1, v => ⟨v % 6, Nat.mod_lt _ (by decide)⟩ :: unpackLetters n (v/6)

def unpackChars : Nat → Nat → List Char
  | 0, _ => []
  | n+1, v => Char.ofNat (97 + v % 6) :: unpackChars n (v/6)

inductive PackedTree where
  | leaf (count code : Nat)
  | join (left right : PackedTree)

def PackedTree.word : PackedTree → List Letter
  | .leaf n v => unpackLetters n v
  | .join l r => l.word ++ r.word

def PackedTree.chars : PackedTree → List Char
  | .leaf n v => unpackChars n v
  | .join l r => l.chars ++ r.chars

def PackedTree.count : PackedTree → Nat
  | .leaf n _ => n
  | .join l r => l.count + r.count

def PackedTree.canonical : PackedTree → Bool
  | .leaf n v => decide (0 < n ∧ n ≤ 32 ∧ v < 6 ^ n)
  | .join l r => l.canonical && r.canonical

axiom literalTree : PackedTree
axiom literal_canonical : literalTree.canonical = true

end ZiminF36
