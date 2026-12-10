import ZiminF34.L2.Certified
import ZiminF34.CheckFree

open ZiminF34 ZiminF34.L2

private def cutView (w : List Letter) := (pieces w).map fun s => (s.start, s.size)
private def intervals (w : List Letter) :=
  (L2.scan w).map fun c => (c.pieceId, c.start, c.finalPos)

private def matching (w label : List Letter) :=
  (L2.scan w).filter fun c => c.label == label

example : cutView [] = [] := by decide +kernel
example : L2.scan [] = [] := by decide +kernel
example : cutView [0,0,0] = [(0,2),(2,1)] := by decide +kernel
example : cutView [0,0,0,0] = [(0,2),(2,2)] := by decide +kernel
example : cutView [0,0,0,0,0] = [(0,2),(3,2)] := by decide +kernel
example : cutView [0,0,0,0,0,0] = [(0,2),(4,2)] := by decide +kernel
example : deleted [0,0,0,0] = ∅ := by decide +kernel
example : deleted [0,0,0,0,0] = {2} := by decide +kernel
example : deleted [0,0,0,0,0,0] = {2,3} := by decide +kernel

-- Each letter has one long run. Both cut bounds are attained at once.
private def fourLong : List Letter :=
  List.replicate 6 0 ++ List.replicate 6 1 ++ List.replicate 6 2 ++ List.replicate 6 3
example : Free 3 fourLong := free_of_checkFree (by decide +kernel)
example : cutView fourLong = [(0,2),(4,4),(10,4),(16,4),(22,2)] := by decide +kernel
example : deleted fourLong = {2,3,8,9,14,15,20,21} := by decide +kernel

-- The second piece begins with the last a of aaa. Its return is abca.
example : intervals [0,0,0,1,2,0] = [(1,2,5)] := by decide +kernel

-- A length-five run of a splits two charges. The second uses the last of
-- the surviving a's at 6, after the omitted position 4.
private def splitWord : List Letter := [0,1,0,0,0,0,0,2,0]
example : Free 3 splitWord := free_of_checkFree (by decide +kernel)
example : deleted splitWord = {4} := by decide +kernel
example : intervals splitWord = [(0,0,2), (1,6,8)] := by decide +kernel
example : (L2.scan splitWord).map Charge.label = [[0,1,0],[0,2,0]] := by decide +kernel

-- The two aba labels share a letter, or touch without sharing it.
example : intervals [0,1,0,1,0] = [(0,0,2),(0,1,3),(0,2,4)] := by decide +kernel
example : intervals [0,1,0,0,1,0] = [(0,0,2),(0,1,4),(0,3,5)] := by decide +kernel
example : ((matching [0,1,0,1,0] [0,1,0]).map Charge.start) = [0,2] := by decide +kernel
example : ((matching [0,1,0,0,1,0] [0,1,0]).map Charge.start) = [0,3] := by decide +kernel

-- Distinguish the three-run and four-run entrances to a rank-two chain.
example : ((L2.scan [0,1,2,0]).map fun c => (c.before.length, c.internal.length)) =
    [(3,2)] := by decide +kernel
example : ((L2.scan [3,0,1,2,0,1]).map fun c => (c.before.length, c.internal.length)) =
    [(4,2),(3,2)] := by decide +kernel

-- The rank-three chain has closing run indices 4,...,8, even when the
-- previous state already exhausts the alphabet.
example : ((L2.scan [0,1,2,3,0,1,2,3,0]).map fun c => (c.chain.first, c.chain.last)) =
    List.replicate 5 (4,8) := by decide +kernel

-- The two copies of abbca share their closing/opening a. Three runs
-- separate the return indices; both interiors preserve the lengths [2,1].
example : ((matching [0,1,1,2,0,1,1,2,0] [0,1,1,2,0]).map
    fun c => (c.runId, c.internal.map (fun r => r.size), c.chain.first, c.chain.last)) =
    [(3,[2,1],3,6), (6,[2,1],3,6)] := by decide +kernel

-- These types bind the abstract theorems to the executable cut and scan.
example {w : List Letter} (hw : Free 3 w) :
    (pieces w).length ≤ 5 ∧ (deleted w).card ≤ 8 :=
  ⟨pieces_length_le_five hw, deleted_card_le_eight hw⟩

example {w : List Letter} (hw : Free 3 w) {u : Nat} (hu : u+1 < w.length)
    (h : ¬ ∃ s ∈ pieces w, s.Has u ∧ s.Has (u+1)) :
    ∃ r : Run, MaxRun w r ∧ 3 ≤ r.size ∧ r.Has u ∧ r.Has (u+1) :=
  cut_boundary hw hu h

