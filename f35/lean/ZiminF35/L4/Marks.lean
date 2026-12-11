import ZiminF35.L4.Potential

namespace ZiminF35.L4
open L3

abbrev Block := Letter × Nat
structure Mark where
  outer : Letter
  middle : List Block
  deriving DecidableEq, Repr

def block (r : Run) : Block := (r.letter, r.size)
def key (a : Charge) : Mark := ⟨a.label.headD 0, a.internal.map block⟩
def Mark.spell (m : Mark) : List Letter :=
  m.outer :: (m.middle.flatMap (fun b => List.replicate b.2 b.1) ++ [m.outer])
def Mark.letters (m : Mark) := m.outer :: m.middle.map Prod.fst

theorem key_outer {w a} (o : ChargeOrigin w a) : (key a).outer = o.old.letter := by
  simp [key,o.label_eq]

theorem spell_key {w a} (ha : a ∈ scan w) : (key a).spell = a.label := by
  obtain ⟨o⟩ := scan_origin ha
  change (key a).outer :: (_ ++ [(key a).outer]) = _
  rw [key_outer o, o.label_eq, ← o.letter_eq]
  simp [key, List.flatMap_map, block, Run.word, Function.comp_def]
  rfl

private def consEmb : (Σ _ : Block, List Block) ↪ List Block where
  toFun x := x.1 :: x.2
  inj' := by rintro ⟨a,x⟩ ⟨b,y⟩ h; simpa using h

private def markEmb : (Σ _ : Letter, List Block) ↪ Mark where
  toFun x := ⟨x.1,x.2⟩
  inj' := by rintro ⟨a,x⟩ ⟨b,y⟩ h; cases h; rfl

def blocks (n : Nat) (used : List Letter) : Finset (List Block) :=
  match n with
  | 0 => {[]}
  | k+1 =>
    let choices := ((Finset.univ : Finset Letter).filter (· ∉ used)) ×ˢ ({1,2} : Finset Nat)
    (choices.sigma fun b => blocks k (b.1 :: used)).map consEmb

theorem mem_blocks {xs : List Block} {n : Nat} {used : List Letter} :
    xs ∈ blocks n used ↔ xs.length = n ∧ (∀ x ∈ xs, x.2 = 1 ∨ x.2 = 2) ∧
      (xs.map Prod.fst).Nodup ∧ ∀ x ∈ xs, x.1 ∉ used := by
  induction n generalizing xs used with
  | zero => cases xs <;> simp [blocks]
  | succ k ih =>
    cases xs with
    | nil => simp [blocks,consEmb,Finset.mem_map, Sigma.exists]
    | cons x xs =>
      simp [blocks,consEmb,Finset.mem_map, Sigma.exists,ih,List.mem_map]
      constructor
      · rintro ⟨⟨hc, ht⟩, hl, hs, hd, hu⟩
        exact ⟨hl, ⟨ht,hs⟩, ⟨fun b hb => (hu _ b hb).1 rfl,hd⟩, hc,
          fun a b h => (hu a b h).2⟩
      · rintro ⟨hl, ⟨ht,hs⟩, ⟨hn,hd⟩, hc,hu⟩
        exact ⟨⟨hc,ht⟩, hl,hs,hd,fun a b h => ⟨fun e => hn b (e ▸ h),hu a b h⟩⟩

def marks (n : Nat) : Finset Mark :=
  ((Finset.univ : Finset Letter).sigma fun c => blocks n [c]).map markEmb

theorem mem_marks {m : Mark} {n} : m ∈ marks n ↔
    m.middle.length = n ∧ (∀ b ∈ m.middle, b.2 = 1 ∨ b.2 = 2) ∧ m.letters.Nodup := by
  rcases m with ⟨c,xs⟩
  simp [marks, markEmb, Finset.mem_map, Sigma.exists,mem_blocks,Mark.letters,List.mem_map]
  aesop

theorem key_mem {w a} (ha : a ∈ scan w) : key a ∈ marks a.internal.length := by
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
    simpa [List.map_map,block,Function.comp_def,Distinct] using o.distinct

/-- Least rotation of an oriented return window (length two through five). -/
def cycle : List Letter → List Letter
  | [a,b] => min [a,b] [b,a]
  | [a,b,c] => min [a,b,c] (min [b,c,a] [c,a,b])
  | [a,b,c,d] => min [a,b,c,d] (min [b,c,d,a] (min [c,d,a,b] [d,a,b,c]))
  | [a,b,c,d,e] => min [a,b,c,d,e] (min [b,c,d,e,a] (min [c,d,e,a,b] (min [d,e,a,b,c] [e,a,b,c,d])))
  | xs => xs

def Mark.order (m : Mark) := cycle m.letters
def orders := (marks 3).image Mark.order
def classMarks (r : Nat) (c : List Letter) := (marks r).filter (fun m => m.order = c)

def width (m : Mark) (i : Nat) : Int := (m.middle[i]?.map Prod.snd).getD 0
def beta (m : Mark) : Int := 6 + width m 0
def betaTwo (m : Mark) : Int := 2 + width m 0 + width m 1
def premium (a b c : Int) : Int :=
  if a = 1 then (if b = 1 ∧ c = 2 then 2 else 1)
  else if b = 1 then 4 else if c = 1 then 1 else 2
def wt (m : Mark) : Int := 8 * width m 1 + premium (width m 0) (width m 1) (width m 2)
def middleWidth (m : Mark) := width m 1

end ZiminF35.L4
