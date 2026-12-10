import ZiminF34.L2.ChainsPeriodic
import ZiminF34.L2.ChainInterval
import ZiminF34.L2.ScanTransition

namespace ZiminF34.L2

private theorem read_step {rs : List Run} {i : Nat} {s : Step}
    (h : (steps rs)[i]? = some s) :
    ∃ hi : i < rs.length,
      s = ⟨i, rs[i], longest (rs.take i), classify (longest (rs.take i)) rs[i].letter⟩ := by
  obtain ⟨hi, e⟩ := List.getElem?_eq_some_iff.mp h
  have hr : i < rs.length := by simpa [steps] using hi
  exact ⟨hr, by simpa [steps] using e.symm⟩

/-- All indices are zero-based. The positive-rank test used to form chains
is exactly the test for the last distinct block returning to its first letter. -/
theorem rank_iff_window {rs : List Run} {i k : Nat} {s : Step}
    (hi : (steps rs)[i]? = some s) (hk : 0 < k) :
    s.rank = k ↔ ∃ pre old mid close post, rs = pre ++ old :: (mid ++ close :: post) ∧
      i = pre.length + 1 + mid.length ∧ mid.length = k ∧
      Distinct (old :: mid) ∧ old.letter = close.letter := by
  constructor
  · intro rank
    obtain ⟨bound,e⟩ := read_step hi
    subst s
    cases he : classify (longest (rs.take i)) rs[i].letter with
    | first => simp [Step.rank, he] at rank; omega
    | newLetter => simp [Step.rank, he] at rank; omega
    | ret old mid =>
      have len : mid.length = k := by simpa only [Step.rank,he] using rank
      obtain ⟨suffix,letter⟩ := classify_return he
      obtain ⟨pre,eq⟩ := suffix.trans (longest_spec (rs.take i)).1
      have count := congrArg List.length eq
      simp only [List.length_append, List.length_cons, List.length_take_of_le (Nat.le_of_lt bound)] at count
      refine ⟨pre, old, mid, rs[i], rs.drop (i+1), ?_, by omega, len, ?_, letter⟩
      · calc
          rs = rs.take i ++ rs.drop i := (List.take_append_drop i rs).symm
          _ = _ := by rw [← eq, List.drop_eq_getElem_cons bound]; simp [List.append_assoc]
      · exact (suffix.map Run.letter).sublist.nodup (longest_spec _).2.1
  · rintro ⟨pre, old, mid, close, post, rfl, rfl, rfl, hd, hc⟩
    exact rank_at_periodic pre mid old close post hd hc s hi

/-- The four-letter case of the window test (COMPAT-01, Lemma 4.1).
At a cycling index the entire preceding suffix is exactly the indicated
four runs, so the return reaches the first position of the suffix. -/
theorem rank_three_iff_cycling {rs : List Run} {i : Nat} {s : Step}
    (hi : (steps rs)[i]? = some s) :
    s.rank = 3 ↔ ∃ pre old b₁ b₂ b₃ post,
      rs = pre ++ old :: b₁ :: b₂ :: b₃ :: s.closing :: post ∧ i = pre.length + 4 ∧
      Distinct [old,b₁,b₂,b₃] ∧ old.letter = s.closing.letter ∧
      s.before = [old,b₁,b₂,b₃] ∧ s.transition = .ret old [b₁,b₂,b₃] := by
  constructor
  · intro h
    obtain ⟨pre,old,mid,close,post,layout,pos,len,distinct,letter⟩ :=
      (rank_iff_window hi (by decide : 0 < 3)).mp h
    have split3 (ls : List Run) (le : ls.length = 3) : ∃ x y z, ls = [x,y,z] := by
      match ls with
      | [x,y,z] => exact ⟨x,y,z,rfl⟩
      | [] | [_] | [_,_] => simp at le
      | _ :: _ :: _ :: _ :: tail => simp at le
    obtain ⟨b₁,b₂,b₃,rfl⟩ := split3 mid len
    have idx : i = (pre ++ [old,b₁,b₂,b₃]).length := by simp at pos ⊢; omega
    have form : rs = (pre ++ [old,b₁,b₂,b₃]) ++ close :: post := by simpa [List.append_assoc] using layout
    have H := step_at_append (pre ++ [old,b₁,b₂,b₃]) close post
    rw [← form,← idx] at H
    have C := classify_periodic pre distinct letter
    have st := (Option.some.inj (hi.symm.trans H))
    have suff := (longest_spec (pre ++ [old,b₁,b₂,b₃])).2.2 _ ⟨pre,rfl⟩ distinct
    have exact_state := suff.eq_of_length_le (longest_length_le_four _)
    refine ⟨pre,old,b₁,b₂,b₃,post,?_,by simpa using idx,distinct,?_,?_,?_⟩
    · simpa only [st] using layout
    · simpa only [st] using letter
    · simpa only [st] using exact_state.symm
    · simpa only [st] using C
  · rintro ⟨pre,old,b₁,b₂,b₃,post,layout,pos,distinct,letter,before,ret⟩
    simp [Step.rank,ret]

