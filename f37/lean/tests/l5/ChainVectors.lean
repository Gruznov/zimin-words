import ZiminF37.L5.Repeats
import ZiminF37.CheckFree
import Lean.Data.Json

/-!
Executable controls outside the proof closure. For every rank one to four, entry
length and internal width vector, realize five chain shapes, with and without an
earlier return in a separate piece. Print the actual scan, the concrete keys,
multiplicities, distinct and doubled sets (via membership and cardinalities),
budget components, row totals and loss. See chains.py for a direct computation.
-/
namespace ZiminF37.L5.ChainTest

open L3 L4
open Lean (Json toJson)

private def runOf (i n : Nat) : List Letter :=
  List.replicate n ⟨i % 7, Nat.mod_lt _ (by decide)⟩

private def entry (w : List Letter) (g : Charge) : Json :=
  let k := g.chain
  let r := k.rank
  let u := used w k
  let ds := doubled w k
  let budget := ∑ m ∈ u, beta r m
  let paid := chainPay w k
  let off := beta r (key g) - pay g
  let other := ∑ m ∈ u.erase (key g), (beta r m - alpha r m)
  let extra := ∑ m ∈ ds, alpha r m
  Json.arr #[toJson k.first, toJson k.last, toJson u.card, toJson ds.card,
    toJson budget, toJson paid, toJson (budget - paid), toJson off, toJson other, toJson extra]

private def charge (w : List Letter) (a : Charge) : Json :=
  let k := a.chain
  let mark := key a
  Json.arr #[toJson a.pieceId, toJson a.runId, toJson a.start, toJson a.finalPos,
    toJson k.rank, toJson a.before.length, toJson (mark.spell.map Fin.val),
    toJson (pay a), toJson (alpha k.rank mark), toJson (beta k.rank mark),
    toJson (multiplicity w k mark), toJson (decide (mark ∈ used w k)),
    toJson (decide (mark ∈ doubled w k))]

private def report (w : List Letter) : IO Unit := do
  let cs := scan w
  let firsts := cs.filter (fun a => a.runId == a.chain.first)
  let row := Json.arr #[toJson (w.map Fin.val), toJson (checkFree w),
    toJson (cs.map (charge w)), toJson (firsts.map (entry w)),
    toJson ((List.range 6).map fun i => rowPay w (i + 1)), toJson (H w)]
  IO.println ("L5_CHAIN " ++ row.compress)

private def emit : IO Unit := do
  for r in [1:5] do
    let p := r + 1
    for k in [p:8] do
      for mask in [:2^r] do
        let x := (List.range r).map fun i => 1 + mask / 2^i % 2
        let m := 1 + (r + k + mask) % 2
        let block := m :: x
        let changed := m :: (3 - x.headD 1) :: x.drop 1
        -- Singleton, repeated entry, later repeat, p+1 distinct, all phases doubled.
        let shapes := [[m], block ++ [1], changed ++ [m, 1], changed ++ [1], block ++ block]
        for (extra, mode) in shapes.zipIdx do
          let lead := 1 + (mask + mode) % 2
          let initial := (List.range (k - p)).flatMap fun i => runOf (i + p) lead
          let cyclic := (block ++ extra).zipIdx.flatMap fun (n, i) => runOf (i % p) n
          let w := initial ++ cyclic
          let d := if p < k then p else 0
          let len := if p < k then lead else m
          let cut := if len == 2 && mask % 3 == 0 then 4 else 2
          let a := runOf (d + 1) 1
          report w
          report (a ++ runOf (d + 2) 1 ++ a ++ runOf d cut ++ w)

#eval emit

end ZiminF37.L5.ChainTest
