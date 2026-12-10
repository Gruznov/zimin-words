import ZiminF34.L4.Orientation

namespace ZiminF34.L4
open L2 L3

def nReturns (k : ChainId) := k.last + 1 - k.first
def runsAt (w : List Letter) (k : ChainId) :=
  ((pieces w)[k.pieceId]?.map (pieceRuns w)).getD []
def hitAt (w : List Letter) (k : ChainId) (i : Nat) :=
  (scan w).find? fun a => a.chain == k && a.runId == k.first+i
def tokenAt (w : List Letter) (τ : List Letter) (k : ChainId) (i : Nat) : Token :=
  ((hitAt w k i).map (fun a => encode τ (key a))).getD (0,false,false)
def realChain (w τ : List Letter) (k : ChainId) : Chain :=
  let t := tokenAt w τ k
  ⟨(t 0).1, ((hitAt w k 0).map fun a => a.before.length == 4).getD false, (t 0).2.1,
    List.ofFn fun i : Fin (nReturns k) => (t i).2.2⟩
def realFamily (w τ : List Letter) := (tripleChains w τ).image (realChain w τ)
def realEnds (w : List Letter) (k : ChainId) : Nat :=
  let one (i : Nat) := if ((runsAt w k)[i]?.map (fun r => r.size)) = some 1 then 1 else 0
  one (k.first-2) + one (k.last-1)

theorem member_interval {w k a} (ha : a ∈ members w k) : k.first ≤ a.runId ∧ a.runId ≤ k.last := by
  obtain ⟨hs,rfl⟩ := mem_members.mp ha
  obtain ⟨o⟩ := scan_origin hs
  exact ⟨o.maximal_chain.left,o.maximal_chain.right⟩

theorem returns_pos {w τ k} (hk : k ∈ tripleChains w τ) : 0 < nReturns k := by
  obtain ⟨a,ha⟩ := (chain_data (triple_chain_data hk).1).2
  have H := member_interval ha
  unfold nReturns
  omega

theorem indexed_member {w τ k} (hk : k ∈ tripleChains w τ) (i : Fin (nReturns k)) :
    ∃ a ∈ members w k, a.runId = k.first+i :=
  member_at (triple_chain_data hk).1 (by omega) (by have := i.isLt; unfold nReturns at this; omega)

noncomputable def selected {w τ k} (hk : k ∈ tripleChains w τ) (i : Fin (nReturns k)) :=
  (indexed_member hk i).choose
theorem selected_spec {w τ k} (hk : k ∈ tripleChains w τ) (i : Fin (nReturns k)) :
    selected hk i ∈ members w k ∧ (selected hk i).runId = k.first+i :=
  (indexed_member hk i).choose_spec

theorem hit_eq {w k a i} (ha : a ∈ members w k) (ix : a.runId = k.first+i) :
    hitAt w k i = some a := by
  obtain ⟨hs,hk⟩ := mem_members.mp ha
  unfold hitAt
  cases eq : (scan w).find? (fun b => b.chain == k && b.runId == k.first+i) with
  | none =>
    have no := List.find?_eq_none.mp eq a hs
    simp [hk,ix] at no
  | some b =>
    have H := List.find?_some eq
    simp only [Bool.and_eq_true,beq_iff_eq] at H
    exact congrArg some (eq_at_index (List.mem_of_find?_eq_some eq) hs (H.1.trans hk.symm)
      (H.2.trans ix.symm))

theorem token_eq {w τ k a i} (ha : a ∈ members w k) (ix : a.runId = k.first+i) :
    tokenAt w τ k i = encode τ (key a) := by simp [tokenAt,hit_eq ha ix]

theorem member_legal {w τ k a} (hk : k ∈ tripleChains w τ) (ha : a ∈ members w k) :
    key a ∈ classMarks 2 τ := by
  have H := triple_chain_data hk
  exact Finset.mem_filter.mpr ⟨used_legal H.1 (Finset.mem_image_of_mem _ ha),
    (Finset.mem_filter.mp (H.2 a ha)).2⟩

theorem token_decoded {w τ k a i} (ht : τ ∈ triples) (hk : k ∈ tripleChains w τ)
    (ha : a ∈ members w k) (ix : a.runId = k.first+i) :
    decode τ (tokenAt w τ k i) = key a := by
  rw [token_eq ha ix,decode_encode ht (member_legal hk ha)]

/-- The three physical runs preceding the closing run with zero-based index j. -/
structure SourceRow (w τ : List Letter) (k : ChainId) (j : Nat) (t : Token) where
  old : Run
  left : Run
  right : Run
  enough : 3 ≤ j
  old_at : (runsAt w k)[j-3]? = some old
  left_at : (runsAt w k)[j-2]? = some left
  right_at : (runsAt w k)[j-1]? = some right
  old_letter : old.letter = letterAt τ t.1
  left_letter : left.letter = letterAt τ (next t.1)
  right_letter : right.letter = letterAt τ (next (next t.1))
  left_size : left.size = wid t.2.1
  right_size : right.size = wid t.2.2

theorem source_row {w τ k a i} (ht : τ ∈ triples) (hk : k ∈ tripleChains w τ)
    (ha : a ∈ members w k) (ix : a.runId = k.first+i) :
    Nonempty (SourceRow w τ k (k.first+i) (tokenAt w τ k i)) := by
  obtain ⟨hs,hc⟩ := mem_members.mp ha
  obtain ⟨o⟩ := scan_origin hs
  have rank := (member_rank ha).trans (chain_data (triple_chain_data hk).1).1
  obtain ⟨x,y,mid⟩ : ∃ x y, a.internal = [x,y] := by
    match h : a.internal with
    | [x,y] => exact ⟨x,y,rfl⟩
    | [] | [_] | _ :: _ :: _ :: _ => simp [h] at rank
  have idx : k.first+i = o.pre.length+3 := by have H := o.run_id; omega
  have piece := o.piece_at
  rw [← (chain_fields o).1,hc] at piece
  have runs : runsAt w k = o.pre ++ o.old :: x :: y :: o.closing :: o.post := by
    simp [runsAt,piece,o.layout,mid]
  let t := tokenAt w τ k i
  have e : key a = decode τ t := (token_decoded ht hk ha ix).symm
  have outer := (key_outer o).symm.trans (congrArg Mark.outer e)
  have blocks := congrArg Mark.middle e
  change a.internal.map block = [(letterAt τ (next t.1),wid t.2.1),
    (letterAt τ (next (next t.1)),wid t.2.2)] at blocks
  rw [mid] at blocks
  obtain ⟨b₁,b₂⟩ := List.cons.inj blocks
  have b₃ := (List.cons.inj b₂).1
  refine ⟨⟨o.old,x,y,by omega,?_,?_,?_,outer,congrArg Prod.fst b₁,congrArg Prod.fst b₃,
    congrArg Prod.snd b₁,congrArg Prod.snd b₃⟩⟩
  all_goals rw [runs,idx]; simp [List.getElem?_append_right]

end ZiminF34.L4
