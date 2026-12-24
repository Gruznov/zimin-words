import ZiminF38.Inventory
import ZiminF38.Address
import ZiminF38.Trace
import ZiminF38.Rename

/-!
Semantic guard for the L0 row format. Each representative has one reference
scan, regardless of the number of copies. The row ID only selects a mode.
An accepted witness may use any rows, provided its actual route and weight
are certified. No identity/trust assumption on the generator is required.
-/

namespace ZiminF38.Bridge
open Pilot Local

def runs : Nat → Nat → List Run
  | 0, _ => []
  | n+1, w => (⟨w%8, Nat.mod_lt _ (by decide)⟩, w.testBit 3) :: runs n (w >>> 4)

def src (v : Nat) := runs 8 (v >>> 24)
def add (v : Nat) := runs ((v >>> 19)%32) (v >>> 56)
def dest (v : Nat) := runs 8 (v >>> 120)
def base (v : Nat) := decide (v%65536 < 31440)

def distinctNext : List Run → Bool
  | a :: b :: xs => (a.1 != b.1) && distinctNext (b :: xs)
  | _ => true

def regular (s t d : List Run) : Bool :=
  (decide (s.length = 8 ∧ (names s).Nodup)) &&
  distinctNext (s ++ t) && (suffix8 (s ++ t) == d) &&
  (decide (d.length = 8 ∧ (names d).Nodup))

def rawAddress (k : List Run) := Packed.exactSlot (k.length - 1) (pack k)

structure Hit where
  key : List Run
  pos : Nat
  orbit : Nat
  raw : Nat

def hit (m : Mark) : Hit := ⟨m.1, m.2, address m.1, rawAddress m.1⟩
def index (b : Bool) (x : Hit) := if b then x.orbit else x.raw

def close (b : Bool) (x y : Hit) : Bool :=
  index b x != index b y ||
    (x.key == y.key && decide (y.pos ≤ x.pos + (spell x.key).length))

/-- The scan contains occurrences, hence a second occurrence may set
the same bit again within this row. Its distance is checked separately. -/
def support (b : Bool) : List Hit → Packed.Inventory
  | [] => ⟨0,0,0⟩
  | h :: hs =>
    let t := support b hs
    let tag := 1 <<< h.orbit
    if b then ⟨t.main ||| tag, 0, 0⟩ else
      ⟨0, t.raw ||| (1 <<< h.raw), t.images ||| tag⟩

def agrees (b : Bool) (inv : Packed.Inventory) (hits : List Hit) : Bool :=
  Packed.same (support b hits) inv && hits.all (fun x => hits.all (close b x))

def guardRow (v : Nat) : Bool :=
  regular (src v) (add v) (dest v) &&
  agrees (base v) (Packed.readRow v) ((scan (src v) (add v)).map hit)

def guardPage (n v : Nat) : Bool := (Packed.rows n v).all guardRow

theorem distinctNext_sound {xs : List Run} (h : distinctNext xs = true) : Ordinary xs := by
  rintro p x a b q rfl
  induction p with
  | nil => simp [distinctNext] at h
  | cons y p ih =>
    apply ih
    cases p <;> simp only [List.cons_append, List.nil_append, distinctNext, Bool.and_eq_true] at h ⊢
    all_goals exact h.2

theorem regular_sound {s t d : List Run} (h : regular s t d = true) :
    Window s ∧ Ordinary (s ++ t) ∧ suffix8 (s ++ t) = d ∧ Window d := by
  simp only [regular, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  exact ⟨h.1.1.1, distinctNext_sound h.1.1.2, h.1.2, h.2⟩

theorem row_valid {v : Nat} (h : guardRow v = true) :
    Route.Valid src add v ∧ Route.dst src add v = dest v := by
  obtain ⟨hs,ho,he,hd⟩ := regular_sound (Bool.and_eq_true_iff.mp h).1
  exact ⟨⟨hs,ho,by rw [Route.dst,he]; exact hd⟩,he⟩

theorem support_main {xs : List Hit} {x : Hit} (m : x ∈ xs) :
    (support true xs).main.testBit x.orbit = true := by
  induction xs with
  | nil => contradiction
  | cons y ys ih =>
    rcases List.mem_cons.mp m with rfl | m
    · simp [support, Nat.testBit_shiftLeft]
    · simp [support, Nat.testBit_or, ih m]

theorem support_extra {xs : List Hit} {x : Hit} (m : x ∈ xs) :
    (support false xs).raw.testBit x.raw = true ∧
    (support false xs).images.testBit x.orbit = true := by
  induction xs with
  | nil => contradiction
  | cons y ys ih =>
    rcases List.mem_cons.mp m with rfl | m
    · simp [support, Nat.testBit_shiftLeft]
    · obtain ⟨hr,hi⟩ := ih m
      simp [support, Nat.testBit_or, hr, hi]

def marks (v : Nat) := scan (src v) (add v)

theorem row_support {v : Nat} (h : guardRow v = true) :
    support (base v) ((marks v).map hit) = Packed.readRow v := by
  simp only [guardRow, agrees, Bool.and_eq_true, Packed.same_iff] at h
  exact h.2.1

theorem row_bit {v i : Nat} {k : List Run} (h : guardRow v = true) (m : (k,i) ∈ marks v) :
    (base v = true → (Packed.readRow v).main.testBit (address k) = true) ∧
    (base v = false → (Packed.readRow v).raw.testBit (rawAddress k) = true ∧
      (Packed.readRow v).images.testBit (address k) = true) := by
  rw [← row_support h]
  constructor
  · intro e; rw [e]; exact support_main (List.mem_map_of_mem (f := hit) m)
  · intro e; rw [e]; exact support_extra (List.mem_map_of_mem (f := hit) m)

theorem row_close {v i j : Nat} {k l : List Run} (h : guardRow v = true)
    (m : (k,i) ∈ marks v) (n : (l,j) ∈ marks v)
    (e : index (base v) (hit (k,i)) = index (base v) (hit (l,j))) :
    k = l ∧ j ≤ i + (spell k).length := by
  simp only [guardRow, agrees, Bool.and_eq_true, List.all_eq_true] at h
  have E := h.2.2 _ (List.mem_map_of_mem (f := hit) m) _ (List.mem_map_of_mem (f := hit) n)
  simp only [close, e, bne_self_eq_false, Bool.false_or, Bool.and_eq_true,
    beq_iff_eq, decide_eq_true_eq] at E
  exact E

theorem row_tight {v : Nat} (h : guardRow v = true) : Route.Tight src add v :=
  fun _ _ _ m n => (row_close h m n (by cases e : base v <;> rfl)).2

theorem row_orbit {v : Nat} (h : guardRow v = true) (hb : base v = true)
    (k l : List Run) (i j : Nat) (m : (k,i) ∈ marks v) (n : (l,j) ∈ marks v)
    (e : Group.norm k = Group.norm l) : k = l := by
  apply (row_close h m n ?_).1
  rw [hb]
  exact address_eq (Group.scan_pair m) (Group.scan_pair n) e

end ZiminF38.Bridge
