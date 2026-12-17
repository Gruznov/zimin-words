import ZiminF37.L4.Telescope

/-!
# L4 · the exact balance of an arbitrary word

`rowPay w r` is the sum `P_r` of the actual payments of rank `r` in `scan w`. The loss `H w` is
defined from the actual cut and scan, term by term as in UPPER.md §2:

`H = (14 − D) + 14 (8 − h) + Σ_{pieces} Φ(final) + Σ_{first/new runs} s`.

`source_balance` is the identity `|w| + H = 126 + P₁ + P₂ + P₃ + P₄ + P₅ + P₆`; it holds for every word.
For a free word every term of `H` is nonnegative (`H_terms_nonneg`).
-/

namespace ZiminF37.L4
open L3

/-- The charges of the actual scan, as a finite set. -/
def actual (w : List Letter) : Finset Charge := (scan w).toFinset

/-- The charges of rank `r`. -/
def row (w : List Letter) (r : Nat) : Finset Charge :=
  (actual w).filter fun a => a.internal.length = r

/-- `P_r`: the sum of the actual payments of rank `r`. -/
def rowPay (w : List Letter) (r : Nat) : Int := ∑ a ∈ row w r, pay a

/-- The sum of all actual payments, in the order of `scan w`. -/
def totalPay (w : List Letter) : Int := ((scan w).map pay).sum

/-- `14 − D`, where `D` is the number of deleted letters. -/
def deletionLoss (w : List Letter) : Int := 14 - ((deleted w).card : Int)

/-- `14 (8 − h)`, where `h` is the number of pieces. -/
def pieceLoss (w : List Letter) : Int := 14 * (8 - ((pieces w).length : Int))

/-- `Σ Φ(final)` over the pieces. -/
def finalLoss (w : List Letter) : Int := ((pieces w).map (finalPhi w)).sum

/-- `Σ s` over all first and new runs of all pieces. -/
def slackLoss (w : List Letter) : Int := ((pieces w).map (pieceSlack w)).sum

/-- The total loss `H` of UPPER.md §2. -/
def H (w : List Letter) : Int := deletionLoss w + pieceLoss w + finalLoss w + slackLoss w

@[simp] theorem mem_actual {w : List Letter} {a : Charge} : a ∈ actual w ↔ a ∈ scan w :=
  List.mem_toFinset

@[simp] theorem mem_row {w : List Letter} {r : Nat} {a : Charge} :
    a ∈ row w r ↔ a ∈ scan w ∧ a.internal.length = r := by
  simp [row]

theorem scan_nodup (w : List Letter) : (scan w).Nodup :=
  (scan_endpoints_nodup w).of_map _

private theorem list_pay (xs : List Charge) (h : xs.Nodup) :
    (xs.map pay).sum = ∑ a ∈ xs.toFinset, pay a := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    obtain ⟨hn, ht⟩ := List.nodup_cons.mp h
    simp [hn, ih ht]

theorem totalPay_eq_sum (w : List Letter) : totalPay w = ∑ a ∈ actual w, pay a :=
  list_pay _ (scan_nodup w)

/-- Every payment has rank one to six, so the total splits into `P₁, …, P₆`. -/
theorem rank_partition (w : List Letter) :
    totalPay w = rowPay w 1 + rowPay w 2 + rowPay w 3 + rowPay w 4 + rowPay w 5 + rowPay w 6 := by
  have e := Finset.sum_fiberwise_of_maps_to (s := actual w) (t := {1, 2, 3, 4, 5, 6})
    (g := fun a => a.internal.length) (by
      intro a ha
      obtain ⟨o⟩ := scan_origin (mem_actual.mp ha)
      have h := o.rank_bounds
      simp only [Finset.mem_insert, Finset.mem_singleton]
      omega) pay
  change (∑ i ∈ ({1, 2, 3, 4, 5, 6} : Finset Nat), rowPay w i) = _ at e
  rw [totalPay_eq_sum]
  simp at e
  omega

