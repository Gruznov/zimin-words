import ZiminF38.L1

/-! Small regression tests. Row 0 is the true rank-seven representative.
No property of the Python generator is used by these proofs. -/
namespace ZiminF38.Controls
open Pilot Bridge Local

def exampleRow : Nat := 0x675c3210675c3210675c3210675c3210870000
def exampleMarks := (marks exampleRow).map hit

set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem actual : guardRow exampleRow = true ∧
    (marks exampleRow).length = 16 ∧
    Packed.clean (Packed.readRow exampleRow) = true := by decide +kernel

/-- Missing, wrong mode and wrong summary. No check on a file hash. -/
theorem mismatch :
    agrees true (Packed.readRow exampleRow) [] = false ∧
    agrees false (Packed.readRow exampleRow) exampleMarks = false ∧
    agrees true ⟨0,0,0⟩ exampleMarks = false := by decide +kernel

theorem signedExit :
    names (dest exampleRow) = names (dest (exampleRow ^^^ (8 <<< 120))) ∧
    guardRow (exampleRow ^^^ (8 <<< 120)) = false := by decide +kernel

theorem wrongRank : guardRow (exampleRow ^^^ (1 <<< 16)) = false := by decide +kernel

theorem repeatedRow :
    guardRow exampleRow = true ∧
    Packed.clean (Packed.join (Packed.readRow exampleRow) (Packed.readRow exampleRow)) = false :=
  by decide +kernel

def k : List Run := [(0,false),(1,false)]
def k' : List Run := [(1,false),(0,false)]

theorem gapAndOrbit :
    close true (hit (k,0)) (hit (k,3)) = true ∧
    close true (hit (k,0)) (hit (k,4)) = false ∧
    address k = address k' ∧ rawAddress k ≠ rawAddress k' ∧
    close true (hit (k,0)) (hit (k',0)) = false ∧
    close false (hit (k,0)) (hit (k',0)) = true := by decide +kernel

/-- Touching triples are allowed. A seventh copy supplies a positive gap. -/
theorem sevenLetters : ¬ Free 3 ([0,0,0,0,0,0,0] : List Letter) := by
  intro h
  have e := separated_of_free h [0,0,0] 0 4 (triple_minimal 0)
    ⟨[],[0,0,0,0],rfl,rfl⟩ ⟨[0,0,0,0],[],rfl,rfl⟩
  exact (by decide : ¬ 4 ≤ 0 + ([0,0,0] : List Letter).length) e

end ZiminF38.Controls
