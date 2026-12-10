import ZiminF34.L4.Model

namespace ZiminF34.L4

def lastValue (m : Token) : Int := wid m.2.2
def allowance (xs : List Token) (m : Token) : Nat :=
  if m ∈ xs.take (xs.length-3) then xs.count m else 2
def lower (s : Phase) (x : Bool) (ts : List Bool) : Int :=
  let p := walk s x ts
  (∑ m ∈ p.toFinset, (weight m - 3 * (allowance p m : Int) * lastValue m)) - 3 * wid x

theorem prefix_count_bound {p rest : List Token} (h : Spaced (p ++ rest)) (m : Token) :
    (p ++ rest).count m ≤ allowance p m := by
  unfold allowance
  split
  · rename_i early
    have absent : m ∉ rest := by
      intro hr
      obtain ⟨i,hi,ei⟩ := List.mem_iff_getElem.mp early
      obtain ⟨j,hj,ej⟩ := List.mem_iff_getElem.mp hr
      simp only [List.length_take] at hi
      have ip : i < p.length := by omega
      have E : p[i] = m := by simpa using ei
      let u : Fin (p++rest).length := ⟨i, by simp; omega⟩
      let v : Fin (p++rest).length := ⟨p.length+j, by simp; omega⟩
      have d := h u v (by change i < p.length+j; omega) (by
        change (p++rest)[i]'u.isLt = (p++rest)[p.length+j]'v.isLt
        simp [List.getElem_append_left ip,List.getElem_append_right,E,ej])
      change p.length+j = i+3 at d
      omega
    simp [List.count_append,List.count_eq_zero.mpr absent]
  · exact spaced_count h m

private theorem payment_sum (xs : List Token) :
    (∑ m ∈ xs.toFinset, (xs.count m : Int) * lastValue m) = (xs.map lastValue).sum := by
  have full : (∑ m : Token, (xs.count m : Int) * lastValue m) = (xs.map lastValue).sum := by
    induction xs with
    | nil => simp
    | cons x xs ih =>
      simp only [List.count_cons,beq_iff_eq,Nat.cast_add,add_mul,Finset.sum_add_distrib,ih,
        List.map_cons,List.sum_cons]
      simp [apply_ite,ite_mul,add_comm]
  rw [← full]
  apply Finset.sum_subset (Finset.subset_univ _)
  intro m _ hn
  simp [List.count_eq_zero.mpr (by simpa using hn)]

theorem delta_formula (C : Chain) :
    delta C = (∑ m ∈ labels C, (weight m - 3 * ((trace C).count m : Int) * lastValue m)) -
        3 * (if C.four then (wid C.first : Int) else 0) := by
  have e := payment_sum (trace C)
  have widths := congrArg (List.map (fun b => (wid b : Int))) (walk_widths C.phase C.first C.tail)
  simp only [List.map_map,Function.comp_def] at widths
  change (List.map lastValue (trace C)) = _ at widths
  rw [widths] at e
  change (∑ m ∈ labels C, _) = _ at e
  simp only [Finset.sum_sub_distrib,mul_assoc,← Finset.mul_sum,e,delta,pay]
  omega

theorem prefix_lower (C : Chain) (h : Valid C) (n : Nat) :
    lower C.phase C.first (C.tail.take n) ≤ delta C := by
  let xs := trace C
  let p := xs.take n
  let rest := xs.drop n
  have eq : p ++ rest = xs := List.take_append_drop _ _
  have small := prefix_count_bound (p := p) (rest := rest) (eq ▸ h.2)
  rw [eq] at small
  have price (m : Token) : 0 ≤ lastValue m ∧ 6 * lastValue m ≤ weight m := by
    rcases m with ⟨s,a,b⟩; cases a <;> cases b <;> simp [lastValue,weight,wid,L3.weight]
  have point (m : Token) : weight m - 3 * (allowance p m : Int) * lastValue m ≤
      weight m - 3 * (xs.count m : Int) * lastValue m := by
    have H := small m
    have M := mul_le_mul_of_nonneg_right (show 3 * (xs.count m : Int) ≤ 3 * (allowance p m : Int) by omega)
      (price m).1
    omega
  have nonneg (m : Token) : 0 ≤ weight m - 3 * (xs.count m : Int) * lastValue m := by
    have H := spaced_count h.2 m
    have M := mul_le_mul_of_nonneg_right (show 3 * (xs.count m : Int) ≤ 6 by dsimp [xs]; omega) (price m).1
    have W := (price m).2
    omega
  have sub : p.toFinset ⊆ xs.toFinset := by
    intro m hm
    exact List.mem_toFinset.mpr (List.mem_of_mem_take (List.mem_toFinset.mp hm))
  have P := Finset.sum_le_sum (s := p.toFinset) (fun m _ => point m)
  have S := Finset.sum_le_sum_of_subset_of_nonneg sub (fun m _ _ => nonneg m)
  unfold lower
  rw [walk_take,delta_formula]
  change (∑ m ∈ p.toFinset, (weight m - 3 * (allowance p m : Int) * lastValue m)) - _ ≤
    (∑ m ∈ xs.toFinset, (weight m - 3 * (xs.count m : Int) * lastValue m)) - _
  cases hf : C.four <;> simp only [hf,Bool.false_eq_true,if_false,if_true,mul_zero,sub_zero] <;>
    have H : 0 ≤ (wid C.first : Int) := Int.natCast_nonneg _ <;> omega

end ZiminF34.L4
