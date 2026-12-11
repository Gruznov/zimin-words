import ZiminF35.L4.Marks

namespace ZiminF35.L4
open L3

abbrev Address := Fin 4 × Bool × Bool × Bool

def phaseOf (τ : List Letter) (x : Letter) : Fin 4 := (τ.idxOf x : Fin 4)
def slot (τ : List Letter) (s : Fin 4) := τ[s.val]?.getD 0
def cycleAt (τ : List Letter) (s : Fin 4) :=
  [slot τ s, slot τ (s+1), slot τ (s+2), slot τ (s+3)]
def revOrder (τ : List Letter) := cycle τ.reverse

-- Only four letters enter this finite identity. Widths and words are arbitrary.
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem phase_table : ∀ a b c d : Letter, [a,b,c,d].Nodup →
    let τ := cycle [a,b,c,d]
    cycleAt τ (phaseOf τ a) = [a,b,c,d] ∧ phaseOf τ b = phaseOf τ a + 1 ∧
    revOrder (revOrder τ) = τ ∧ revOrder τ ≠ τ ∧
    ∀ s, (cycleAt τ s).Nodup ∧ cycle (cycleAt τ s) = τ ∧ phaseOf τ (slot τ s) = s := by
  decide +kernel

end ZiminF35.L4
