import ZiminF37.L7.Table
import ZiminF37.CheckFree
import Lean.Data.Json

/-!
Executable controls outside the proof closure. Emit the encoded finite tables
and the actual paired budgets on free words. The companion budgets.py rebuilds
the premiums from the marked edges, then reconstructs both scans from letters.
-/
namespace ZiminF37.L7.BudgetTest

open L3 L4 L6
open Lean (Json toJson)

private def report (tag : String) (data : Array Json) : IO Unit :=
  IO.println (tag ++ " " ++ (Json.arr data).compress)

private def tables : IO Unit := do
  for n in [:32] do
    let x := digit n 5
    let m : Mark := ⟨0, [(1, x 0), (2, x 1), (3, x 2), (4, x 3), (5, x 4)]⟩
    report "L7_ROW" #[toJson n, toJson ((List.range 5).map x),
      toJson (index (x 0) (x 1) (x 2) (x 3) (x 4)), toJson (premium m),
      toJson (phaseWeight m), toJson (budget m), toJson (payment n), toJson (rowOK n)]
  for n in [:64] do
    let v := vertex n
    let ix := List.range 6
    report "L7_VERTEX" #[toJson n, toJson (ix.map v), toJson (ix.map (projection n)),
      toJson (ix.map fun i => 6 * (v i + v (i+1))), toJson (vertexOK n)]

private def item (w : List Letter) (a : Charge) : Json :=
  let m := key a
  Json.arr #[toJson a.start, toJson a.finalPos, toJson (a.label.map Fin.val),
    toJson (a.internal.map fun r => r.size), toJson (pay a), toJson (multiplicity w a.chain m),
    toJson (phaseWeight m), toJson (premium m), toJson (budget m)]

private def chain (w : List Letter) (k : ChainId) : Json :=
  let h := opposite w k
  let ms := used w k
  Json.arr #[toJson k.pieceId, toJson k.first, toJson k.last,
    toJson (read w k 0).before.length, toJson (read w.reverse h 0).before.length,
    toJson (chainPay w k), toJson (chainPay w.reverse h), toJson (pairPay w k),
    toJson (endWeight w k), toJson ms.card, toJson (∑ m ∈ ms, budget m),
    toJson ((charges w k).map (item w))]

private def word (w : List Letter) : IO Unit := do
  let entries := (scan w).filter fun a => a.chain.rank == 5 && a.runId == a.chain.first
  report "L7_WORD" #[toJson (w.map Fin.val), toJson (checkFree w),
    toJson (rowPay w 5), toJson (rowPay w.reverse 5), toJson (entries.map fun a => chain w a.chain)]

private def runOf (i n : Nat) : List Letter :=
  List.replicate n ⟨i % 7, Nat.mod_lt _ (by decide)⟩

private def cyclic (widths : List Nat) : List Letter :=
  widths.zipIdx.flatMap fun (size, i) => runOf (i % 6) size

private def framed (w : List Letter) (mode : Nat) : List Letter :=
  runOf 6 (mode % 2) ++ w ++ runOf 6 (mode / 2)

private def emit : IO Unit := do
  tables
  word []
  word [0,1,2]
  for mask in [:64] do
    let v := vertex mask
    let x := (List.range 6).map v
    let cycle := x ++ x ++ x
    let block := cyclic cycle
    -- Every vertex, with all four possible tail pairs at N = 1 and N = 12.
    for mode in [:4] do
      word (framed (cyclic (cycle.take 7)) mode)
      word (framed block mode)
    for n in [2,6,7,11] do
      word (framed (cyclic (cycle.take (6+n))) (mask % 4))
    -- N = 8, the repeated label is not the first one.
    let changed := [v 0, 3 - v 1, v 2, v 3, v 4, v 5]
    word (framed (cyclic (x ++ changed ++ x.take 2)) (mask % 4))
    word ([1,0,1,0,0] ++ block ++ [5,5,3,2,3])
    -- N = 14, partial doubling only.
    let part := [v 0, 3 - v 1, 3 - v 2, v 3, v 4, v 5]
    word (framed (cyclic (x ++ x ++ part ++ x.take 2)) (mask % 4))
    -- N = 24, two six-edge stars with disjoint concrete labels.
    let y := [3 - v 0, v 1, v 2, v 3, v 4, 3 - v 5]
    word (framed (cyclic (x ++ x ++ [v 0] ++ y.drop 1 ++ y ++ y)) (mask % 4))
    -- Two maximal chains in one piece and two chains separated by a triple.
    if mask < 32 then
      let mid := (List.range 5).flatMap fun i => runOf (i+1) (v (i+1))
      word ([0] ++ mid ++ [0,6] ++ mid ++ [6])
      word ([0] ++ mid ++ [0,0,0,6,5,4,3,2,0])

#eval emit

end ZiminF37.L7.BudgetTest
