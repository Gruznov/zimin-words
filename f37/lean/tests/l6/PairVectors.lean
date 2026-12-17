import ZiminF37.L6.Payment
import ZiminF37.CheckFree
import Lean.Data.Json

/-!
Executable controls outside the proof closure. Print both scans, including the
actual distinct tails and original coordinates, then pair the physical chains
using L6. The independent computation in pairs.py starts from literal words.
-/
namespace ZiminF37.L6.PairTest

open L3 L4
open Lean (Json toJson)

private def runs (rs : List Run) : List (List Nat) :=
  rs.map fun r => [r.letter.val, r.start, r.size]

private def ident (k : ChainId) : List Nat := [k.pieceId, k.rank, k.first, k.last]

private def physical (a : Charge) : Json :=
  Json.arr #[toJson (ident a.chain), toJson a.runId, toJson a.start, toJson a.finalPos,
    toJson (runs a.before), toJson ((key a).spell.map Fin.val),
    toJson (a.internal.map fun r => r.size), toJson (pay a)]

private def view (w : List Letter) : Json :=
  let cs := (scan w).filter fun a => a.chain.rank == 5
  Json.arr #[toJson (checkFree w), toJson ((pieces w).map fun j => runs (pieceRuns w j)),
    toJson (rowPay w 5), toJson (cs.map physical)]

private def pair (w : List Letter) (k : ChainId) : Json :=
  let h := opposite w k
  let cs := charges w k
  let links := cs.map fun a =>
    let b := mirrorCharge w k a
    Json.arr #[toJson a.runId, toJson b.pieceId, toJson b.runId, toJson b.start,
      toJson b.finalPos, toJson (b.label.map Fin.val)]
  let ms := cs.map key
  let q := pairPay w k
  Json.arr #[toJson (ident k), toJson (ident h), toJson (opposite w.reverse h == k),
    toJson (countSteps k), toJson links, toJson (entryBonus w k),
    toJson (entryBonus w.reverse h), toJson (chainPay w k), toJson (chainPay w.reverse h),
    toJson q, toJson (2 * (ms.map fun m => width m 2).sum), toJson (ms.map phaseWeight),
    toJson (endWeight w k), toJson (6 * q)]

private def report (w : List Letter) : IO Unit := do
  let entries := (scan w).filter fun a => a.chain.rank == 5 && a.runId == a.chain.first
  let row := Json.arr #[toJson (w.map Fin.val), view w, view w.reverse,
    toJson (entries.map fun a => pair w a.chain)]
  IO.println ("L6_PAIR " ++ row.compress)

private def runOf (i n : Nat) : List Letter :=
  List.replicate n ⟨i % 7, Nat.mod_lt _ (by decide)⟩

private def emit : IO Unit := do
  report []
  report [0,1,2]
  for mask in [:32] do
    let x := (List.range 5).map fun i => 1 + mask / 2^i % 2
    let block := 1 :: x
    -- Every singleton profile with each of the four possible entry-tail pairs,
    -- a two-return chain, then entry repeats, later repeats and doubled cycles.
    for n in [1,2,7,8,12] do
      let extra := if n == 8 then 1 :: (3 - x.headD 1) :: x.drop 1 else block
      let sizes := (block ++ extra ++ block).take (6 + n)
      let w := sizes.zipIdx.flatMap fun (size, i) => runOf (i % 6) size
      for mode in [:4] do
        if n == 1 || mode == mask % 4 then
          report (runOf 6 (mode % 2) ++ w ++ runOf 6 (mode / 2))
      if n == 7 then
        report ([1,0,1,0,0] ++ w)
        report (w ++ [0,0,3,2,3])
    let mid := x.zipIdx.flatMap fun (size, i) => runOf (i+1) size
    let cut := runOf 0 (3 + mask % 4)
    -- Unequal retained tips, positive offsets, two chains in one or two pieces,
    -- then a chain between two exact triples.
    report ([0,0,0] ++ mid ++ [0])
    report ([0] ++ mid ++ [0,0,0])
    report ([1,0,1] ++ cut ++ mid ++ [0])
    report ([0] ++ mid ++ cut ++ [3,2,3])
    report ([0] ++ mid ++ [0,6] ++ mid ++ [6])
    report ([0] ++ mid ++ cut ++ [6,5,4,3,2,0])
    report ([1,0,1,0,0,0] ++ mid ++ [0,1,1,1,3,2,3])

#eval emit

end ZiminF37.L6.PairTest
