import ZiminF38.L4.Final
import Mathlib.Data.Fintype.CardEmbedding
import Mathlib.Data.List.OfFn
import Mathlib.Data.List.FinRange

/-!
# L5 · concrete labels and the finite label spaces

A rank-`r` label `x y₁^{e₁} ⋯ y_r^{e_r} x` has an outer letter and `r` internal runs.
`Mark` records this information and `key a` is the mark of an actual charge.

To form a legal label, choose `r + 1` distinct letters in order and `r` independent lengths
(`false ↦ 1`, `true ↦ 2`). The product `Space r = (Fin (r+1) ↪ Fin 8) × (Fin r → Bool)`
maps injectively onto `marks r` under `toMark`. For `r ≤ 7`, the product rule gives
`8!/(7−r)! · 2^r` choices. The space is empty for larger `r`. The theorem `mem_marks`
characterizes membership, and `key_mem` shows that every charge produces a legal label.
The spelling of legal labels is injective (`legal_spell_injective`), so summing over marks
counts literal labels.
-/

namespace ZiminF38.L5
open L3 L4

/-- An internal run records a letter and its length. -/
abbrev Block := Letter × Nat

/-- A concrete label retains the outer letter and the internal runs in order. -/
structure Mark where
  outer : Letter
  middle : List Block
  deriving DecidableEq, Repr

def block (r : Run) : Block := (r.letter, r.size)

/-- The concrete label of an actual charge. -/
def key (a : Charge) : Mark := ⟨a.label.headD 0, a.internal.map block⟩

/-- The literal word of a label. -/
def Mark.spell (m : Mark) : List Letter :=
  m.outer :: (m.middle.flatMap (fun b => List.replicate b.2 b.1) ++ [m.outer])

/-- The `r + 1` letters of a label of rank `r`, in order. -/
def Mark.letters (m : Mark) : List Letter := m.outer :: m.middle.map Prod.fst

/-- The zero-based internal length at index `i`, extended by zero outside the label. -/
def width (m : Mark) (i : Nat) : Int := ((m.middle[i]?).map fun b => (b.2 : Int)).getD 0

theorem width_nonneg (m : Mark) (i : Nat) : 0 ≤ width m i := by
  unfold width
  cases m.middle[i]? <;> simp

theorem key_outer {w : List Letter} {a : Charge} (o : ChargeOrigin w a) :
    (key a).outer = o.old.letter := by
  simp [key, o.label_eq]

theorem spell_key {w : List Letter} {a : Charge} (ha : a ∈ scan w) : (key a).spell = a.label := by
  obtain ⟨o⟩ := scan_origin ha
  change (key a).outer :: (_ ++ [(key a).outer]) = _
  rw [key_outer o, o.label_eq, ← o.letter_eq]
  simp [key, List.flatMap_map, block, Run.word, Function.comp_def]
  rfl

/-- The widths of the label of a charge are the lengths of its internal runs. -/
theorem width_key (a : Charge) (i : Nat) :
    width (key a) i = ((a.internal[i]?).map fun r => (r.size : Int)).getD 0 := by
  cases h : a.internal[i]? <;> simp [width, key, block, h]

/-! ### The finite label spaces -/

/-- A rank-`r` label uses `r + 1` distinct letters in order and `r` internal lengths. -/
abbrev Space (r : Nat) := (Fin (r + 1) ↪ Letter) × (Fin r → Bool)

/-- Internal length `1` or `2`. -/
def lengthOf (b : Bool) : Nat := if b then 2 else 1

theorem lengthOf_injective : Function.Injective lengthOf := by
  intro a b h
  cases a <;> cases b <;> simp_all [lengthOf]

def toMark {r : Nat} (x : Space r) : Mark :=
  ⟨x.1 0, List.ofFn fun i : Fin r => (x.1 i.succ, lengthOf (x.2 i))⟩

theorem toMark_injective (r : Nat) : Function.Injective (toMark (r := r)) := by
  rintro ⟨f, ℓ⟩ ⟨g, m⟩ h
  simp only [toMark, Mark.mk.injEq] at h
  obtain ⟨h0, hl⟩ := h
  have pt := List.ofFn_injective hl
  have hf : ∀ i, f i = g i := by
    intro i
    cases i using Fin.cases with
    | zero => exact h0
    | succ j => exact congrArg Prod.fst (congrFun pt j)
  have hm : ℓ = m := funext fun j => lengthOf_injective (congrArg Prod.snd (congrFun pt j))
  exact Prod.ext (DFunLike.ext _ _ hf) hm

noncomputable def toMarkEmb (r : Nat) : Space r ↪ Mark := ⟨toMark, toMark_injective r⟩

/-- All concrete labels of rank `r`. -/
noncomputable def marks (r : Nat) : Finset Mark :=
  (Finset.univ : Finset (Space r)).map (toMarkEmb r)

/-- Product rule. For `r ≤ 7` there are `8!/(7 − r)!` ordered choices of letters.
For `r > 7` the descending factorial vanishes. Each choice gives `2^r` length types. -/
theorem card_marks (r : Nat) : (marks r).card = (8 : Nat).descFactorial (r + 1) * 2 ^ r := by
  simp [marks, Fintype.card_prod, Fintype.card_embedding_eq]

theorem card_marks_one : (marks 1).card = 112 := by rw [card_marks]; rfl
theorem card_marks_two : (marks 2).card = 1344 := by rw [card_marks]; rfl
theorem card_marks_three : (marks 3).card = 13440 := by rw [card_marks]; rfl
theorem card_marks_four : (marks 4).card = 107520 := by rw [card_marks]; rfl
theorem card_marks_five : (marks 5).card = 645120 := by rw [card_marks]; rfl
theorem card_marks_six : (marks 6).card = 2580480 := by rw [card_marks]; rfl
theorem card_marks_seven : (marks 7).card = 5160960 := by rw [card_marks]; rfl

