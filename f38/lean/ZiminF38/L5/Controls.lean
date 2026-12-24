import ZiminF38.L5.Final

/-! Exact computations in the kernel, outside the import closure of Final. -/
namespace ZiminF38.L5.Tests
open L3 L4
set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

private def sample (xs : List Nat) : Mark :=
  ⟨7, xs.zipIdx.map fun p => (⟨p.2 % 8, Nat.mod_lt _ (by decide)⟩, p.1)⟩

private def gap (xs : List Nat) : Int :=
  beta xs.length (sample xs) - 2 * alpha xs.length (sample xs)

theorem attained_minima :
    gap [1] = 27 ∧ gap [1,1] = 18 ∧ gap [1,1,1] = 9 ∧
    gap [1,1,1,1] = 2 ∧ gap [1,1,1,1,2] = 2 := by decide +kernel

theorem ordered_fifth :
    gap [2,1,1,1,1] = 4 ∧ gap [1,1,1,2,2] = 2 ∧ gap [1,2,1,1,2] = 4 := by
  decide +kernel

theorem no_extension_to_six :
    gap [1,1,1,1,2,1] = -1 ∧ gap [1,2,1,1,1,1] = 1 := by decide +kernel

theorem double_seventh :
    beta 7 (sample [1,2,1,2,2,1,1]) = 5 ∧ gap [1,2,1,2,2,1,1] = -5 := by
  decide +kernel

theorem strict_reserves :
    ([1,2,3,4,5] : List Nat).map (fun r : Nat => (r : Int) * margin r - 6) =
      [21,30,21,2,4] := by decide +kernel

private def mixed : List Letter := [0,1,0,1,0,0,1]

theorem local_repeat :
    ((scan mixed).map fun a => (key a).spell) = [[0,1,0],[1,0,1],[0,1,0],[1,0,0,1]] ∧
    (scan mixed).map allowance = [39,6,6,6] ∧ (scan mixed).map (pay mixed) = [3,3,6,3] := by
  decide +kernel

theorem true_later_deficit :
    (scan [3,0,1,2,3,0]).map allowance = [21,6] ∧
    (scan [3,0,1,2,3,0]).map (pay [3,0,1,2,3,0]) = [3,3] := by decide +kernel

end ZiminF38.L5.Tests
