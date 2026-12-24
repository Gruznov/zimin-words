import LocalDefs
import Mathlib.Algebra.BigOperators.Fin

/-! A reference run scanner and its specification in letters.
All starts count letters from zero. The end of a mark belongs to the new part,
but its start need not. No assumption on which transitions the generator uses.
-/
namespace ZiminF38.Pilot.Local

def Return (v : List L) : Prop :=
  ∃ x : L, ∃ b : List L, b ≠ [] ∧ v = x :: (b ++ [x])

def Minimal (v : List L) : Prop :=
  Return v ∧ ∀ a u c, v = a ++ u ++ c → Return u → a = [] ∧ c = []

def Gap (w : List L) : Prop :=
  ∃ a : List L, ∃ x : L, ∃ b c : List L, b ≠ [] ∧ w = a ++ x :: (b ++ x :: c)

theorem minimal_iff {x : L} {b : List L} (hb : b ≠ []) (hn : b ≠ [x]) :
    Minimal (x :: (b ++ [x])) ↔ x ∉ b ∧ ¬ Gap b := by
  constructor
  · rintro ⟨_, h⟩
    constructor
    · intro hx
      obtain ⟨l, r, rfl⟩ := List.mem_iff_append.mp hx
      by_cases hl : l = []
      · subst l
        have hr : r ≠ [] := by rintro rfl; exact hn rfl
        have no := h [x] (x :: (r ++ [x])) [] (by simp) ⟨x, r, hr, rfl⟩
        simp at no
      · have no := h [] (x :: (l ++ [x])) (r ++ [x]) (by simp) ⟨x, l, hl, rfl⟩
        simp at no
    · rintro ⟨a, y, t, c, ht, rfl⟩
      have no := h (x :: a) (y :: (t ++ [y])) (c ++ [x]) (by simp) ⟨y, t, ht, rfl⟩
      simp at no
  · rintro ⟨hx, hg⟩
    refine ⟨⟨x, b, hb, rfl⟩, ?_⟩
    rintro a _ c e ⟨y, t, ht, rfl⟩
    cases a with
    | nil =>
      induction c using List.reverseRecOn with
      | nil => exact ⟨rfl, rfl⟩
      | append_singleton c z _ =>
        simp only [List.nil_append, List.cons_append, List.cons.injEq, ← List.append_assoc] at e
        obtain ⟨rfl, e⟩ := e
        have E := List.append_inj_left' e (by simp)
        exact (hx (by rw [E]; simp)).elim
    | cons z a =>
      simp only [List.cons_append, List.cons.injEq] at e
      obtain ⟨_, e⟩ := e
      induction c using List.reverseRecOn with
      | nil =>
        rw [List.append_nil, ← List.cons_append, ← List.append_assoc] at e
        have ey := List.append_inj_right' e (by simp)
        simp at ey
        subst y
        have E := List.append_inj_left' e (by simp)
        exact (hx (by rw [E]; simp)).elim
      | append_singleton c z' _ =>
        rw [← List.append_assoc] at e
        have E := List.append_inj_left' e (by simp)
        exact (hg ⟨a, y, t, c, ht, by simpa using E⟩).elim

