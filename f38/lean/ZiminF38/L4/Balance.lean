import ZiminF38.L4.Telescope

/-!
# L4 · exact seven-row balance
Adapt the F37 decomposition to an indexed payment and a potential in thirds.
-/
namespace ZiminF38.L4
open L3

/-- The charges of the actual scan, as a finite set. -/
def actual (w : List Letter) : Finset Charge := (scan w).toFinset

/-- The charges of rank `r`. -/
def row (w : List Letter) (r : Nat) : Finset Charge :=
  (actual w).filter fun a => a.internal.length = r

/-- `P_r`: the sum of the actual payments of rank `r`. -/
def rowPay (w : List Letter) (r : Nat) : Int := ∑ a ∈ row w r, pay w a

/-- The sum of all actual payments, in the order of `scan w`. -/
def totalPay (w : List Letter) : Int := ((scan w).map (pay w)).sum

def deletionLoss (w : List Letter) : Int := 3 * (16 - ((deleted w).card : Int))

def pieceLoss (w : List Letter) : Int := 48 * (9 - ((pieces w).length : Int))

def terminalLoss (w : List Letter) (J : Span) : Int := 48 - terminal w J

def finalLoss (w : List Letter) : Int := ((pieces w).map (terminalLoss w)).sum

def slackLoss (w : List Letter) : Int := ((pieces w).map (pieceSlack w)).sum

def H (w : List Letter) : Int := deletionLoss w + pieceLoss w + finalLoss w + slackLoss w

@[simp] theorem mem_actual {w : List Letter} {a : Charge} : a ∈ actual w ↔ a ∈ scan w :=
  List.mem_toFinset

@[simp] theorem mem_row {w : List Letter} {r : Nat} {a : Charge} :
    a ∈ row w r ↔ a ∈ scan w ∧ a.internal.length = r := by
  simp [row]

theorem scan_nodup (w : List Letter) : (scan w).Nodup :=
  (scan_endpoints_nodup w).of_map _

private theorem list_pay (w : List Letter) (xs : List Charge) (h : xs.Nodup) :
    (xs.map (pay w)).sum = ∑ a ∈ xs.toFinset, pay w a := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    obtain ⟨hn, ht⟩ := List.nodup_cons.mp h
    simp [hn, ih ht]

theorem totalPay_eq_sum (w : List Letter) : totalPay w = ∑ a ∈ actual w, pay w a :=
  list_pay w _ (scan_nodup w)

theorem rank_partition (w : List Letter) :
    totalPay w = rowPay w 1 + rowPay w 2 + rowPay w 3 + rowPay w 4 + rowPay w 5 + rowPay w 6 + rowPay w 7 := by
  have e := Finset.sum_fiberwise_of_maps_to (s := actual w) (t := {1, 2, 3, 4, 5, 6, 7})
    (g := fun a => a.internal.length) (by
      intro a ha
      obtain ⟨o⟩ := scan_origin (mem_actual.mp ha)
      have h := o.rank_bounds
      simp only [Finset.mem_insert, Finset.mem_singleton]
      omega) (pay w)
  change (∑ i ∈ ({1, 2, 3, 4, 5, 6, 7} : Finset Nat), rowPay w i) = _ at e
  rw [totalPay_eq_sum]
  simp at e
  omega

private theorem pieces_balance {w : List Letter} (js : List Span) (off : Nat)
    (hj : ∀ i J, js[i]? = some J → (pieces w)[off+i]? = some J) :
    3 * (js.map (fun J => (J.size : Int))).sum =
      48 * (js.length : Int) - (js.map (terminalLoss w)).sum - (js.map (pieceSlack w)).sum +
      (((js.mapIdx (fun i J => pieceCharges w (off + i) J)).flatten).map (pay w)).sum := by
  induction js generalizing off with
  | nil => simp
  | cons J js ih =>
    have e := piece_balance (hj 0 J rfl)
    change 3 * (J.size : Int) =
      terminal w J - pieceSlack w J + ((pieceCharges w off J).map (pay w)).sum at e
    have t := ih (off + 1) (by
      intro i K hk
      rw [show off + 1 + i = off + (i+1) by omega]
      exact hj (i+1) K (by simpa only [List.getElem?_cons_succ] using hk))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.cast_add, Nat.cast_one,
      List.mapIdx_cons, List.flatten_cons, List.map_append, List.sum_append, Nat.add_zero]
    have index (n : Nat) : off + (n + 1) = off + 1 + n := by omega
    have shift : (fun i J => pieceCharges w (off + (i + 1)) J) =
        (fun i J => pieceCharges w (off + 1 + i) J) := by
      funext i J; rw [index i]
    rw [shift, show terminalLoss w J = 48 - terminal w J from rfl]
    omega

