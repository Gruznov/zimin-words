import ZiminF33.Window
import ZiminF33.Automaton.Data

/-!
# Overlaps of non-cubes (Lemma 3.1)

Both hypotheses of `nonCube_overlap` are needed: the word has the non-cube form of (A1), and the two
occurrences are distinct. Cubes do overlap more closely, e.g. `aaa` occurs in `aaaa` at `0` and `1`.
-/

namespace ZiminF33

variable {α : Type*}

/-- The letters of an occurrence. -/
theorem OccursAt.getElem? {v w : List α} {p i : ℕ} (h : OccursAt v w p) (hi : i < v.length) :
    w[p + i]? = v[i]? := by
  obtain ⟨a, b, rfl, rfl⟩ := h
  rw [List.append_assoc, List.getElem?_append_right (by omega), Nat.add_sub_cancel_left,
    List.getElem?_append_left hi]

/-- Lemma 3.1: two distinct occurrences of a non-cube start at distance at least `|m| - 1`. -/
theorem nonCube_overlap {m w : List α} {p q : ℕ} (hm : IsNonCubeForm m) (hp : OccursAt m w p)
    (hq : OccursAt m w q) (hlt : p < q) : p + m.length - 1 ≤ q := by
  obtain ⟨x, B, hB, hx, rfl⟩ := hm
  by_contra hlt'
  simp only [List.length_cons, List.length_append, List.length_nil] at hlt'
  obtain ⟨d, rfl⟩ : ∃ d, q = p + (d + 1) := ⟨q - p - 1, by omega⟩
  have hd : d < B.length := by omega
  have h₁ := hp.getElem? (i := d + 1) (by simp; omega)
  have h₂ := hq.getElem? (i := 0) (by simp)
  rw [Nat.add_zero, h₁, List.getElem?_cons_succ, List.getElem?_append_left hd,
    List.getElem?_cons_zero] at h₂
  exact hx (List.mem_of_getElem? h₂)

/-- In a `Z₃`-free word a non-cube does not occur three times. -/
theorem nonCube_not_three {m w : List α} {p q r : ℕ} (hm : IsNonCubeForm m) (hw : Free 3 w)
    (h2 : Instance 2 m) (hp : OccursAt m w p) (hq : OccursAt m w q) (hr : OccursAt m w r)
    (hpq : p < q) (hqr : q < r) : False := by
  have hL := h2.two_pow_le
  have := nonCube_overlap hm hp hq hpq
  have := nonCube_overlap hm hq hr hqr
  have := window_bound (by omega) hw h2 hp hr
  omega

end ZiminF33
