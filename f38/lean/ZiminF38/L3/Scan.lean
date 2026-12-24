import ZiminF38.L3.Cut

namespace ZiminF38.L3

def Distinct (rs : List Run) := (rs.map Run.letter).Nodup

instance (rs : List Run) : Decidable (Distinct rs) := inferInstanceAs (Decidable (rs.map Run.letter).Nodup)

/-- Chronological longest suffix; recomputing it from the processed prefix
    leaves the scan specification independent of any incremental optimization. -/
def longest : List Run → List Run
  | [] => []
  | r :: rs => if Distinct (r :: rs) then r :: rs else longest rs

theorem longest_spec (rs : List Run) :
    longest rs <:+ rs ∧ Distinct (longest rs) ∧
      ∀ t, t <:+ rs → Distinct t → t <:+ longest rs := by
  induction rs with
  | nil => exact ⟨List.suffix_rfl, by simp [longest, Distinct], fun _ h _ => h⟩
  | cons r rs ih =>
    by_cases h : Distinct (r :: rs)
    · simpa only [longest, if_pos h] using
        (show r :: rs <:+ r :: rs ∧ Distinct (r :: rs) ∧
          ∀ t, t <:+ r :: rs → Distinct t → t <:+ r :: rs from
          ⟨List.suffix_rfl, h, fun _ ht _ => ht⟩)
    · rw [longest, if_neg h]
      refine ⟨ih.1.trans (List.suffix_cons r rs), ih.2.1, ?_⟩
      intro t ht hd
      rcases List.suffix_cons_iff.mp ht with he | he
      · exact (h (he ▸ hd)).elim
      · exact ih.2.2 t he hd

/-- Over `Fin 8` the distinct-letter tail has at most eight runs. -/
theorem longest_length_le_eight (rs : List Run) : (longest rs).length ≤ 8 := by
  have h : ((longest rs).map Run.letter).Nodup := (longest_spec rs).2.1
  simpa [Letter] using h.length_le_card

inductive Transition where
  | first
  | newLetter
  | ret (old : Run) (internal : List Run)
  deriving DecidableEq, Repr

def classify (before : List Run) (letter : Letter) : Transition :=
  match before with
  | [] => .first
  | _ :: _ =>
    match before.dropWhile (fun r => r.letter != letter) with
    | [] => .newLetter
    | old :: middle => .ret old middle

structure Step where
  runId : Nat
  closing : Run
  before : List Run
  transition : Transition
  deriving DecidableEq, Repr

def steps (runs : List Run) : List Step :=
  runs.mapIdx fun i r =>
    let before := longest (runs.take i)
    ⟨i, r, before, classify before r.letter⟩

def Step.rank (s : Step) : Nat :=
  match s.transition with
  | .ret _ middle => middle.length
  | _ => 0

structure ChainId where
  pieceId : Nat
  rank : Nat
  first : Nat
  last : Nat
  deriving DecidableEq, Repr

/-- Count the consecutive returns of the same rank on each side of the
    distinguished step. All indices are zero-based in the same piece. -/
def chainFor (pid : Nat) (all : List Step) (s : Step) : ChainId :=
  let same := fun t : Step => t.rank == s.rank
  let left := ((all.take s.runId).reverse.takeWhile same).length
  let right := ((all.drop (s.runId+1)).takeWhile same).length
  ⟨pid, s.rank, s.runId-left, s.runId+right⟩

structure Charge where
  pieceId : Nat
  runId : Nat
  start : Nat
  finalPos : Nat
  before : List Run
  internal : List Run
  label : List Letter
  chain : ChainId
  deriving DecidableEq, Repr

def Step.charge (pid : Nat) (all : List Step) (s : Step) : Option Charge :=
  match s.transition with
  | .ret old middle =>
    let label := old.letter :: (middle.flatMap Run.word ++ [s.closing.letter])
    some ⟨pid, s.runId, old.toSpan.stop-1, s.closing.start, s.before,
      middle, label, chainFor pid all s⟩
  | _ => none

def pieceRuns (w : List Letter) (J : Span) :=
  runsFrom J.start ((w.drop J.start).take J.size)

def pieceCharges (w : List Letter) (pid : Nat) (J : Span) : List Charge :=
  let all := steps (pieceRuns w J)
  all.filterMap (Step.charge pid all)

def scan (w : List Letter) : List Charge := ((pieces w).mapIdx (pieceCharges w)).flatten


theorem classify_return {before : List Run} {c : Letter} {old : Run} {mid : List Run}
    (h : classify before c = .ret old mid) :
    old :: mid <:+ before ∧ old.letter = c := by
  cases before with
  | nil => simp [classify] at h
  | cons r rs =>
    let p := fun s : Run => s.letter != c
    cases e : (r :: rs).dropWhile p with
    | nil =>
      change (r :: rs).dropWhile (fun s => s.letter != c) = [] at e
      simp [classify, e] at h
    | cons t ts =>
      have he : Transition.ret t ts = .ret old mid := by
        simpa [classify, show (r :: rs).dropWhile (fun s => s.letter != c) = t :: ts from e] using h
      cases he
      have hh := List.head?_dropWhile_not p (r :: rs)
      rw [e] at hh
      exact ⟨e ▸ List.dropWhile_suffix p, by simpa [p] using hh⟩