example (rs : List Run) : longest rs <:+ rs ∧ Distinct (longest rs) ∧
    ∀ t, t <:+ rs → Distinct t → t <:+ longest rs := longest_spec rs

#print axioms ZiminF34.L2.maxRun_size_le_six
#print axioms ZiminF34.L2.longRun_start_unique
#print axioms ZiminF34.L2.label_distance
#print axioms ZiminF34.L2.label_no_three
#print axioms ZiminF34.L2.pieces_length_le_five
#print axioms ZiminF34.L2.deleted_card_le_eight
#print axioms ZiminF34.L2.cut_boundary
#print axioms ZiminF34.L2.short_bridge
#print axioms ZiminF34.L2.longest_spec
#print axioms ZiminF34.L2.longest_length_le_four


example (w : List Letter) (hw : Free 3 w) : CutSpec w (pieces w) (deleted w) := cut_spec w hw

#print axioms ZiminF34.L2.cut_spec
#print axioms ZiminF34.L2.scan_origin
#print axioms ZiminF34.L2.return_chain_unique
#print axioms ZiminF34.L2.chainFor_eq_of_interval

example {w : List Letter} (hw : Free 3 w) {a : Charge} (ha : a ∈ L2.scan w)
    {p : Nat} (hp : OccursAt a.label w p) (hlt : p < a.start) :
    ∃ r : Run, a.before = r :: a.internal ∧ r.toSpan.stop - 1 = a.start :=
  later_first hw ha hp hlt

#check @ZiminF34.L2.repeat_touching
#check @ZiminF34.L2.repeat_same_piece
#check @ZiminF34.L2.ChargeOrigin.later_first
#check @ZiminF34.L2.later_first
#print axioms ZiminF34.L2.long_run_unique
#print axioms ZiminF34.L2.long_run_cut
#print axioms ZiminF34.L2.piece_positive
#print axioms ZiminF34.L2.piece_run_short
#print axioms ZiminF34.L2.label_card_le_two
#print axioms ZiminF34.L2.ChargeOrigin.occurs
#print axioms ZiminF34.L2.ChargeOrigin.rank_bounds
#print axioms ZiminF34.L2.repeat_touching
#print axioms ZiminF34.L2.repeat_same_piece
#print axioms ZiminF34.L2.ChargeOrigin.later_first
#print axioms ZiminF34.L2.later_first

example (w : List Letter) (hw : Free 3 w) : ScanSpec w (pieces w) (L2.scan w) :=
  scan_spec w hw

example {w : List Letter} (hw : Free 3 w) {a b : Charge}
    (ha : a ∈ L2.scan w) (hb : b ∈ L2.scan w) (hs : a.start < b.start)
    (hm : a.label = b.label) :
    a.chain = b.chain ∧ a.pieceId = b.pieceId ∧ b.runId = a.runId + a.internal.length + 1 ∧
      b.internal.map (fun x => x.size) = a.internal.map (fun x => x.size) :=
  repeat_chain hw ha hb hs hm

example {w : List Letter} (hw : Free 3 w) {a b : ChainId} (hab : a ≠ b) :
    Disjoint (labelsOfChain w a) (labelsOfChain w b) := chain_labels_disjoint hw hab

#check @ZiminF34.L2.cut_spec
#check @ZiminF34.L2.scan_spec
#check @ZiminF34.L2.return_chain_unique
#check @ZiminF34.L2.repeat_chain
#check @ZiminF34.L2.rank_iff_window
#check @ZiminF34.L2.rank_three_iff_cycling
#check @ZiminF34.L2.chain_period_and_states
#check @ZiminF34.L2.two_chain_states
#check @ZiminF34.L2.chain_labels_disjoint
#check @ZiminF34.L2.cut_scan_chains
#check @ZiminF34.L2.charge_chain_profile
#print axioms ZiminF34.L2.scan_spec
#print axioms ZiminF34.L2.every_return_charged
#print axioms ZiminF34.L2.scan_endpoints_strict
#print axioms ZiminF34.L2.scan_endpoints_nodup
#print axioms ZiminF34.L2.rank_iff_window
#print axioms ZiminF34.L2.rank_three_iff_cycling
#print axioms ZiminF34.L2.chain_period_and_states
#print axioms ZiminF34.L2.two_chain_states
#print axioms ZiminF34.L2.charge_occurrence_card
#print axioms ZiminF34.L2.repeat_chain
#print axioms ZiminF34.L2.chain_labels_disjoint
#print axioms ZiminF34.L2.charges_of_label_le_two
#print axioms ZiminF34.L2.charge_chain_profile
#print axioms ZiminF34.L2.cut_scan_chains
