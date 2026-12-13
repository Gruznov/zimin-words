import ZiminF36.L6.Blocks

/-!
# L6 · a piece seen between two long runs

A run of length at least three is *long*. `view_exists` splits the blocks of a word at its `i`-th
long run: a left side (the blocks up to and including the `i`-th long run, or nothing), a middle of
short blocks, and a right side (the next long run and the blocks after it, or nothing). The cut of
L3 keeps the last `min(2, L−2)` letters of the left long run (`leftTip`) and the first two letters
of the right long run (`rightTip`); the piece between them is `clipped l m r`. `gapsAt` computes the
L3 gaps of a block list placed at an offset, and `piece_count` counts the pieces of a nonempty word.

Ported from `ZiminF35/L5/Views.lean` without change of content.
-/

namespace ZiminF36.L6
open L3 L4

abbrev Side := Option (List Block × Block)

/-- The outside blocks of a side run from the distant end towards its boundary. -/
def before : Side → List Block | none => [] | some (bs, b) => bs ++ [b]
def sideLong : Side → Prop | none => True | some (_, b) => 3 ≤ b.2
def leftTip : Side → List Block | none => [] | some (_, b) => [(b.1, b.2 - (2 + (b.2 - 4)))]
def rightTip : Side → List Block | none => [] | some (_, b) => [(b.1, 2)]
def raw (l : Side) (core : List Block) (r : Side) := before l ++ core ++ (before r).reverse
def clipped (l : Side) (core : List Block) (r : Side) := leftTip l ++ core ++ rightTip r

def countLong (xs : List Block) := (xs.filter (fun b => decide (3 ≤ b.2))).length

@[simp] theorem countLong_append (xs ys : List Block) :
    countLong (xs ++ ys) = countLong xs + countLong ys := by simp [countLong]

@[simp] theorem countLong_reverse (xs : List Block) : countLong xs.reverse = countLong xs := by
  simp [countLong, List.filter_reverse]

def extend (a : Block) : Side → Side | none => some ([], a) | some (s, b) => some (a :: s, b)

theorem view_exists (xs : List Block) (i : Nat) (hi : i ≤ countLong xs) :
    ∃ l mid r, xs = raw l mid r ∧ sideLong l ∧ sideLong r ∧
      (∀ b ∈ mid, b.2 < 3) ∧ countLong (before l) = i := by
  induction xs generalizing i with
  | nil => exact ⟨none, [], none, rfl, trivial, trivial, by simp, by change i ≤ 0 at hi; change 0 = i; omega⟩
  | cons a xs ih =>
    by_cases long : 3 ≤ a.2
    · have C : countLong (a :: xs) = countLong xs + 1 := by simp [countLong, long]
      cases i with
      | zero => exact ⟨none, [], some (xs.reverse, a), by simp [raw, before], trivial, long, by simp, rfl⟩
      | succ i =>
        obtain ⟨l, m, r, e, L, R, S, I⟩ := ih i (by omega)
        refine ⟨extend a l, m, r, ?_, ?_, R, S, ?_⟩
        all_goals cases l <;> simp_all [raw, before, extend, sideLong, countLong]
    · have C : countLong (a :: xs) = countLong xs := by simp [countLong, long]
      obtain ⟨l, m, r, e, L, R, S, I⟩ := ih i (by omega)
      cases l with
      | none =>
        exact ⟨none, a :: m, r, by simp [raw, before] at e ⊢; exact e, trivial, R,
          by simpa using And.intro (Nat.lt_of_not_ge long) S, I⟩
      | some v =>
        refine ⟨extend a (some v), m, r, ?_, L, R, S, ?_⟩
        · simpa [raw, before, extend] using congrArg (List.cons a) e
        · simpa [before, extend, countLong, long] using I

def gapsAt (p : Nat) (xs : List Block) := runGaps (place p xs)

theorem gapsAt_append (xs ys : List Block) (p : Nat) :
    gapsAt p (xs ++ ys) = gapsAt p xs ++ gapsAt (p + (render xs).length) ys := by
  induction xs generalizing p with
  | nil => simp [gapsAt, place, render, runGaps]
  | cons a xs ih =>
    have eq := ih (p + a.2)
    by_cases long : 3 ≤ a.2
    · simpa [gapsAt, place, runGaps, render, long, Nat.add_assoc] using
        congrArg (List.cons (gap (⟨⟨p, a.2⟩, a.1⟩ : Run))) eq
    · simpa [gapsAt, place, runGaps, render, long, Nat.add_assoc] using eq

theorem gapsAt_short {xs : List Block} (short : ∀ b ∈ xs, b.2 < 3) (p) : gapsAt p xs = [] := by
  induction xs generalizing p with
  | nil => rfl
  | cons b bs ih =>
    have s := short b List.mem_cons_self
    have E := ih (fun a h => short a (List.mem_cons_of_mem _ h)) (p + b.2)
    simpa [gapsAt, place, runGaps, show ¬ 3 ≤ b.2 by omega] using E

theorem gapsAt_count (xs : List Block) (p) : (gapsAt p xs).length = countLong xs := by
  induction xs generalizing p with
  | nil => rfl
  | cons b bs ih => by_cases h : 3 ≤ b.2 <;> simp [gapsAt, place, runGaps, countLong, h] at ih ⊢ <;> exact ih _

/-- A nonempty word has one more piece than long runs. -/
theorem piece_count {w : List Letter} (hn : w ≠ []) :
    (pieces w).length = countLong (original w) + 1 := by
  have t := (tiling_form (runsFrom_tiling w 0)).2.2.1
  have h : gaps w = gapsAt 0 (original w) := congrArg runGaps t.symm
  simp [pieces, List.isEmpty_iff, hn, h, between_length, gapsAt_count]

end ZiminF36.L6
