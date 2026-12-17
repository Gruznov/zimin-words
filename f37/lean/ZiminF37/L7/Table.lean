import ZiminF37.L6.Final

/-!
# L7 · The scaled premium and the forward label budget

Finite checks ported from the accepted L0 pilot. Vertex and Space
transfer them to actual widths and to the rank-five label space.
-/

namespace ZiminF37.L7
open L3 L4 L6

section Finite

set_option maxHeartbeats 4000000
set_option maxRecDepth 8192

def values : List Nat :=
  [3,3,3,7,3,3,4,4,3,4,3,5,4,4,4,4,
   3,3,4,5,3,3,4,4,3,4,4,4,3,4,4,4]

def index (a b c d e : Nat) : Nat :=
  16*(a-1) + 8*(b-1) + 4*(c-1) + 2*(d-1) + (e-1)

def G (a b c d e : Nat) : Nat :=
  values.getD (index a b c d e) 0

/-- Most significant bit first, with binary digits shifted to lengths 1 and 2. -/
def digit (n bits i : Nat) : Nat := 1 + (n >>> (bits - 1 - i)) % 2

def rowOK (n : Nat) : Bool :=
  let v := digit n 5
  decide (index (v 0) (v 1) (v 2) (v 3) (v 4) = n ∧
          3 ≤ G (v 0) (v 1) (v 2) (v 3) (v 4))

def payment (n : Nat) : Nat :=
  let v := digit n 5
  6 * (2 * v 2 + v 1 + v 3) + G (v 0) (v 1) (v 2) (v 3) (v 4)

def vertex (n i : Nat) : Nat := digit n 6 (i % 6)

def projection (n j : Nat) : Nat :=
  let v := vertex n
  G (v (j+1)) (v (j+2)) (v (j+3)) (v (j+4)) (v (j+5))

def vertexOK (n : Nat) : Bool :=
  let v := vertex n
  let total := ((List.range 6).map (projection n)).sum
  (List.range 6).all fun i => decide (6 * (v i + v (i+1)) ≤ total)

theorem rows : values.length = 32 ∧ (List.range 32).all rowOK = true := by
  decide +kernel

theorem sumG : values.sum = 120 := by decide +kernel

theorem sumPayment : ((List.range 32).map payment).sum = 1272 := by decide +kernel

theorem vertices : (List.range 64).all vertexOK = true := by decide +kernel

end Finite

/-- The order of the five widths is the forward order, even after pairing. -/
def bonus5 (a b c d e : Int) : Int := G a.toNat b.toNat c.toNat d.toNat e.toNat

def premium (m : Mark) : Int :=
  bonus5 (width m 0) (width m 1) (width m 2) (width m 3) (width m 4)

def budget (m : Mark) : Int := 2 * phaseWeight m + premium m

end ZiminF37.L7
