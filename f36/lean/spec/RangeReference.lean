import L1Reference

namespace ZiminF36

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

axiom anchor : List Letter → Nat

axiom pilot0 : coveredStarts anchor 512 0 (witness.drop 0) = true
axiom pilot1 : coveredStarts anchor 512 512 (witness.drop 512) = true
axiom pilot3 : coveredStarts anchor 512 1536 (witness.drop 1536) = true
axiom pilot96 : coveredStarts anchor 512 49152 (witness.drop 49152) = true
axiom pilot244 : coveredStarts anchor 346 124928 (witness.drop 124928) = true

def seamBlock : List Letter := [4,4,0,0,5,5,1,1,3,3,2,4]

def longBlock : List Letter :=
  [5,5,4,4,3,3,2,2,1,1,0,0,4,4,3,3,2,2,1,1,0,0,4,4,3,3,2,2,1,1,0,0,5]

noncomputable def badAnchor (b : List Letter) : Nat := if b = seamBlock then 502 else anchor b

axiom pilotAdjacent : coveredStarts anchor 1024 0 (witness.drop 0) = true
axiom boundary501 : firstBlock (witness.drop 501) = some seamBlock
axiom boundary512 : firstBlock (witness.drop 512) = some seamBlock
axiom longBlock1718 : firstBlock (witness.drop 1718) = some longBlock
axiom seamAnchor : anchor seamBlock = 501
axiom badAnchor501 : coveredStarts badAnchor 1 501 (witness.drop 501) = false
axiom truncated501 :
    firstBlock ((witness.drop 501).take 11) = none ∧
    strictStarts anchor 1 501 ((witness.drop 501).take 11) = false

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

end ZiminF36
