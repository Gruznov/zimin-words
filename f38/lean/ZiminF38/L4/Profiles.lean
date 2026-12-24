import ZiminF38.L3.Final

/-!
# L4 · smoothed potential and the two allowances

All payments and potentials are in thirds. List indices in Lean start at zero,
so the fourth and fifth positions have indices 3 and 4. In the correction
term alone, a missing position is read as two. All subtractions are in Int.
-/
namespace ZiminF38.L4

set_option maxHeartbeats 6000000

def D3 (v : List Nat) : Int :=
  6 * (↑(min v.length 4) : Int) + 3 * ((v.drop 4).map fun n => (n : Int)).sum
    + (↑(v[3]?.getD 2 : Nat) : Int) - (↑(v[4]?.getD 2 : Nat) : Int)

def cost3 (v u : List Nat) (t : Nat) : Int :=
  3 * (t : Int) + D3 v - D3 (u ++ [t])

/-- Three times the allowance after the first return in a chain. -/
def alpha3 : List Nat → Int
  | _ :: _ :: c :: d :: e :: _ => (c : Int) + d + e
  | _ => 6

/-- Three times the entry allowance. Variables in the patterns are the
ordered internal lengths. Empty or overlong interiors are never charged. -/
def beta3 : List Nat → Int
  | [a] => 36 + 3 * (a : Int)
  | [a,b] => 24 + 3 * ((a : Int) + b)
  | [a,b,c] => 12 + 3 * ((a : Int) + b + c)
  | [a,b,c,d] => 3 * ((a : Int) + b + c + d) + 4 - a - d
  | [a,b,c,d,e] => ((a : Int) + b + c) + ((b : Int) + c + d) + ((c : Int) + d + e)
  | [_,b,c,d,e,_] => ((b : Int) + c + d) + ((c : Int) + d + e)
  | [_,_,c,d,e,_,_] => (c : Int) + d + e
  | _ => 0

@[simp] theorem D3_nil : D3 [] = 0 := by decide +kernel

/-- Includes the empty state and the full tail of eight distinct names. -/
theorem D3_bounds (v : List Nat) (hlen : v.length ≤ 8) (hs : ∀ x ∈ v, 1 ≤ x ∧ x ≤ 2) :
    0 ≤ D3 v ∧ D3 v ≤ 6 * (v.length : Int) := by
  match v with
  | [] =>
    simp [D3]
  | [a] =>
    simp [D3]
  | [a, b] =>
    simp [D3]
  | [a, b, c] =>
    simp [D3]
  | [a, b, c, d] =>
    have hd := hs d (by simp)
    simp [D3]; omega
  | [a, b, c, d, e] =>
    have hd := hs d (by simp)
    have he := hs e (by simp)
    simp [D3]; omega
  | [a, b, c, d, e, f] =>
    have hd := hs d (by simp)
    have he := hs e (by simp)
    have hf := hs f (by simp)
    simp [D3]; omega
  | [a, b, c, d, e, f, g] =>
    have hd := hs d (by simp)
    have he := hs e (by simp)
    have hf := hs f (by simp)
    have hg := hs g (by simp)
    simp [D3]; omega
  | [a, b, c, d, e, f, g, h] =>
    have hd := hs d (by simp)
    have he := hs e (by simp)
    have hf := hs f (by simp)
    have hg := hs g (by simp)
    have hh := hs h (by simp)
    simp [D3]; omega
  | _ :: _ :: _ :: _ :: _ :: _ :: _ :: _ :: _ :: _ => simp only [List.length_cons, List.length_nil] at hlen; omega

/-- The extension bound also covers the first run in a piece. -/
theorem extension (v : List Nat) (t : Nat) (hlen : v.length ≤ 7) (ht : t ≤ 2) :
    cost3 v v t ≤ 0 := by
  match v with
  | [] => simp [cost3, D3]; omega
  | [a] => simp [cost3, D3]; omega
  | [a, b] => simp [cost3, D3]; omega
  | [a, b, c] => simp [cost3, D3]; omega
  | [a, b, c, d] => simp [cost3, D3]; omega
  | [a, b, c, d, e] => simp [cost3, D3]; omega
  | [a, b, c, d, e, f] => simp [cost3, D3]; omega
  | [a, b, c, d, e, f, g] => simp [cost3, D3]; omega
  | _ :: _ :: _ :: _ :: _ :: _ :: _ :: _ :: _ => simp only [List.length_cons, List.length_nil] at hlen; omega