/-- The state before a rank-k step has length between k+1 and four. After
the step its length is exactly k+1. Both states are the actual scan states. -/
theorem step_state_lengths {rs : List Run} {i : Nat} {s : Step}
    (hi : (steps rs)[i]? = some s) (hp : 0 < s.rank) :
    s.rank + 1 ≤ s.before.length ∧ s.before.length ≤ 4 ∧
    (longest (rs.take (i+1))).length = s.rank+1 := by
  obtain ⟨bound,e⟩ := read_step hi
  subst s
  cases he : classify (longest (rs.take i)) rs[i].letter with
  | first => simp [Step.rank,he] at hp
  | newLetter => simp [Step.rank,he] at hp
  | ret old mid =>
    simp only [Step.rank,he]
    have h := longest_return he
    rw [List.take_succ_eq_append_getElem bound, h]
    refine ⟨?_, longest_length_le_four _, by simp⟩
    simpa using (classify_return he).1.length_le

/-- In every maximal positive-rank chain the run letters have period k+1
on its entire supporting interval, including the k+1 runs before entry.
The first state records the actual entrance; every later state has k+1 runs. -/
theorem chain_period_and_states {rs : List Run} {k i lo hi : Nat}
    (hc : MaximalRankAt (steps rs) k i lo hi) (hk : 0 < k) :
    ∀ j, lo ≤ j → j ≤ hi → ∃ s, (steps rs)[j]? = some s ∧ s.rank = k ∧
      k+1 ≤ j ∧ (rs[j-(k+1)]?).map Run.letter = (rs[j]?).map Run.letter ∧
      s.before = longest (rs.take j) ∧ k+1 ≤ s.before.length ∧ s.before.length ≤ 4 ∧
      (lo < j → s.before.length = k+1) := by
  intro j hj hj'
  obtain ⟨s,h,rank⟩ := hc.members j hj hj'
  obtain ⟨bound, form⟩ := read_step h
  have before : s.before = longest (rs.take j) := by rw [form]
  obtain ⟨l,u,-⟩ := step_state_lengths h (by omega)
  obtain ⟨pre,old,mid,close,post,layout,pos,len,distinct,letter⟩ :=
    (rank_iff_window h hk).mp rank
  refine ⟨s,h,rank,by omega,?_,before,by omega,u,?_⟩
  · have oldpos : j-(k+1) = pre.length := by omega
    have oldget : rs[pre.length]? = some old := by
      rw [layout,List.getElem?_append_right (Nat.le_refl pre.length)]; simp
    have closepos : j = (pre ++ old :: mid).length := by simp; omega
    have form : rs = (pre ++ old :: mid) ++ close :: post := by simpa [List.append_assoc] using layout
    have closeget : rs[j]? = some close := by
      rw [form,closepos,List.getElem?_append_right (Nat.le_refl _)]; simp
    simp [oldpos,oldget,closeget,letter]
  · intro hjmore
    obtain ⟨t, ht, trank⟩ := hc.members (j-1) (by omega) (by omega)
    have hprev := (step_state_lengths ht (by omega)).2.2
    simpa only [show j-1+1=j by omega,trank, before] using hprev

/-- At the entrance of a two-internal-run chain the actual suffix has either
three or four runs. All subsequent returns in that chain start with three. -/
theorem two_chain_states {rs : List Run} {i lo hi : Nat}
    (hc : MaximalRankAt (steps rs) 2 i lo hi) :
    ∀ j, lo ≤ j → j ≤ hi → ∃ s, (steps rs)[j]? = some s ∧
      (s.before.length = 3 ∨ s.before.length = 4) ∧ (lo < j → s.before.length = 3) := by
  intro j l u
  obtain ⟨s,hs,_,_,_,_,b,t,after⟩ := chain_period_and_states hc (by decide) j l u
  exact ⟨s,hs,by omega,after⟩

end ZiminF34.L2
