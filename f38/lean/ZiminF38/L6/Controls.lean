import ZiminF38.L6.Final

/-! # Kernel controls, outside the dependency closure of Final -/
namespace ZiminF38.L6.Tests
open L3 L4 L5
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem checksum : weights.length = 64 ∧ weights.sum = 684 ∧ G 0 = 7 ∧ G 63 = 12 := by
  decide +kernel

theorem per_profile : ((List.range 64).map (fun i =>
    14 * firstPrice 6 (decode i) + G i)).sum = 8748 := by decide +kernel

theorem high_bit :
    code (fun i => if i = 0 then 2 else 1) = 32 ∧
    code (fun i => if i = 5 then 2 else 1) = 1 ∧ G 4 = 14 ∧ G 8 = 7 := by
  decide +kernel

theorem extremes : incident (vertex 0) = 49 ∧ 14 * triple (vertex 0) 2 = 42 ∧
    incident (vertex 127) = 84 ∧ 14 * triple (vertex 127) 2 = 84 := by decide +kernel

private def badEdge (i : Nat) : Int :=
  let v := code (projection (vertex 127) i)
  if v = 63 then 11 else G v

/-- This fails the local inequality itself, independently of any table sum. -/
theorem mutant :
    ((List.range 7).map badEdge).sum = 77 ∧
    ((List.range 7).map badEdge).sum < 14 * triple (vertex 127) 2 := by decide +kernel

theorem omitted_coordinate :
    code (projection (vertex 64) 0) = 0 ∧ code (projection (vertex 64) 1) = 1 ∧
    code (projection (vertex 64) 6) = 32 ∧
    triple (vertex 64) 0 ≠ triple (vertex 64) 2 := by decide +kernel

private def names (w : List Letter) := (scan w).map fun a => (key a).spell

theorem local_only :
    names [0,1,0,1,0,0,1] = [[0,1,0],[1,0,1],[0,1,0],[1,0,0,1]] ∧
    names [0,1,1,0,1,0,1] = [[0,1,1,0],[1,0,1],[0,1,0],[1,0,1]] := by decide +kernel

end ZiminF38.L6.Tests
