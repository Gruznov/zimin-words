import ZiminF35.L2.Catalog

namespace ZiminF35.L2

def Good (a : Bool) (n : Nat) (s : State) : Prop :=
  n = 0 ∨ (forwardPay a s ≤ s.weightsF ∧ reversePay s ≤ s.weightsR ∧
    ((profile a s).f ≤ 4 → n ≤ 9) ∧
    ((profile a s).f = 0 → (profile a s).r ≤ 8) ∧
    ((profile a s).f ≤ 4 → (profile a s).r ≤ 8 → profile a s ∈ catalog))

instance (a : Bool) (n : Nat) (s : State) : Decidable (Good a n s) := by
  unfold Good; infer_instance

def Cut (a : Bool) (s : State) : Prop :=
  (4 * (lengthOf a : Int) + 5 ≤ floorF s) ∧ 8 ≤ floorR s
instance (a : Bool) (s : State) : Decidable (Cut a s) := by unfold Cut; infer_instance

theorem cut_next {a s t c} (hc : Cut a s) (h : next s c = some t) : Cut a t :=
  let hm := floors_next h
  ⟨le_trans hc.1 hm.1, le_trans hc.2 hm.2⟩

theorem cut_good {a s} (hc : Cut a s) (n : Nat) : Good a n s := by
  obtain ⟨hf,hr⟩ := hc
  have hb := length_le_two s.b
  simp only [floorF, floorR] at hf hr
  right
  simp only [forwardPay, reversePay, profile]
  omega

theorem cut_walk {a s t} (xs : List Bool) (hc : Cut a s)
    (h : walk s xs = some t) : Cut a t := by
  induction xs generalizing s with
  | nil => cases h; exact hc
  | cons c cs ih =>
    cases he : next s c with
    | none => simp [walk,he] at h
    | some u => exact ih (cut_next hc he) (by simpa [walk,he] using h)

/-- Conjoin both children. An inadmissible next return has no continuations. -/
def visit (recur : State → Bool) : Option State → Bool
  | none => true
  | some s => recur s

def tree (a : Bool) : Nat → Nat → State → Bool
  | 0, n, s => decide (Good a n s)
  | fuel+1, n, s => decide (Cut a s) ||
    (decide (Good a n s) &&
     (visit (tree a fuel (n+1)) (next s false) && visit (tree a fuel (n+1)) (next s true)))

theorem tree_sound {a : Bool} (fuel n : Nat) (s : State) (ok : tree a fuel n s = true)
    (xs : List Bool) (bound : xs.length ≤ fuel) {t : State} (h : walk s xs = some t) :
    Good a (n + xs.length) t := by
  induction fuel generalizing n s xs with
  | zero =>
    have : xs = [] := List.length_eq_zero_iff.mp (by omega)
    subst xs; cases h
    exact of_decide_eq_true ok
  | succ fuel ih =>
    simp only [tree, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at ok
    rcases ok with cut | ⟨here,left,right⟩
    · exact cut_good (cut_walk xs cut h) _
    · cases xs with
      | nil => cases h; exact here
      | cons c cs =>
        cases he : next s c with
        | none => simp [walk,he] at h
        | some u =>
          have child : tree a fuel (n+1) u = true := by
            cases c
            · simpa [visit,he] using left
            · simpa [visit,he] using right
          have b : cs.length ≤ fuel := by simpa using bound
          have rec := ih (n+1) u child cs b (by simpa [walk,he] using h)
          simpa [Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using rec

end ZiminF35.L2
