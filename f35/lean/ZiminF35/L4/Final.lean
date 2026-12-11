import ZiminF35.L4.Partitions

namespace ZiminF35.L4
open L3

/-- The actual payment at a return to the first tail position is alpha,
including an entry which happens to use that shortest legal tail. -/
theorem first_position_pay {w a} (ha : a ∈ scan w)
    (first : a.before.length = a.internal.length + 1) :
    pay a = alpha a.internal.length (key a) := by
  obtain ⟨o⟩ := scan_origin ha
  have limits := o.rank_bounds
  rcases (show a.internal.length = 1 ∨ a.internal.length = 2 ∨ a.internal.length = 3 ∨ a.internal.length = 4 by omega) with h|h|h|h
  · obtain ⟨old,x,hx,hs⟩ := rank1_table ha h
    rcases hs with ⟨hb,hp⟩ | ⟨u,hb,hp⟩ | ⟨u,v,hb,hp⟩ | ⟨u,v,q,hb,hp⟩ <;> simp [h,hx,hb] at first <;> simp [h,hx,hp,alpha,width,key,block]
  · obtain ⟨old,x,y,hx,hs⟩ := rank2_table ha h
    rcases hs with ⟨hb,hp⟩ | ⟨u,hb,hp⟩ | ⟨u,v,hb,hp⟩ <;> simp [h,hx,hb] at first <;> simp [h,hx,hp,alpha,width,key,block]
  · obtain ⟨old,x,y,z,hx,hs⟩ := rank3_table ha h
    rcases hs with ⟨hb,hp⟩ | ⟨u,hb,hp⟩ <;> simp [h,hx,hb] at first <;> simp [h,hx,hp,alpha,width,key,block]
  · obtain ⟨old,x,y,z,t,hx,hs⟩ := rank4_table ha h
    rcases hs with ⟨hb,hp⟩ <;> simp [h,hx,hb] at first <;> simp [h,hx,hp,alpha,width,key,block]

theorem reverse_order_mem {τ} (ht : τ ∈ orders) :
    revOrder τ ∈ orders ∧ revOrder (revOrder τ) = τ ∧ revOrder τ ≠ τ := by
  obtain ⟨a,b,c,d,hd,rfl⟩ := order_shape ht
  have flip : ∀ a b c d : Letter, [a,b,c,d].Nodup →
      revOrder (cycle [a,b,c,d]) = cycle [d,c,b,a] := by decide +kernel
  refine ⟨?_,(phase_table a b c d hd).2.2.1,(phase_table a b c d hd).2.2.2.1⟩
  rw [flip a b c d hd]
  refine Finset.mem_image.mpr ⟨⟨d,[(c,1),(b,1),(a,1)]⟩,mem_marks.mpr ⟨rfl,?_,?_⟩,rfl⟩
  · intro x hx
    simp at hx
    rcases hx with rfl|rfl|rfl <;> exact Or.inl rfl
  · exact List.nodup_reverse.mpr hd

/-- Intermediate, one-direction upper bound on the length of any free word. -/
theorem free_length_le_10690 (w : List (Fin 5)) (hw : Free 3 w) : w.length ≤ 10690 := by
  have bound := source_upper w hw
  have first := row_one_le hw
  have second := row_two_le hw
  have fourth := row_four_le hw
  have third := Finset.sum_le_sum (s := orders) (fun τ ht => order_pay_le (w:=w) hw ht)
  rw [← row_three_partition,Finset.sum_const,order_card] at third
  change rowPay w 3 ≤ 3360 at third
  omega

end ZiminF35.L4
