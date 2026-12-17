import L1Reference

namespace ZiminF37

variable {α : Type*} [DecidableEq α]

def coveredStarts (anchor : List α → Nat) : Nat → Nat → List α → Bool
  | 0, _, _ | _, _, [] => true
  | n + 1, i, x :: t =>
    (match firstBlock (x :: t) with
      | none => true
      | some b => decide (anchor b ≤ i ∧ i ≤ anchor b + b.length)) &&
    coveredStarts anchor n (i + 1) t

def strictStarts (anchor : List α → Nat) : Nat → Nat → List α → Bool
  | 0, _, _ => true
  | _ + 1, _, [] => false
  | n + 1, i, x :: t =>
    (match firstBlock (x :: t) with
      | none => false
      | some b => decide (anchor b ≤ i ∧ i ≤ anchor b + b.length)) &&
    strictStarts anchor n (i + 1) t

inductive AnchorPages where
  | page (data : Nat)
  | branch (cut : Nat) (left right : AnchorPages)

def AnchorPages.pageAt (i : Nat) : AnchorPages → Nat
  | .page data => data
  | .branch cut left right => if i < cut then left.pageAt i else right.pageAt i

def AnchorPages.get (t : AnchorPages) (i : Nat) : Nat :=
  (t.pageAt (i / 128) >>> (21 * (i % 128))) % 2097152

axiom seeds : AnchorPages
axiom positions : AnchorPages

def lookupAnchor (seeds positions : AnchorPages) (block : List Letter) : Nat :=
  let key := block.foldl (fun k x => 7 * k + x.val) 1
  let seed := seeds.get (key % 262133)
  positions.get (key * (1 + 11400714819323198485 * seed) % 170141183460469231731687303715884105727 % 1376923)

noncomputable def anchor (block : List Letter) : Nat :=
  lookupAnchor seeds positions block

axiom pilot0 : coveredStarts anchor 512 0 (witness.drop 0) = true
axiom pilot1 : coveredStarts anchor 512 512 (witness.drop 512) = true
axiom pilot14 : coveredStarts anchor 512 7168 (witness.drop 7168) = true
axiom pilot2789 : coveredStarts anchor 512 1427968 (witness.drop 1427968) = true
axiom pilot3389 : coveredStarts anchor 524 1735168 (witness.drop 1735168) = true
axiom pilotAdjacent : coveredStarts anchor 1024 0 (witness.drop 0) = true

def seamBlock : List Letter := [1, 1, 5, 2, 6, 4, 0, 0, 3, 3, 1]

axiom boundary508 : firstBlock (witness.drop 508) = some seamBlock
axiom boundary518 : firstBlock (witness.drop 518) = some seamBlock
def longBlock : List Letter := [5, 5, 1, 1, 6, 6, 4, 4, 2, 2, 0, 0, 3, 3, 1, 6, 6, 4, 4, 2, 2, 0, 0, 3, 3, 1, 6, 6, 4, 4, 2, 2, 0, 0, 3, 3, 5]

axiom longBlock7381 : firstBlock (witness.drop 7381) = some longBlock
def spillBlock : List Letter := [1, 2, 2, 5, 5, 3, 3, 0, 0, 4, 4, 6, 6, 2, 5, 5, 3, 3, 0, 0, 4, 4, 6, 6, 2, 5, 5, 3, 3, 0, 0, 4, 4, 6, 6, 1]

axiom spill1428479 : firstBlock (witness.drop 1428479) = some spillBlock
def touchBlock : List Letter := [2, 1, 1, 3, 3, 5, 5, 4, 4, 0, 2]

axiom touch1735175 : firstBlock (witness.drop 1735175) = some touchBlock

noncomputable def badAnchor (b : List Letter) : Nat := if b = seamBlock then 509 else anchor b
axiom seamAnchor : anchor seamBlock = 508
axiom badAnchor508 : coveredStarts badAnchor 1 508 (witness.drop 508) = false
axiom truncated508 :
    firstBlock ((witness.drop 508).take 4) = none ∧
    strictStarts anchor 1 508 ((witness.drop 508).take 4) = false
axiom rightEdge : anchor touchBlock = 1735164 ∧ anchor touchBlock + touchBlock.length = 1735175
axiom gapRejected : coveredStarts anchor 1 1735176 (witness.drop 1735175) = false
axiom noMoreReturns :
    (witness.drop 1735678).length = 14 ∧
    (List.range 14).all (fun i => (firstBlock ((witness.drop 1735678).drop i)).isNone) = true

axiom firstBlock_some_append {u b : List α} (hu : firstBlock u = some b)
    (v : List α) : firstBlock (u ++ v) = some b
axiom coveredStarts_of_strict {anchor : List α → Nat} (n i : Nat) (u v : List α)
    (h : strictStarts anchor n i u = true) :
    coveredStarts anchor n i (u ++ v) = true
axiom coveredStarts_compose (anchor : List α → Nat) (n m i : Nat) (w : List α)
    (first : coveredStarts anchor n i w = true)
    (next : coveredStarts anchor m (i + n) (w.drop n) = true) :
    coveredStarts anchor (n + m) i w = true
axiom covered_of_starts (anchor : List α → Nat) (n i : Nat) (w : List α)
    (part : coveredStarts anchor n i w = true)
    (rest : covered anchor (i + n) (w.drop n) = true) : covered anchor i w = true

end ZiminF37
