import Mathlib.Algebra.BigOperators.Fin

/-!
# Words, factors and Zimin instances

Words are lists over an arbitrary alphabet `α`. Occurrences are contiguous and their positions are
counted from `0`; position `p` here is position `p + 1` in the paper. Images of variables are
nonempty and may coincide.

`Instance` is the recursive form used in proofs. `instance_iff_morphic` identifies it with the
definition by nonerasing morphisms. The morphic part is generalized from `Zimin/Words.lean` of
`Gruznov/zimin-f42` (commit `f380ec1d`), where the alphabet was `Bool`.
-/

namespace ZiminF34

variable {α : Type*}

/-- `v` occurs in `w` at the zero-based position `p`; the whole of `v` lies inside `w`. -/
def OccursAt (v w : List α) (p : ℕ) : Prop := ∃ a b, w = a ++ v ++ b ∧ a.length = p

/-- `v` is a contiguous factor of `w`. -/
def Factor (v w : List α) : Prop := ∃ a b, w = a ++ v ++ b

/-- The Zimin word `Zₙ` over the variables `0, …, n - 1`. -/
def zimin : ℕ → List ℕ
  | 0 => []
  | n + 1 => zimin n ++ [n] ++ zimin n

/-- `w` is the image of `Zₙ` under a morphism that erases none of its variables. -/
def MorphicInstance (n : ℕ) (w : List α) : Prop :=
  ∃ h : ℕ → List α, (∀ i < n, h i ≠ []) ∧ (zimin n).flatMap h = w

/-- Recursive form of a `Zₙ`-instance. Rank `0` is empty by convention. -/
def Instance : ℕ → List α → Prop
  | 0, _ => False
  | 1, w => w ≠ []
  | n + 2, w => ∃ v c, Instance (n + 1) v ∧ c ≠ [] ∧ w = v ++ c ++ v

/-- Some factor of `w` is a `Zₙ`-instance. -/
def Contains (n : ℕ) (w : List α) : Prop := ∃ v, Instance n v ∧ Factor v w

/-- `w` avoids `Zₙ`. -/
def Free (n : ℕ) (w : List α) : Prop := ¬ Contains n w

/-! ### Occurrences and factors -/

theorem OccursAt.factor {v w : List α} {p : ℕ} (h : OccursAt v w p) : Factor v w :=
  let ⟨a, b, hw, _⟩ := h; ⟨a, b, hw⟩

theorem factor_iff_occursAt {v w : List α} : Factor v w ↔ ∃ p, OccursAt v w p :=
  ⟨fun ⟨a, b, hw⟩ => ⟨a.length, a, b, hw, rfl⟩, fun ⟨_, h⟩ => h.factor⟩

/-- An occurrence fits into the word. -/
theorem OccursAt.fits {v w : List α} {p : ℕ} (h : OccursAt v w p) : p + v.length ≤ w.length := by
  obtain ⟨a, b, rfl, rfl⟩ := h
  simp only [List.length_append]; omega

/-- Description by `drop` and `take`; the bound excludes truncated matches. -/
theorem occursAt_iff_take_drop {v w : List α} {p : ℕ} :
    OccursAt v w p ↔ p + v.length ≤ w.length ∧ (w.drop p).take v.length = v := by
  constructor
  · intro h
    refine ⟨h.fits, ?_⟩
    obtain ⟨a, b, rfl, rfl⟩ := h
    simp [List.append_assoc]
  · rintro ⟨hl, he⟩
    refine ⟨w.take p, (w.drop p).drop v.length, ?_, by simp; omega⟩
    conv_lhs => rw [← List.take_append_drop p w, ← List.take_append_drop v.length (w.drop p), he]
    simp [List.append_assoc]

instance [DecidableEq α] (v w : List α) (p : ℕ) : Decidable (OccursAt v w p) :=
  decidable_of_iff _ occursAt_iff_take_drop.symm

