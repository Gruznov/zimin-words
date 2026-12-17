import ZiminF37.L3.Repeats

/-!
# L3 · return indices

The return index of a charge is its position in the executable list `scan w`, which numbers all
returns of all pieces in increasing order of their final letter. Two charges of the same label are
exactly `p = r + 1` return indices apart, and every return between them belongs to the same chain.
This is a statement about returns, distinct from the letter distance `|m| - 1` or `|m|` and from the
run-index distance inside the piece.
-/

namespace ZiminF37.L3

private theorem filterMap_at {α β : Type} {f : α → Option β} (pre : List α) (x : α)
    (post : List α) {y : β} (hy : f x = some y) :
    ((pre ++ x :: post).filterMap f)[(pre.filterMap f).length]? = some y := by
  rw [List.filterMap_append, List.filterMap_cons_some hy,
    List.getElem?_append_right (Nat.le_refl _)]
  simp

private theorem filterMap_index {α β : Type} {f : α → Option β} {L : List α} {j : Nat} {y : β}
    (hj : j < L.length) (hy : f L[j] = some y) :
    (L.filterMap f)[((L.take j).filterMap f).length]? = some y := by
  have e : L.take j ++ L[j] :: L.drop (j+1) = L := by
    rw [← List.drop_eq_getElem_cons hj, List.take_append_drop]
  have h := filterMap_at (L.take j) L[j] (L.drop (j+1)) hy
  rwa [e] at h

private theorem filterMap_take_succ {α β : Type} {f : α → Option β} {L : List α} {j : Nat}
    (hj : j < L.length) {y : β} (hy : f L[j] = some y) :
    ((L.take (j+1)).filterMap f).length = ((L.take j).filterMap f).length + 1 := by
  rw [List.take_succ_eq_append_getElem hj, List.filterMap_append, List.filterMap_cons_some hy]
  simp

private theorem filterMap_take_add {α β : Type} {f : α → Option β} {L : List α} {j : Nat} :
    ∀ n, (∀ t, t < n → ∃ h : j + t < L.length, (f L[j+t]).isSome) →
      ((L.take (j+n)).filterMap f).length = ((L.take j).filterMap f).length + n := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    intro h
    obtain ⟨hl, hs⟩ := h n (by omega)
    obtain ⟨y, hy⟩ := Option.isSome_iff_exists.mp hs
    rw [show j + (n+1) = (j+n)+1 by omega, filterMap_take_succ hl hy,
      ih (fun t ht => h t (by omega))]
    omega

private theorem flatten_at {β : Type} (pre : List (List β)) (x : List β) (post : List (List β))
    {k : Nat} (hk : k < x.length) :
    (pre ++ x :: post).flatten[(pre.map List.length).sum + k]? = x[k]? := by
  have hl : pre.flatten.length = (pre.map List.length).sum := List.length_flatten
  rw [List.flatten_append, List.flatten_cons, List.getElem?_append_right (by omega), hl,
    Nat.add_sub_cancel_left, List.getElem?_append_left hk]

private theorem flatten_index {β : Type} {Ls : List (List β)} {i k : Nat} (hi : i < Ls.length)
    (hk : k < Ls[i].length) :
    Ls.flatten[((Ls.take i).map List.length).sum + k]? = Ls[i][k]? := by
  have e : Ls.take i ++ Ls[i] :: Ls.drop (i+1) = Ls := by
    rw [← List.drop_eq_getElem_cons hi, List.take_append_drop]
  have h := flatten_at (Ls.take i) Ls[i] (Ls.drop (i+1)) hk
  rwa [e] at h

/-- Number of returns in the pieces before `pid`: the offset of a piece in `scan w`. -/
def chargeOffset (w : List Letter) (pid : Nat) : Nat :=
  ((((pieces w).mapIdx (pieceCharges w)).take pid).map List.length).sum

/-- Number of returns in a piece strictly before run index `j`. -/
def chargesBefore (w : List Letter) (pid : Nat) (J : Span) (j : Nat) : Nat :=
  (((steps (pieceRuns w J)).take j).filterMap (Step.charge pid (steps (pieceRuns w J)))).length

