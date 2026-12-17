import ZiminF37.Semantics
import ZiminF37.Cover

namespace ZiminF37.Controls

theorem empty_free : Free 3 ([] : List Letter) := free_of_length (by decide)

theorem six_a_free : Free 3 ([0,0,0,0,0,0] : List Letter) :=
  free_of_checkFree (by decide +kernel)

/-- A, B and C all map to the same one-letter word. -/
theorem seven_a_morphic : MorphicInstance 3 ([0,0,0,0,0,0,0] : List Letter) := by
  exact ⟨fun _ => [0], fun _ _ => List.cons_ne_nil _ _, rfl⟩

/-- Two copies of aba may touch without creating a rank-three pattern. -/
theorem abaaba_touching :
    OccursAt ([0,1,0] : List Letter) [0,1,0,0,1,0] 0 ∧
    OccursAt ([0,1,0] : List Letter) [0,1,0,0,1,0] 3 ∧
    Free 3 ([0,1,0,0,1,0] : List Letter) :=
  ⟨by decide +kernel, by decide +kernel, free_of_length (by decide)⟩

/-- Increasing the distance from three to four introduces the nonempty image [2]. -/
theorem abacaba_separated : Contains 3 ([0,1,0,2,0,1,0] : List Letter) :=
  separated_occurrences (n := 2) (p := 0) (q := 4) (v := [0,1,0]) (by decide)
    (instance_two_iff.mpr ⟨[0], [1], by decide, by decide, rfl⟩)
    (by decide +kernel) (by decide +kernel) (by decide)

/-- A = ab, B = c, C = d. This tests the whole image before normalizing its initial A. -/
theorem abcabdabcab_morphic : MorphicInstance 3 ([0,1,2,0,1,3,0,1,2,0,1] : List Letter) :=
  (instance_iff_morphic (by decide : 1 ≤ 3)).mp
    (instance_three_iff.mpr ⟨[0,1], [2], [3], by decide, by decide, by decide, rfl⟩)

theorem alphabet_encoding :
    ([0,1,2,3,4,5,6] : List Letter).map encodeLetter = ['a','b','c','d','e','f','g'] := by
  decide +kernel

end ZiminF37.Controls
