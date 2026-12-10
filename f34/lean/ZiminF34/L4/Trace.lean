import ZiminF34.L4.ReadChain

namespace ZiminF34.L4
open L2 L3

theorem token_step {w τ k} (ht : τ ∈ triples) (hk : k ∈ tripleChains w τ) {i : Nat}
    (hi : i+1 < nReturns k) :
    (tokenAt w τ k (i+1)).1 = next (tokenAt w τ k i).1 ∧
    (tokenAt w τ k (i+1)).2.1 = (tokenAt w τ k i).2.2 := by
  obtain ⟨a,ha,ix⟩ := indexed_member hk ⟨i,by omega⟩
  obtain ⟨b,hb,jx⟩ := indexed_member hk ⟨i+1,hi⟩
  obtain ⟨x⟩ := source_row ht hk ha ix
  obtain ⟨y⟩ := source_row ht hk hb jx
  have E := x.enough
  have u := y.old_at
  have v := y.left_at
  rw [show k.first+(i+1)-3 = k.first+i-2 by omega,x.left_at] at u
  rw [show k.first+(i+1)-2 = k.first+i-1 by omega,x.right_at] at v
  have phase := y.old_letter.symm.trans ((congrArg Run.letter (Option.some.inj u).symm).trans x.left_letter)
  have P := congrArg (phaseOf τ) phase
  simp only [((triple_phases τ ht).2 _).2] at P
  refine ⟨P,?_⟩
  have W := y.left_size.symm.trans ((congrArg (fun r : Run => r.size) (Option.some.inj v).symm).trans x.right_size)
  exact (show Function.Injective wid by decide +kernel) W

theorem walk_phase (s : Phase) (x : Bool) (ts : List Bool) (i : Nat) (hi : i < ts.length) :
    ((walk s x ts)[i]'(by simpa using hi)).1.val = (s.val+i)%3 := by
  induction ts generalizing s x i with
  | nil => simp at hi
  | cons y ys ih =>
    cases i with
    | zero => simp [walk,Nat.mod_eq_of_lt s.isLt]
    | succ i =>
      have lt : i < ys.length := by simpa using hi
      simpa [walk,next,Fin.val_add,Nat.mod_add_mod,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using ih (next s) y i lt

theorem walk_from_indices (n : Nat) (t : Nat → Token)
    (h : ∀ i, i+1 < n → (t (i+1)).1 = next (t i).1 ∧ (t (i+1)).2.1 = (t i).2.2) :
    walk (t 0).1 (t 0).2.1 (List.ofFn fun i : Fin n => (t i).2.2) =
      List.ofFn (fun i : Fin n => t i) := by
  induction n generalizing t with
  | zero => rfl
  | succ n ih =>
    rw [List.ofFn_succ,List.ofFn_succ]
    simp only [walk,Fin.val_zero,Fin.val_succ]
    congr 1
    cases n with
    | zero => rfl
    | succ n =>
      have u := h 0 (by omega)
      rw [← u.1,← u.2]
      exact ih (fun i => t (i+1)) (fun i hi => h (i+1) (by omega))

theorem real_trace {w τ k} (ht : τ ∈ triples) (hk : k ∈ tripleChains w τ) :
    trace (realChain w τ k) = List.ofFn (fun i : Fin (nReturns k) => tokenAt w τ k i) :=
  walk_from_indices _ _ (fun _ hi => token_step ht hk hi)

theorem real_valid {w τ k} (hw : Free 3 w) (ht : τ ∈ triples) (hk : k ∈ tripleChains w τ) :
    Valid (realChain w τ k) := by
  refine ⟨List.length_pos_iff.mp (by simpa [realChain] using returns_pos hk),?_⟩
  rw [real_trace ht hk]
  intro i j ij e
  have il : i.val < nReturns k := by simpa using i.isLt
  have jl : j.val < nReturns k := by simpa using j.isLt
  obtain ⟨a,ha,ix⟩ := indexed_member hk ⟨i,il⟩
  obtain ⟨b,hb,jx⟩ := indexed_member hk ⟨j,jl⟩
  change a.runId = k.first+i.val at ix
  change b.runId = k.first+j.val at jx
  have t : tokenAt w τ k i = tokenAt w τ k j := by
    let f := fun l : Fin (nReturns k) => tokenAt w τ k l
    change (List.ofFn f)[i.val]'i.isLt = (List.ofFn f)[j.val]'j.isLt at e
    simpa [List.getElem_ofFn,f] using e
  have keyEq := (token_decoded ht hk ha ix).symm.trans ((congrArg (decode τ) t).trans (token_decoded ht hk hb jx))
  have A := (member_rank ha).trans (chain_data (triple_chain_data hk).1).1
  have B := (member_rank hb).trans (chain_data (triple_chain_data hk).1).1
  change i.val < j.val at ij
  rcases key_repeat hw (mem_members.mp ha).1 (mem_members.mp hb).1 keyEq with rfl | ⟨_,u|u⟩ <;> omega

theorem real_labels {w τ k} (ht : τ ∈ triples) (hk : k ∈ tripleChains w τ) :
    (labels (realChain w τ k)).image (decode τ) = used w k := by
  ext m
  unfold labels
  rw [real_trace ht hk]
  constructor
  · intro hm
    obtain ⟨t,tm,rfl⟩ := Finset.mem_image.mp hm
    obtain ⟨i,rfl⟩ := List.mem_ofFn.mp (List.mem_toFinset.mp tm)
    obtain ⟨a,ha,ix⟩ := indexed_member hk i
    exact Finset.mem_image.mpr ⟨a,ha,(token_decoded ht hk ha ix).symm⟩
  · intro hm
    obtain ⟨a,ha,rfl⟩ := Finset.mem_image.mp hm
    have H := member_interval ha
    let i : Fin (nReturns k) := ⟨a.runId-k.first,by unfold nReturns; omega⟩
    have ix : a.runId = k.first+i := by dsimp [i]; omega
    exact Finset.mem_image.mpr ⟨tokenAt w τ k i,List.mem_toFinset.mpr (List.mem_ofFn.mpr ⟨i,rfl⟩),
      token_decoded ht hk ha ix⟩

end ZiminF34.L4