/- Split the entry state as prefix, matched run and interior. Every width
remains symbolic. The 28 length cases cover all ranks and all match positions.
In the empty-prefix case the same calculation proves the later allowance. -/
theorem return_bounds (pre mid : List Nat) (x t : Nat)
    (hlen : pre.length + 1 + mid.length ≤ 8) (hr : 1 ≤ mid.length)
    (hp : ∀ y ∈ pre, 1 ≤ y ∧ y ≤ 2) (hm : ∀ y ∈ mid, 1 ≤ y ∧ y ≤ 2)
    (hx : 1 ≤ x ∧ x ≤ 2) (ht : 1 ≤ t ∧ t ≤ 2) :
    cost3 (pre ++ x :: mid) mid t ≤ beta3 mid ∧
    (pre = [] → cost3 (pre ++ x :: mid) mid t ≤ alpha3 mid) := by
  match mid with
  | [] => simp at hr
  | [a] =>
    have ha := hm a (by simp)
    match pre with
    | [] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i, j] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i, j, k] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i, j, k, l] =>
      have hl := hp l (by simp)
      simp [cost3, D3, beta3, alpha3]; omega
    | [i, j, k, l, m] =>
      have hl := hp l (by simp)
      have hmPre := hp m (by simp)
      simp [cost3, D3, beta3, alpha3]; omega
    | [i, j, k, l, m, n] =>
      have hl := hp l (by simp)
      have hmPre := hp m (by simp)
      have hn := hp n (by simp)
      simp [cost3, D3, beta3, alpha3]; omega
    | _ :: _ :: _ :: _ :: _ :: _ :: _ :: _ => simp only [List.length_cons, List.length_nil] at hlen; omega
  | [a, b] =>
    have ha := hm a (by simp)
    have hb := hm b (by simp)
    match pre with
    | [] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i, j] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i, j, k] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i, j, k, l] =>
      have hl := hp l (by simp)
      simp [cost3, D3, beta3, alpha3]; omega
    | [i, j, k, l, m] =>
      have hl := hp l (by simp)
      have hmPre := hp m (by simp)
      simp [cost3, D3, beta3, alpha3]; omega
    | _ :: _ :: _ :: _ :: _ :: _ :: _ => simp only [List.length_cons, List.length_nil] at hlen; omega
  | [a, b, c] =>
    have ha := hm a (by simp)
    have hb := hm b (by simp)
    have hc := hm c (by simp)
    match pre with
    | [] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i, j] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i, j, k] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i, j, k, l] =>
      have hl := hp l (by simp)
      simp [cost3, D3, beta3, alpha3]; omega
    | _ :: _ :: _ :: _ :: _ :: _ => simp only [List.length_cons, List.length_nil] at hlen; omega
  | [a, b, c, d] =>
    have ha := hm a (by simp)
    have hb := hm b (by simp)
    have hc := hm c (by simp)
    have hd := hm d (by simp)
    match pre with
    | [] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i, j] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i, j, k] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | _ :: _ :: _ :: _ :: _ => simp only [List.length_cons, List.length_nil] at hlen; omega
  | [a, b, c, d, e] =>
    have ha := hm a (by simp)
    have hb := hm b (by simp)
    have hc := hm c (by simp)
    have hd := hm d (by simp)
    have he := hm e (by simp)
    match pre with
    | [] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i, j] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | _ :: _ :: _ :: _ => simp only [List.length_cons, List.length_nil] at hlen; omega
  | [a, b, c, d, e, f] =>
    have ha := hm a (by simp)
    have hb := hm b (by simp)
    have hc := hm c (by simp)
    have hd := hm d (by simp)
    have he := hm e (by simp)
    have hf := hm f (by simp)
    match pre with
    | [] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | [i] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | _ :: _ :: _ => simp only [List.length_cons, List.length_nil] at hlen; omega
  | [a, b, c, d, e, f, g] =>
    have ha := hm a (by simp)
    have hb := hm b (by simp)
    have hc := hm c (by simp)
    have hd := hm d (by simp)
    have he := hm e (by simp)
    have hf := hm f (by simp)
    have hg := hm g (by simp)
    match pre with
    | [] =>
      simp [cost3, D3, beta3, alpha3]; omega
    | _ :: _ => simp only [List.length_cons, List.length_nil] at hlen; omega
  | _ :: _ :: _ :: _ :: _ :: _ :: _ :: _ :: _ => simp only [List.length_cons, List.length_nil] at hlen; omega

end ZiminF38.L4
