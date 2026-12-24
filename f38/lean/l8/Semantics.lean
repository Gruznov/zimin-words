import ZiminF38
/- External client of the public interface. No certificates are supplied here. -/
namespace F38Semantics
open ZiminF38

example : Letter = Fin 8 := rfl
example (v w : List Letter) : Factor v w ↔ ∃ l r, w = l ++ v ++ r := Iff.rfl
example (n : Nat) (w : List Letter) : Free n w ↔ ¬ ∃ v, Instance n v ∧ Factor v w := Iff.rfl
example (w : List Letter) : Instance 1 w ↔ w ≠ [] := Iff.rfl
example (n : Nat) (w : List Letter) : Instance (n + 2) w ↔
    ∃ v c, Instance (n+1) v ∧ c ≠ [] ∧ w = v ++ c ++ v := Iff.rfl
example : zimin 3 = [0,1,0,2,0,1,0] := rfl
example (N : Nat) : MorphicUnavoidableAt N ↔ ∀ w : List (Fin 8), w.length = N →
    ∃ v, (∃ h : Nat → List (Fin 8), (∀ i < 3, h i ≠ []) ∧ (zimin 3).flatMap h = v) ∧
    Factor v w := Iff.rfl

def Plain (N : Nat) : Prop :=
  ∀ w : List (Fin 8), w.length = N → ∃ A B C L R : List (Fin 8),
    A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧ w = L ++ A ++ B ++ A ++ C ++ A ++ B ++ A ++ R

theorem plain_iff (N : Nat) : Plain N ↔ 27595657 ≤ N := by
  rw [← explicitAt_iff]
  constructor
  · intro h w hw
    obtain ⟨a,b,c,l,r,ha,hb,hc,e⟩ := h w hw
    exact ⟨a,b,c,ha,hb,hc,l,r,by simpa only [List.append_assoc] using e⟩
  · intro h w hw
    obtain ⟨a,b,c,ha,hb,hc,l,r,e⟩ := h w hw
    exact ⟨a,b,c,l,r,ha,hb,hc,by simpa only [List.append_assoc] using e⟩

theorem below (n : Nat) (h : n < 27595657) :
    ¬UnavoidableAt n ∧ ¬MorphicUnavoidableAt n ∧ ¬ExplicitAt n ∧ ¬Plain n ∧
    ∃ w : List Letter, w.length = n ∧ Free 3 w := by
  rw [unavoidableAt_iff, morphicUnavoidableAt_iff, explicitAt_iff, plain_iff, free_length_iff]
  omega

theorem above (n : Nat) (h : 27595657 ≤ n) :
    UnavoidableAt n ∧ MorphicUnavoidableAt n ∧ ExplicitAt n ∧ Plain n ∧
    ¬ ∃ w : List Letter, w.length = n ∧ Free 3 w := by
  rw [unavoidableAt_iff, morphicUnavoidableAt_iff, explicitAt_iff, plain_iff, free_length_iff]
  omega

#check below 0 (by decide)
#check below 27595655 (by decide)
#check below 27595656 (by decide)
#check above 27595657 (by decide)
#check above 27595658 (by decide)

example (w : List Letter) (len : w.length = 27595656) (c : Letter) :
    Contains 3 (w ++ [c]) ∧ Contains 3 (c :: w) :=
  ⟨L7.unavoidable _ (by simp [len]), L7.unavoidable _ (by simp [len])⟩

example : Contains 3 ([7,0,0,0,0,0,0,0,6] : List Letter) :=
  (contains_iff_explicit _).mpr ⟨[0],[0],[0], by decide, by decide, by decide, [7],[6], rfl⟩
example : Free 3 ([0,0,0,0,0,0] : List Letter) := free_of_length (by decide)

end F38Semantics
