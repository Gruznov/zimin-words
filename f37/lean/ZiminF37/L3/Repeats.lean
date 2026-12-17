import ZiminF37.L3.Tails

/-!
# L3 · repeated labels over seven letters

Three kinds of distance are kept apart. `Charge.start` and `Charge.finalPos` are letter positions in
the source word. `Charge.runId` is a run index inside the piece. Return indices are positions in
the executable list `scan w` (see `ReturnIndex`); inside a maximal chain they advance with the run
index. For two charges of the same label `m = x B x` the letter distance is `|m| - 1` or `|m|`, the run
indices differ by exactly `p = r + 1`, no cut lies between them, and the chain has at least `p`
distinct labels, read at `p` distinct phases.
-/

namespace ZiminF37.L3

theorem ChainId.ext_fields {x y : ChainId} (h₁ : x.pieceId = y.pieceId) (h₂ : x.rank = y.rank)
    (h₃ : x.first = y.first) (h₄ : x.last = y.last) : x = y := by
  cases x
  cases y
  simp_all

/-- Move the distinguished index inside the same maximal interval. -/
theorem MaximalRankAt.move {all : List Step} {k i lo hi j : Nat}
    (h : MaximalRankAt all k i lo hi) (hl : lo ≤ j) (hr : j ≤ hi) : MaximalRankAt all k j lo hi :=
  ⟨hl, hr, h.members, h.before, h.after⟩

/-- A charge of the same piece and rank whose closing index lies in the maximal interval of
another charge has the same chain identifier. -/
theorem chain_eq_of_interval {w : List Letter} {a c : Charge} (ha : a ∈ scan w) (hc : c ∈ scan w)
    (hp : c.pieceId = a.pieceId) (hk : c.internal.length = a.internal.length)
    (hl : a.chain.first ≤ c.runId) (hr : c.runId ≤ a.chain.last) : c.chain = a.chain := by
  obtain ⟨J, hJ, hA, _⟩ := return_chain_unique ha
  obtain ⟨K, hK, _, uC⟩ := return_chain_unique hc
  have hKJ : K = J := by
    rw [hp] at hK
    exact Option.some.inj (hK.symm.trans hJ)
  subst hKJ
  obtain ⟨e₁, e₂⟩ := uC _ _ (by rw [hk]; exact hA.move hl hr)
  obtain ⟨fa₁, fa₂⟩ := chain_fields ha
  obtain ⟨fc₁, fc₂⟩ := chain_fields hc
  exact ChainId.ext_fields (by rw [fc₁, fa₁, hp]) (by rw [fc₂, fa₂, hk]) e₁.symm e₂.symm