theorem Factor.trans {u v w : List α} (h : Factor u v) (h' : Factor v w) : Factor u w := by
  obtain ⟨a, b, rfl⟩ := h
  obtain ⟨c, d, rfl⟩ := h'
  exact ⟨c ++ a, b ++ d, by simp [List.append_assoc]⟩

/-- Avoidance passes to factors, in particular to prefixes. -/
theorem Free.of_factor {n : ℕ} {v w : List α} (hw : Free n w) (h : Factor v w) : Free n v :=
  fun ⟨u, hu, huv⟩ => hw ⟨u, hu, huv.trans h⟩

/-! ### Recursive and morphic forms -/

/-- Lemma 2.2, recursive form. -/
theorem instance_succ_iff {n : ℕ} (hn : 1 ≤ n) {u : List α} :
    Instance (n + 1) u ↔ ∃ v c, Instance n v ∧ c ≠ [] ∧ u = v ++ c ++ v := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' hn
  exact Iff.rfl

theorem instance_two_iff {u : List α} :
    Instance 2 u ↔ ∃ A B, A ≠ [] ∧ B ≠ [] ∧ u = A ++ B ++ A := Iff.rfl

/-- `Z₃`-instances are the words `ABACABA` with nonempty, not necessarily distinct `A`, `B`, `C`. -/
theorem instance_three_iff {u : List α} :
    Instance 3 u ↔ ∃ A B C, A ≠ [] ∧ B ≠ [] ∧ C ≠ [] ∧
      u = A ++ B ++ A ++ C ++ A ++ B ++ A := by
  constructor
  · rintro ⟨_, C, ⟨A, B, hA, hB, rfl⟩, hC, rfl⟩
    exact ⟨A, B, C, hA, hB, hC, by simp [List.append_assoc]⟩
  · rintro ⟨A, B, C, hA, hB, hC, rfl⟩
    exact ⟨A ++ B ++ A, C, ⟨A, B, hA, hB, rfl⟩, hC, by simp [List.append_assoc]⟩

theorem zimin_flatMap_congr (n : ℕ) (h g : ℕ → List α) (eq : ∀ i < n, h i = g i) :
    (zimin n).flatMap h = (zimin n).flatMap g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [zimin, List.flatMap_append, List.flatMap_cons, List.flatMap_nil, List.append_nil]
    rw [ih fun i hi => eq i (by omega), eq n (by omega)]

theorem morphicInstance_succ_iff {n : ℕ} {u : List α} :
    MorphicInstance (n + 1) u ↔
      ∃ v c, (∃ h : ℕ → List α, (∀ i < n, h i ≠ []) ∧ (zimin n).flatMap h = v) ∧
        c ≠ [] ∧ u = v ++ c ++ v := by
  constructor
  · rintro ⟨h, hn, rfl⟩
    exact ⟨_, h n, ⟨h, fun i hi => hn i (by omega), rfl⟩, hn n (by omega), by simp [zimin]⟩
  · rintro ⟨_, c, ⟨h, hn, rfl⟩, hc, rfl⟩
    have hg : (zimin n).flatMap (fun i => if i = n then c else h i) = (zimin n).flatMap h :=
      zimin_flatMap_congr n _ _ fun i hi => by simp [show i ≠ n by omega]
    refine ⟨fun i => if i = n then c else h i, fun i hi => ?_, ?_⟩
    · by_cases e : i = n
      · simpa [e] using hc
      · simpa [e] using hn i (by omega)
    · simp [zimin, List.flatMap_append, hg]

/-- For positive rank the recursive form is the definition by nonerasing morphisms. -/
theorem instance_iff_morphic {n : ℕ} (hn : 1 ≤ n) {w : List α} :
    Instance n w ↔ MorphicInstance n w := by
  induction n, hn using Nat.le_induction generalizing w with
  | base =>
    constructor
    · intro hw
      exact ⟨fun _ => w, fun _ _ => hw, by simp [zimin]⟩
    · rintro ⟨h, hn, rfl⟩
      simpa [zimin, Instance] using hn 0 (by omega)
  | succ n hn ih =>
    rw [instance_succ_iff hn, morphicInstance_succ_iff]
    simp only [ih]
    rfl

/-- Avoidance in terms of morphisms. -/
theorem free_iff_morphic {n : ℕ} (hn : 1 ≤ n) {w : List α} :
    Free n w ↔ ¬ ∃ v, MorphicInstance n v ∧ Factor v w := by
  simp only [Free, Contains, instance_iff_morphic hn]

/-! ### Length -/

/-- A `Zₙ`-instance has length at least `2ⁿ - 1`. -/
theorem Instance.two_pow_le {n : ℕ} {w : List α} (h : Instance n w) : 2 ^ n ≤ w.length + 1 := by
  induction n using Nat.twoStepInduction generalizing w with
  | zero => exact h.elim
  | one => have := List.length_pos_iff.mpr h; omega
  | more n _ ih =>
    obtain ⟨v, c, hv, hc, rfl⟩ := h
    have := ih hv
    have := List.length_pos_iff.mpr hc
    simp only [List.length_append, pow_succ] at *; omega

theorem free_of_length {n : ℕ} {w : List α} (h : w.length + 1 < 2 ^ n) : Free n w := by
  rintro ⟨v, hv, a, b, rfl⟩
  have := hv.two_pow_le
  simp only [List.length_append] at h; omega

end ZiminF34
