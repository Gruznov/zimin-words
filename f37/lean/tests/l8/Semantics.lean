import ZiminF37

/-! Independent client controls. Use the root package alone, with all examples and
test-only definitions outside the exported proof. -/
namespace F37Examples
open ZiminF37

example : Letter = Fin 7 := rfl
example (x : Fin 7) : encodeLetter x = Char.ofNat ('a'.toNat + x.val) := rfl
example : ([0,1,2,3,4,5,6] : List (Fin 7)).map encodeLetter =
    ['a','b','c','d','e','f','g'] := by decide +kernel
example (v w : List (Fin 7)) : Factor v w ↔ ∃ l r, w = l ++ v ++ r := Iff.rfl
example (w : List (Fin 7)) : Instance 0 w ↔ False := Iff.rfl
example (w : List (Fin 7)) : Instance 1 w ↔ w ≠ [] := Iff.rfl
example (n : Nat) (w : List (Fin 7)) :
    Instance (n + 2) w ↔ ∃ v c, Instance (n + 1) v ∧ c ≠ [] ∧ w = v ++ c ++ v := Iff.rfl
example (n : Nat) (w : List (Fin 7)) :
    Contains n w ↔ ∃ v, Instance n v ∧ Factor v w := Iff.rfl
example (n : Nat) (w : List (Fin 7)) : Free n w ↔ ¬ Contains n w := Iff.rfl
example : zimin 3 = [0,1,0,2,0,1,0] := rfl
example (n : Nat) (w : List (Fin 7)) : MorphicInstance n w ↔
    ∃ h : Nat → List (Fin 7), (∀ i < n, h i ≠ []) ∧ (zimin n).flatMap h = w := Iff.rfl
example (N : Nat) : UnavoidableAt N ↔ ∀ w : List (Fin 7), w.length = N → Contains 3 w :=
  Iff.rfl
example (N : Nat) : MorphicUnavoidableAt N ↔
    ∀ w : List (Fin 7), w.length = N → ∃ v, MorphicInstance 3 v ∧ Factor v w := Iff.rfl

example : witness = literalTree.word := rfl
example : source = String.mk literalTree.chars := rfl
example : source.toList.length = 1735692 := by
  rw [← witness_spelling, List.length_map, witness_length]
example : witness.drop 1735692 = [] := witness_exhausted
example : coveredStarts anchor 1735692 0 witness = true := witness_all_starts
example : ¬ ∀ w : List (Fin 7), Free 3 w → w.length ≤ 1735691 := excludes_shorter_upper

/-- Plain word equations over seven letters. There are no restrictions on either
exterior context, and different variables may take equal values. -/
def Pattern (w : List (Fin 7)) : Prop :=
  ∃ A B C L R : List (Fin 7), A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧
    w = L ++ A ++ B ++ A ++ C ++ A ++ B ++ A ++ R

def ExplicitAt (N : Nat) : Prop := ∀ w : List (Fin 7), w.length = N → Pattern w

theorem equation (w : List (Fin 7)) :
    (∃ A B C : List (Fin 7), A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧
      Factor (A ++ B ++ A ++ C ++ A ++ B ++ A) w) ↔ Pattern w := by
  constructor
  · rintro ⟨A, B, C, ha, hb, hc, L, R, e⟩
    exact ⟨A, B, C, L, R, ha, hb, hc, by simpa only [List.append_assoc] using e⟩
  · rintro ⟨A, B, C, L, R, ha, hb, hc, e⟩
    exact ⟨A, B, C, ha, hb, hc, L, R, by simpa only [List.append_assoc] using e⟩

theorem recursive (w : List (Fin 7)) : Contains 3 w ↔ Pattern w :=
  (contains_iff_explicit w).trans (equation w)

theorem morphic (w : List (Fin 7)) :
    (∃ v, MorphicInstance 3 v ∧ Factor v w) ↔ Pattern w :=
  (morphic_iff_explicit w).trans (equation w)

-- Nonempty images, including coincident images and a non-singleton A.
example : Pattern [0,0,0,0,0,0,0] :=
  ⟨[0], [0], [0], [], [], by decide, by decide, by decide, rfl⟩
example : Pattern [6,0,1,2,0,1,3,0,1,2,0,1,4,5] :=
  ⟨[0,1], [2], [3], [6], [4,5], by decide, by decide, by decide, rfl⟩
example : ¬ Pattern [0,1,0,0,1,0] :=
  fun hit => Controls.abaaba_touching.2.2 ((recursive _).mpr hit)
example : Pattern [0,1,0,2,0,1,0] := (recursive _).mp Controls.abacaba_separated

