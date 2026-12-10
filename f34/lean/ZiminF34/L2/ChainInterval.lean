import ZiminF34.L2.Scan

namespace ZiminF34.L2

private def intervalFirst (all : List Step) (k i : Nat) :=
  i - ((all.take i).reverse.takeWhile (fun t => t.rank == k)).length

private def intervalLast (all : List Step) (k i : Nat) :=
  i + ((all.drop (i+1)).takeWhile (fun t => t.rank == k)).length

private theorem first_succ {all : List Step} {k i : Nat} {s : Step}
    (hs : all[i]? = some s) (hr : s.rank = k) :
    intervalFirst all k (i+1) = intervalFirst all k i := by
  have he : all.take (i+1) = all.take i ++ [s] := by
    rw [List.take_succ, hs]
    rfl
  simp [intervalFirst, he, List.reverse_append, hr]

private theorem last_succ {all : List Step} {k i : Nat} {t : Step}
    (ht : all[i+1]? = some t) (hr : t.rank = k) :
    intervalLast all k (i+1) = intervalLast all k i := by
  obtain ⟨hb, he⟩ := List.getElem?_eq_some_iff.mp ht
  have hd : all.drop (i+1) = t :: all.drop ((i+1)+1) := by
    rw [List.drop_eq_getElem_cons hb, he]
  simp [intervalLast, hd, hr]
  omega

/-- Two returns have the same canonical chain identity if every intervening
    step, including both endpoints, has the first return's rank. -/
theorem chainFor_eq_of_interval {all : List Step} {s t : Step} (pid : Nat)
    (_hs : all[s.runId]? = some s) (ht : all[t.runId]? = some t)
    (hst : s.runId ≤ t.runId)
    (hr : ∀ i, s.runId ≤ i → i ≤ t.runId →
      ∀ u, all[i]? = some u → u.rank = s.rank) :
    chainFor pid all s = chainFor pid all t := by
  have hlen := (List.getElem?_eq_some_iff.mp ht).1
  have step : ∀ i, s.runId ≤ i → i ≤ t.runId →
      intervalFirst all s.rank i = intervalFirst all s.rank s.runId ∧
      intervalLast all s.rank i = intervalLast all s.rank s.runId := by
    intro i
    induction i with
    | zero =>
      intro hlo _
      simp [show s.runId = 0 by omega]
    | succ i ih =>
      intro hlo hi
      by_cases eq : i+1 = s.runId
      · change intervalFirst all s.rank (i+1) = _ ∧ intervalLast all s.rank (i+1) = _
        simp [eq]
      have hlo' : s.runId ≤ i := by omega
      have hi' : i ≤ t.runId := by omega
      have hiLen : i < all.length := by omega
      have hiSuccLen : i+1 < all.length := by omega
      have hv : all[i]? = some all[i] := List.getElem?_eq_getElem hiLen
      have hw : all[i+1]? = some all[i+1] := List.getElem?_eq_getElem hiSuccLen
      exact ⟨(first_succ hv (hr i hlo' hi' _ hv)).trans (ih hlo' hi').1,
        (last_succ hw (hr (i+1) hlo hi _ hw)).trans (ih hlo' hi').2⟩
  have bounds := step t.runId hst (Nat.le_refl _)
  have he := hr t.runId hst (Nat.le_refl _) t ht
  change (⟨pid, s.rank, intervalFirst all s.rank s.runId,
      intervalLast all s.rank s.runId⟩ : ChainId) =
    ⟨pid, t.rank, intervalFirst all t.rank t.runId, intervalLast all t.rank t.runId⟩
  rw [he, bounds.1, bounds.2]

/-- A nonempty interval of steps of the specified rank. Extending it by
    one index in either direction would leave the list or meet a new rank. -/
structure MaximalRankAt (all : List Step) (k i lo hi : Nat) : Prop where
  left : lo ≤ i
  right : i ≤ hi
  members : ∀ j, lo ≤ j → j ≤ hi → ∃ t, all[j]? = some t ∧ t.rank = k
  before : ∀ j, j+1 = lo → ∀ t, all[j]? = some t → t.rank ≠ k
  after : ∀ t, all[hi+1]? = some t → t.rank ≠ k

private theorem matching_prefix {k : Nat} (xs : List Step) :
    ∀ j, j < (xs.takeWhile (fun t => t.rank == k)).length →
      ∃ t, xs[j]? = some t ∧ t.rank = k := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    intro j hj
    by_cases hx : x.rank = k
    · simp [List.takeWhile_cons, hx] at hj
      cases j with
      | zero => exact ⟨x, rfl, hx⟩
      | succ j => simpa using ih j (by omega)
    · simp [List.takeWhile_cons, hx] at hj

private theorem after_matching_prefix {k : Nat} (xs : List Step) :
    ∀ t, xs[(xs.takeWhile (fun u => u.rank == k)).length]? = some t → t.rank ≠ k := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    by_cases hx : x.rank = k
    · simpa [List.takeWhile_cons, hx] using ih
    · simp [List.takeWhile_cons, hx]

