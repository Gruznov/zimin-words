import PackedBase

/-! Packed verifier specialised to the two shapes of LIFT-01. Low nibbles come first.
    This file is executable logic. Local.lean is the specification-side proof.
    A general refinement proof for this fast path is outside L0. -/
namespace ZiminF38.Pilot.Packed

def ones (k : Nat) := (1 <<< (4*k)) - 1
def namesOnly (w : Nat) := w &&& 0x77777777
def mask : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, w => (1 <<< (w % 8)) ||| mask n (w >>> 4)
def full (w : Nat) := mask 8 w == 255

/-- Count the high bits of at most eight nibbles. No carry out of a column. -/
def doubles (w : Nat) := (((w >>> 3) &&& 0x11111111) * 0x11111111 >>> 28) % 16

def near (d m : Nat) : Bool := decide (d ≤ m)

/-- The next copy begins at the last letter of the middle end run. -/
def pairOK (r a : Nat) : Bool :=
  let step := 4 * (r+1)
  let b := a >>> step
  let k := ones (r+1) - 8
  let m := r+2 + doubles (a &&& k)
  let d := r+1 + doubles ((a >>> 4) &&& ones (r+1))
  (a &&& k) == (b &&& k) && a % 8 == (b >>> step) % 8 && near d m

/-- Lehmer rank of the normalised suffix among injective tuples on {2,...,7}. -/
def ordAux (inv : Nat) : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, acc => acc
  | n+1, w, left, acc =>
    let i := (inv >>> (4 * (w % 8))) % 16
    let bit := 1 <<< i
    ordAux inv n (w >>> 4) (left ^^^ bit)
      (acc * pop left + pop (left &&& (bit - 1)))

def order (r w : Nat) :=
  ordAux (inverse (w%8) ((w >>> 4)%8)) (r-1) (w >>> 8) 252 0

def signs (w : Nat) :=
  let a := (w >>> 7) &&& 0x1111111
  let b := (a ||| (a >>> 3)) &&& 0x3030303
  let c := (b ||| (b >>> 6)) &&& 0xF000F
  (c ||| (c >>> 12)) % 128

/-- One-based. Reserve bit 0 for an error. -/
def offset : Nat → Nat
  | 1 => 1 | 2 => 3 | 3 => 27 | 4 => 267 | 5 => 2187 | 6 => 13707 | _ => 59787

def slot (r w : Nat) := offset r + (order r w <<< r) + (signs w % (1 <<< r))

/-- The extra domain has ranks 1–3 and all-double interiors of rank 6. -/
def exactSlot (r w : Nat) :=
  let k := if r == 6 then 267 + order r w else slot r w
  (k-1)*64 + (w &&& 7) + 8*((w >>> 4)%8) + 1

structure Inventory where
  main : Nat
  raw : Nat
  images : Nat

def bad : Inventory := ⟨1, 0, 0⟩
def clean (a : Inventory) : Bool :=
  (a.main ||| a.raw) % 2 == 0 && (a.main &&& a.images) == 0

def unionUnique (a b : Nat) :=
  if (a &&& b) == 0 then a ||| b else 1

def join (a b : Inventory) : Inventory :=
  ⟨unionUnique a.main b.main, unionUnique a.raw b.raw, a.images ||| b.images⟩

def same (a b : Inventory) : Bool :=
  a.main == b.main && a.raw == b.raw && a.images == b.images

def group (base : Bool) (r w : Nat) : Inventory :=
  let tag := 1 <<< slot r w
  if base then ⟨tag, 0, 0⟩
  else if decide (r ≤ 3) || (r == 6 && signs w % 64 == 63)
       then ⟨0, 1 <<< exactSlot r w, tag⟩
       else bad

/-- For ranks 6–7 check every phase against its repeat, including both returns. -/
def phases (base : Bool) (r : Nat) : Nat → Nat → Inventory
  | 0, _ => ⟨0, 0, 0⟩
  | n+1, a =>
    if pairOK r a then join (group base r a) (phases base r n (a >>> 4))
    else bad

def shape (r n : Nat) :=
  r != 0 && n == (if r < 6 then 8-r else 9+r)

def windows (s t n dest : Nat) :=
  full s && full dest && (t >>> (4*n)) == 0 &&
  ((s + (t <<< 32)) >>> (4*n)) == dest

def record (id r n s t dest : Nat) : Inventory :=
  if shape r n && windows s t n dest then
    let a := (s + (t <<< 32)) >>> (4 * (7-r))
    let base := decide (id < 31440)
    if r < 6 then
      if a % 8 == t % 8 then group base r a else bad
    else phases base r (r+1) a
  else bad

/-- Row fields, low first: source index 16, rank 3, append count 5, input 32,
    appended runs 64, expected output 32. -/
def readRow (v : Nat) := record (v%65536) ((v >>> 16)%8) ((v >>> 19)%32)
  ((v >>> 24)%4294967296) ((v >>> 56)%18446744073709551616) ((v >>> 120)%4294967296)

def page : Nat → Nat → Inventory
  | 0, v => if v == 0 then ⟨0,0,0⟩ else bad
  | n+1, v => join (readRow v) (page n (v >>> 152))

def combine : List Inventory → Inventory
  | [] => ⟨0,0,0⟩
  | i :: is => join i (combine is)

def check (got cert : Inventory) := same got cert && clean cert

end ZiminF38.Pilot.Packed
