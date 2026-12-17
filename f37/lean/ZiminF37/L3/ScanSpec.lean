import ZiminF37.L3.ScanTransition
import ZiminF37.L3.ScanEndpoints
import ZiminF37.L3.ChainInterval
import ZiminF37.L3.RepeatPiece

namespace ZiminF37.L3

/-- State and target of each of the three possible transitions when the next run is read. -/
def TransitionSpec (past : List Run) (newRun : Run) (before : List Run) : Transition → Prop
  | .first => past = [] ∧ before = [] ∧ longest (past ++ [newRun]) = [newRun]
  | .newLetter =>
    before ≠ [] ∧ newRun.letter ∉ before.map Run.letter ∧
      longest (past ++ [newRun]) = before ++ [newRun]
  | .ret old mid =>
    old :: mid <:+ before ∧ old.letter = newRun.letter ∧
      longest (past ++ [newRun]) = mid ++ [newRun]

theorem transition_spec (past : List Run) (newRun : Run) :
    TransitionSpec past newRun (longest past) (classify (longest past) newRun.letter) := by
  cases h : classify (longest past) newRun.letter with
  | first =>
    have hb := (classify_first_iff _ _).mp h
    have hp := (longest_eq_nil_iff _).mp hb
    subst past
    exact ⟨rfl, rfl, by simp [longest, Distinct]⟩
  | newLetter =>
    obtain ⟨hb, hc⟩ := (classify_new_iff _ _).mp h
    exact ⟨hb, hc, longest_fresh hc⟩
  | ret old mid =>
    obtain ⟨hs, hc⟩ := classify_return h
    exact ⟨hs, hc, longest_return h⟩

/-- Completeness of the emitted list, with the original identity of the step
that emitted each return. -/
theorem every_return_charged {w : List Letter} {pid : Nat} {J : Span}
    (hj : (pieces w)[pid]? = some J) {s : Step}
    (hs : s ∈ steps (pieceRuns w J)) {old : Run} {mid : List Run}
    (hr : s.transition = .ret old mid) :
    ∃ a ∈ scan w, a.pieceId = pid ∧ a.runId = s.runId ∧ a.before = s.before ∧
      a.internal = mid ∧ a.start = old.toSpan.stop - 1 ∧ a.finalPos = s.closing.start ∧
      a.label = old.letter :: (mid.flatMap Run.word ++ [s.closing.letter]) := by
  let a : Charge := ⟨pid, s.runId, old.toSpan.stop-1, s.closing.start, s.before, mid,
    old.letter :: (mid.flatMap Run.word ++ [s.closing.letter]),
    chainFor pid (steps (pieceRuns w J)) s⟩
  refine ⟨a, ?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  have hm : a ∈ pieceCharges w pid J :=
    List.mem_filterMap.mpr ⟨s, hs, by simp [Step.charge, hr, a]⟩
  obtain ⟨hp, rfl⟩ := List.getElem?_eq_some_iff.mp hj
  exact List.mem_flatten.mpr ⟨_, List.mem_mapIdx.mpr ⟨pid, hp, rfl⟩, hm⟩

theorem step_state {rs : List Run} {s : Step} (hs : s ∈ steps rs) :
    rs[s.runId]? = some s.closing ∧ s.before = longest (rs.take s.runId) ∧
    s.transition = classify s.before s.closing.letter ∧
    TransitionSpec (rs.take s.runId) s.closing s.before s.transition := by
  obtain ⟨i, hi, rfl⟩ := List.exists_of_mem_mapIdx hs
  exact ⟨List.getElem?_eq_getElem hi, rfl, rfl, transition_spec _ _⟩

/-- Canonical piece scan of an arbitrary free source word. All state, charge and
chain assertions concern this same executable scan. -/
structure ScanSpec (w : List Letter) (js : List Span) (charges : List Charge) : Prop where
  state : ∀ J ∈ js, ∀ s ∈ steps (pieceRuns w J),
    let past := (pieceRuns w J).take s.runId
    (pieceRuns w J)[s.runId]? = some s.closing ∧ s.before = longest past ∧
      s.before <:+ past ∧ Distinct s.before ∧ s.before.length ≤ 7 ∧
      (∀ t, t <:+ past → Distinct t → t <:+ s.before) ∧
      s.transition = classify s.before s.closing.letter ∧
      TransitionSpec past s.closing s.before s.transition
  complete : ∀ pid J, js[pid]? = some J → ∀ s ∈ steps (pieceRuns w J),
    ∀ old mid, s.transition = .ret old mid →
      ∃ a ∈ charges, a.pieceId = pid ∧ a.runId = s.runId ∧ a.before = s.before ∧
        a.internal = mid ∧ a.start = old.toSpan.stop - 1 ∧ a.finalPos = s.closing.start ∧
        a.label = old.letter :: (mid.flatMap Run.word ++ [s.closing.letter])
  origin : ∀ a ∈ charges, Nonempty (ChargeOrigin w a)
  occurrence : ∀ a ∈ charges, OccursAt a.label w a.start ∧
    a.finalPos = a.start + (a.internal.flatMap Run.word).length + 1 ∧
    (1 ≤ a.internal.length ∧ a.internal.length ≤ 6) ∧
    ∀ r ∈ a.internal, 0 < r.size ∧ r.size ≤ 2
  endpoints : charges.Pairwise (fun a b => a.finalPos < b.finalPos)
  later : ∀ a ∈ charges, ∀ p, OccursAt a.label w p → p < a.start →
    ∃ old : Run, a.before = old :: a.internal ∧ old.toSpan.stop - 1 = a.start
  chain : ∀ a ∈ charges, ∃ J, js[a.pieceId]? = some J ∧
    MaximalRankAt (steps (pieceRuns w J)) a.internal.length a.runId a.chain.first a.chain.last ∧
    ∀ lo hi, MaximalRankAt (steps (pieceRuns w J)) a.internal.length a.runId lo hi →
      lo = a.chain.first ∧ hi = a.chain.last

theorem scan_spec (w : List Letter) (hw : Free 3 w) : ScanSpec w (pieces w) (scan w) := by
  constructor
  · intro J _ s hs
    obtain ⟨hc, hb, ht, htr⟩ := step_state hs
    have hx := longest_spec ((pieceRuns w J).take s.runId)
    exact ⟨hc, hb, hb ▸ hx.1, hb ▸ hx.2.1, hb ▸ longest_length_le_seven _, hb ▸ hx.2.2, ht, htr⟩
  · intro pid J hj s hs old mid hr
    exact every_return_charged hj hs hr
  · exact fun _ ha => scan_origin ha
  · intro a ha
    obtain ⟨o⟩ := scan_origin ha
    exact ⟨o.occurs, o.final_position, o.rank_bounds, fun _ => o.internal_short⟩
  · exact scan_endpoints_strict w
  · exact fun _ ha _ hp hlt => later_first hw ha hp hlt
  · exact fun _ ha => return_chain_unique ha

end ZiminF37.L3
