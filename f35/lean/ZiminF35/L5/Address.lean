import ZiminF35.L5.Window
import ZiminF35.L2.Final

namespace ZiminF35.L5
open L3 L4

def number (u : Address) : Nat := L2.label u.1 u.2.1 u.2.2.1 u.2.2.2
def code (m : Mark) := number (address m)
theorem number_bound : ∀ u, number u < 32 := by decide +kernel
theorem number_unique : ∀ u v, number u = number v → u=v := by decide +kernel
theorem number_onto : ∀ i : Fin 32, ∃ u, number u = i.val := by decide +kernel

theorem code_unique {m n : Mark} (hm : m ∈ marks 3) (hn : n ∈ marks 3) (same : m.order=n.order) (eq : code m=code n) : m=n := by
  rw [← from_address_key hm,← from_address_key hn]; exact congrArg₂ fromAddress same (number_unique _ _ eq)

private theorem reflect_phase_table : ∀ a b c d : Letter, [a,b,c,d].Nodup →
    cycle [a,d,c,b]=revOrder (cycle [a,b,c,d]) ∧ phaseOf (cycle [a,d,c,b]) a = -(phaseOf (cycle [a,b,c,d]) a) := by decide +kernel

theorem mark_reflection {m : Mark} (hm : m ∈ marks 3) :
    (reflectMark m).order=revOrder m.order ∧ (address (reflectMark m)).1= -(address m).1 ∧
    width (reflectMark m) 0=width m 2 ∧ width (reflectMark m) 1=width m 1 ∧ width (reflectMark m) 2=width m 0 := by
  obtain ⟨a,b,c,d,i,j,k,rfl,nd,_⟩ := mark_three_shape hm
  exact ⟨(reflect_phase_table _ _ _ _ nd).1,(reflect_phase_table _ _ _ _ nd).2,rfl,rfl,rfl⟩

private theorem price_table : ∀ u : Address,
    (L2.lengthOf u.2.1 : Int) = bitWidth u.2.1 ∧ (L2.lengthOf u.2.2.2 : Int)=bitWidth u.2.2.2 ∧
    (L2.middle (number u) : Int)=bitWidth u.2.2.1 ∧
    (L2.weightF (number u) : Int)=8*(bitWidth u.2.2.1:Int)+premium (bitWidth u.2.1) (bitWidth u.2.2.1) (bitWidth u.2.2.2) ∧
    (L2.weightR (number u) : Int)=8*(bitWidth u.2.2.1:Int)+premium (bitWidth u.2.2.2) (bitWidth u.2.2.1) (bitWidth u.2.1) := by decide +kernel

theorem price_code {m : Mark} (hm : m ∈ marks 3) :
    (L2.lengthOf (address m).2.1 : Int)=width m 0 ∧ (L2.lengthOf (address m).2.2.2 : Int)=width m 2 ∧
    (L2.middle (code m) : Int)=width m 1 ∧ (L2.weightF (code m) : Int)=wt m ∧ (L2.weightR (code m) : Int)=wt (reflectMark m) := by
  obtain ⟨a,b,c,d,i,j,k,rfl,nd,hi,hj,hk⟩ := mark_three_shape hm
  have K := price_table (address (⟨a,[(b,i),(c,j),(d,k)]⟩ : Mark))
  rcases hi with rfl|rfl <;> rcases hj with rfl|rfl <;> rcases hk with rfl|rfl <;>
    simpa [code,address,reflectMark,width,wt,bitWidth,premium] using K

end ZiminF35.L5
