import ZiminF35.L4.Prices
namespace ZiminF35.L4
open L3

-- All monetary differences are signed.
def alpha (r : Nat) (m : Mark) : Int := if r = 1 then width m 0 else width m 1
def bonus (r : Nat) (m : Mark) : Int :=
  if r = 1 then 6 else if r = 2 then 2 + width m 0 else if r = 3 then width m 0 else 0

theorem phi_agreement (x y z : Run) :
    phi [x,y,z] = 12 - 2*3 - (z.size : Int) ∧ phi [x,y,z] = 6 - (z.size : Int) := by
  simp [phi]

theorem new_step_table {rs : List Run} {s : Step} (hs : s ∈ steps rs)
    (h : s.transition = .first ∨ s.transition = .newLetter) :
    (s.before = [] ∧ slack s = 0) ∨
    (∃ u, s.before = [u] ∧ slack s = 2 - (u.size : Int)) ∨
    (∃ u v, s.before = [u,v] ∧ slack s = 2 - (v.size : Int)) ∨
    (∃ u v z, s.before = [u,v,z] ∧ slack s = 0) ∨
    (∃ u v z q, s.before = [u,v,z,q] ∧ slack s = 0) := by
  have ha := state_after _ _ hs
  have len : (afterState s).length ≤ 5 := ha ▸ longest_length_le_five _
  rcases h with h | h <;> simp [slack,afterState,h] at len ⊢ <;>
    (match e : s.before with
    | [] | [_] | [_,_] | [_,_,_] | [_,_,_,_] => simp [phi] <;> omega
    | _ :: _ :: _ :: _ :: _ :: _ => simp [e] at len)

theorem return_equation {w a} (o : ChargeOrigin w a) :
    phi a.before + pay a = (o.closing.size : Int) + phi (a.internal ++ [o.closing]) := by
  rw [pay,credit_eq _ o.closing o.rank_bounds]
  omega

theorem price1 {w a} (ha : a ∈ scan w) (h : a.internal.length = 1) :
    0 < pay a ∧ pay a ≤ alpha 1 (key a) + bonus 1 (key a) ∧
    (a.runId ≠ a.chain.first → pay a = alpha 1 (key a)) := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨old,x,hx,cases⟩ := rank1_table ha h
  have later := (entry_state o).2
  have lo := (entry_state o).1
  rw [h] at later
  have sx := o.internal_short (r := x) (by simp [hx])
  simp only [alpha,bonus,width,key,hx,block] at ⊢
  rcases cases with ⟨hb,hp⟩ | ⟨u,hb,hp⟩ | ⟨u,v,hb,hp⟩ | ⟨u,v,q,hb,hp⟩
  · simp [hb] at later
    simp [hp, width, block]; omega
  · simp [hb] at later
    simp [hp, width, block]; omega
  · have ho := short_before o old (by simp [hb])
    simp [hb] at later
    simp [hp, width, block]; omega
  · have ho := short_before o old (by simp [hb])
    have hq := short_before o q (by simp [hb])
    simp [hb] at later
    simp [hp, width, block]; omega
theorem price2 {w a} (ha : a ∈ scan w) (h : a.internal.length = 2) :
    0 < pay a ∧ pay a ≤ alpha 2 (key a) + bonus 2 (key a) ∧
    (a.runId ≠ a.chain.first → pay a = alpha 2 (key a)) := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨old,x,y,hx,cases⟩ := rank2_table ha h
  have later := (entry_state o).2
  have lo := (entry_state o).1
  rw [h] at later
  have sx := o.internal_short (r := x) (by simp [hx])
  have hy := o.internal_short (r := y) (by simp [hx])
  simp only [alpha,bonus,width,key,hx,block] at ⊢
  rcases cases with ⟨hb,hp⟩ | ⟨u,hb,hp⟩ | ⟨u,v,hb,hp⟩
  · simp [hb] at later
    simp [hp, width, block]; omega
  · simp [hb] at later
    simp [hp, width, block]; omega
  · have ho := short_before o old (by simp [hb])
    simp [hb] at later
    simp [hp, width, block]; omega
theorem price3 {w a} (ha : a ∈ scan w) (h : a.internal.length = 3) :
    0 < pay a ∧ pay a ≤ alpha 3 (key a) + bonus 3 (key a) ∧
    (a.runId ≠ a.chain.first → pay a = alpha 3 (key a)) := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨old,x,y,z,hx,cases⟩ := rank3_table ha h
  have later := (entry_state o).2
  have lo := (entry_state o).1
  rw [h] at later
  have sx := o.internal_short (r := x) (by simp [hx])
  have hy := o.internal_short (r := y) (by simp [hx])
  have hz := o.internal_short (r := z) (by simp [hx])
  simp only [alpha,bonus,width,key,hx,block] at ⊢
  rcases cases with ⟨hb,hp⟩ | ⟨u,hb,hp⟩
  · simp [hb] at later
    simp [hp, width, block]; omega
  · simp [hb] at later
    simp [hp, width, block]; omega
theorem price4 {w a} (ha : a ∈ scan w) (h : a.internal.length = 4) :
    0 < pay a ∧ pay a ≤ alpha 4 (key a) + bonus 4 (key a) ∧
    (a.runId ≠ a.chain.first → pay a = alpha 4 (key a)) := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨old,x,y,z,t,hx,cases⟩ := rank4_table ha h
  have later := (entry_state o).2
  have lo := (entry_state o).1
  rw [h] at later
  have sx := o.internal_short (r := x) (by simp [hx])
  have hy := o.internal_short (r := y) (by simp [hx])
  have hz := o.internal_short (r := z) (by simp [hx])
  have ht := o.internal_short (r := t) (by simp [hx])
  simp only [alpha,bonus,width,key,hx,block] at ⊢
  rcases cases with ⟨hb,hp⟩
  · simp [hb] at later
    simp [hp, width, block]; omega

theorem price_facts {w a} (ha : a ∈ scan w) :
    let r := a.internal.length
    0 < pay a ∧ pay a ≤ alpha r (key a) + bonus r (key a) ∧
    (a.runId ≠ a.chain.first → pay a = alpha r (key a)) := by
  obtain ⟨o⟩ := scan_origin ha
  have limits := o.rank_bounds
  rcases (show a.internal.length = 1 ∨ a.internal.length = 2 ∨ a.internal.length = 3 ∨ a.internal.length = 4 by omega) with h|h|h|h
  · simpa only [h] using price1 ha h
  · simpa only [h] using price2 ha h
  · simpa only [h] using price3 ha h
  · simpa only [h] using price4 ha h

end ZiminF35.L4
