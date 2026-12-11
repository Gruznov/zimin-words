import ZiminF35.L4.Balance

namespace ZiminF35.L4
open L3

private def asRun (b : Block) : Run := ⟨⟨0,b.2⟩,b.1⟩

private theorem block_ext {xs ys : List Block} (fst : xs.map Prod.fst = ys.map Prod.fst)
    (snd : xs.map Prod.snd = ys.map Prod.snd) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons x xs ih =>
    cases ys with
    | nil => simp at fst
    | cons y ys =>
      obtain ⟨a,b⟩ := List.cons.inj fst
      obtain ⟨c,d⟩ := List.cons.inj snd
      exact congrArg₂ List.cons (Prod.ext a c) (ih b d)

theorem legal_spell_injective {m n : Mark} {i j : Nat} (hm : m ∈ marks i)
    (hn : n ∈ marks j) (h : m.spell = n.spell) : m = n := by
  obtain ⟨c,xs⟩ := m
  obtain ⟨d,ys⟩ := n
  obtain ⟨rfl,eq⟩ := List.cons.inj h
  have words := List.append_inj_left' eq
  have dx := (List.nodup_cons.mp (mem_marks.mp hm).2.2).2
  have dy := (List.nodup_cons.mp (mem_marks.mp hn).2.2).2
  have pos {c : Letter} {xs : List Block} {r : Nat} (hm : (⟨c,xs⟩ : Mark) ∈ marks r) :
      ∀ a ∈ xs.map asRun, 0 < a.size := by
    intro a ha
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ha
    have B := (mem_marks.mp hm).2.1 b hb
    change 0 < b.2
    omega
  have H := internal_shape_unique (xs := xs.map asRun) (ys := ys.map asRun)
    (by simpa [Distinct,List.map_map,asRun,Function.comp_def] using dx)
    (by simpa [Distinct,List.map_map,asRun,Function.comp_def] using dy)
    (pos hm) (pos hn) (by simpa [List.flatMap_map,Function.comp_def,asRun,Run.word] using words)
  apply congrArg (Mark.mk _)
  apply block_ext
  · simpa [List.map_map,Function.comp_def,asRun] using H.1
  · simpa [List.map_map,Function.comp_def,asRun] using H.2

/-- Count actual charges spelling the literal, including zero for an absent mark. -/
theorem count_literal (w : List Letter) {m : Mark} {r : Nat} (hm : m ∈ marks r) :
    count w m = ((scan w).filter fun a => a.label == m.spell).length := by
  let xs := (scan w).filter fun a => a.label == m.spell
  have same : fiber (actual w) m = xs.toFinset := by
    ext a
    simp only [xs,List.mem_toFinset,List.mem_filter,beq_iff_eq,fiber,Finset.mem_filter,mem_actual]
    refine ⟨fun h => ⟨h.1,(spell_key h.1).symm.trans (congrArg Mark.spell h.2)⟩,?_⟩
    exact fun h => ⟨h.1,legal_spell_injective (key_mem h.1) hm ((spell_key h.1).trans h.2)⟩
  unfold count
  rw [same]
  exact List.toFinset_card_of_nodup ((scan_nodup w).filter _)

end ZiminF35.L4
