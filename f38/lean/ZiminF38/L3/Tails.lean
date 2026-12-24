import ZiminF38.L3.Windows

/-!
# L3 · actual entry tails of returns over eight letters

A rank-r return sees between r+1 and eight runs. After the first return in a
maximal chain the entry length is r+1. In particular `gabcdefab` has two
rank-five returns with entry lengths seven and six, respectively.
-/

namespace ZiminF38.L3

/-- The chain identifier of a charge records its own piece and rank. -/
theorem ChargeOrigin.chain_fields {w : List Letter} {a : Charge} (o : ChargeOrigin w a) :
    a.chain.pieceId = a.pieceId ∧ a.chain.rank = a.internal.length := by
  rw [o.chain_eq]
  exact ⟨rfl, rfl⟩

theorem chain_fields {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    a.chain.pieceId = a.pieceId ∧ a.chain.rank = a.internal.length := by
  obtain ⟨o⟩ := scan_origin ha
  exact o.chain_fields

/-- Read a step of the executable scan back: its index, closing run and pre-state. -/
theorem step_index {rs : List Run} {j : Nat} {s : Step} (h : (steps rs)[j]? = some s) :
    s.runId = j ∧ rs[j]? = some s.closing ∧ s.before = longest (rs.take j) := by
  obtain ⟨hi, e⟩ := List.getElem?_eq_some_iff.mp h
  have hr : j < rs.length := by simpa [steps] using hi
  have e' : s = ⟨j, rs[j], longest (rs.take j), classify (longest (rs.take j)) rs[j].letter⟩ := by
    simpa [steps] using e.symm
  subst e'
  exact ⟨rfl, List.getElem?_eq_getElem hr, rfl⟩

/-- A step of positive rank is a return. -/
theorem Step.ret_of_rank_pos {s : Step} (h : 0 < s.rank) :
    ∃ old mid, s.transition = .ret old mid ∧ mid.length = s.rank := by
  cases e : s.transition with
  | first => simp [Step.rank, e] at h
  | newLetter => simp [Step.rank, e] at h
  | ret old mid => exact ⟨old, mid, rfl, by simp [Step.rank, e]⟩

/-- The actual step emitting a charge, in the actual piece, with its maximal chain and both
literal endpoints. -/
theorem charge_step {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    ∃ J, (pieces w)[a.pieceId]? = some J ∧ ∃ old closing,
      (steps (pieceRuns w J))[a.runId]? = some ⟨a.runId, closing, a.before, .ret old a.internal⟩ ∧
      MaximalRankAt (steps (pieceRuns w J)) a.internal.length a.runId a.chain.first a.chain.last ∧
      a.start = old.toSpan.stop - 1 ∧ a.finalPos = closing.start := by
  obtain ⟨o⟩ := scan_origin ha
  exact ⟨o.piece, o.piece_at, o.old, o.closing, o.step_at, o.maximal_chain, o.start_eq, o.final_eq⟩

/-- Every run of an actual tail lies in a piece, so it has length one or two. -/
theorem before_short {w : List Letter} {a : Charge} (ha : a ∈ scan w) {r : Run}
    (hr : r ∈ a.before) : 0 < r.size ∧ r.size ≤ 2 := by
  obtain ⟨o⟩ := scan_origin ha
  apply piece_run_short o.piece_mem
  change r ∈ pieceRuns w o.piece
  rw [o.layout]
  rw [o.before_eq] at hr
  have hm := (longest_spec _).1.sublist.subset hr
  simp only [List.mem_append, List.mem_cons] at hm ⊢
  tauto

/-- Entry tail of any charge: between `p` and eight runs; exactly `p` after the first return. -/
theorem charge_tail {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    a.internal.length + 1 ≤ a.before.length ∧ a.before.length ≤ 8 ∧
      (a.chain.first < a.runId → a.before.length = a.internal.length + 1) := by
  obtain ⟨J, -, old, closing, hs, hc, -, -⟩ := charge_step ha
  obtain ⟨o⟩ := scan_origin ha
  obtain ⟨s, h, -, lower, upper, later⟩ :=
    chain_entry_states hc o.rank_bounds.1 a.runId hc.left hc.right
  rw [hs] at h
  cases h
  exact ⟨lower, upper, later⟩

theorem charge_three_tail {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (hr : a.internal.length = 3) :
    a.before.length = 4 ∨ a.before.length = 5 ∨ a.before.length = 6 ∨ a.before.length = 7 ∨ a.before.length = 8 := by
  obtain ⟨l, u, -⟩ := charge_tail ha
  omega

theorem charge_three_tail_later {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (hr : a.internal.length = 3) (hlater : a.chain.first < a.runId) : a.before.length = 4 := by
  simpa only [hr] using (charge_tail ha).2.2 hlater

theorem charge_four_tail {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (hr : a.internal.length = 4) :
    a.before.length = 5 ∨ a.before.length = 6 ∨ a.before.length = 7 ∨ a.before.length = 8 := by
  obtain ⟨l, u, -⟩ := charge_tail ha
  omega

theorem charge_four_tail_later {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (hr : a.internal.length = 4) (hlater : a.chain.first < a.runId) : a.before.length = 5 := by
  simpa only [hr] using (charge_tail ha).2.2 hlater

theorem charge_five_tail {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (hr : a.internal.length = 5) :
    a.before.length = 6 ∨ a.before.length = 7 ∨ a.before.length = 8 := by
  obtain ⟨l, u, -⟩ := charge_tail ha
  omega

theorem charge_five_tail_later {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (hr : a.internal.length = 5) (hlater : a.chain.first < a.runId) : a.before.length = 6 := by
  simpa only [hr] using (charge_tail ha).2.2 hlater

theorem charge_six_tail {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (hr : a.internal.length = 6) :
    a.before.length = 7 ∨ a.before.length = 8 := by
  obtain ⟨l, u, -⟩ := charge_tail ha
  omega

theorem charge_six_tail_later {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (hr : a.internal.length = 6) (hlater : a.chain.first < a.runId) : a.before.length = 7 := by
  simpa only [hr] using (charge_tail ha).2.2 hlater

theorem charge_seven_tail {w : List Letter} {a : Charge} (ha : a ∈ scan w)
    (hr : a.internal.length = 7) : a.before.length = 8 := by
  obtain ⟨l, u, -⟩ := charge_tail ha
  omega

end ZiminF38.L3
