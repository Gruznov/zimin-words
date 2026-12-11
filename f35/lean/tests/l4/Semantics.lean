import ZiminF35.L4.Final
import ZiminF35.CheckFree

open ZiminF35 (Free free_of_checkFree)
open ZiminF35.L3 ZiminF35.L4

private def paymentView (w : List Letter) :=
  (scan w).map fun a => (a.before.length, a.internal.length, pay a)
private def doubledPrefix (k : Nat) (x : Letter) : List Letter :=
  (([0,1,2,3,4] : List Letter).take k).flatMap (List.replicate 2) ++ [x]

-- Every legal position of the return in each full pre-state.
example : paymentView (doubledPrefix 2 0) = [(2,1,2)] := by decide +kernel
example : paymentView (doubledPrefix 3 1) = [(3,1,4)] := by decide +kernel
example : paymentView (doubledPrefix 3 0) = [(3,2,2)] := by decide +kernel
example : paymentView (doubledPrefix 4 2) = [(4,1,6)] := by decide +kernel
example : paymentView (doubledPrefix 4 1) = [(4,2,4)] := by decide +kernel
example : paymentView (doubledPrefix 4 0) = [(4,3,2)] := by decide +kernel
example : paymentView (doubledPrefix 5 3) = [(5,1,8)] := by decide +kernel
example : paymentView (doubledPrefix 5 2) = [(5,2,6)] := by decide +kernel
example : paymentView (doubledPrefix 5 1) = [(5,3,4)] := by decide +kernel
example : paymentView (doubledPrefix 5 0) = [(5,4,2)] := by decide +kernel
example : (steps (runsFrom 0 [0,1,2,3,4])).map (fun s => (s.rank,slack s)) =
    [(0,0),(0,1),(0,1),(0,0),(0,0)] := by decide +kernel
example : scan [] = [] ∧ phi [] = 10 ∧ lossZero [] = 70 := by decide +kernel
example : (scan [0,1,1,1,0]).isEmpty ∧ (pieces [0,1,1,1,0]).length = 2 := by decide +kernel

-- Regression words with their actual scan payments.
private def shifted : List Letter := [0,1,2,3,0,4,1,2,3,0,1]
private def orderABCD : List Letter := [0,1,2,3]
private def entries := (scan shifted).filter (fun a => a.internal.length == 3)
example : Free 3 shifted := free_of_checkFree (by decide +kernel)
example : entries.map (fun a => (a.chain.first,(key a).order,(address (key a)).1,pay a)) =
    [(4,orderABCD,0,1),(10,orderABCD,1,2)] := by decide +kernel
example : entries.map (fun a => ((address (key a)).2, bonus 3 (key a))) =
    [((false,false,false),1),((false,false,false),1)] := by decide +kernel
example : ([1,2,3,4] : List Nat).map (rowPay shifted) = [0,0,3,4] := by decide +kernel
example : orderPay shifted orderABCD = 3 ∧ orderLoss shifted orderABCD = 109 := by decide +kernel
example : revOrder orderABCD = [0,3,2,1] := by decide +kernel

private def seventeen : List Letter :=
  [0,1,2,3,0,1,2,3,0,1,2,3,3,0,1,2,2,3,0,1,1,2,3,0]
private def longChain : ChainId := ⟨0,3,4,20⟩
example : Free 3 seventeen := free_of_checkFree (by decide +kernel)
example : (members seventeen longChain).card = 17 ∧ (used seventeen longChain).card = 13 ∧
    chainPay seventeen longChain = 20 := by decide +kernel
example : (scan seventeen).map (fun a => (address (key a)).1) =
    (List.range 17).map (fun i => (i : Fin 4)) := by decide +kernel

private def longRuns : List Letter := ([0,1,2,3,4] : List Letter).flatMap (List.replicate 6)
example : Free 3 longRuns := free_of_checkFree (by decide +kernel)
example : (pieces longRuns).length = 6 ∧ (deleted longRuns).card = 10 ∧ scan longRuns = [] := by decide +kernel
private def repeatWord : List Letter := [0,1,2,3,0,1,2,3,0]
private def repChain : ChainId := ⟨0,3,4,8⟩
example : (members repeatWord repChain).card = 5 ∧ (used repeatWord repChain).card = 4 ∧
    chainPay repeatWord repChain = 5 ∧ delta repeatWord repChain = 16 := by decide +kernel
example : [premium 1 1 1,premium 1 1 2,premium 1 2 1,premium 1 2 2,
    premium 2 1 1,premium 2 1 2,premium 2 2 1,premium 2 2 2] = [1,2,1,1,4,4,1,2] := by decide +kernel
example : (∑ u : Address, wt (fromAddress orderABCD u)) = 448 := by decide +kernel