private theorem sum_size_cast (js : List Span) :
    ((js.map Span.size).sum : Int) = (js.map (fun J => (J.size : Int))).sum := by
  induction js with
  | nil => simp
  | cons J js ih => simp [ih]

theorem source_balance_total (w : List Letter) :
    3 * (w.length : Int) + H w = 480 + totalPay w := by
  have p := pieces_balance (w := w) (pieces w) 0 (fun i J h => by simpa only [Nat.zero_add] using h)
  simp only [Nat.zero_add] at p
  have c := congrArg (fun n : Nat => (n : Int)) (cut_length w)
  simp only [Nat.cast_add, sum_size_cast] at c
  change _ = _ - _ - _ + ((scan w).map (pay w)).sum at p
  unfold H deletionLoss pieceLoss finalLoss slackLoss totalPay
  omega

theorem source_balance (w : List Letter) :
    3 * (w.length : Int) + H w =
      480 + rowPay w 1 + rowPay w 2 + rowPay w 3 + rowPay w 4 +
      rowPay w 5 + rowPay w 6 + rowPay w 7 := by
  have t := source_balance_total w
  have r := rank_partition w
  omega

private theorem list_nonneg {α : Type} (f : α → Int) (xs : List α) (h : ∀ x ∈ xs, 0 ≤ f x) :
    0 ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    exact add_nonneg (h x (by simp)) (ih fun y hy => h y (by simp [hy]))

theorem terminal_loss_nonneg {w : List Letter} {J : Span} (hj : J ∈ pieces w) :
    0 ≤ terminalLoss w J := by
  have h := state_bounds hj (pieceRuns w J).length
  have top : 0 ≤ terminal w J ∧ terminal w J ≤ 6 * ((longest (pieceRuns w J)).length : Int) ∧
      (longest (pieceRuns w J)).length ≤ 8 := by
    simpa only [List.take_of_length_le (Nat.le_refl (pieceRuns w J).length), terminal] using h
  unfold terminalLoss
  omega

theorem piece_slack_nonneg {w : List Letter} {J : Span} (hj : J ∈ pieces w) :
    0 ≤ pieceSlack w J :=
  list_nonneg _ _ (fun _ hs => slack_nonneg hj hs)

/-- `Σ (48 − terminal) ≥ 0` and `Σ s ≥ 0` hold for every word. -/
theorem final_loss_nonneg (w : List Letter) : 0 ≤ finalLoss w :=
  list_nonneg _ _ (fun _ h => terminal_loss_nonneg h)

theorem slack_loss_nonneg (w : List Letter) : 0 ≤ slackLoss w :=
  list_nonneg _ _ (fun _ h => piece_slack_nonneg h)

/-- For a free word all four terms of `H` are nonnegative. -/
theorem H_terms_nonneg {w : List Letter} (hw : Free 3 w) :
    0 ≤ deletionLoss w ∧ 0 ≤ pieceLoss w ∧ 0 ≤ finalLoss w ∧ 0 ≤ slackLoss w := by
  have d := deleted_card_le_sixteen hw
  have p := pieces_length_le_nine hw
  exact ⟨by unfold deletionLoss; omega, by unfold pieceLoss; omega,
    final_loss_nonneg w, slack_loss_nonneg w⟩

theorem H_nonneg {w : List Letter} (hw : Free 3 w) : 0 ≤ H w := by
  obtain ⟨a, b, c, d⟩ := H_terms_nonneg hw
  unfold H
  omega

/-- The empty word: no pieces, no deletions, no payments, `H = 480`. -/
theorem H_nil : H [] = 480 := by
  simp [H, deletionLoss, pieceLoss, finalLoss, slackLoss, pieces, deleted, gaps, runGaps, runsFrom]

theorem totalPay_nil : totalPay [] = 0 := by simp [totalPay, scan_nil]

theorem rowPay_nil (r : Nat) : rowPay [] r = 0 := by
  simp [rowPay, row, actual, scan_nil]

end ZiminF38.L4