/-- The emitted charge of step `j` of piece `pid` sits at return index
`chargeOffset w pid + chargesBefore w pid J j` of the whole scan. -/
theorem scan_index {w : List Letter} {pid : Nat} {J : Span} (hJ : (pieces w)[pid]? = some J)
    {j : Nat} (hj : j < (steps (pieceRuns w J)).length) {c : Charge}
    (hc : Step.charge pid (steps (pieceRuns w J)) (steps (pieceRuns w J))[j] = some c) :
    (scan w)[chargeOffset w pid + chargesBefore w pid J j]? = some c := by
  have inner := filterMap_index hj hc
  obtain ⟨hp, hJ'⟩ := List.getElem?_eq_some_iff.mp hJ
  have hLs : pid < ((pieces w).mapIdx (pieceCharges w)).length := by simpa using hp
  have hget : ((pieces w).mapIdx (pieceCharges w))[pid] = pieceCharges w pid J := by
    simp [List.getElem_mapIdx, hJ']
  have hk : chargesBefore w pid J j < (((pieces w).mapIdx (pieceCharges w))[pid]).length := by
    rw [hget]
    exact (List.getElem?_eq_some_iff.mp inner).1
  have h := flatten_index hLs hk
  rw [hget] at h
  exact h.trans inner

/-- The emitted charge of a step of positive rank, as a member of `scan w`. -/
theorem step_charge_mem {w : List Letter} {pid : Nat} {J : Span} (hJ : (pieces w)[pid]? = some J)
    {s : Step} (hs : s ∈ steps (pieceRuns w J)) {c : Charge}
    (hc : Step.charge pid (steps (pieceRuns w J)) s = some c) : c ∈ scan w := by
  have hm : c ∈ pieceCharges w pid J := List.mem_filterMap.mpr ⟨s, hs, hc⟩
  obtain ⟨hp, rfl⟩ := List.getElem?_eq_some_iff.mp hJ
  exact List.mem_flatten.mpr ⟨_, List.mem_mapIdx.mpr ⟨pid, hp, rfl⟩, hm⟩

private theorem step_charge_of_rank {all : List Step} {s : Step} (pid : Nat) (h : 0 < s.rank) :
    ∃ c : Charge, Step.charge pid all s = some c ∧ c.pieceId = pid ∧ c.runId = s.runId ∧
      c.internal.length = s.rank ∧ c.finalPos = s.closing.start := by
  obtain ⟨old, mid, tr, len⟩ := Step.ret_of_rank_pos h
  refine ⟨⟨pid, s.runId, old.toSpan.stop-1, s.closing.start, s.before, mid,
    old.letter :: (mid.flatMap Run.word ++ [s.closing.letter]), chainFor pid all s⟩,
    ?_, rfl, rfl, len, rfl⟩
  simp [Step.charge, tr]

/-- The return index of every charge: its run index in the piece determines its place in `scan`. -/
theorem charge_index {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    ∃ J, (pieces w)[a.pieceId]? = some J ∧
      (scan w)[chargeOffset w a.pieceId + chargesBefore w a.pieceId J a.runId]? = some a := by
  obtain ⟨J, hJ, old, closing, hs, hc, -, hf⟩ := charge_step ha
  have hj : a.runId < (steps (pieceRuns w J)).length := (List.getElem?_eq_some_iff.mp hs).1
  obtain ⟨o⟩ := scan_origin ha
  have rank : 0 < ((steps (pieceRuns w J))[a.runId]).rank := by
    rw [(List.getElem?_eq_some_iff.mp hs).2]
    exact o.rank_bounds.1
  obtain ⟨c, hcs, -, -, -, cf⟩ := step_charge_of_rank a.pieceId (all := steps (pieceRuns w J)) rank
  have hcm := step_charge_mem hJ (List.getElem_mem hj) hcs
  have idx := scan_index hJ hj hcs
  have same : c = a := by
    apply charge_eq_of_finalPos hcm ha
    rw [cf, hf, (List.getElem?_eq_some_iff.mp hs).2]
  exact ⟨J, hJ, same ▸ idx⟩

/-- Two charges of one label are exactly `p = r + 1` return indices apart in `scan w`. All the
`p + 1` returns from the earlier to the later one, inclusive, belong to the same chain and close on
consecutive runs of the same piece. -/
theorem repeat_return_index {w : List Letter} (hw : Free 3 w) {a b : Charge}
    (ha : a ∈ scan w) (hb : b ∈ scan w) (hs : a.start < b.start) (hm : a.label = b.label) :
    ∃ i, (scan w)[i]? = some a ∧ (scan w)[i + (a.internal.length + 1)]? = some b ∧
      ∀ t, t ≤ a.internal.length + 1 → ∃ c, (scan w)[i+t]? = some c ∧ c ∈ scan w ∧
        c.pieceId = a.pieceId ∧ c.runId = a.runId + t ∧ c.chain = a.chain := by
  obtain ⟨J, hJ, pid, ch, ids, segs⟩ := repeat_chain_segment hw ha hb hs hm
  have stepAt : ∀ t, t ≤ a.internal.length + 1 →
      ∃ h : a.runId + t < (steps (pieceRuns w J)).length, ∃ c : Charge,
        Step.charge a.pieceId (steps (pieceRuns w J)) (steps (pieceRuns w J))[a.runId + t] =
          some c ∧ c ∈ scan w ∧ c.pieceId = a.pieceId ∧ c.runId = a.runId + t ∧
        c.internal.length = a.internal.length ∧ a.chain.first ≤ a.runId + t ∧
        a.runId + t ≤ a.chain.last := by
    intro t ht
    obtain ⟨l, r, s, hsj, rank⟩ := segs (a.runId + t) (by omega) (by omega)
    obtain ⟨hlen, heq⟩ := List.getElem?_eq_some_iff.mp hsj
    obtain ⟨o⟩ := scan_origin ha
    have pos : 0 < s.rank := by have := o.rank_bounds.1; omega
    obtain ⟨c, hcs, cp, cr, cl, -⟩ :=
      step_charge_of_rank a.pieceId (all := steps (pieceRuns w J)) pos
    obtain ⟨sid, -, -⟩ := step_index hsj
    refine ⟨hlen, c, by rw [heq]; exact hcs, ?_, cp, by rw [cr, sid], by rw [cl, rank], l, r⟩
    exact step_charge_mem hJ (List.mem_of_getElem? hsj) hcs
  have count : ∀ t, t ≤ a.internal.length + 1 →
      chargesBefore w a.pieceId J (a.runId + t) = chargesBefore w a.pieceId J a.runId + t := by
    intro t ht
    apply filterMap_take_add t
    intro t' ht'
    obtain ⟨hl, c, hc, -⟩ := stepAt t' (by omega)
    exact ⟨hl, by rw [hc]; rfl⟩
  have at_t : ∀ t, t ≤ a.internal.length + 1 → ∃ c, (scan w)[chargeOffset w a.pieceId +
      chargesBefore w a.pieceId J a.runId + t]? = some c ∧ c ∈ scan w ∧ c.pieceId = a.pieceId ∧
        c.runId = a.runId + t ∧ c.chain = a.chain := by
    intro t ht
    obtain ⟨hl, c, hc, hm, cp, cr, cl, lo, hi⟩ := stepAt t ht
    have idx := scan_index hJ hl hc
    rw [count t ht, ← Nat.add_assoc] at idx
    exact ⟨c, idx, hm, cp, cr, chain_eq_of_interval ha hm cp cl (by omega) (by omega)⟩
  obtain ⟨K, hK, ia⟩ := charge_index ha
  have hKJ : K = J := Option.some.inj (hK.symm.trans hJ)
  rw [hKJ] at ia
  refine ⟨chargeOffset w a.pieceId + chargesBefore w a.pieceId J a.runId, ia, ?_, at_t⟩
  obtain ⟨L, hL, ib⟩ := charge_index hb
  have hLJ : L = J := by
    rw [← pid] at hL
    exact Option.some.inj (hL.symm.trans hJ)
  rw [hLJ, ← pid, show b.runId = a.runId + (a.internal.length + 1) by omega, count _ le_rfl,
    ← Nat.add_assoc] at ib
  exact ib

end ZiminF37.L3
