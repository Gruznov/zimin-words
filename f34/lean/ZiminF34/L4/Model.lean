import ZiminF34.L3.Certified
import Mathlib.Data.Finset.Prod

namespace ZiminF34.L4

abbrev Phase := Fin 3
abbrev Kind := Bool × Bool
abbrev Token := Phase × Kind
def next (s : Phase) : Phase := s+1
def wid (b : Bool) : Nat := if b then 2 else 1
def tip (b : Bool) : Nat := if b then 0 else 1
def weight (m : Token) : Int := L3.weight (wid m.2.1) (wid m.2.2)
structure Chain where
  phase : Phase
  four : Bool
  first : Bool
  tail : List Bool
  deriving DecidableEq, Repr

def walk (s : Phase) (x : Bool) : List Bool → List Token
  | [] => []
  | y :: ys => (s,x,y) :: walk (next s) y ys

def trace (C : Chain) := walk C.phase C.first C.tail
def labels (C : Chain) := (trace C).toFinset
def pay (C : Chain) : Int := (if C.four then (wid C.first : Int) else 0) +
  ((C.tail.map (fun x => (wid x : Int))).sum)
def endCount (C : Chain) := tip C.first + tip (C.tail.getLastD C.first)
def delta (C : Chain) := (∑ m ∈ labels C, weight m) - 3 * pay C

def Spaced (xs : List Token) : Prop :=
  ∀ i j : Fin xs.length, i < j → xs[i] = xs[j] → (j : Nat) = i+3
instance (xs : List Token) : Decidable (Spaced xs) := by unfold Spaced; infer_instance

def Valid (C : Chain) := C.tail ≠ [] ∧ Spaced (trace C)
instance (C : Chain) : Decidable (Valid C) := by unfold Valid; infer_instance
def FamilyOK (F : Finset Chain) :=
  (∀ C ∈ F, Valid C) ∧ ∀ C ∈ F, ∀ D ∈ F, C ≠ D → Disjoint (labels C) (labels D)
instance (F : Finset Chain) : Decidable (FamilyOK F) := by unfold FamilyOK; infer_instance
def loss (F : Finset Chain) : Int := 44 - ∑ C ∈ F, pay C
def ends (F : Finset Chain) : Nat := ∑ C ∈ F, endCount C

@[simp] theorem walk_length (s x xs) : (walk s x xs).length = xs.length := by
  induction xs generalizing s x with
  | nil => rfl
  | cons y ys ih => simp [walk,ih]

theorem walk_take (s x xs) (n : Nat) : walk s x (xs.take n) = (walk s x xs).take n := by
  induction xs generalizing s x n with
  | nil => simp [walk]
  | cons y ys ih => cases n <;> simp [walk,ih]

theorem walk_widths (s x xs) : (walk s x xs).map (fun m => m.2.2) = xs := by
  induction xs generalizing s x with
  | nil => rfl
  | cons y ys ih => simp [walk,ih]

theorem spaced_prefix {xs ys : List Token} (h : Spaced (xs ++ ys)) : Spaced xs := by
  intro i j ij e
  have E := h ⟨i,by simp; omega⟩ ⟨j,by simp; omega⟩ ij
  exact E (by simpa [List.getElem_append_left] using e)

theorem prefix_valid {C : Chain} (h : Valid C) {n : Nat} (hn : 0 < n) :
    Valid {C with tail := C.tail.take n} := by
  have L := List.length_pos_iff.mpr h.1
  refine ⟨List.length_pos_iff.mp (by simp; omega),?_⟩
  change Spaced (walk _ _ _)
  rw [walk_take]
  apply spaced_prefix (ys := (trace C).drop n)
  simpa [trace] using h.2

private theorem index_count (xs : List Token) (m : Token) :
    ((Finset.univ : Finset (Fin xs.length)).filter (fun i => xs[i] = m)).card = xs.count m := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.length_cons] at *
    rw [Finset.card_filter,Fin.sum_univ_succ]
    change (if x = m then 1 else 0) +
      (∑ i : Fin xs.length, if xs[i] = m then 1 else 0) = (x::xs).count m
    rw [← Finset.card_filter,ih,List.count_cons]
    by_cases e : x = m <;> simp [e,beq_iff_eq,add_comm]

theorem spaced_count {xs : List Token} (h : Spaced xs) (m : Token) : xs.count m ≤ 2 := by
  rw [← index_count]
  let S := (Finset.univ : Finset (Fin xs.length)).filter fun i => xs[i] = m
  by_cases hn : S.Nonempty
  · let i := S.min' hn
    have mem : i ∈ S := Finset.min'_mem _ _
    have sub : S.image Fin.val ⊆ {i.val,i.val+3} := by
      intro t ht
      obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp ht
      have le : i ≤ j := Finset.min'_le _ _ hj
      rcases eq_or_lt_of_le le with eq|lt
      · simp [eq]
      · have d := h i j lt ((Finset.mem_filter.mp mem).2.trans (Finset.mem_filter.mp hj).2.symm)
        simp [d]
    have b := Finset.card_le_card sub
    rw [Finset.card_image_of_injective _ Fin.val_injective] at b
    simpa [S] using b
  · change S.card ≤ 2
    simp [Finset.not_nonempty_iff_eq_empty.mp hn]

theorem returns_le {C : Chain} (h : Valid C) : C.tail.length ≤ 24 := by
  have e : (∑ m : Token, (trace C).count m) = (trace C).length := by
    induction (trace C) with
    | nil => simp
    | cons x xs ih =>
      simp only [List.count_cons,beq_iff_eq,Finset.sum_add_distrib,Finset.sum_ite_eq,
        Finset.mem_univ,if_true,ih,List.length_cons]
  have b := Finset.sum_le_sum (s := (Finset.univ : Finset Token))
    (fun m _ => spaced_count h.2 m)
  rw [e] at b
  simp [trace] at b
  omega

end ZiminF34.L4