theorem charge_start_lt {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    a.start < a.finalPos := by
  obtain ⟨o⟩ := scan_origin ha
  have := o.final_position
  omega

/-- The whole literal occurrence of a charge lies in one piece: no charge crosses a cut. -/
theorem charge_in_piece {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    ∃ J, (pieces w)[a.pieceId]? = some J ∧ ∀ u, a.start ≤ u → u ≤ a.finalPos → J.Has u := by
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨⟨h₁, -⟩, ⟨-, h₂⟩⟩ := o.endpoints
  exact ⟨o.piece, o.piece_at, fun u hu hu' => ⟨by omega, by omega⟩⟩

/-- No letter of a charged occurrence is deleted by the cut. -/
theorem charge_not_deleted {w : List Letter} {a : Charge} (ha : a ∈ scan w) {u : Nat}
    (hl : a.start ≤ u) (hr : u ≤ a.finalPos) : u ∉ deleted w := by
  obtain ⟨J, hJ, hin⟩ := charge_in_piece ha
  have hm := List.mem_of_getElem? hJ
  have hu := hin u hl hr
  have hb := piece_bounded hm
  have hw : u < w.length := lt_of_lt_of_le hu.2 hb
  rw [piece_or_deleted hw]
  exact fun h => h ⟨J, hm, hu⟩

/-- Every adjacent pair of positions inside a charged occurrence lies in a common piece. -/
theorem charge_no_cut {w : List Letter} {a : Charge} (ha : a ∈ scan w) {u : Nat}
    (hl : a.start ≤ u) (hr : u < a.finalPos) : ∃ J ∈ pieces w, J.Has u ∧ J.Has (u+1) := by
  obtain ⟨J, hJ, hin⟩ := charge_in_piece ha
  exact ⟨J, List.mem_of_getElem? hJ, hin u hl (by omega), hin (u+1) (by omega) (by omega)⟩

/-- Different charges are different literal occurrences: the pair (label, start) is unique. -/
theorem scan_occurrences_nodup (w : List Letter) :
    ((scan w).map fun a => (a.label, a.start)).Nodup := by
  apply List.pairwise_map.mpr
  apply (scan_endpoints_strict w).imp_of_mem
  intro a b ha hb hlt heq
  have ea := charge_final_eq ha
  have eb := charge_final_eq hb
  simp only [Prod.mk.injEq] at heq
  obtain ⟨hl, hs⟩ := heq
  rw [hl, hs] at ea
  omega

/-- Any two literal occurrences of a charged label, charged or not, are `|m| - 1` or `|m|`
letters apart. -/
theorem charge_label_distance {w : List Letter} (hw : Free 3 w) {a : Charge} (ha : a ∈ scan w)
    {p q : Nat} (hpq : p < q) (hp : OccursAt a.label w p) (hq : OccursAt a.label w q) :
    q = p + a.label.length - 1 ∨ q = p + a.label.length := by
  obtain ⟨o⟩ := scan_origin ha
  have shape : a.label = o.old.letter :: (a.internal.flatMap Run.word ++ [o.old.letter]) := by
    rw [o.label_eq, o.letter_eq]
  rw [shape] at hp hq ⊢
  have d := label_distance hw o.internal_word_nonempty o.no_old_interior hpq hp hq
  simp only [List.length_cons, List.length_append, List.length_nil]
  omega

/-- Two charges of one label: the later starts `|m| - 1` or `|m|` letters after the earlier. -/
theorem repeat_letter_distance {w : List Letter} (hw : Free 3 w) {a b : Charge}
    (ha : a ∈ scan w) (hb : b ∈ scan w) (hs : a.start < b.start) (hm : a.label = b.label) :
    b.start = a.start + a.label.length - 1 ∨ b.start = a.start + a.label.length := by
  have h := repeat_touching hw ha hb hs hm
  have e := charge_final_eq ha
  omega

/-- All intervening closing steps of a pair of equal charges are in the same piece and maximal
interval, with the same positive rank. -/
theorem repeat_chain_segment {w : List Letter} (hw : Free 3 w) {a b : Charge}
    (ha : a ∈ scan w) (hb : b ∈ scan w) (hs : a.start < b.start)
    (hm : a.label = b.label) :
    ∃ J, (pieces w)[a.pieceId]? = some J ∧ a.pieceId = b.pieceId ∧ a.chain = b.chain ∧
      b.runId = a.runId + a.internal.length + 1 ∧
      ∀ j, a.runId ≤ j → j ≤ b.runId →
        a.chain.first ≤ j ∧ j ≤ a.chain.last ∧
        ∃ s, (steps (pieceRuns w J))[j]? = some s ∧ s.rank = a.internal.length := by
  obtain ⟨ch,pid,dist,_⟩ := repeat_chain hw ha hb hs hm
  obtain ⟨J,hJ,hA,_⟩ := return_chain_unique ha
  obtain ⟨_,_,hB,_⟩ := return_chain_unique hb
  have last := hB.right
  rw [← ch] at last
  refine ⟨J,hJ,pid,ch,dist,?_⟩
  intro j hj hj'
  have l := Nat.le_trans hA.left hj
  have r := Nat.le_trans hj' last
  exact ⟨l,r,hA.members j l r⟩

/-- No cut and no deleted letter lies between two charges of one label: both literal
occurrences and everything between them lie in one piece. -/
theorem repeat_no_cut {w : List Letter} (hw : Free 3 w) {a b : Charge}
    (ha : a ∈ scan w) (hb : b ∈ scan w) (hs : a.start < b.start) (hm : a.label = b.label) :
    ∃ J, (pieces w)[a.pieceId]? = some J ∧ ∀ u, a.start ≤ u → u ≤ b.finalPos → J.Has u := by
  obtain ⟨J, hJ, inA⟩ := charge_in_piece ha
  obtain ⟨K, hK, inB⟩ := charge_in_piece hb
  have pid := repeat_same_piece hw ha hb hs hm
  rw [← pid, hJ] at hK
  have hKJ : K = J := (Option.some.inj hK).symm
  rw [hKJ] at inB
  have h₁ := (inA a.start le_rfl (Nat.le_of_lt (charge_start_lt ha))).1
  have h₂ := (inB b.finalPos (Nat.le_of_lt (charge_start_lt hb)) le_rfl).2
  exact ⟨J, hJ, fun u hu hu' => ⟨by omega, by omega⟩⟩

private theorem small_mod {p x : Nat} (h : x < 2*p) : x % p = if x < p then x else x - p := by
  split
  · exact Nat.mod_eq_of_lt ‹_›
  · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]

private theorem mod_cancel {p d t t' : Nat} (ht : t < p) (ht' : t' < p)
    (h : (d + t) % p = (d + t') % p) : t = t' := by
  have hr : d % p < p := Nat.mod_lt _ (by omega)
  rw [Nat.add_mod d t p, Nat.add_mod d t' p, Nat.mod_eq_of_lt ht, Nat.mod_eq_of_lt ht',
    small_mod (x := d % p + t) (by omega), small_mod (x := d % p + t') (by omega)] at h
  split_ifs at h <;> omega

/-- A repeat forces at least `p` distinct phases. The `p` consecutive returns starting at the
earlier charge belong to the same chain, have pairwise distinct phases modulo `p`, and close on the
`p` distinct letters of one window; hence the chain owns at least `p` distinct labels. -/
theorem repeat_phases {w : List Letter} (hw : Free 3 w) {a b : Charge}
    (ha : a ∈ scan w) (hb : b ∈ scan w) (hs : a.start < b.start) (hm : a.label = b.label) :
    ∃ J, (pieces w)[a.pieceId]? = some J ∧
      Distinct (((pieceRuns w J).drop a.runId).take (a.internal.length + 1)) ∧
      (∀ t, t ≤ a.internal.length → ∃ c ∈ scan w, c.chain = a.chain ∧ c.pieceId = a.pieceId ∧
        c.runId = a.runId + t ∧ c.internal.length = a.internal.length ∧
        c.label.getLast? = ((pieceRuns w J)[a.runId + t]?).map Run.letter) ∧
      (∀ t t', t ≤ a.internal.length → t' ≤ a.internal.length →
        (a.runId + t - (a.chain.first - (a.internal.length + 1))) % (a.internal.length + 1) =
          (a.runId + t' - (a.chain.first - (a.internal.length + 1))) % (a.internal.length + 1) →
        t = t') ∧
      a.internal.length + 1 ≤ (labelsOfChain w a.chain).card := by
  obtain ⟨J, hJ, pid, ch, ids, segs⟩ := repeat_chain_segment hw ha hb hs hm
  obtain ⟨-, -, -, sizes⟩ := repeat_chain hw ha hb hs hm
  obtain ⟨Y⟩ := scan_origin hb
  have hY : Y.piece = J := by
    have H := Y.piece_at
    rw [← pid, hJ] at H
    exact (Option.some.inj H).symm
  have lenb : b.internal.length = a.internal.length := by
    simpa using congrArg List.length sizes
  have lay : pieceRuns w J = Y.pre ++ Y.old :: (b.internal ++ Y.closing :: Y.post) := by
    rw [← hY]
    exact Y.layout
  have prelen : Y.pre.length = a.runId := by
    have := Y.run_id
    omega
  have window : ((pieceRuns w J).drop a.runId).take (a.internal.length + 1) =
      Y.old :: b.internal := by
    rw [lay, ← prelen, List.drop_left]
    exact congrArg (Y.old :: ·) (List.take_left' lenb)
  have distinct : Distinct (((pieceRuns w J).drop a.runId).take (a.internal.length + 1)) := by
    rw [window]
    exact Y.distinct
  have charge_at : ∀ t, t ≤ a.internal.length → ∃ c ∈ scan w, c.chain = a.chain ∧
      c.pieceId = a.pieceId ∧ c.runId = a.runId + t ∧ c.internal.length = a.internal.length ∧
      c.label.getLast? = ((pieceRuns w J)[a.runId + t]?).map Run.letter := by
    intro t ht
    obtain ⟨l, r, s, hs', rank⟩ := segs (a.runId + t) (by omega) (by omega)
    obtain ⟨old, mid, tr, len⟩ := Step.ret_of_rank_pos (s := s) (by
      obtain ⟨o⟩ := scan_origin ha
      have := o.rank_bounds.1
      omega)
    obtain ⟨c, hc, cp, ci, -, cm, -, -, cl⟩ := every_return_charged hJ (List.mem_of_getElem? hs') tr
    obtain ⟨sid, sclose, -⟩ := step_index hs'
    have clen : c.internal.length = a.internal.length := by rw [cm, len, rank]
    have crun : c.runId = a.runId + t := by rw [ci, sid]
    refine ⟨c, hc, ?_, cp, crun, clen, ?_⟩
    · exact chain_eq_of_interval ha hc cp clen (by omega) (by omega)
    · rw [cl, sclose, ← List.cons_append, List.getLast?_concat]
      rfl
  refine ⟨J, hJ, distinct, charge_at, ?_, ?_⟩
  · intro t t' ht ht' h
    obtain ⟨o⟩ := scan_origin ha
    have hc := o.maximal_chain
    have base : a.chain.first - (a.internal.length + 1) ≤ a.runId := by
      have := hc.left
      omega
    rw [show a.runId + t - (a.chain.first - (a.internal.length + 1)) =
        (a.runId - (a.chain.first - (a.internal.length + 1))) + t by omega,
      show a.runId + t' - (a.chain.first - (a.internal.length + 1)) =
        (a.runId - (a.chain.first - (a.internal.length + 1))) + t' by omega] at h
    exact mod_cancel (by omega) (by omega) h
  · classical
    let U := ((((pieceRuns w J).drop a.runId).take (a.internal.length + 1)).map Run.letter).map
      (Option.some : Letter → Option Letter)
    have hU : U.Nodup := List.Nodup.map (Option.some_injective _) distinct
    have hlen : U.length = a.internal.length + 1 := by
      simp only [U, List.length_map, window, List.length_cons, lenb]
    have sub : U.toFinset ⊆ (labelsOfChain w a.chain).image List.getLast? := by
      intro x hx
      simp only [U, List.mem_toFinset, List.mem_map] at hx
      obtain ⟨y, ⟨r, hr, rfl⟩, rfl⟩ := hx
      obtain ⟨t, ht, hget⟩ := List.getElem_of_mem hr
      have tlt : t < a.internal.length + 1 := by
        have := List.length_take_le (a.internal.length + 1) ((pieceRuns w J).drop a.runId)
        omega
      have eq : (pieceRuns w J)[a.runId + t]? = some r := by
        rw [← List.getElem?_drop, ← List.getElem?_take_of_lt tlt, ← hget,
          List.getElem?_eq_getElem ht]
      obtain ⟨c, hc, cc, -, -, -, cl⟩ := charge_at t (by omega)
      rw [eq] at cl
      refine Finset.mem_image.mpr ⟨c.label, mem_labelsOfChain.mpr ⟨c, hc, cc, rfl⟩, ?_⟩
      simpa using cl
    have card := Finset.card_le_card sub
    rw [List.toFinset_card_of_nodup hU, hlen] at card
    exact card.trans Finset.card_image_le

end ZiminF37.L3