theorem gap_cons (x : L) (t : List L) : Gap (x :: t) ↔ x ∈ t.tail ∨ Gap t := by
  constructor
  · rintro ⟨a, y, b, c, hb, h⟩
    cases a with
    | nil =>
      simp only [List.nil_append, List.cons.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      cases b with
      | nil => contradiction
      | cons => simp
    | cons z a =>
      simp only [List.cons_append, List.cons.injEq] at h
      exact .inr ⟨a, y, b, c, hb, h.2⟩
  · rintro (h | ⟨a, y, b, c, hb, rfl⟩)
    · cases t with
      | nil => simp at h
      | cons z t =>
        obtain ⟨l, r, rfl⟩ := List.mem_iff_append.mp h
        exact ⟨[], x, z :: l, r, by simp, rfl⟩
    · exact ⟨x :: a, y, b, c, hb, rfl⟩

/-- Ordinary input has no unmerged equal neighbouring runs. -/
def Ordinary (s : List Run) : Prop :=
  ∀ (p : List Run) (x : L) (b c : Bool) (q : List Run), s ≠ p ++ (x,b) :: (x,c) :: q

theorem Ordinary.suffix {p s : List Run} (h : Ordinary (p ++ s)) : Ordinary s := by
  rintro a x b c q rfl
  exact h (p ++ a) x b c q (by simp)

@[simp] theorem emit_nil : emit [] = [] := rfl
@[simp] theorem emit_cons (x : L) (b : Bool) (s : List Run) :
    emit ((x, b) :: s) = x :: (extra x b ++ emit s) := by simp [emit, burst]
@[simp] theorem emit_append (s t : List Run) : emit (s ++ t) = emit s ++ emit t := by simp [emit]
@[simp] theorem width_append (s t : List Run) : width (s ++ t) = width s + width t := by
  simp [width]
@[simp] theorem emit_eq_nil {s : List Run} : emit s = [] ↔ s = [] := by
  cases s with
  | nil => simp
  | cons r s => obtain ⟨x, b⟩ := r; simp

@[simp] theorem mem_emit (x : L) (s : List Run) : x ∈ emit s ↔ x ∈ names s := by
  induction s with
  | nil => simp [names]
  | cons r s ih =>
    obtain ⟨y, b⟩ := r
    cases b <;> simp [extra, ih, names, or_assoc]

theorem gap_iff {s : List Run} (h : Ordinary s) : ¬ Gap (emit s) ↔ (names s).Nodup := by
  induction s with
  | nil => simp [Gap, names]
  | cons r s ih =>
    obtain ⟨x, b⟩ := r
    have H := ih (Ordinary.suffix (p := [(x,b)]) h)
    have ht : x ∈ (emit s).tail ↔ x ∈ emit s := by
      cases s with
      | nil => simp
      | cons r q =>
        obtain ⟨y, c⟩ := r
        have hn : x ≠ y := by rintro rfl; exact h [] x b c q rfl
        simp [hn]
    have hn : names ((x,b) :: s) = x :: names s := rfl
    cases b <;> simp only [emit_cons, extra, Bool.false_eq_true, if_false, if_true,
      List.nil_append, List.cons_append, gap_cons, List.tail_cons, ht, mem_emit,
      not_or, H, hn, List.nodup_cons]
    tauto

/-- A name is missing precisely when nearest fails. -/
theorem nearest_none (s : List Run) (x : L) : nearest s x = none ↔ x ∉ names s := by
  induction s with
  | nil => simp [nearest, names]
  | cons r s ih =>
    rw [show names (r :: s) = r.1 :: names s from rfl, List.mem_cons]
    cases h : nearest s x with
    | none =>
      have hn := ih.mp h
      by_cases he : x = r.1
      · subst x; simp [nearest, h]
      · simp [nearest, h, he, Ne.symm he, hn]
    | some a =>
      have hm : x ∈ names s := by
        by_contra hf
        rw [ih.mpr hf] at h
        contradiction
      simp [nearest, h, hm]

theorem nearest_some (s : List Run) (x : L) (p : List Run) (b : Bool) (m : List Run) :
    nearest s x = some (p,b,m) ↔ s = p ++ (x,b) :: m ∧ x ∉ names m := by
  induction s generalizing p with
  | nil => simp [nearest]
  | cons r s ih =>
    obtain ⟨y, c⟩ := r
    cases h : nearest s x with
    | none =>
      have hn := (nearest_none s x).mp h
      cases p with
      | nil =>
        by_cases he : y = x
        · subst y
          simp [nearest, h]
          rintro rfl rfl
          exact hn
        · simp [nearest, h, he]
      | cons a t =>
        have bad : s ≠ t ++ (x,b) :: m := by
          rintro rfl
          exact hn (by simp [names])
        simp [nearest, h, bad]
    | some a =>
      obtain ⟨t,d,l⟩ := a
      cases p with
      | nil =>
        have hm : x ∈ names s := by
          by_contra hf
          rw [(nearest_none s x).mpr hf] at h
          contradiction
        simp [nearest, h]
        rintro _ _ rfl
        exact hm
      | cons a q =>
        specialize ih q
        rw [h] at ih
        simp only [nearest, h, List.cons_append, Option.some.injEq, Prod.mk.injEq,
          List.cons.injEq]
        simp only [Option.some.injEq, Prod.mk.injEq] at ih
        tauto

theorem split_emit (p : List Run) (x : L) (b : Bool) (m : List Run) :
    emit (p ++ (x,b) :: m) = (emit p ++ extra x b) ++ x :: emit m := by
  cases b <;> simp [extra]

theorem split_unique {a b c d : List L} {x : L} (hb : x ∉ b) (hd : x ∉ d)
    (e : a ++ x :: b = c ++ x :: d) : a = c ∧ b = d := by
  induction a generalizing c with
  | nil =>
    cases c with
    | nil => simpa using e
    | cons y c =>
      simp only [List.nil_append, List.cons_append, List.cons.injEq] at e
      exact (hb (by rw [e.2]; simp)).elim
  | cons y a ih =>
    cases c with
    | nil =>
      simp only [List.nil_append, List.cons_append, List.cons.injEq] at e
      exact (hd (by rw [← e.2]; simp)).elim
    | cons z c =>
      simp only [List.cons_append, List.cons.injEq] at e
      obtain ⟨rfl, he⟩ := e
      exact ⟨by rw [(ih he).1], (ih he).2⟩

theorem literal_split {s : List Run} {a B : List L} {x : L} (e : emit s = a ++ x :: B)
    (hx : x ∉ B) : ∃ p b m, nearest s x = some (p,b,m) ∧
        emit p ++ extra x b = a ∧ emit m = B := by
  cases h : nearest s x with
  | none => exact ((nearest_none s x).mp h ((mem_emit x s).mp (by rw [e]; simp))).elim
  | some d =>
    obtain ⟨p,b,m⟩ := d
    obtain ⟨rfl, hm⟩ := (nearest_some _ _ _ _ _).mp h
    rw [split_emit] at e
    exact ⟨p,b,m,rfl,split_unique (by simpa using hm) hx e⟩

/-- Literal spelling of a nonempty key, with the omitted last letter restored. -/
def spell : List Run → List L
  | [] => []
  | r :: rs => emit (r :: rs) ++ [r.1]

theorem spell_length (x : L) (m : List Run) :
    (spell ((x,false) :: m)).length = width ((x,false) :: m) + 1 := by
  simp [spell, width, extra]

/-- Every minimal nonconstant return has a nonempty, x-free gap containing
no return. Conversely these two tests suffice. -/
def Literal (v : List L) : Prop := Minimal v ∧ ∃ x ∈ v, ∃ y ∈ v, x ≠ y

theorem literal_iff {v : List L} : Literal v ↔
    ∃ (x : L) (B : List L), B ≠ [] ∧ x ∉ B ∧ ¬ Gap B ∧ v = x :: (B ++ [x]) := by
  constructor
  · rintro ⟨h, u, hu, w, hw, hne⟩
    obtain ⟨x, B, hb, rfl⟩ := h.1
    have hn : B ≠ [x] := by
      rintro rfl
      simp at hu hw
      exact hne (hu.trans hw.symm)
    have H := (minimal_iff hb hn).mp h
    exact ⟨x, B, hb, H.1, H.2, rfl⟩
  · rintro ⟨x, B, hb, hx, hg, rfl⟩
    have hn : B ≠ [x] := by rintro rfl; simp at hx
    refine ⟨(minimal_iff hb hn).mpr ⟨hx, hg⟩, x, by simp, ?_⟩
    cases B with
    | nil => contradiction
    | cons y B =>
      exact ⟨y, by simp, fun h => hx (by simp [h])⟩

theorem one_iff (s : List Run) (ho : Ordinary s) (x : L) (v : List L) (i : Nat) :
    (∃ k, (k,i) ∈ one s x ∧ spell k = v) ↔
    Literal v ∧ ∃ a : List L, emit s ++ [x] = a ++ v ∧ a.length = i := by
  constructor
  · rintro ⟨k, hk, rfl⟩
    unfold one at hk
    cases h : nearest s x with
    | none => simp [h] at hk
    | some d =>
      obtain ⟨p,b,m⟩ := d
      obtain ⟨rfl, hm⟩ := (nearest_some _ _ _ _ _).mp h
      by_cases ht : m ≠ [] ∧ (names m).Nodup
      · simp [h, ht] at hk
        obtain ⟨rfl, rfl⟩ := hk
        have hmo : Ordinary m := Ordinary.suffix (p := p ++ [(x,b)]) (by simpa using ho)
        refine ⟨literal_iff.mpr ⟨x, emit m, by simpa using ht.1, by simpa using hm,
            (gap_iff hmo).mpr ht.2, by simp [spell, extra]⟩, emit p ++ extra x b,
          by rw [split_emit]; simp [spell, extra], by simp [width]⟩
      · simp [h, ht] at hk
  · rintro ⟨hl, a, e, rfl⟩
    obtain ⟨y, B, hb, hy, hg, rfl⟩ := literal_iff.mp hl
    rw [← List.cons_append, ← List.append_assoc] at e
    have ey := List.append_inj_right' e (by simp)
    simp at ey
    subst y
    obtain ⟨p,b,m,h,rfl,rfl⟩ := literal_split (List.append_cancel_right e) hy
    obtain ⟨rfl, _⟩ := (nearest_some _ _ _ _ _).mp h
    have hmo : Ordinary m := Ordinary.suffix (p := p ++ [(x,b)]) (by simpa using ho)
    have ht : m ≠ [] ∧ (names m).Nodup := ⟨by simpa using hb, (gap_iff hmo).mp hg⟩
    exact ⟨(x, false) :: m, by simp [one, h, ht, width], by simp [spell, extra]⟩

theorem literal_no_double {v : List L} (hl : Literal v) (a w : List L) (x : L) :
    w ++ [x,x] ≠ a ++ v := by
  intro e
  obtain ⟨y,B,hb,hy,_,rfl⟩ := literal_iff.mp hl
  have E : (w ++ [x]) ++ [x] = (a ++ y :: B) ++ [y] := by simpa using e
  have ey := List.append_inj_right' E (by simp)
  simp at ey
  subst y
  have h := List.append_cancel_right E
  obtain ⟨b,z,rfl⟩ : ∃ b z, B = b ++ [z] :=
    ⟨B.dropLast, B.getLast hb, (List.dropLast_append_getLast hb).symm⟩
  rw [← List.cons_append, ← List.append_assoc] at h
  have ez := List.append_inj_right' h (by simp)
  simp at ez
  exact hy (by simp [ez])

theorem one_run_iff (s : List Run) (ho : Ordinary s) (r : Run) (v : List L) (i : Nat) :
    (∃ k, (k,i) ∈ one s r.1 ∧ spell k = v) ↔
    Literal v ∧ ∃ a c : List L, emit s ++ burst r = a ++ v ++ c ∧ a.length = i ∧
      c.length < (burst r).length := by
  obtain ⟨x,b⟩ := r
  rw [one_iff s ho]
  constructor
  · rintro ⟨hl, a, e, rfl⟩
    exact ⟨hl, a, extra x b, by rw [← e]; simp [burst], rfl, by simp [burst]⟩
  · rintro ⟨hl, a, c, e, rfl, hc⟩
    refine ⟨hl, a, ?_, rfl⟩
    cases b with
    | false =>
      simp [burst, extra] at hc
      subst c
      simpa [burst, extra] using e
    | true =>
      simp [burst, extra] at hc
      cases c with
      | nil =>
        exact (literal_no_double hl a (emit s) x (by simpa [burst, extra] using e)).elim
      | cons y c =>
        simp at hc
        have ec : c = [] := List.eq_nil_of_length_eq_zero (by omega)
        subst c
        have E : (emit s ++ [x]) ++ [x] = (a ++ v) ++ [y] := by
          simpa [burst, extra] using e
        exact List.append_inj_left' E (by simp)

theorem cut {w r a b : List L} (e : w ++ r = a ++ b) (h : r.length ≤ b.length) :
    ∃ c, b = c ++ r ∧ w = a ++ c := by
  let n := b.length - r.length
  have E : w ++ r = a ++ b.take n ++ b.drop n := by simpa using e
  have hd : r.length = (b.drop n).length := by simp [n]; omega
  have eq := List.append_inj_right' E hd
  exact ⟨b.take n, by rw [eq, List.take_append_drop], List.append_inj_left' E hd⟩

theorem Ordinary.init {s t : List Run} (h : Ordinary (s ++ t)) : Ordinary s := by
  rintro a x b c q rfl
  exact h a x b c (q ++ t) (by simp)

theorem scan_append (s t u : List Run) : scan s (t ++ u) = scan s t ++ scan (s ++ t) u := by
  induction t generalizing s with
  | nil => simp [scan]
  | cons r t ih => simp [scan, ih]

/-- Every literal minimal nonconstant return ending after the seam, in either
letter of any appended run, is detected at its exact start. Every detection
denotes such a factor. The cut between s and t must itself be ordinary. -/
theorem scan_iff (s t : List Run) (ho : Ordinary (s ++ t)) (v : List L) (i : Nat) :
    (∃ k, (k,i) ∈ scan s t ∧ spell k = v) ↔
    Literal v ∧ ∃ a c : List L, emit (s ++ t) = a ++ v ++ c ∧ a.length = i ∧
      c.length < width t := by
  induction t using List.reverseRecOn with
  | nil => simp [scan, width]
  | append_singleton t r ih =>
    rw [← List.append_assoc] at ho
    have H := ho.init
    rw [scan_append, ← List.append_assoc, emit_append, width_append,
      show scan (s ++ t) [r] = one (s ++ t) r.1 by simp [scan],
      show width [r] = (burst r).length by simp [width, emit],
      show emit [r] = burst r by simp [emit]]
    simp only [List.mem_append, or_and_right, exists_or, ih H, one_run_iff (s ++ t) H]
    constructor
    · rintro (⟨hl, a, c, e, rfl, hc⟩ | ⟨hl, a, c, e, rfl, hc⟩)
      · exact ⟨hl, a, c ++ burst r, by rw [e, List.append_assoc], rfl, by simp [hc]⟩
      · exact ⟨hl, a, c, e, rfl, by omega⟩
    · rintro ⟨hl, a, c, e, rfl, hc⟩
      by_cases h : (burst r).length ≤ c.length
      · obtain ⟨d,rfl,hd⟩ := cut e h
        rw [List.length_append] at hc
        exact .inl ⟨hl, a, d, hd, rfl, by omega⟩
      · exact .inr ⟨hl, a, c, e, rfl, by omega⟩

theorem emit_injective {s t : List Run} (hs : (names s).Nodup) (ht : (names t).Nodup)
    (e : emit s = emit t) : s = t := by
  induction s generalizing t with
  | nil => exact (emit_eq_nil.mp e.symm).symm
  | cons r s ih =>
    obtain ⟨x,b⟩ := r
    cases t with
    | nil => simp at e
    | cons r t =>
      obtain ⟨y,c⟩ := r
      simp only [emit_cons, List.cons.injEq] at e
      obtain ⟨rfl, e⟩ := e
      obtain ⟨hx, hsn⟩ := List.nodup_cons.mp (show (x :: names s).Nodup from hs)
      obtain ⟨hy, htn⟩ := List.nodup_cons.mp (show (x :: names t).Nodup from ht)
      have bc : b = c := by
        cases b <;> cases c <;> try rfl
        · exact (hx ((mem_emit x s).mp (by simpa [extra] using
            (show x ∈ extra x false ++ emit s by rw [e]; simp [extra])))).elim
        · exact (hy ((mem_emit x t).mp (by simpa [extra] using
            (show x ∈ extra x false ++ emit t by rw [← e]; simp [extra])))).elim
      subst c
      rw [ih hsn htn (List.append_cancel_left e)]

/-- Equality of literal marks forces equality of the keys, including all
inner width bits. This is the direction needed to detect a repeated mark. -/
theorem spell_injective {k l : List Run} (hk : (names k).Nodup) (hl : (names l).Nodup)
    (e : spell k = spell l) : k = l := by
  cases k <;> cases l <;> simp only [spell] at e
  · rfl
  · simp at e
  · simp at e
  · exact emit_injective hk hl (List.append_inj_left' e (by simp))

theorem scan_valid {s t k : List Run} {i : Nat} (h : (k,i) ∈ scan s t) :
    ∃ x m, k = (x,false) :: m ∧ (names k).Nodup := by
  induction t generalizing s with
  | nil => simp [scan] at h
  | cons r t ih =>
    rw [scan, List.mem_append] at h
    rcases h with h | h
    · unfold one at h
      cases he : nearest s r.1 with
      | none => simp [he] at h
      | some a =>
        obtain ⟨p,b,m⟩ := a
        by_cases ht : m ≠ [] ∧ (names m).Nodup
        · simp [he, ht] at h
          obtain ⟨rfl, _⟩ := h
          exact ⟨r.1, m, rfl, List.nodup_cons.mpr ⟨((nearest_some _ _ _ _ _).mp he).2, ht.2⟩⟩
        · simp [he, ht] at h
    · exact ih h

def Covered (s : List Run) : Prop := ∀ x : L, x ∈ names s
def Window (s : List Run) : Prop := s.length = 8 ∧ (names s).Nodup

theorem Window.covered {s : List Run} (h : Window s) : Covered s := by
  have E : (names s).toFinset = Finset.univ := by
    apply Finset.eq_univ_of_card
    rw [List.toFinset_card_of_nodup h.2]
    simp [names, h.1, L]
  intro x
  exact List.mem_toFinset.mp (by rw [E]; exact Finset.mem_univ _)

theorem one_context (p s : List Run) (hs : Covered s) (x : L) :
    one (p ++ s) x = shift (width p) (one s x) := by
  cases h : nearest s x with
  | none => exact ((nearest_none s x).mp h (hs x)).elim
  | some d =>
    obtain ⟨a,b,m⟩ := d
    obtain ⟨rfl, hm⟩ := (nearest_some _ _ _ _ _).mp h
    have H := (nearest_some (p ++ (a ++ (x,b) :: m)) x (p ++ a) b m).mpr
      ⟨by simp, hm⟩
    unfold one
    rw [H, h]
    by_cases ht : m ≠ [] ∧ (names m).Nodup <;> simp [shift, ht, Nat.add_assoc]

/-- Earlier runs can never affect the last occurrence in a complete window
or later. This is equality of ordered lists, including multiplicities. -/
theorem scan_context (p s t : List Run) (hs : Covered s) :
    scan (p ++ s) t = shift (width p) (scan s t) := by
  induction t generalizing s with
  | nil => simp [scan, shift]
  | cons r t ih =>
    have H : Covered (s ++ [r]) := by
      intro x
      rw [show names (s ++ [r]) = names s ++ [r.1] by simp [names]]
      exact List.mem_append_left _ (hs x)
    rw [scan, scan, one_context _ _ hs, List.append_assoc, ih _ H]
    simp [shift]

/-- Composition at an actual seam. The two scans share the exact same
eight runs, including their width bits. Widths count letters, not runs. -/
theorem compose (s t u : List Run) (h : Window (suffix8 (s ++ t))) :
    scan s (t ++ u) = scan s t ++
      shift (width (s ++ t) - width (suffix8 (s ++ t))) (scan (suffix8 (s ++ t)) u) := by
  let p := (s ++ t).take ((s ++ t).length - 8)
  have e : p ++ suffix8 (s ++ t) = s ++ t := List.take_append_drop _ _
  have hw : width (s ++ t) - width (suffix8 (s ++ t)) = width p := by
    have he := width_append p (suffix8 (s ++ t))
    rw [e] at he
    omega
  have H := scan_context p _ u h.covered
  rw [e] at H
  rw [scan_append, hw, H]

/-- Overlap by at least one whole run is enough to preserve ordinary joints. -/
theorem Ordinary.glue {p s u : List Run} (h : Ordinary (p ++ s)) (k : Ordinary (s ++ u))
    (hne : s ≠ []) : Ordinary (p ++ s ++ u) := by
  intro a x b c q e
  rw [List.append_assoc] at e
  rcases List.append_eq_append_iff.mp e with ⟨z, _, E⟩ | ⟨z, rfl, E⟩
  · exact k z x b c q E
  cases z with
  | nil => exact k [] x b c q E.symm
  | cons r z =>
    simp only [List.cons_append, List.cons.injEq] at E
    obtain ⟨rfl,E⟩ := E
    cases z with
    | nil =>
      cases s with
      | nil => contradiction
      | cons r s =>
        simp only [List.nil_append, List.cons_append, List.cons.injEq] at E
        obtain ⟨rfl,_⟩ := E
        exact h a x b c s (by simp)
    | cons r z =>
      simp only [List.cons_append, List.cons.injEq] at E
      obtain ⟨rfl,_⟩ := E
      exact h a x b c (z ++ s) (by simp)

/-- The hypotheses checked for successive records give both the ordinary
input needed by scan_iff and the equality of scans in the joint coordinates. -/
theorem join_records (s t s' u : List Run) (h : Ordinary (s ++ t)) (k : Ordinary (s' ++ u))
    (he : suffix8 (s ++ t) = s') (hw : Window s') :
    Ordinary (s ++ (t ++ u)) ∧
    scan s (t ++ u) = scan s t ++ shift (width (s ++ t) - width s') (scan s' u) := by
  subst s'
  refine ⟨?_, compose _ _ _ hw⟩
  let p := (s ++ t).take ((s ++ t).length - 8)
  have e : p ++ suffix8 (s ++ t) = s ++ t := List.take_append_drop _ _
  have hn : suffix8 (s ++ t) ≠ [] := by
    intro ht
    have H := hw.1
    rw [ht] at H
    contradiction
  have H := Ordinary.glue (p := p) (by rw [e]; exact h) k hn
  rw [e, List.append_assoc] at H
  exact H

/-- For starts i ≤ j of the same key, a nonempty gap exists exactly when
the difference exceeds the full mark length. -/
theorem gap_distance (x : L) (m : List Run) (i j : Nat) :
    i + (spell ((x,false) :: m)).length < j ↔ width ((x,false) :: m) + 1 < j - i := by
  rw [spell_length]
  omega

end ZiminF38.Pilot.Local
