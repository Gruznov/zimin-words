import Mathlib.Data.Fin.Basic
import SeamsData

/-! The 56 affine maps in the order used by lift-01/sectors.py.
The finite checks below only need the eight-letter arithmetic, not
an enumeration of all ordered pairs of ordered pairs. -/

namespace ZiminF38.Pilot.Group

abbrev F := Fin 8
abbrev G := Fin 56
abbrev Run := F × Bool

def add (x y : F) : F := ⟨(x.val ^^^ y.val) % 8, by omega⟩

/-- Left shift with reduction by X³ + X + 1. -/
def step (x : F) : Nat := (2 * x.val) ^^^ (if 4 ≤ x.val then 11 else 0)

theorem step_lt : ∀ x : F, step x < 8 := by decide +kernel

def dbl (x : F) : F := ⟨step x, step_lt x⟩

/-- Three iterations of mul in sectors.py (the second input has three bits). -/
def mul (x y : F) : F :=
  add (if y.val % 2 = 1 then x else 0)
    (add (if y.val / 2 % 2 = 1 then dbl x else 0)
      (if y.val / 4 = 1 then dbl (dbl x) else 0))

def inv (x : F) : F :=
  let sq := mul x x
  mul sq (mul sq sq)

def slope (g : G) : F := ⟨g.val / 8 + 1, by omega⟩
def bias (g : G) : F := ⟨g.val % 8, by omega⟩
def pack (a b : F) : G := ⟨(a.val - 1) * 8 + b.val, by omega⟩
def ren (g : G) (x : F) : F := add (mul (slope g) x) (bias g)

/-- All 448 table entries and both dimensions must match the lifted path generator. -/
theorem table_agrees :
    Seams.perms = List.ofFn (fun g : G => List.ofFn (fun x : F => (ren g x).val)) := by
  decide +kernel

theorem slope_ne (g : G) : slope g ≠ 0 := by
  intro h
  have he := congrArg Fin.val h
  dsimp [slope] at he
  omega

theorem slope_pack {a : F} (ha : a ≠ 0) (b : F) : slope (pack a b) = a := by
  have ap : a.val ≠ 0 := fun h => ha (Fin.ext h)
  unfold slope pack
  apply Fin.ext
  dsimp
  omega

theorem bias_pack (a b : F) : bias (pack a b) = b := by
  unfold bias pack
  apply Fin.ext
  dsimp
  omega

theorem pack_parts (g : G) : pack (slope g) (bias g) = g := by
  unfold slope bias pack
  apply Fin.ext
  dsimp
  omega

theorem leftUnit : ∀ x : F, ren 0 x = x := by decide +kernel

private theorem mul_ne : ∀ a b : F, a ≠ 0 → b ≠ 0 → mul a b ≠ 0 := by decide +kernel
private theorem mul_assoc : ∀ a b c : F, mul a (mul b c) = mul (mul a b) c := by decide +kernel
private theorem add_assoc : ∀ a b c : F, add (add a b) c = add a (add b c) := by decide +kernel
private theorem add_cancel : ∀ a b c : F, add (add a c) (add b c) = add a b := by decide +kernel
private theorem add_left : ∀ a b c : F, add a b = add a c → b = c := by decide +kernel
private theorem dist : ∀ a b c : F, mul a (add b c) = add (mul a b) (mul a c) := by decide +kernel
private theorem recover : ∀ a x y : F, x ≠ y →
    mul (inv (add y x)) (add (mul a y) (mul a x)) = a := by decide +kernel

def comp (g h : G) : G :=
  pack (mul (slope g) (slope h)) (ren g (bias h))

theorem closure (g h : G) (x : F) : ren (comp g h) x = ren g (ren h x) := by
  unfold comp ren
  rw [slope_pack (mul_ne _ _ (slope_ne g) (slope_ne h)), bias_pack, dist, mul_assoc, add_assoc]

theorem unique {g h : G} {x y : F} (d : x ≠ y)
    (hx : ren g x = ren h x) (hy : ren g y = ren h y) : g = h := by
  have recov (f : G) : mul (inv (add y x)) (add (ren f y) (ren f x)) = slope f := by
    unfold ren
    rw [add_cancel, recover _ _ _ d]
  have hs : slope g = slope h := by
    rw [← recov g, hx, hy, recov]
  unfold ren at hx
  rw [hs] at hx
  have hb : bias g = bias h := add_left _ _ _ hx
  exact (pack_parts g).symm.trans (by rw [hs, hb, pack_parts])

def normal (x y : F) : G := pack (inv (add y x)) (mul (inv (add y x)) x)
def unnormal (x y : F) : G := pack (add y x) x

theorem normal_spec : ∀ x y : F, x ≠ y →
    ren (normal x y) x = 0 ∧ ren (normal x y) y = 1 := by decide +kernel
theorem unnormal_spec : ∀ x y : F, x ≠ y →
    ren (unnormal x y) 0 = x ∧ ren (unnormal x y) 1 = y := by decide +kernel

