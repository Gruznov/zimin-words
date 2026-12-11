import ZiminF35.L4.PhaseTable
import ZiminF35.L4.Geometry
import ZiminF35.L4.Multiplicity

namespace ZiminF35.L4
open L3

def bitWidth (b : Bool) : Nat := if b then 2 else 1
def address (m : Mark) : Address :=
  (phaseOf m.order m.outer, width m 0 == 2, width m 1 == 2, width m 2 == 2)
def fromAddress (τ : List Letter) (u : Address) : Mark :=
  let (s,a,b,c) := u
  ⟨slot τ s, [(slot τ (s+1),bitWidth a),(slot τ (s+2),bitWidth b),(slot τ (s+3),bitWidth c)]⟩

private theorem bit_round {n : Nat} (h : n = 1 ∨ n = 2) :
    bitWidth ((n : Int) == 2) = n := by rcases h with rfl | rfl <;> decide

theorem mark_three_shape {m : Mark} (hm : m ∈ marks 3) :
    ∃ a b c d i j k, m = ⟨a,[(b,i),(c,j),(d,k)]⟩ ∧ [a,b,c,d].Nodup ∧
      (i=1 ∨ i=2) ∧ (j=1 ∨ j=2) ∧ (k=1 ∨ k=2) := by
  obtain ⟨a,xs⟩ := m
  obtain ⟨len,short,hd⟩ := mem_marks.mp hm
  change xs.length = 3 at len
  match xs with
  | [(b,i),(c,j),(d,k)] =>
    exact ⟨a,b,c,d,i,j,k,rfl,hd,short (b,i) (by simp),short (c,j) (by simp),short (d,k) (by simp)⟩
  | [] | [_] | [_,_] | _ :: _ :: _ :: _ :: _ => simp at len

theorem order_shape {τ : List Letter} (ht : τ ∈ orders) :
    ∃ a b c d : Letter, [a,b,c,d].Nodup ∧ τ = cycle [a,b,c,d] := by
  obtain ⟨m,hm,rfl⟩ := Finset.mem_image.mp ht
  obtain ⟨a,b,c,d,i,j,k,rfl,hd,_⟩ := mark_three_shape hm
  exact ⟨a,b,c,d,hd,rfl⟩

theorem from_address_key {m : Mark} (hm : m ∈ marks 3) : fromAddress m.order (address m) = m := by
  obtain ⟨a,b,c,d,i,j,k,rfl,hd,hi,hj,hk⟩ := mark_three_shape hm
  let τ := cycle [a,b,c,d]
  let s := phaseOf τ a
  have E := (phase_table a b c d hd).1
  change [slot τ s,slot τ (s+1),slot τ (s+2),slot τ (s+3)] = [a,b,c,d] at E
  simp only [List.cons.injEq, and_true] at E
  change (⟨slot τ s,[(slot τ (s+1),bitWidth ((i:Int)==2)),(slot τ (s+2),bitWidth ((j:Int)==2)),
    (slot τ (s+3),bitWidth ((k:Int)==2))]⟩ : Mark) = _
  rw [E.1,E.2.1,E.2.2.1,E.2.2.2,bit_round hi,bit_round hj,bit_round hk]

theorem address_spec {τ : List Letter} (ht : τ ∈ orders) (u : Address) :
    fromAddress τ u ∈ classMarks 3 τ ∧ address (fromAddress τ u) = u := by
  obtain ⟨s,a,b,c⟩ := u
  obtain ⟨i,j,k,l,hd,rfl⟩ := order_shape ht
  let τ := cycle [i,j,k,l]
  obtain ⟨distinct,order,phase⟩ := (phase_table i j k l hd).2.2.2.2 s
  change (fromAddress τ (s,a,b,c)).letters.Nodup at distinct
  change (fromAddress τ (s,a,b,c)).order = τ at order
  constructor
  · apply Finset.mem_filter.mpr
    refine ⟨mem_marks.mpr ⟨rfl,?_,distinct⟩,order⟩
    intro x hx
    simp [fromAddress] at hx
    rcases hx with rfl | rfl | rfl <;> simp [bitWidth]
  · change address (fromAddress τ (s,a,b,c)) = _
    unfold address
    rw [order]
    change (phaseOf τ (slot τ s), ((bitWidth a : Int)==2), ((bitWidth b : Int)==2),
      ((bitWidth c : Int)==2)) = (s,a,b,c)
    rw [phase]
    cases a <;> cases b <;> cases c <;> rfl

theorem class_as_image {τ : List Letter} (ht : τ ∈ orders) :
    classMarks 3 τ = Finset.univ.image (fromAddress τ) := by
  ext m
  constructor
  · intro hm
    obtain ⟨legal, ord⟩ := Finset.mem_filter.mp hm
    exact Finset.mem_image.mpr ⟨address m,Finset.mem_univ _,ord ▸ from_address_key legal⟩
  · intro hm
    obtain ⟨u,_,rfl⟩ := Finset.mem_image.mp hm
    exact (address_spec ht u).1

theorem address_injective {τ : List Letter} (ht : τ ∈ orders) : Function.Injective (fromAddress τ) := by
  intro u v eq
  simpa only [(address_spec ht _).2] using congrArg address eq

theorem class_card_weight {τ : List Letter} (ht : τ ∈ orders) :
    (classMarks 3 τ).card = 32 ∧ (∑ m ∈ classMarks 3 τ, wt m) = 448 := by
  rw [class_as_image ht,Finset.card_image_of_injective _ (address_injective ht)]
  constructor
  · decide
  · rw [Finset.sum_image (fun _ _ _ _ h => address_injective ht h)]
    change (∑ u : Address, (8 * (bitWidth u.2.2.1 : Int) +
      premium (bitWidth u.2.1) (bitWidth u.2.2.1) (bitWidth u.2.2.2))) = 448
    decide +kernel

end ZiminF35.L4
