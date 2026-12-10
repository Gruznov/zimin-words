import ZiminF34.L3.Partitions

namespace ZiminF34.L3
open L2

def lossZero (w : List Letter) : Int :=
  (8 - ((deleted w).card : Int)) + 8 * (5 - ((pieces w).length : Int)) +
    ((pieces w).map (finalPhi w)).sum + ((pieces w).map (pieceSlack w)).sum

def lossA (w : List Letter) := lossZero w + (132 - rowPay w 1)

theorem scan_nodup (w : List Letter) : (scan w).Nodup :=
  (scan_endpoints_nodup w).of_map _

private theorem list_pay (xs : List Charge) (h : xs.Nodup) :
    (xs.map pay).sum = ∑ a ∈ xs.toFinset, pay a := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    obtain ⟨hn,ht⟩ := List.nodup_cons.mp h
    simp [hn,ih ht]

theorem rank_partition (w : List Letter) :
    ((scan w).map pay).sum = rowPay w 1 + rowPay w 2 + rowPay w 3 := by
  have e := Finset.sum_fiberwise_of_maps_to (s := actual w) (t := {1,2,3})
    (g := fun a => a.internal.length) (by
      intro a ha
      obtain ⟨o⟩ := scan_origin (mem_actual.mp ha)
      have h := o.rank_bounds
      simp only [Finset.mem_insert,Finset.mem_singleton]
      omega) pay
  change (∑ i ∈ ({1,2,3} : Finset Nat), rowPay w i) = _ at e
  rw [list_pay _ (scan_nodup w)]
  simp at e
  change (∑ a ∈ actual w, pay a) = _
  omega

private theorem pieces_balance {w : List Letter} (js : List Span)
    (hj : ∀ J ∈ js, J ∈ pieces w) (off : Nat) :
    (js.map (fun J => (J.size : Int))).sum =
      8 * (js.length : Int) - (js.map (finalPhi w)).sum - (js.map (pieceSlack w)).sum +
      (((js.mapIdx (fun i J => pieceCharges w (off+i) J)).flatten).map pay).sum := by
  induction js generalizing off with
  | nil => simp
  | cons J js ih =>
    have e := piece_balance (hj J (by simp)) off
    have t := ih (fun q hq => hj q (by simp [hq])) (off+1)
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.cast_add,Nat.cast_one,
      List.mapIdx_cons,List.flatten_cons,List.map_append,List.sum_append,Nat.add_zero]
    have index (n : Nat) : off + (n+1) = off+1+n := by omega
    have shift : (fun i J => pieceCharges w (off + (i+1)) J) =
        (fun i J => pieceCharges w (off+1+i) J) := by
      funext i J; rw [index i]
    rw [shift]
    omega

private theorem sum_size_cast (js : List Span) :
    ((js.map Span.size).sum : Int) = (js.map (fun J => (J.size : Int))).sum := by
  induction js with
  | nil => simp
  | cons J js ih => simp [ih]

theorem source_balance (w : List Letter) :
    (w.length : Int) = 48 - lossZero w + rowPay w 1 + rowPay w 2 + rowPay w 3 := by
  have p := pieces_balance (w := w) (pieces w) (fun _ h => h) 0
  simp only [Nat.zero_add] at p
  have c := congrArg (fun n : Nat => (n : Int)) (cut_length w)
  simp only [Nat.cast_add,sum_size_cast] at c
  have r := rank_partition w
  change _ = _ - _ - _ + ((scan w).map pay).sum at p
  unfold lossZero
  omega

theorem final_phi_nonneg {w J} (hj : J ∈ pieces w) : 0 ≤ finalPhi w J := by
  apply phi_nonneg
  exact fun _ h => (piece_run_short hj ((longest_spec _).1.sublist.subset h)).2

private theorem list_nonneg {α : Type} (f : α → Int) (xs : List α) (h : ∀ x ∈ xs, 0 ≤ f x) :
    0 ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    exact add_nonneg (h x (by simp)) (ih fun y hy => h y (by simp [hy]))

theorem piece_slack_nonneg {w J} (hj : J ∈ pieces w) : 0 ≤ pieceSlack w J :=
  list_nonneg _ _ (fun _ hs => nonreturn_slack hj hs)

theorem zero_terms_nonneg {w : List Letter} (hw : Free 3 w) :
    0 ≤ 8 - ((deleted w).card : Int) ∧ 0 ≤ 8 * (5 - ((pieces w).length : Int)) ∧
    0 ≤ ((pieces w).map (finalPhi w)).sum ∧ 0 ≤ ((pieces w).map (pieceSlack w)).sum := by
  have d := deleted_card_le_eight hw
  have p := pieces_length_le_five hw
  exact ⟨by omega,by omega,list_nonneg _ _ (fun _ h => final_phi_nonneg h),
    list_nonneg _ _ (fun _ h => piece_slack_nonneg h)⟩

theorem lossA_nonneg (w : List Letter) (hw : Free 3 w) : 0 ≤ lossA w := by
  obtain ⟨d,p,f,s⟩ := zero_terms_nonneg hw
  have h := one_loss_nonneg w hw
  unfold lossA lossZero
  omega

/-- The accounting identity also holds before imposing freeness. -/
theorem signed_balance (w : List Letter) :
    1108 - (w.length : Int) = lossA w + (∑ τ ∈ triples, tripleLoss w τ) +
      ∑ σ ∈ orders, orderLoss w σ := by
  rw [← triple_balance,← order_balance,source_balance]
  unfold lossA
  omega

/-- Freeness supplies the signs of the summands in the L3 interface. -/
theorem balance_with_signs (w : List Letter) (hw : Free 3 w) :
    (1108 - (w.length : Int) = lossA w + (∑ τ ∈ triples, tripleLoss w τ) +
      ∑ σ ∈ orders, orderLoss w σ) ∧ 0 ≤ lossA w ∧
    (∀ τ ∈ triples, 0 ≤ tripleLoss w τ) ∧ (∀ σ ∈ orders, 0 ≤ orderLoss w σ) :=
  ⟨signed_balance w, lossA_nonneg w hw, fun _ ht => triple_loss_nonneg hw ht,
    fun σ _ => order_loss_nonneg hw σ⟩

theorem exact_balance (w : List Letter) (hw : Free 3 w) :
    1108 - (w.length : Int) = lossA w + (∑ τ ∈ triples, tripleLoss w τ) +
      ∑ σ ∈ orders, orderLoss w σ :=
  (balance_with_signs w hw).1

theorem free_length_le_1108 (w : List Letter) (hw : Free 3 w) : w.length ≤ 1108 := by
  have e := exact_balance w hw
  have a := lossA_nonneg w hw
  have t := Finset.sum_nonneg (s := triples) fun _ h => triple_loss_nonneg hw h
  have o := Finset.sum_nonneg (s := orders) fun σ _ => order_loss_nonneg hw σ
  omega

end ZiminF34.L3
