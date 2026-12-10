import ZiminF34.L3.Transitions
import ZiminF34.L3.Multiplicity

namespace ZiminF34.L3
open L2

theorem used_iff_charged {w : List Letter} {m : Mark} {r : Nat} (hm : m ∈ marks r) :
    m ∈ (chains w r).biUnion (used w) ↔ 0 < count w m := by
  rw [count,Finset.card_pos]
  constructor
  · intro h
    obtain ⟨k,_,hu⟩ := Finset.mem_biUnion.mp h
    obtain ⟨a,ha,e⟩ := Finset.mem_image.mp hu
    exact ⟨a,Finset.mem_filter.mpr ⟨mem_actual.mpr (mem_members.mp ha).1,e⟩⟩
  · rintro ⟨a,h⟩
    obtain ⟨ha,e⟩ := Finset.mem_filter.mp h
    have hr : a.internal.length = r := by
      simpa [key] using ((mem_marks.mp (key_mem (mem_actual.mp ha))).1.symm.trans
        ((congrArg (fun x : Mark => x.middle.length) e).trans (mem_marks.mp hm).1))
    have hc : a.chain ∈ chains w r := Finset.mem_image_of_mem _
      (mem_row.mpr ⟨mem_actual.mp ha,hr⟩)
    exact Finset.mem_biUnion.mpr ⟨a.chain,hc,Finset.mem_image.mpr
      ⟨a,mem_members.mpr ⟨mem_actual.mp ha,rfl⟩,e⟩⟩

theorem triple_used_iff_charged {w τ m} (hm : m ∈ classMarks 2 τ) :
    m ∈ (tripleChains w τ).biUnion (used w) ↔ 0 < count w m := by
  rw [← used_iff_charged (Finset.mem_filter.mp hm).1]
  constructor
  · intro h
    obtain ⟨k,hk,hmem⟩ := Finset.mem_biUnion.mp h
    exact Finset.mem_biUnion.mpr ⟨k,(triple_chain_data hk).1,hmem⟩
  · intro h
    obtain ⟨k,hk,hu⟩ := Finset.mem_biUnion.mp h
    obtain ⟨a,ha,e⟩ := Finset.mem_image.mp hu
    have hr := mem_row.mpr ⟨(mem_members.mp ha).1,(member_rank ha).trans (chain_data hk).1⟩
    have ht : a ∈ byOrder w 2 τ := Finset.mem_filter.mpr
      ⟨hr,(congrArg Mark.order e).trans (Finset.mem_filter.mp hm).2⟩
    exact Finset.mem_biUnion.mpr ⟨k,(mem_members.mp ha).2 ▸ Finset.mem_image_of_mem Charge.chain ht,hu⟩

end ZiminF34.L3
