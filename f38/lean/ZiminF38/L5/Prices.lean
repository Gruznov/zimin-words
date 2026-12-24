import ZiminF38.L5.Repeats

/-!
# L5 · prices of concrete labels, in thirds

For ranks 1–5 even two *later* visits leave a positive margin on
each label. Only the entry label may need a transfer. In rank 7 both
visits can cost the full price. Rank 6 is deliberately left open.
-/
namespace ZiminF38.L5
open L3 L4

def firstPrice : Nat → (Nat → Int) → Int
  | 1, e => 36 + 3 * e 0
  | 2, e => 24 + 3 * (e 0 + e 1)
  | 3, e => 12 + 3 * (e 0 + e 1 + e 2)
  | 4, e => 3 * (e 0 + e 1 + e 2 + e 3) + 4 - e 0 - e 3
  | 5, e => (e 0 + e 1 + e 2) + (e 1 + e 2 + e 3) + (e 2 + e 3 + e 4)
  | 6, e => (e 1 + e 2 + e 3) + (e 2 + e 3 + e 4)
  | 7, e => e 2 + e 3 + e 4
  | _, _ => 0

def laterPrice (r : Nat) (e : Nat → Int) : Int :=
  if 5 ≤ r then e 2 + e 3 + e 4 else 6

def beta (r : Nat) (m : Mark) := firstPrice r (width m)
def alpha (r : Nat) (m : Mark) := laterPrice r (width m)

theorem prices_agree (v : List Nat) (h : v.length ≤ 7) :
    let e := fun i : Nat => (↑(v[i]?.getD 0 : Nat) : Int)
    firstPrice v.length e = beta3 v ∧ laterPrice v.length e = alpha3 v := by
  match v with
  | [] | [_] | [_,_] | [_,_,_] | [_,_,_,_] | [_,_,_,_,_] | [_,_,_,_,_,_] |
    [_,_,_,_,_,_,_] => exact ⟨rfl, rfl⟩
  | _::_::_::_::_::_::_::_::_ => simp at h

theorem prices_key {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    beta a.internal.length (key a) = beta3 (sizes a.internal) ∧
    alpha a.internal.length (key a) = alpha3 (sizes a.internal) := by
  obtain ⟨o⟩ := scan_origin ha
  have len : (sizes a.internal).length = a.internal.length := List.length_map _
  have eq : width (key a) = fun i : Nat =>
      (↑((sizes a.internal)[i]?.getD 0 : Nat) : Int) := by
    funext i
    rw [width_key]
    cases h : a.internal[i]? <;> simp [sizes, h]
  unfold beta alpha
  rw [eq, ← len]
  exact prices_agree _ (by rw [len]; exact o.rank_bounds.2)

/-- Minimum of β − 2α in thirds on legal labels of each small rank. -/
def margin : Nat → Int
  | 1 => 27
  | 2 => 18
  | 3 => 9
  | 4 | 5 => 2
  | _ => 0

theorem small_prices {r : Nat} (hr : 1 ≤ r ∧ r ≤ 5) {m : Mark} (hm : m ∈ marks r) :
    0 ≤ alpha r m ∧ alpha r m ≤ 6 ∧ margin r ≤ beta r m - 2 * alpha r m := by
  have w (i : Nat) := @width_bounds m r i
  have a := w 0 hm (by omega)
  rcases (show r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 ∨ r = 5 by omega) with e|e|e|e|e
  · subst r
    simp [alpha, beta, margin, firstPrice, laterPrice]; omega
  · have b := w 1 hm (by omega)
    subst r
    simp [alpha, beta, margin, firstPrice, laterPrice]; omega
  · have b := w 1 hm (by omega)
    have c := w 2 hm (by omega)
    subst r
    simp [alpha, beta, margin, firstPrice, laterPrice]; omega
  · have b := w 1 hm (by omega)
    have c := w 2 hm (by omega)
    have d := w 3 hm (by omega)
    subst r
    simp [alpha, beta, margin, firstPrice, laterPrice]; omega
  · have b := w 1 hm (by omega)
    have c := w 2 hm (by omega)
    have d := w 3 hm (by omega)
    have e' := w 4 hm (by omega)
    subst r
    simp [alpha, beta, margin, firstPrice, laterPrice]; omega

theorem margin_facts {r : Nat} (hr : 1 ≤ r ∧ r ≤ 5) :
    0 ≤ margin r ∧ 6 < (r : Int) * margin r := by
  rcases (show r = 1 ∨ r = 2 ∨ r = 3 ∨ r = 4 ∨ r = 5 by omega) with h|h|h|h|h <;>
    subst r <;> decide

theorem seven_price (m : Mark) : 0 ≤ alpha 7 m ∧ beta 7 m = alpha 7 m := by
  have a := width_nonneg m 2
  have b := width_nonneg m 3
  have c := width_nonneg m 4
  simp [alpha, beta, firstPrice, laterPrice]; omega

end ZiminF38.L5