theorem sharp {x y u v : F} (d : x ≠ y) (e : u ≠ v) :
    ∃! g : G, ren g x = u ∧ ren g y = v := by
  obtain ⟨hx, hy⟩ := normal_spec _ _ d
  obtain ⟨hu, hv⟩ := unnormal_spec _ _ e
  have h : ren (comp (unnormal u v) (normal x y)) x = u ∧
      ren (comp (unnormal u v) (normal x y)) y = v := by rw [closure, closure, hx, hy, hu, hv]; exact ⟨rfl,rfl⟩
  exact ⟨_, h, fun _ k => unique d (k.1.trans h.1.symm) (k.2.trans h.2.symm)⟩

theorem ren_ne (g : G) {x y : F} (d : x ≠ y) : ren g x ≠ ren g y := by
  intro h
  have he : add (ren g y) (ren g x) = 0 := by
    rw [h]
    exact (show ∀ z : F, add z z = 0 by decide +kernel) _
  unfold ren at he
  rw [add_cancel] at he
  have eq := recover (slope g) x y d
  rw [he, (show ∀ z : F, mul z 0 = 0 by decide +kernel)] at eq
  exact slope_ne g eq.symm

theorem permutation (g : G) : Function.Bijective (ren g) := by
  have d := ren_ne g (show (0 : F) ≠ 1 by decide)
  obtain ⟨hx,hy⟩ := normal_spec _ _ d
  have hg : comp g (normal (ren g 0) (ren g 1)) = 0 := by
    apply unique d
    · rw [closure, hx, leftUnit]
    · rw [closure, hy, leftUnit]
  refine ⟨fun _ _ h => by_contra fun e => ren_ne g e h, ?_⟩
  intro x
  exact ⟨ren (normal (ren g 0) (ren g 1)) x, by rw [← closure, hg, leftUnit]⟩

def act (g : G) (w : List Run) : List Run :=
  w.map fun p => (ren g p.1, p.2)

theorem act_lengths (g : G) (w : List Run) :
    (act g w).map Prod.snd = w.map Prod.snd := by
  simp [act, Function.comp_def]

theorem act_comp (g h : G) (w : List Run) : act (comp g h) w = act g (act h w) := by
  simp [act, Function.comp_def, closure]

theorem act_id (w : List Run) : act 0 w = w := by
  simp [act, leftUnit]

private theorem fixes {g : G} {w : List Run} (h : act g w = w)
    (r : Run) (hr : r ∈ w) : ren g r.1 = r.1 := by
  induction w with
  | nil => simp at hr
  | cons p w ih =>
    change (ren g p.1, p.2) :: act g w = p :: w at h
    obtain ⟨hh, ht⟩ := List.cons.inj h
    rcases List.mem_cons.mp hr with rfl | m
    · exact congrArg Prod.fst hh
    · exact ih ht m

/-- No assumption about where the two different names occur. -/
theorem stabilizer {g : G} {w : List Run} {r s : Run} (hr : r ∈ w) (hs : s ∈ w)
    (d : r.1 ≠ s.1) (h : act g w = w) : g = 0 :=
  unique d ((fixes h r hr).trans (leftUnit _).symm) ((fixes h s hs).trans (leftUnit _).symm)

/-- Run keys with nonconstant label always start with two distinct names.
Constant labels and lists of fewer than two runs are outside norm_iff. -/
def norm : List Run → List Run
  | r :: s :: w => act (normal r.1 s.1) (r :: s :: w)
  | w => w

theorem orbit_invariant (g : G) {r s : Run} (d : r.1 ≠ s.1) (w : List Run) :
    norm (act g (r :: s :: w)) = norm (r :: s :: w) := by
  obtain ⟨hx, hy⟩ := normal_spec _ _ d
  obtain ⟨hu, hv⟩ := normal_spec _ _ (ren_ne g d)
  have he : comp (normal (ren g r.1) (ren g s.1)) g = normal r.1 s.1 := by
    apply unique d
    · rw [closure, hu, hx]
    · rw [closure, hv, hy]
  change act (normal (ren g r.1) (ren g s.1)) (act g (r :: s :: w)) =
    act (normal r.1 s.1) (r :: s :: w)
  rw [← act_comp, he]

theorem norm_iff {r s u v : Run} (d : r.1 ≠ s.1) (e : u.1 ≠ v.1)
    (w t : List Run) :
    norm (r :: s :: w) = norm (u :: v :: t) ↔
      ∃ g : G, act g (r :: s :: w) = u :: v :: t := by
  constructor
  · intro h
    obtain ⟨hx, hy⟩ := normal_spec _ _ e
    obtain ⟨hu, hv⟩ := unnormal_spec _ _ e
    have he : comp (unnormal u.1 v.1) (normal u.1 v.1) = 0 := by
      apply unique e
      · rw [closure, hx, hu, leftUnit]
      · rw [closure, hy, hv, leftUnit]
    refine ⟨comp (unnormal u.1 v.1) (normal r.1 s.1), ?_⟩
    simp only [norm] at h
    rw [act_comp, h, ← act_comp, he, act_id]
  · rintro ⟨g, h⟩
    rw [← h, orbit_invariant g d]

end ZiminF38.Pilot.Group
