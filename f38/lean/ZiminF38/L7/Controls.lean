import ZiminF38.L7.Final

/-! # Kernel controls outside the upper-bound closure -/
namespace ZiminF38.L7.Tests
open L3 L4 L5 L6
set_option maxHeartbeats 6000000
set_option maxRecDepth 8192

theorem endpoints : index (fun _ => false) = 0 ∧ index (fun _ => true) = 63 ∧
    priceAt 0 = 6 ∧ priceAt 63 = 12 ∧ G 0 = 7 ∧ G 63 = 12 := by decide +kernel

theorem orientation : index (fun i => decide (i.val = 0)) = 32 ∧
    index (fun i => decide (i.val = 5)) = 1 ∧ G 4 ≠ G 8 := by decide +kernel

private def swap48 (i : Nat) := if i = 4 then G 8 else if i = 8 then G 4 else G i

theorem same_sum : ((List.range 64).map swap48).sum = 684 ∧ swap48 4 ≠ G 4 := by
  decide +kernel

theorem division : (352719360 : Int) = 14 * 25194240 ∧
    (684 : Int) % 14 = 12 ∧ (40320 * 684 : Int) % 14 = 0 ∧
    ((List.range 64).map (fun i => G i / 14)).sum = 21 := by decide +kernel

theorem boundary : (57592728 : Int) + 25194240 = 3 * 27595656 ∧
    (57592728 : Int) + 25194240 < 3 * 27595657 := by decide +kernel

theorem no_chains : rowPay [] 6 = 0 ∧ (chains [] 6).card = 0 ∧ H [] = 480 := by
  decide +kernel

theorem first_return : rowPay [7,0,1,2,3,4,5,6,0] 6 = 6 ∧
    (chains [7,0,1,2,3,4,5,6,0] 6).card = 1 := by decide +kernel

end ZiminF38.L7.Tests