private theorem pieces_balance {w : List Letter} (js : List Span)
    (hj : ∀ J ∈ js, J ∈ pieces w) (off : Nat) :
    (js.map (fun J => (J.size : Int))).sum =
      14 * (js.length : Int) - (js.map (finalPhi w)).sum - (js.map (pieceSlack w)).sum +
      (((js.mapIdx (fun i J => pieceCharges w (off + i) J)).flatten).map pay).sum := by
  induction js generalizing off with
  | nil => simp
  | cons J js ih =>
    have e := piece_balance (hj J (by simp)) off
    have t := ih (fun q hq => hj q (by simp [hq])) (off + 1)
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.cast_add, Nat.cast_one,
      List.mapIdx_cons, List.flatten_cons, List.map_append, List.sum_append, Nat.add_zero]
    have index (n : Nat) : off + (n + 1) = off + 1 + n := by omega
    have shift : (fun i J => pieceCharges w (off + (i + 1)) J) =
        (fun i J => pieceCharges w (off + 1 + i) J) := by
      funext i J; rw [index i]
    rw [shift]
    omega

private theorem sum_size_cast (js : List Span) :
    ((js.map Span.size).sum : Int) = (js.map (fun J => (J.size : Int))).sum := by
  induction js with
  | nil => simp
  | cons J js ih => simp [ih]

/-- Telescoping over all pieces: `|w| + H = 126 + Σ pay`, for every word. -/
theorem source_balance_total (w : List Letter) : (w.length : Int) + H w = 126 + totalPay w := by
  have p := pieces_balance (w := w) (pieces w) (fun _ h => h) 0
  simp only [Nat.zero_add] at p
  have c := congrArg (fun n : Nat => (n : Int)) (cut_length w)
  simp only [Nat.cast_add, sum_size_cast] at c
  change _ = _ - _ - _ + ((scan w).map pay).sum at p
  unfold H deletionLoss pieceLoss finalLoss slackLoss totalPay
  omega

/-- The exact balance `|w| + H = 126 + P₁ + P₂ + P₃ + P₄ + P₅ + P₆`, for every word. -/
theorem source_balance (w : List Letter) :
    (w.length : Int) + H w =
      126 + rowPay w 1 + rowPay w 2 + rowPay w 3 + rowPay w 4 + rowPay w 5 + rowPay w 6 := by
  have t := source_balance_total w
  have r := rank_partition w
  omega

private theorem list_nonneg {α : Type} (f : α → Int) (xs : List α) (h : ∀ x ∈ xs, 0 ≤ f x) :
    0 ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    exact add_nonneg (h x (by simp)) (ih fun y hy => h y (by simp [hy]))

theorem final_phi_nonneg {w : List Letter} {J : Span} (hj : J ∈ pieces w) : 0 ≤ finalPhi w J :=
  phi_nonneg _ (longest_length_le_seven _)
    (fun _ h => (piece_run_short hj ((longest_spec _).1.sublist.subset h)).2)

theorem piece_slack_nonneg {w : List Letter} {J : Span} (hj : J ∈ pieces w) :
    0 ≤ pieceSlack w J :=
  list_nonneg _ _ (fun _ hs => slack_nonneg hj hs)

/-- `Σ Φ(final) ≥ 0` and `Σ s ≥ 0` hold for every word. -/
theorem final_loss_nonneg (w : List Letter) : 0 ≤ finalLoss w :=
  list_nonneg _ _ (fun _ h => final_phi_nonneg h)

theorem slack_loss_nonneg (w : List Letter) : 0 ≤ slackLoss w :=
  list_nonneg _ _ (fun _ h => piece_slack_nonneg h)

/-- For a free word all four terms of `H` are nonnegative. -/
theorem H_terms_nonneg {w : List Letter} (hw : Free 3 w) :
    0 ≤ deletionLoss w ∧ 0 ≤ pieceLoss w ∧ 0 ≤ finalLoss w ∧ 0 ≤ slackLoss w := by
  have d := deleted_card_le_fourteen hw
  have p := pieces_length_le_eight hw
  exact ⟨by unfold deletionLoss; omega, by unfold pieceLoss; omega,
    final_loss_nonneg w, slack_loss_nonneg w⟩

theorem H_nonneg {w : List Letter} (hw : Free 3 w) : 0 ≤ H w := by
  obtain ⟨a, b, c, d⟩ := H_terms_nonneg hw
  unfold H
  omega

/-- The empty word: no pieces, no deletions, no payments, `H = 126`. -/
theorem H_nil : H [] = 126 := by
  simp [H, deletionLoss, pieceLoss, finalLoss, slackLoss, pieces, deleted, gaps, runGaps, runsFrom]

theorem totalPay_nil : totalPay [] = 0 := by simp [totalPay, scan_nil]

theorem rowPay_nil (r : Nat) : rowPay [] r = 0 := by
  simp [rowPay, row, actual, scan_nil]

end ZiminF37.L4