/-- All indices and both ends of a charge refer to the actual consecutive runs
in the indicated piece. No existential witness for an unrelated scan is needed. -/
structure ChargeOrigin (w : List Letter) (a : Charge) where
  piece : Span
  piece_at : (pieces w)[a.pieceId]? = some piece
  pre : List Run
  old : Run
  closing : Run
  post : List Run
  layout : pieceRuns w piece = pre ++ old :: (a.internal ++ closing :: post)
  run_id : a.runId = pre.length + 1 + a.internal.length
  start_eq : a.start = old.toSpan.stop - 1
  final_eq : a.finalPos = closing.start
  letter_eq : old.letter = closing.letter
  label_eq : a.label = old.letter :: (a.internal.flatMap Run.word ++ [closing.letter])
  distinct : Distinct (old :: a.internal)
  suffix : old :: a.internal <:+ a.before
  before_eq : a.before = longest (pre ++ old :: a.internal)
  step_at : (steps (pieceRuns w piece))[a.runId]? = some ⟨a.runId, closing, a.before, .ret old a.internal⟩
  chain_eq : a.chain = chainFor a.pieceId (steps (pieceRuns w piece))
      ⟨a.runId, closing, a.before, .ret old a.internal⟩

private theorem origin_of_return {w : List Letter} {pid i : Nat} {J : Span}
    (hJ : (pieces w)[pid]? = some J) (hi : i < (pieceRuns w J).length)
    {old : Run} {mid : List Run}
    (hr : classify (longest ((pieceRuns w J).take i)) ((pieceRuns w J)[i]).letter = .ret old mid) :
    let rs := pieceRuns w J
    let close := rs[i]
    let before := longest (rs.take i)
    let step : Step := ⟨i, close, before, .ret old mid⟩
    let a : Charge := ⟨pid, i, old.toSpan.stop - 1, close.start, before, mid,
      old.letter :: (mid.flatMap Run.word ++ [close.letter]), chainFor pid (steps rs) step⟩
    Nonempty (ChargeOrigin w a) := by
  dsimp only
  let rs := pieceRuns w J
  obtain ⟨hs, hc⟩ := classify_return hr
  have suf := hs.trans (longest_spec (rs.take i)).1
  obtain ⟨pre, hpre⟩ := suf
  have hlen := congrArg List.length hpre
  simp only [List.length_append, List.length_cons, List.length_take_of_le (Nat.le_of_lt hi)] at hlen
  refine ⟨{ piece := J, piece_at := hJ, pre := pre, old := old, closing := rs[i],
            post := rs.drop (i+1), layout := ?_, run_id := ?_, start_eq := rfl,
            final_eq := rfl, letter_eq := hc, label_eq := rfl, distinct := ?_,
            suffix := hs, before_eq := by rw [hpre], step_at := ?_, chain_eq := rfl }⟩
  · calc
      rs = rs.take i ++ rs.drop i := (List.take_append_drop i rs).symm
      _ = pre ++ old :: (mid ++ rs[i] :: rs.drop (i+1)) := by
        rw [← hpre, List.drop_eq_getElem_cons hi]
        simp [List.append_assoc, rs]
  · change i = pre.length + 1 + mid.length
    have et := List.length_take_of_le (l := rs) (Nat.le_of_lt hi)
    omega
  · exact (hs.map Run.letter).sublist.nodup (longest_spec (rs.take i)).2.1
  · simp [steps, List.getElem?_eq_getElem hi, hr, rs]

theorem scan_origin {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    Nonempty (ChargeOrigin w a) := by
  obtain ⟨charges, hj, ha⟩ := List.mem_flatten.mp ha
  obtain ⟨pid, hp, rfl⟩ := List.exists_of_mem_mapIdx hj
  let J := (pieces w)[pid]
  have hJ : (pieces w)[pid]? = some J := List.getElem?_eq_getElem hp
  obtain ⟨s, hs, he⟩ := List.mem_filterMap.mp ha
  obtain ⟨i, hi, rfl⟩ := List.exists_of_mem_mapIdx hs
  let rs := pieceRuns w J
  let before := longest (rs.take i)
  have he' : (Step.mk i rs[i] before (classify before rs[i].letter)).charge pid (steps rs) = some a := he
  cases h : classify before rs[i].letter with
  | first => simp [Step.charge, h] at he'
  | newLetter => simp [Step.charge, h] at he'
  | ret old mid =>
    simp only [Step.charge, h, Option.some.injEq] at he'
    subst a
    exact origin_of_return hJ hi h

end ZiminF38.L3
