import ZiminF35.L2.Final
open ZiminF35.L2

example : (Chain.direct ⟨0,false,false,[false]⟩).mask = 1 := by decide +kernel
example : (Chain.direct ⟨3,true,true,[true]⟩).mask = 2147483648 := by decide +kernel
example : (List.ofFn (fun p : Fin 4 => (Chain.direct ⟨p,false,false,[false]⟩).mask)) =
    [1,2,4,8] := by decide +kernel
example : Chain.direct ⟨0,false,false,[true]⟩ = ⟨65536,2,0⟩ := by decide +kernel
example : Chain.direct ⟨0,true,false,[false]⟩ = ⟨16,0,2⟩ := by decide +kernel
example : Chain.Legal ⟨0,false,false,List.replicate 5 false⟩ := by decide +kernel
example : ¬ Chain.Legal ⟨0,false,false,List.replicate 9 false⟩ := by decide +kernel
example : ¬ Spaced [] [0,1,2,3,4,5,6,7,0] := by decide +kernel
example : ¬ Spaced [] [0,1,2,3,0,5,6,7,0] := by decide +kernel
example : ¬ Separate [⟨3,0,0⟩,⟨2,0,0⟩] := by decide +kernel
example : rejects 32 0 0 0 = false := by decide +kernel
example : rejects 32 full 0 16 = false := by decide +kernel

-- The two equal masks have different prices and are distinct model profiles.
example : ∃ p ∈ catalog, ∃ q ∈ catalog, p.mask = q.mask ∧ (p.f ≠ q.f ∨ p.r ≠ q.r) := by
  decide +kernel