theorem recursive_length (N : Nat) : ExplicitAt N ↔ UnavoidableAt N :=
  ⟨fun h w e => (recursive w).mpr (h w e), fun h w e => (recursive w).mp (h w e)⟩

theorem morphic_length (N : Nat) : ExplicitAt N ↔ MorphicUnavoidableAt N :=
  ⟨fun h w e => (morphic w).mpr (h w e), fun h w e => (morphic w).mp (h w e)⟩

theorem recursive_equations (N : Nat) : ExplicitAt N ↔ 1735693 ≤ N :=
  (recursive_length N).trans (unavoidableAt_iff N)

theorem morphic_equations (N : Nat) : ExplicitAt N ↔ 1735693 ≤ N :=
  (morphic_length N).trans (morphicUnavoidableAt_iff N)

/-- Check the five lengths in each formulation. -/
def Boundary (P : Nat → Prop) : Prop :=
  ¬ P 0 ∧ ¬ P 1735691 ∧ ¬ P 1735692 ∧ P 1735693 ∧ P 1735694

theorem boundary {P : Nat → Prop} (h : ∀ N, P N ↔ 1735693 ≤ N) : Boundary P :=
  ⟨fun a => (by decide : ¬ 1735693 ≤ 0) ((h 0).mp a),
   fun a => (by decide : ¬ 1735693 ≤ 1735691) ((h 1735691).mp a),
   fun a => (by decide : ¬ 1735693 ≤ 1735692) ((h 1735692).mp a),
   (h 1735693).mpr le_rfl, (h 1735694).mpr (by decide)⟩

theorem all_boundaries :
    Boundary UnavoidableAt ∧ Boundary MorphicUnavoidableAt ∧ Boundary ExplicitAt :=
  ⟨boundary unavoidableAt_iff, boundary morphicUnavoidableAt_iff, boundary recursive_equations⟩

/-- Independently of the four L8 theorems, specialize the accepted lower and upper bounds. -/
theorem shorter (N : Nat) (h : N ≤ 1735692) :
    (witness.take N).length = N ∧ ¬ Pattern (witness.take N) := by
  obtain ⟨len, free⟩ := free_prefix N h
  exact ⟨len, fun hit => free ((recursive _).mpr hit)⟩

example : ¬ Pattern (witness.take 0) := (shorter 0 (by decide)).2
example : ¬ Pattern (witness.take 1735691) := (shorter 1735691 (by decide)).2
example : ¬ Pattern (witness.take 1735692) := (shorter 1735692 le_rfl).2

theorem below_both : ¬ UnavoidableAt 1735692 ∧ ¬ MorphicUnavoidableAt 1735692 := by
  obtain ⟨w, lw, fw⟩ := lower_bound
  obtain ⟨v, lv, fv⟩ := lower_bound_morphic
  exact ⟨fun h => fw (h w lw), fun h => fv (h v lv)⟩

theorem above (w : List (Fin 7)) (h : 1735693 ≤ w.length) : Pattern w := by
  apply (recursive w).mp
  by_contra free
  exact (by decide : ¬ 1735693 ≤ 1735692) (Nat.le_trans h (ZiminF37.upper_bound w free))

-- Keep the word abstract while reducing the two appended lengths.
theorem extend (v : List (Fin 7)) (h : v.length = 1735692) (x y : Fin 7) :
    Pattern (v ++ [x]) ∧ Pattern (x :: v ++ [y]) := by
  constructor <;> apply above <;>
    simp only [List.length_append, List.length_cons, List.length_nil, h] <;> decide

example (x : Fin 7) : Pattern (witness ++ [x]) := (extend witness witness_length x x).1
example (x y : Fin 7) : Pattern (x :: witness ++ [y]) := (extend witness witness_length x y).2

theorem least_unique (N : Nat) :
    (IsLeast {k : Nat | UnavoidableAt k} N ↔ N = 1735693) ∧
    (IsLeast {k : Nat | MorphicUnavoidableAt k} N ↔ N = 1735693) :=
  ⟨⟨fun h => h.unique f_3_7, fun e => e.symm ▸ f_3_7⟩,
   ⟨fun h => h.unique f_3_7_morphic, fun e => e.symm ▸ f_3_7_morphic⟩⟩

theorem explicit_least : IsLeast {N : Nat | ExplicitAt N} 1735693 :=
  ⟨(morphic_length 1735693).mpr f_3_7_morphic.1,
    fun N h => f_3_7.2 ((recursive_length N).mp h)⟩

end F37Examples

#print axioms F37Examples.recursive_equations
#print axioms F37Examples.morphic_equations
#print axioms F37Examples.all_boundaries
#print axioms F37Examples.shorter
#print axioms F37Examples.below_both
#print axioms F37Examples.above
#print axioms F37Examples.least_unique
#print axioms F37Examples.explicit_least