theorem toMark_letters {r : Nat} (x : Space r) : (toMark x).letters = List.ofFn x.1 := by
  simp [toMark, Mark.letters, List.ofFn_succ, List.map_ofFn, Function.comp_def]

/-- The elements of `marks r` are exactly the legal labels of rank `r`. -/
theorem mem_marks {m : Mark} {r : Nat} : m ∈ marks r ↔
    m.middle.length = r ∧ (∀ b ∈ m.middle, b.2 = 1 ∨ b.2 = 2) ∧ m.letters.Nodup := by
  constructor
  · intro hm
    obtain ⟨x, -, rfl⟩ := Finset.mem_map.mp hm
    refine ⟨by simp [toMarkEmb, toMark], ?_, ?_⟩
    · intro b hb
      simp only [toMarkEmb, Function.Embedding.coeFn_mk, toMark, List.mem_ofFn] at hb
      obtain ⟨i, rfl⟩ := hb
      cases x.2 i <;> simp [lengthOf]
    · change (toMark x).letters.Nodup
      rw [toMark_letters]
      exact List.nodup_ofFn.mpr x.1.injective
  · rcases m with ⟨c, xs⟩
    rintro ⟨hlen, hw, hnd⟩
    change xs.length = r at hlen
    change ∀ b ∈ xs, b.2 = 1 ∨ b.2 = 2 at hw
    change (c :: xs.map Prod.fst).Nodup at hnd
    have hL : (c :: xs.map Prod.fst).length = r + 1 := by simp [hlen]
    let f : Fin (r + 1) → Letter := fun i => (c :: xs.map Prod.fst)[i.val]'(by rw [hL]; exact i.isLt)
    have finj : Function.Injective f := by
      intro i j hij
      exact Fin.ext ((List.Nodup.getElem_inj_iff hnd).mp hij)
    let ℓ : Fin r → Bool := fun i => (xs[i.val]'(by rw [hlen]; exact i.isLt)).2 == 2
    refine Finset.mem_map.mpr ⟨(⟨f, finj⟩, ℓ), Finset.mem_univ _, ?_⟩
    simp only [toMarkEmb, Function.Embedding.coeFn_mk, toMark, Mark.mk.injEq]
    refine ⟨rfl, ?_⟩
    apply List.ext_getElem
    · simp [hlen]
    · intro n h₁ h₂
      rw [List.getElem_ofFn]
      apply Prod.ext
      · simp [f]
      · have hb := hw xs[n] (List.getElem_mem h₂)
        simp only [ℓ]
        rcases hb with hb | hb <;> simp [lengthOf, hb]

/-- The label of an actual charge of rank `r` is a legal label of rank `r`. -/
theorem key_mem {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    key a ∈ marks a.internal.length := by
  obtain ⟨o⟩ := scan_origin ha
  apply mem_marks.mpr
  refine ⟨by simp [key], ?_, ?_⟩
  · intro b hb
    obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hb
    have := o.internal_short hr
    change r.size = 1 ∨ r.size = 2
    omega
  · change ((key a).outer :: (a.internal.map block).map Prod.fst).Nodup
    rw [key_outer o]
    simpa [List.map_map, block, Function.comp_def, Distinct] using o.distinct

private def asRun (b : Block) : Run := ⟨⟨0, b.2⟩, b.1⟩

private theorem block_ext {xs ys : List Block} (fst : xs.map Prod.fst = ys.map Prod.fst)
    (snd : xs.map Prod.snd = ys.map Prod.snd) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons x xs ih =>
    cases ys with
    | nil => simp at fst
    | cons y ys =>
      obtain ⟨a, b⟩ := List.cons.inj fst
      obtain ⟨c, d⟩ := List.cons.inj snd
      exact congrArg₂ List.cons (Prod.ext a c) (ih b d)

/-- Legal labels are determined by their literal words. -/
theorem legal_spell_injective {m n : Mark} {i j : Nat} (hm : m ∈ marks i)
    (hn : n ∈ marks j) (h : m.spell = n.spell) : m = n := by
  obtain ⟨c, xs⟩ := m
  obtain ⟨d, ys⟩ := n
  obtain ⟨rfl, eq⟩ := List.cons.inj h
  have words := List.append_inj_left' eq
  have dx := (List.nodup_cons.mp (mem_marks.mp hm).2.2).2
  have dy := (List.nodup_cons.mp (mem_marks.mp hn).2.2).2
  have pos {c : Letter} {xs : List Block} {r : Nat} (hm : (⟨c, xs⟩ : Mark) ∈ marks r) :
      ∀ a ∈ xs.map asRun, 0 < a.size := by
    intro a ha
    obtain ⟨b, hb, rfl⟩ := List.mem_map.mp ha
    have B := (mem_marks.mp hm).2.1 b hb
    change 0 < b.2
    omega
  have H := internal_shape_unique (xs := xs.map asRun) (ys := ys.map asRun)
    (by simpa [Distinct, List.map_map, asRun, Function.comp_def] using dx)
    (by simpa [Distinct, List.map_map, asRun, Function.comp_def] using dy)
    (pos hm) (pos hn) (by simpa [List.flatMap_map, Function.comp_def, asRun, Run.word] using words)
  apply congrArg (Mark.mk _)
  apply block_ext
  · simpa [List.map_map, Function.comp_def, asRun] using H.1
  · simpa [List.map_map, Function.comp_def, asRun] using H.2

end ZiminF38.L5
