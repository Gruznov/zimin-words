import ZiminF34.Exact

namespace ZiminF34.L6.Tests
open L3 L5

set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

-- Corrupt one endpoint while retaining its order and opposite pair.
example : hosts ([0,1,2,3],0) ≠ ({[1,2,3],[0,2,3]} : Finset Vertex) := by decide +kernel

-- Omit the edge 01, or replace it with an extra copy of edge 02.
private def truncated := (rows false).drop 1
example : (truncated.map Prod.fst).toFinset ≠ edges false := by decide +kernel
example : (((truncated.take 1 ++ truncated).map Prod.fst).toFinset).card = 5 ∧
    ((truncated.take 1 ++ truncated).length = 6) := by decide +kernel

-- Two contributions on different hosts of the same edge, then saturation.
example : clip (1+1) = 2 ∧ clip (2+1) = 2 ∧ clip (1+1)-clip 1 = 1 ∧
    clip (2+1)-clip 2 = 0 := by decide +kernel

private def a : Vertex := [0,1,3]
private def b : Vertex := [0,2,1]
private def d : Vertex := [0,3,2]
private def e : Vertex := [1,2,3]

-- The count is charged to a single actual endpoint. This is a numerical
-- relaxation, so its counts do not claim realization by any free word.
private def star (i : Edge) (v : Vertex) : Nat := if v = a ∧ v ∈ hosts i then 2 else 0
private def lossStar (v : Vertex) : Int := if v = a then 2 else 0

example : (touching false ∅).card = 0 ∧ (touching false {a}).card = 3 ∧
    (touching false {a,b}).card = 5 := by decide +kernel

example : (∀ v ∈ vertices false,
    (lossStar v = 0 → ∑ i ∈ edges false, star i v = 0) ∧
    (lossStar v = 1 → ∑ i ∈ edges false, star i v ≤ 2)) ∧
    (∀ i ∈ edges false, ∀ v ∈ vertices false, v ∉ hosts i → star i v = 0) ∧
    (∑ i ∈ edges false, clip (∑ v ∈ vertices false, star i v)) = 6 ∧
    2 * (∑ v ∈ vertices false, lossStar v) = 4 := by decide +kernel

private def twoHeavy (i : Edge) (v : Vertex) : Nat :=
  if v ∈ ({a,b} : Finset Vertex) ∧ v ∈ hosts i then 2 else 0

-- A single loss-one vertex takes two ends on one incident edge.
private def lightOnly (i : Edge) (v : Vertex) : Nat :=
  if i = ([0,1,2,3],0) ∧ v = a then 2 else 0
example : (∑ i ∈ edges false, lightOnly i a) = 2 ∧
    (∀ v ∈ vertices false, v ≠ a → ∑ i ∈ edges false, lightOnly i v = 0) ∧
    (∑ i ∈ edges false, clip (∑ v ∈ vertices false, lightOnly i v)) = 2 := by decide +kernel

-- The two small vertices have a common edge with exactly zero credit.
example : ∃ i ∈ edges false, hosts i = {d,e} ∧
    clip (∑ v ∈ vertices false, twoHeavy i v) = 0 := by decide +kernel
example : (∑ i ∈ edges false, clip (∑ v ∈ vertices false, twoHeavy i v)) = 10 := by decide +kernel

-- The independent bound of twelve credits already suffices at L = 5.
example : 2 * ((edges true).card : Int) = 2 + 2 * 5 := by decide +kernel

example : (witness.take 0).length = 0 ∧ Free 3 (witness.take 0) := free_prefix 0 (by decide)
example : ¬ UnavoidableAt 1098 := fun h => by have := (unavoidableAt_iff 1098).mp h; omega
example : UnavoidableAt 1099 := (unavoidableAt_iff 1099).mpr le_rfl
example (N : Nat) : MorphicUnavoidableAt N ↔ 1099 ≤ N := morphicUnavoidableAt_iff N

-- The two separated letters form a subsequence but have no contiguous factor address.
example : ¬ Factor [0,2] ([0,1,2] : List Letter) := by
  rintro ⟨l,r,h⟩
  have n := congrArg List.length h
  simp at n
  cases l with
  | nil =>
    have one : (1 : Letter) ≠ 2 := by decide
    simp [one] at h
  | cons x xs =>
    cases xs with
    | nil =>
      have one : (1 : Letter) ≠ 0 := by decide
      simp [one] at h
    | cons y ys => simp at n <;> omega

end ZiminF34.L6.Tests
