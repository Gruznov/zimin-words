import ZiminF37.L4.Marks

/-!
# L4 · payments for actual returns (UPPER.md §2)

The old tail has `r + 1 ≤ k ≤ 7` runs and ends with the matched run followed by the `r`
internal runs. The six tables below give all 21 cases, including every incomplete entry.
`tailLen a.before j` denotes the length `v_j` of the old tail's `j`-th run (one-based).

Writing `a, b, c` for the first three internal lengths (as available), the payment at
`k = r + 1` is `α`. The bound `β` is strict when `k < 7`. Every return after the first one
of its chain pays `α`.

| rank | α | β |
|---|---|---|
| 1 | a | 10 + a |
| 2 | b | 6 + a + b |
| 3 | c | 2 + a + b + c |
| 4 | c | a + b + c |
| 5 | c | b + c |
| 6 | c | c |
-/

namespace ZiminF37.L4
open L3

/-- `v_j`, the length of the `j`-th run of a tail (for `j ≥ 1`), or `0` if `j > rs.length`. -/
def tailLen (rs : List Run) (j : Nat) : Int := ((rs[j - 1]?).map fun r => (r.size : Int)).getD 0

/-- Every run of an actual old tail has length one or two. -/
theorem tailLen_bounds {w : List Letter} {a : Charge} (ha : a ∈ scan w) (j : Nat) :
    0 ≤ tailLen a.before j ∧ tailLen a.before j ≤ 2 := by
  unfold tailLen
  cases h : a.before[j - 1]? with
  | none => simp
  | some r =>
    have := (before_short ha (List.mem_of_getElem? h)).2
    simp; omega

/-- Internal runs of an actual charge have length one or two. -/
theorem internal_bounds {w : List Letter} {a : Charge} (ha : a ∈ scan w) {r : Run}
    (hr : r ∈ a.internal) : 1 ≤ r.size ∧ r.size ≤ 2 := by
  obtain ⟨o⟩ := scan_origin ha
  have := o.internal_short hr
  omega

