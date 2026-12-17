import ZiminF37

/- A consumer of the public interface. No project definitions in the predicates.
   Here the alphabet may be any type explicitly equivalent to Fin 7. -/
namespace GateEight

def Hit {α : Type*} (w : List α) : Prop :=
  ∃ l a b c r : List α, a ≠ [] ∧ b ≠ [] ∧ c ≠ [] ∧
    w = l ++ (a ++ b ++ a ++ c ++ a ++ b ++ a) ++ r

theorem transport {α β : Type*} (f : α → β) {w : List α} (hw : Hit w) :
    Hit (w.map f) := by
  obtain ⟨l,a,b,c,r,ha,hb,hc,rfl⟩ := hw
  exact ⟨l.map f, a.map f, b.map f, c.map f, r.map f, by simpa using ha,
    by simpa using hb, by simpa using hc, by simp only [List.map_append]⟩

theorem cancelMap {α β : Type*} (e : α ≃ β) (w : List α) :
    (w.map e).map e.symm = w := by
  induction w with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, Equiv.symm_apply_apply, ih]

theorem literal (w : List (Fin 7)) : Hit w ↔ ZiminF37.Contains 3 w := by
  constructor
  · rintro ⟨l,a,b,c,r,ha,hb,hc,h⟩
    exact ⟨(a ++ b ++ a) ++ c ++ (a ++ b ++ a),
      ⟨a ++ b ++ a,c,⟨a,b,ha,hb,rfl⟩,hc,rfl⟩,l,r, by simpa only [List.append_assoc] using h⟩
  · rintro ⟨v,hv,l,r,h⟩
    obtain ⟨u,c,hu,hc,rfl⟩ := hv
    obtain ⟨a,b,ha,hb,rfl⟩ := hu
    exact ⟨l,a,b,c,r,ha,hb,hc, by simpa only [List.append_assoc] using h⟩

/-- All avoidable lengths, on any seven-element alphabet. -/
theorem lengths {α : Type*} (e : α ≃ Fin 7) (n : Nat) :
    (∃ w : List α, w.length = n ∧ ¬ Hit w) ↔ n ≤ 1735692 := by
  constructor
  · rintro ⟨w,rfl,h⟩
    have g : ZiminF37.Free 3 (w.map e) := by
      intro c
      have hh := transport e.symm ((literal _).mpr c)
      rw [cancelMap] at hh
      exact h hh
    simpa using ZiminF37.upper_bound _ g
  · intro hn
    obtain ⟨len, free⟩ := ZiminF37.free_prefix n hn
    refine ⟨(ZiminF37.witness.take n).map e.symm, by rw [List.length_map, len], ?_⟩
    intro hit
    have hh := transport e hit
    rw [show ((ZiminF37.witness.take n).map e.symm).map e = _ from
      cancelMap e.symm (ZiminF37.witness.take n)] at hh
    exact free ((literal _).mp hh)

theorem maximum {α : Type*} (e : α ≃ Fin 7) :
    IsGreatest {n : Nat | ∃ w : List α, w.length = n ∧ ¬ Hit w} 1735692 :=
  ⟨(lengths e _).mpr le_rfl, fun n h => (lengths e n).mp h⟩

theorem minimum {α : Type*} (e : α ≃ Fin 7) :
    IsLeast {n : Nat | ∀ w : List α, w.length = n → Hit w} 1735693 := by
  constructor
  · intro w hw
    by_contra no
    exact (by decide : ¬ 1735693 ≤ 1735692) ((lengths e _).mp ⟨w, hw, no⟩)
  · intro n h
    by_contra bad
    obtain ⟨w, hw, no⟩ := (lengths e n).mpr (Nat.le_of_lt_succ (Nat.lt_of_not_ge bad))
    exact no (h w hw)

#print axioms GateEight.maximum
#print axioms GateEight.minimum
end GateEight
