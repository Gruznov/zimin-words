import ZiminF35.L4.Accounting

namespace ZiminF35.L4
open L3

def lossZero (w : List Letter) : Int :=
  (10 - ((deleted w).card : Int)) + 10 * (6 - ((pieces w).length : Int)) +
    ((pieces w).map (finalPhi w)).sum + ((pieces w).map (pieceSlack w)).sum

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
    ((scan w).map pay).sum = rowPay w 1 + rowPay w 2 + rowPay w 3 + rowPay w 4 := by
  have e := Finset.sum_fiberwise_of_maps_to (s := actual w) (t := {1,2,3,4})
    (g := fun a => a.internal.length) (by
      intro a ha
      obtain ⟨o⟩ := scan_origin (mem_actual.mp ha)
      have h := o.rank_bounds
      simp only [Finset.mem_insert,Finset.mem_singleton]
      omega) pay
  change (∑ i ∈ ({1,2,3,4} : Finset Nat), rowPay w i) = _ at e
  rw [list_pay _ (scan_nodup w)]
  simp at e
  change (∑ a ∈ actual w, pay a) = _
  omega

private theorem pieces_balance {w : List Letter} (js : List Span)
    (hj : ∀ J ∈ js, J ∈ pieces w) (off : Nat) :
    (js.map (fun J => (J.size : Int))).sum =
      10 * (js.length : Int) - (js.map (finalPhi w)).sum - (js.map (pieceSlack w)).sum +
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
    (w.length : Int) = 70 - lossZero w + rowPay w 1 + rowPay w 2 + rowPay w 3 + rowPay w 4 := by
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
    0 ≤ 10 - ((deleted w).card : Int) ∧ 0 ≤ 10 * (6 - ((pieces w).length : Int)) ∧
    0 ≤ ((pieces w).map (finalPhi w)).sum ∧ 0 ≤ ((pieces w).map (pieceSlack w)).sum := by
  have d := deleted_card_le_ten hw
  have p := pieces_length_le_six hw
  exact ⟨by omega,by omega,list_nonneg _ _ (fun _ h => final_phi_nonneg h),
    list_nonneg _ _ (fun _ h => piece_slack_nonneg h)⟩

theorem source_upper (w : List Letter) (hw : Free 3 w) :
    (w.length : Int) ≤ 70 + rowPay w 1 + rowPay w 2 + rowPay w 3 + rowPay w 4 := by
  obtain ⟨d,p,f,s⟩ := zero_terms_nonneg hw
  have h := source_balance w
  unfold lossZero at h
  omega

end ZiminF35.L4