private theorem left_index {all : List Step} {i j m : Nat}
    (hi : i ≤ all.length) (h : m+j+1 = i) :
    (all.take i).reverse[m]? = all[j]? := by
  rw [List.getElem?_reverse' (l := all.take i) (j := j) (by rwa [List.length_take_of_le hi])]
  exact List.getElem?_take_of_lt (by omega)

theorem chainFor_maximal {all : List Step} {s : Step} (pid : Nat)
    (hs : all[s.runId]? = some s) :
    MaximalRankAt all s.rank s.runId (chainFor pid all s).first (chainFor pid all s).last := by
  let i := s.runId
  let l := (all.take i).reverse
  let r := all.drop (i+1)
  let same := fun t : Step => t.rank == s.rank
  let a := (l.takeWhile same).length
  let b := (r.takeWhile same).length
  change MaximalRankAt all s.rank i (i-a) (i+b)
  have hi : i ≤ all.length := Nat.le_of_lt (List.getElem?_eq_some_iff.mp hs).1
  have ha : a ≤ i := by
    have h := (List.takeWhile_prefix (l := l) same).length_le
    simpa [a, l, List.length_take_of_le hi] using h
  refine ⟨by omega, by omega, ?_, ?_, ?_⟩
  · intro j hlo hhi
    rcases lt_trichotomy j i with hj | hj | hj
    · obtain ⟨t, hget, hr⟩ := matching_prefix (k := s.rank) l (i-j-1) (by
        change i-j-1 < a
        omega)
      exact ⟨t, (left_index hi (show (i-j-1)+j+1 = i by omega)).symm.trans hget, hr⟩
    · subst j
      exact ⟨s, hs, rfl⟩
    · obtain ⟨t, hget, hr⟩ := matching_prefix (k := s.rank) r (j-(i+1)) (by
        change j-(i+1) < b
        omega)
      have he : r[j-(i+1)]? = all[j]? := by
        dsimp only [r]
        rw [List.getElem?_drop, show i+1+(j-(i+1)) = j by omega]
      exact ⟨t, he.symm.trans hget, hr⟩
  · intro j hj t ht
    apply after_matching_prefix (k := s.rank) l t
    change l[a]? = some t
    exact (left_index hi (show a+j+1 = i by omega)).trans ht
  · intro t ht
    apply after_matching_prefix (k := s.rank) r t
    change (all.drop (i+1))[b]? = some t
    rwa [List.getElem?_drop, show i+1+b = i+b+1 by omega]

/-- The maximal constant-rank interval containing a particular step is unique. -/
theorem MaximalRankAt.unique {all : List Step} {k i a b c d : Nat}
    (h : MaximalRankAt all k i a b) (h' : MaximalRankAt all k i c d) :
    a = c ∧ b = d := by
  have endpoints : ∀ {a b c d}, MaximalRankAt all k i a b →
      MaximalRankAt all k i c d → c ≤ a ∧ b ≤ d := by
    intro a b c d one two
    have h₁ := one.left
    have h₂ := one.right
    have h₃ := two.left
    have h₄ := two.right
    constructor
    · by_contra!
      obtain ⟨t, ht, hr⟩ := one.members (c-1) (by omega) (by omega)
      exact two.before (c-1) (by omega) t ht hr
    · by_contra!
      obtain ⟨t, ht, hr⟩ := one.members (d+1) (by omega) (by omega)
      exact two.after t ht hr
  have first := endpoints h h'
  have second := endpoints h' h
  exact ⟨Nat.le_antisymm second.1 first.1, Nat.le_antisymm first.2 second.2⟩

theorem ChargeOrigin.maximal_chain {w : List Letter} {a : Charge} (o : ChargeOrigin w a) :
    MaximalRankAt (steps (pieceRuns w o.piece)) a.internal.length a.runId
      a.chain.first a.chain.last := by
  rw [o.chain_eq]
  exact chainFor_maximal (s := (⟨a.runId, o.closing, a.before, .ret o.old a.internal⟩ : Step))
    a.pieceId o.step_at

/-- Every emitted return identifies the unique maximal chain of its rank
    in its own piece. Both endpoints are closing run indices. -/
theorem return_chain_unique {w : List Letter} {a : Charge} (ha : a ∈ scan w) :
    ∃ J, (pieces w)[a.pieceId]? = some J ∧
      MaximalRankAt (steps (pieceRuns w J)) a.internal.length a.runId a.chain.first a.chain.last ∧
      ∀ lo hi, MaximalRankAt (steps (pieceRuns w J)) a.internal.length a.runId lo hi →
        lo = a.chain.first ∧ hi = a.chain.last := by
  obtain ⟨o⟩ := scan_origin ha
  exact ⟨o.piece, o.piece_at, o.maximal_chain, fun _ _ h => h.unique o.maximal_chain⟩

end ZiminF34.L2
