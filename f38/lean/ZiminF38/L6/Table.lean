import ZiminF38.L5.Final

/-! # L6 · six-bit edge weights in units of 1/42 of a letter

The leftmost width is the high bit. The last entry already includes
the distributed correction at the all-double vertex.
-/
namespace ZiminF38.L6
open L3 L4 L5

set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

def Valid (n : Nat) (e : Nat → Int) : Prop := ∀ j, j < n → 1 ≤ e j ∧ e j ≤ 2

def code (e : Nat → Int) : Nat :=
  (32*e 0 + 16*e 1 + 8*e 2 + 4*e 3 + 2*e 4 + e 5 - 63).toNat

def decode (v j : Nat) : Int := 1 + (↑(v / 2^(5-j) % 2) : Int)

def weights : List Int :=
  [7,7,7,7,14,7,7,42,7,7,7,7,7,7,7,7,
   7,7,7,7,7,28,7,7,28,7,7,7,7,7,7,7,
   7,7,7,7,7,7,28,7,28,7,7,7,7,7,7,7,
   7,7,7,7,7,7,7,42,7,42,42,7,7,7,7,12]

def G (v : Nat) : Int := weights[v]?.getD 0

def premium (m : Mark) : Int := G (code (width m))

theorem code_congr {a b : Nat → Int} (h : ∀ i, i < 6 → a i = b i) :
    code a = code b := by
  unfold code
  rw [h 0 (by decide), h 1 (by decide), h 2 (by decide), h 3 (by decide),
      h 4 (by decide), h 5 (by decide)]

theorem code_lt {e : Nat → Int} (h : Valid 6 e) : code e < 64 := by
  have a := h 0 (by decide)
  have b := h 1 (by decide)
  have c := h 2 (by decide)
  have d := h 3 (by decide)
  have f := h 4 (by decide)
  have g := h 5 (by decide)
  unfold code
  omega

theorem decode_valid (v : Nat) : Valid 6 (decode v) := by
  intro i _
  unfold decode
  omega

theorem code_decode (v : Nat) (hv : v < 64) : code (decode v) = v := by
  have check : ∀ v : Fin 64, code (decode v.val) = v.val := by decide +kernel
  exact check ⟨v,hv⟩

theorem code_injective {a b : Nat → Int} (ha : Valid 6 a) (hb : Valid 6 b)
    (eq : code a = code b) (i : Nat) (hi : i < 6) : a i = b i := by
  have a0 := ha 0 (by decide)
  have a1 := ha 1 (by decide)
  have a2 := ha 2 (by decide)
  have a3 := ha 3 (by decide)
  have a4 := ha 4 (by decide)
  have a5 := ha 5 (by decide)
  have b0 := hb 0 (by decide)
  have b1 := hb 1 (by decide)
  have b2 := hb 2 (by decide)
  have b3 := hb 3 (by decide)
  have b4 := hb 4 (by decide)
  have b5 := hb 5 (by decide)
  unfold code at eq
  have h0 : a 0 = b 0 := by omega
  have h1 : a 1 = b 1 := by omega
  have h2 : a 2 = b 2 := by omega
  have h3 : a 3 = b 3 := by omega
  have h4 : a 4 = b 4 := by omega
  have h5 : a 5 = b 5 := by omega
  rcases (show i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 by omega) with
    h|h|h|h|h|h <;> subst i <;> assumption

theorem decode_code {e : Nat → Int} (h : Valid 6 e) (j : Nat) (hj : j < 6) :
    decode (code e) j = e j :=
  code_injective (decode_valid _) h (code_decode _ (code_lt h)) j hj

theorem weight_min (k : Nat) (hk : k < 64) : 7 ≤ G k := by
  have check : ∀ i : Fin 64, 7 ≤ G i.val := by decide +kernel
  exact check ⟨k,hk⟩

theorem premium_min {m : Mark} (hm : m ∈ marks 6) : 7 ≤ premium m :=
  weight_min _ (code_lt (fun _ hi => width_bounds hm hi))

end ZiminF38.L6
