import ZiminF34.L3.Prices
import ZiminF34.L3.Telescope

namespace ZiminF34.L3
open L2

/-- All rank-one entrance prices, indexed by the actual suffix. -/
theorem rank_one_table {w a} (ha : a ∈ scan w) (h : a.internal.length = 1) :
    ∃ x old, a.internal = [x] ∧
      ((a.before = [old,x] ∧ pay a = x.size) ∨
       (∃ u, a.before = [u,old,x] ∧ pay a = 2 + (x.size : Int)) ∨
       (∃ u v, a.before = [u,v,old,x] ∧ pay a = 2 + (old.size : Int) + x.size)) := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨x,hx⟩ := List.length_eq_one_iff.mp h
  obtain ⟨pre,he⟩ := o.suffix
  have hb : a.before.length ≤ 4 := o.before_eq ▸ longest_length_le_four _
  rw [hx] at he
  rw [← he] at hb
  refine ⟨x,o.old,hx,?_⟩
  match pre with
  | [] => left; simp [← he,pay,hx,credit,phi]
  | [u] => right; left; refine ⟨u,he.symm,?_⟩; simp [← he,pay,hx,credit,phi]; omega
  | [u,v] => right; right; refine ⟨u,v,he.symm,?_⟩; simp [← he,pay,hx,credit,phi]; omega
  | _ :: _ :: _ :: _ => simp at hb

theorem new_step_table {rs : List Run} {s : Step} (hs : s ∈ steps rs)
    (h : s.transition = .first ∨ s.transition = .newLetter) :
    (s.before = [] ∧ slack s = 2 - (s.closing.size : Int)) ∨
    (∃ u, s.before = [u] ∧ slack s = 0) ∨
    (∃ u v, s.before = [u,v] ∧ slack s = 2 - (v.size : Int)) ∨
    (∃ u v z, s.before = [u,v,z] ∧ slack s = 0) := by
  have ha := state_after _ _ hs
  have len : (afterState s).length ≤ 4 := ha ▸ longest_length_le_four _
  rcases h with h | h <;> simp [slack,afterState,h] at len ⊢ <;>
    (match e : s.before with
    | [] => simp [phi]
    | [u] => simp [phi]
    | [u,v] => simp [phi]; omega
    | [u,v,z] => simp [phi]
    | _ :: _ :: _ :: _ :: _ => simp [e] at len)

theorem return_equation {w a} (o : ChargeOrigin w a) :
    pay a = (o.closing.size : Int) - phi a.before + phi (a.internal ++ [o.closing]) := by
  rw [pay,credit_eq _ o.closing o.rank_bounds]
  omega

theorem return_positive {w a} (ha : a ∈ scan w) : 0 < pay a := by
  obtain ⟨o⟩ := scan_origin ha
  have h := o.rank_bounds
  rcases (show a.internal.length = 1 ∨ a.internal.length = 2 ∨ a.internal.length = 3 by omega) with e|e|e
  · exact (price_one ha e).2.1
  · obtain ⟨a₁,a₂,_,p,_⟩ := price_two ha e
    split_ifs at p <;> omega
  · exact (price_three ha e).2

end ZiminF34.L3
