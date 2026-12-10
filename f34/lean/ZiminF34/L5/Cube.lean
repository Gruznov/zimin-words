import ZiminF34.L5.Ends

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

abbrev WidthFn := Letter → Bool
def parity (f : WidthFn) : Bool := ((Finset.univ.filter fun c => f c = true).card % 2 == 1)
def flip (f : WidthFn) (c : Letter) : WidthFn := Function.update f c (!f c)
def clear (f : WidthFn) (i : Nat) : WidthFn := fun c => if c.val < i then false else f c

private theorem flip_parity : ∀ (f : WidthFn) (c : Letter), parity (flip f c) = !parity f := by
  decide +kernel

/-- An edge partition suffices; no enumeration of 65536 candidate vertex sets. -/
theorem cube_parity (chosen : WidthFn → Prop)
    (edge : ∀ f c, chosen (flip f c) ↔ ¬ chosen f) :
    ∃ p : Bool, ∀ f, chosen f ↔ parity f = p := by
  classical
  let z : WidthFn := fun _ => false
  let p := if chosen z then false else true
  refine ⟨p,fun f => ?_⟩
  have invariant (i : Nat) (bound : i ≤ 4) :
      (chosen (clear f i) ↔ parity (clear f i) = p) ↔ (chosen f ↔ parity f = p) := by
    induction i with
    | zero =>
      have eq : clear f 0 = f := by funext u; simp [clear]
      rw [eq]
    | succ i ih =>
      let c : Letter := ⟨i,by omega⟩
      rcases h : f c with _ | _
      · have eq : clear f (i+1) = clear f i := by
          funext u
          by_cases e : u = c
          · subst u; simp [clear,c] at h ⊢; exact h
          · have ne : u.val ≠ i := fun hi => e (Fin.ext hi)
            simp only [clear]
            split_ifs <;> first | rfl | omega
        rw [eq]; exact ih (by omega)
      · have eq : clear f (i+1) = flip (clear f i) c := by
          funext u
          by_cases e : u = c
          · subst u; simp [clear,flip,h,c] at *
          · have ne : u.val ≠ i := fun hi => e (Fin.ext hi)
            simp only [flip,Function.update_of_ne e,clear]
            split_ifs <;> first | rfl | omega
        rw [eq,edge,flip_parity]
        have prev := ih (by omega)
        cases hv : parity (clear f i) <;> cases hp : p <;> simp [hv,hp] at prev ⊢ <;> tauto
  have last : clear f 4 = z := by funext c; simp [clear,z,c.isLt]
  apply (invariant 4 (by decide)).mp
  rw [last]
  have zero : parity z = false := by decide +kernel
  rw [zero]; by_cases h : chosen z <;> simp [p,h]

set_option maxHeartbeats 4000000 in
/-- Two vertices of either parity are narrow on a given opposite pair and
disagree at both letters of its complement. -/
theorem pair_witnesses : ∀ σ ∈ orders, ∀ (p : Fin 2) (v : Bool),
    ∃ f g : WidthFn, parity f = v ∧ parity g = v ∧
      (∀ c, pairOf σ c = p → f c = false ∧ g c = false) ∧
      (∀ c, pairOf σ c ≠ p → f c ≠ g c) := by
  decide +kernel

end ZiminF34.L5