private theorem old_tail {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    ∃ pre old, a.before = pre ++ old :: a.internal ∧ a.before.length ≤ 7 := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨pre, he⟩ := o.suffix
  exact ⟨pre, o.old, he.symm, o.before_eq ▸ longest_length_le_seven _⟩

theorem rank_one_table {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (h : a.internal.length = 1) :
    ∃ x, a.internal = [x] ∧
      ((a.before.length = 2 ∧ pay a = (x.size : Int)) ∨
       (a.before.length = 3 ∧ pay a = 2 + (x.size : Int)) ∨
       (a.before.length = 4 ∧ pay a = 4 + (x.size : Int)) ∨
       (a.before.length = 5 ∧ pay a = 4 + tailLen a.before 4 + x.size) ∨
       (a.before.length = 6 ∧ pay a = 4 + tailLen a.before 4 + tailLen a.before 5 + x.size) ∨
       (a.before.length = 7 ∧
          pay a = 4 + tailLen a.before 4 + tailLen a.before 5 + tailLen a.before 6 + x.size)) := by
  obtain ⟨pre, old, he, hb⟩ := old_tail ha
  match hx : a.internal with
  | [x] =>
    rw [hx] at he
    rw [he] at hb
    refine ⟨x, rfl, ?_⟩
    match pre with
    | [] => left; simp [pay, he, hx, credit]
    | [_] => right; left; simp [pay, he, hx, credit]; omega
    | [_, _] => right; right; left; simp [pay, he, hx, credit]; omega
    | [_, _, _] => right; right; right; left; simp [pay, he, hx, credit, tailLen]; omega
    | [_, _, _, _] => right; right; right; right; left; simp [pay, he, hx, credit, tailLen]; omega
    | [_, _, _, _, _] =>
      right; right; right; right; right
      simp [pay, he, hx, credit, tailLen]; omega
    | _ :: _ :: _ :: _ :: _ :: _ :: _ => simp at hb
  | [] | _ :: _ :: _ => simp [hx] at h

theorem rank_two_table {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (h : a.internal.length = 2) :
    ∃ x y, a.internal = [x, y] ∧
      ((a.before.length = 3 ∧ pay a = (y.size : Int)) ∨
       (a.before.length = 4 ∧ pay a = 2 + (y.size : Int)) ∨
       (a.before.length = 5 ∧ pay a = 2 + (x.size : Int) + y.size) ∨
       (a.before.length = 6 ∧ pay a = 2 + tailLen a.before 4 + x.size + y.size) ∨
       (a.before.length = 7 ∧
          pay a = 2 + tailLen a.before 4 + tailLen a.before 5 + x.size + y.size)) := by
  obtain ⟨pre, old, he, hb⟩ := old_tail ha
  match hx : a.internal with
  | [x, y] =>
    rw [hx] at he
    rw [he] at hb
    refine ⟨x, y, rfl, ?_⟩
    match pre with
    | [] => left; simp [pay, he, hx, credit]
    | [_] => right; left; simp [pay, he, hx, credit]; omega
    | [_, _] => right; right; left; simp [pay, he, hx, credit]; omega
    | [_, _, _] => right; right; right; left; simp [pay, he, hx, credit, tailLen]; omega
    | [_, _, _, _] => right; right; right; right; simp [pay, he, hx, credit, tailLen]; omega
    | _ :: _ :: _ :: _ :: _ :: _ => simp at hb
  | [] | [_] | _ :: _ :: _ :: _ => simp [hx] at h

theorem rank_three_table {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (h : a.internal.length = 3) :
    ∃ x y z, a.internal = [x, y, z] ∧
      ((a.before.length = 4 ∧ pay a = (z.size : Int)) ∨
       (a.before.length = 5 ∧ pay a = (y.size : Int) + z.size) ∨
       (a.before.length = 6 ∧ pay a = (x.size : Int) + y.size + z.size) ∨
       (a.before.length = 7 ∧ pay a = tailLen a.before 4 + x.size + y.size + z.size)) := by
  obtain ⟨pre, old, he, hb⟩ := old_tail ha
  match hx : a.internal with
  | [x, y, z] =>
    rw [hx] at he
    rw [he] at hb
    refine ⟨x, y, z, rfl, ?_⟩
    match pre with
    | [] => left; simp [pay, he, hx, credit]
    | [_] => right; left; simp [pay, he, hx, credit]; omega
    | [_, _] => right; right; left; simp [pay, he, hx, credit]; omega
    | [_, _, _] => right; right; right; simp [pay, he, hx, credit, tailLen]; omega
    | _ :: _ :: _ :: _ :: _ => simp at hb
  | [] | [_] | [_, _] | _ :: _ :: _ :: _ :: _ => simp [hx] at h

theorem rank_four_table {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (h : a.internal.length = 4) :
    ∃ x y z t, a.internal = [x, y, z, t] ∧
      ((a.before.length = 5 ∧ pay a = (z.size : Int)) ∨
       (a.before.length = 6 ∧ pay a = (y.size : Int) + z.size) ∨
       (a.before.length = 7 ∧ pay a = (x.size : Int) + y.size + z.size)) := by
  obtain ⟨pre, old, he, hb⟩ := old_tail ha
  match hx : a.internal with
  | [x, y, z, t] =>
    rw [hx] at he
    rw [he] at hb
    refine ⟨x, y, z, t, rfl, ?_⟩
    match pre with
    | [] => left; simp [pay, he, hx, credit]
    | [_] => right; left; simp [pay, he, hx, credit]; omega
    | [_, _] => right; right; simp [pay, he, hx, credit]; omega
    | _ :: _ :: _ :: _ => simp at hb
  | [] | [_] | [_, _] | [_, _, _] | _ :: _ :: _ :: _ :: _ :: _ => simp [hx] at h

theorem rank_five_table {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (h : a.internal.length = 5) :
    ∃ x y z t u, a.internal = [x, y, z, t, u] ∧
      ((a.before.length = 6 ∧ pay a = (z.size : Int)) ∨
       (a.before.length = 7 ∧ pay a = (y.size : Int) + z.size)) := by
  obtain ⟨pre, old, he, hb⟩ := old_tail ha
  match hx : a.internal with
  | [x, y, z, t, u] =>
    rw [hx] at he
    rw [he] at hb
    refine ⟨x, y, z, t, u, rfl, ?_⟩
    match pre with
    | [] => left; simp [pay, he, hx, credit]
    | [_] => right; simp [pay, he, hx, credit]; omega
    | _ :: _ :: _ => simp at hb
  | [] | [_] | [_, _] | [_, _, _] | [_, _, _, _] | _ :: _ :: _ :: _ :: _ :: _ :: _ =>
    simp [hx] at h

theorem rank_six_table {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (h : a.internal.length = 6) :
    ∃ x y z t u v, a.internal = [x, y, z, t, u, v] ∧
      a.before.length = 7 ∧ pay a = (z.size : Int) := by
  obtain ⟨pre, old, he, hb⟩ := old_tail ha
  match hx : a.internal with
  | [x, y, z, t, u, v] =>
    rw [hx] at he
    rw [he] at hb
    refine ⟨x, y, z, t, u, v, rfl, ?_⟩
    match pre with
    | [] => simp [pay, he, hx, credit]
    | _ :: _ => simp at hb
  | [] | [_] | [_, _] | [_, _, _] | [_, _, _, _] | [_, _, _, _, _]
  | _ :: _ :: _ :: _ :: _ :: _ :: _ :: _ =>
    simp [hx] at h

/-- `α`: the payment of a return of rank `r` at `k = p = r + 1`. -/
def alpha (r : Nat) (m : Mark) : Int :=
  match r with
  | 1 => width m 0
  | 2 => width m 1
  | 3 => width m 2
  | 4 => width m 2
  | 5 => width m 2
  | 6 => width m 2
  | _ => 0

/-- `β` bounds all entry payments over seven letters. -/
def beta (r : Nat) (m : Mark) : Int :=
  match r with
  | 1 => 10 + width m 0
  | 2 => 6 + width m 0 + width m 1
  | 3 => 2 + width m 0 + width m 1 + width m 2
  | 4 => width m 0 + width m 1 + width m 2
  | 5 => width m 1 + width m 2
  | 6 => width m 2
  | _ => 0

/-- All payments lie in `[α, β]`. A shortest tail pays `α` and only a full tail can pay `β`. -/
theorem price_entry_facts {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    alpha a.internal.length (key a) ≤ pay a ∧ pay a ≤ beta a.internal.length (key a) ∧
      (a.before.length = a.internal.length + 1 → pay a = alpha a.internal.length (key a)) ∧
      (a.before.length < 7 → pay a < beta a.internal.length (key a)) := by
  obtain ⟨o⟩ := scan_origin ha
  have limits := o.rank_bounds
  have t4 := tailLen_bounds ha 4
  have t5 := tailLen_bounds ha 5
  have t6 := tailLen_bounds ha 6
  rcases (show a.internal.length = 1 ∨ a.internal.length = 2 ∨ a.internal.length = 3 ∨
      a.internal.length = 4 ∨ a.internal.length = 5 ∨ a.internal.length = 6 by omega)
    with h | h | h | h | h | h
  · obtain ⟨x, hx, c⟩ := rank_one_table ha h
    have w0 : width (key a) 0 = x.size := by simp [width_key, hx]
    simp only [h, alpha, beta, w0]
    rcases c with ⟨hl, hp⟩ | ⟨hl, hp⟩ | ⟨hl, hp⟩ | ⟨hl, hp⟩ | ⟨hl, hp⟩ | ⟨hl, hp⟩ <;>
      exact ⟨by omega, by omega, fun _ => by omega, fun _ => by omega⟩
  · obtain ⟨x, y, hx, c⟩ := rank_two_table ha h
    have sx := internal_bounds ha (r := x) (by simp [hx])
    have w0 : width (key a) 0 = x.size := by simp [width_key, hx]
    have w1 : width (key a) 1 = y.size := by simp [width_key, hx]
    simp only [h, alpha, beta, w0, w1]
    rcases c with ⟨hl, hp⟩ | ⟨hl, hp⟩ | ⟨hl, hp⟩ | ⟨hl, hp⟩ | ⟨hl, hp⟩ <;>
      exact ⟨by omega, by omega, fun _ => by omega, fun _ => by omega⟩
  · obtain ⟨x, y, z, hx, c⟩ := rank_three_table ha h
    have sx := internal_bounds ha (r := x) (by simp [hx])
    have sy := internal_bounds ha (r := y) (by simp [hx])
    have w0 : width (key a) 0 = x.size := by simp [width_key, hx]
    have w1 : width (key a) 1 = y.size := by simp [width_key, hx]
    have w2 : width (key a) 2 = z.size := by simp [width_key, hx]
    simp only [h, alpha, beta, w0, w1, w2]
    rcases c with ⟨hl, hp⟩ | ⟨hl, hp⟩ | ⟨hl, hp⟩ | ⟨hl, hp⟩ <;>
      exact ⟨by omega, by omega, fun _ => by omega, fun _ => by omega⟩
  · obtain ⟨x, y, z, t, hx, c⟩ := rank_four_table ha h
    have sx := internal_bounds ha (r := x) (by simp [hx])
    have sy := internal_bounds ha (r := y) (by simp [hx])
    have w0 : width (key a) 0 = x.size := by simp [width_key, hx]
    have w1 : width (key a) 1 = y.size := by simp [width_key, hx]
    have w2 : width (key a) 2 = z.size := by simp [width_key, hx]
    simp only [h, alpha, beta, w0, w1, w2]
    rcases c with ⟨hl, hp⟩ | ⟨hl, hp⟩ | ⟨hl, hp⟩ <;>
      exact ⟨by omega, by omega, fun _ => by omega, fun _ => by omega⟩
  · obtain ⟨x, y, z, t, u, hx, c⟩ := rank_five_table ha h
    have sy := internal_bounds ha (r := y) (by simp [hx])
    have w1 : width (key a) 1 = y.size := by simp [width_key, hx]
    have w2 : width (key a) 2 = z.size := by simp [width_key, hx]
    simp only [h, alpha, beta, w1, w2]
    rcases c with ⟨hl, hp⟩ | ⟨hl, hp⟩ <;>
      exact ⟨by omega, by omega, fun _ => by omega, fun _ => by omega⟩
  · obtain ⟨x, y, z, t, u, v, hx, hl, hp⟩ := rank_six_table ha h
    have w2 : width (key a) 2 = z.size := by simp [width_key, hx]
    simp only [h, alpha, beta, w2]
    exact ⟨by omega, by omega, fun _ => by omega, fun _ => by omega⟩

/-- Payment facts of an actual return: `α ≤ pay ≤ β`, with `pay = α` at the shortest old tail. -/
theorem price_facts {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    alpha a.internal.length (key a) ≤ pay a ∧ pay a ≤ beta a.internal.length (key a) ∧
      (a.before.length = a.internal.length + 1 → pay a = alpha a.internal.length (key a)) := by
  obtain ⟨lo, hi, eq, _⟩ := price_entry_facts ha
  exact ⟨lo, hi, eq⟩

theorem pay_lt_beta_of_short_tail {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (hk : a.before.length < 7) : pay a < beta a.internal.length (key a) :=
  (price_entry_facts ha).2.2.2 hk

/-- Every return of a chain after its first one pays `α`. -/
theorem pay_later {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (hl : a.chain.first < a.runId) : pay a = alpha a.internal.length (key a) :=
  (price_facts ha).2.2 ((charge_tail ha).2.2 hl)

/-- The same, for any return other than the first one of its chain. -/
theorem pay_of_ne_first {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (hne : a.runId ≠ a.chain.first) : pay a = alpha a.internal.length (key a) := by
  obtain ⟨o⟩ := scan_origin ha
  have := o.maximal_chain.left
  exact pay_later ha (by omega)

/-- The entry payment exceeds `α` by at most `β − α`. -/
theorem entry_bound {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    0 ≤ pay a - alpha a.internal.length (key a) ∧
      pay a - alpha a.internal.length (key a) ≤
        beta a.internal.length (key a) - alpha a.internal.length (key a) := by
  have := price_facts ha
  constructor <;> omega

theorem rank_four_pay {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (h : a.internal.length = 4) :
    (a.before.length = 5 ∧ pay a = width (key a) 2) ∨
      (a.before.length = 6 ∧ pay a = width (key a) 1 + width (key a) 2) ∨
      (a.before.length = 7 ∧ pay a = width (key a) 0 + width (key a) 1 + width (key a) 2) := by
  obtain ⟨x, y, z, t, hx, c⟩ := rank_four_table ha h
  have w0 : width (key a) 0 = x.size := by simp [width_key, hx]
  have w1 : width (key a) 1 = y.size := by simp [width_key, hx]
  have w2 : width (key a) 2 = z.size := by simp [width_key, hx]
  rw [w0, w1, w2]
  exact c

theorem rank_four_later {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (h : a.internal.length = 4) (hl : a.chain.first < a.runId) :
    a.before.length = 5 ∧ pay a = width (key a) 2 := by
  exact ⟨charge_four_tail_later ha h hl, by simpa [h, alpha] using pay_later ha hl⟩

theorem rank_five_pay {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (h : a.internal.length = 5) :
    (a.before.length = 6 ∧ pay a = width (key a) 2) ∨
      (a.before.length = 7 ∧ pay a = width (key a) 1 + width (key a) 2) := by
  obtain ⟨x, y, z, t, u, hx, c⟩ := rank_five_table ha h
  have w1 : width (key a) 1 = y.size := by simp [width_key, hx]
  have w2 : width (key a) 2 = z.size := by simp [width_key, hx]
  rw [w1, w2]
  exact c

theorem rank_five_later {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (h : a.internal.length = 5) (hl : a.chain.first < a.runId) :
    a.before.length = 6 ∧ pay a = width (key a) 2 := by
  exact ⟨charge_five_tail_later ha h hl, by simpa [h, alpha] using pay_later ha hl⟩

/-- Rank six: always seven old runs and payment `c`. -/
theorem rank_six_pay {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (h : a.internal.length = 6) : a.before.length = 7 ∧ pay a = width (key a) 2 := by
  obtain ⟨x, y, z, t, u, v, hx, hl, hp⟩ := rank_six_table ha h
  have w2 : width (key a) 2 = z.size := by simp [width_key, hx]
  exact ⟨hl, hp.trans w2.symm⟩

/-- The payment of an actual charge is the real `t − Φ(old) + Φ(new)` of the step that emitted it;
the new state `a.internal ++ [closing]` is the actual scan state after that step. -/
theorem pay_real {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    ∃ J old closing, (pieces w)[a.pieceId]? = some J ∧
      (steps (pieceRuns w J))[a.runId]? = some ⟨a.runId, closing, a.before, .ret old a.internal⟩ ∧
      longest ((pieceRuns w J).take (a.runId + 1)) = a.internal ++ [closing] ∧
      pay a = (closing.size : Int) - phi a.before + phi (a.internal ++ [closing]) := by
  obtain ⟨o⟩ := scan_origin ha
  have hs := o.step_at
  have after := state_after _ _ (List.mem_of_getElem? hs)
  refine ⟨o.piece, o.old, o.closing, o.piece_at, hs, ?_, ?_⟩
  · simpa [afterState] using after.symm
  · rw [pay, credit_eq a.internal o.closing o.rank_bounds]
    omega

end ZiminF37.L4
