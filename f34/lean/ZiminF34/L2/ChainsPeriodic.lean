import ZiminF34.L2.Scan

namespace ZiminF34.L2

/-- Cutting a list of distinct letters at another phase preserves distinctness. -/
theorem distinct_rotate {xs ys : List Run} (hd : Distinct (xs ++ ys)) :
    Distinct (ys ++ xs) := by
  change ((ys ++ xs).map Run.letter).Pairwise (· ≠ ·)
  rw [List.map_append, List.pairwise_append_comm (fun h => Ne.symm h)]
  simpa only [Distinct, List.map_append, List.Nodup] using hd

/-- A distinct block ending at the present run forces exactly the indicated
return, irrespective of how much earlier history the suffix still contains. -/
theorem classify_periodic (pre : List Run) {old close : Run} {mid : List Run}
    (hd : Distinct (old :: mid)) (hc : old.letter = close.letter) :
    classify (longest (pre ++ old :: mid)) close.letter = .ret old mid := by
  let before := longest (pre ++ old :: mid)
  have tail : old :: mid <:+ before :=
    (longest_spec _).2.2 _ ⟨pre, rfl⟩ hd
  obtain ⟨xs, eq⟩ := tail
  have nod : Distinct (xs ++ old :: mid) := by
    rw [eq]
    exact (longest_spec _).2.1
  have skip : ∀ a ∈ xs, (a.letter != close.letter) = true := by
    intro a ha
    have H : ((xs.map Run.letter) ++ (old :: mid).map Run.letter).Pairwise (· ≠ ·) := by
      simpa only [Distinct, List.map_append] using nod
    have ne := (List.pairwise_append.mp H).2.2 a.letter (List.mem_map_of_mem ha)
        old.letter (by simp)
    simpa [hc] using ne
  have dr : (xs ++ old :: mid).dropWhile (fun r => r.letter != close.letter) = old :: mid := by
    rw [List.dropWhile_append_of_pos skip]
    simp [hc]
  change classify before close.letter = _
  rw [← eq]
  cases xs with
  | nil => simp [classify, hc]
  | cons x xs =>
    change (match (x :: (xs ++ old :: mid)).dropWhile (fun r => r.letter != close.letter) with
      | [] => Transition.newLetter | y :: ys => .ret y ys) = _
    rw [show (x :: (xs ++ old :: mid)).dropWhile (fun r => r.letter != close.letter) = old :: mid from dr]

/-- A step at a specified split of the chronological run list. -/
theorem step_at_append (pre : List Run) (r : Run) (post : List Run) :
    (steps (pre ++ r :: post))[pre.length]? =
      some ⟨pre.length, r, longest pre, classify (longest pre) r.letter⟩ := by
  simp [steps, List.getElem?_mapIdx, List.getElem?_append_right (Nat.le_refl pre.length),
    List.take_append_eq_append_take]

theorem rank_at_periodic (pre mid : List Run) (old close : Run) (post : List Run)
    (hd : Distinct (old :: mid)) (hc : old.letter = close.letter) :
    ∀ s, (steps (pre ++ old :: (mid ++ close :: post)))[pre.length + 1 + mid.length]? = some s →
      s.rank = mid.length := by
  intro s hs
  have H := step_at_append (pre ++ old :: mid) close post
  have H' : (steps (pre ++ old :: (mid ++ close :: post)))[pre.length+1+mid.length]? =
      some ⟨pre.length+1+mid.length, close, longest (pre ++ old :: mid), .ret old mid⟩ := by
    simpa [List.append_assoc, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm,
      classify_periodic pre hd hc] using H
  rw [H'] at hs
  cases hs
  rfl

/-- On the second copy of two consecutive blocks with the same distinct
letters, each step returns at the period of the block. The two copies may
have different run lengths and different absolute coordinates. -/
theorem rank_on_second_copy {xs ys : List Run} (pre post : List Run)
    (distinct : Distinct xs) (letters : xs.map Run.letter = ys.map Run.letter)
    {k : Nat} (hk : k < ys.length) {s : Step}
    (hs : (steps (pre ++ xs ++ ys ++ post))[pre.length+xs.length+k]? = some s) :
    s.rank + 1 = xs.length := by
  have lens : xs.length = ys.length := by
    simpa using congrArg List.length letters
  have hx : k < xs.length := by omega
  let l := xs.take k
  let t := xs.drop (k+1)
  let r := ys.take k
  let u := ys.drop (k+1)
  have ex : l ++ xs[k] :: t = xs := by
    change xs.take k ++ xs[k] :: xs.drop (k+1) = xs
    rw [← List.drop_eq_getElem_cons hx, List.take_append_drop]
  have ey : r ++ ys[k] :: u = ys := by
    change ys.take k ++ ys[k] :: ys.drop (k+1) = ys
    rw [← List.drop_eq_getElem_cons hk, List.take_append_drop]
  have map_pre : l.map Run.letter = r.map Run.letter := by
    simp [l,r,letters]
  have letter : xs[k].letter = ys[k].letter := by
    have e := congrArg (fun ws : List Letter => ws[k]?) letters
    simpa [List.getElem?_map, List.getElem?_eq_getElem hx, List.getElem?_eq_getElem hk] using e
  have rot : Distinct (xs[k] :: (t ++ r)) := by
    have h := distinct_rotate (xs := l) (ys := xs[k] :: t) (ex.symm ▸ distinct)
    simpa only [Distinct, List.map_append, List.map_cons, map_pre, List.cons_append] using h
  have lenl : l.length = k := List.length_take_of_le (by omega)
  have lenr : r.length = k := List.length_take_of_le (by omega)
  have nt := congrArg List.length ex
  simp only [List.length_append, List.length_cons, lenl] at nt
  have ix : (pre ++ l).length + 1 + (t ++ r).length = pre.length + xs.length + k := by
    simp only [List.length_append, lenl, lenr]; omega
  have form : (pre ++ l) ++ xs[k] :: ((t ++ r) ++ ys[k] :: (u ++ post)) =
      pre ++ xs ++ ys ++ post := by
    calc
      _ = pre ++ (l ++ xs[k] :: t) ++ (r ++ ys[k] :: u) ++ post := by simp [List.append_assoc]
      _ = _ := by rw [ex,ey]
  have hr := rank_at_periodic (pre ++ l) (t ++ r) xs[k] ys[k] (u ++ post) rot letter s
  rw [form,ix] at hr
  have h := hr hs
  simp only [List.length_append, lenr] at h
  omega

/-- Consecutive positive runs with pairwise distinct letters are identified by
their expansion, even when their absolute source coordinates differ. -/
theorem internal_shape_unique {xs ys : List Run}
    (hx : Distinct xs) (hy : Distinct ys)
    (px : ∀ x ∈ xs, 0 < x.size) (py : ∀ y ∈ ys, 0 < y.size)
    (h : xs.flatMap Run.word = ys.flatMap Run.word) :
    xs.map Run.letter = ys.map Run.letter ∧ xs.map (fun x => x.size) = ys.map (fun y => y.size) := by
  have head_exp (a : Run) (as : List Run) (hp : 0 < a.size) :
      ((a :: as).flatMap Run.word).head? = some a.letter := by
    obtain ⟨n, hn⟩ : ∃ n, a.size = n+1 := ⟨a.size-1, by omega⟩
    simp [Run.word, hn, List.replicate_succ]
  have count_head (a : Run) (as : List Run) (hn : Distinct (a :: as)) :
      ((a :: as).flatMap Run.word).count a.letter = a.size := by
    have nomem : a.letter ∉ as.flatMap Run.word := by
      intro hm
      obtain ⟨b, hb, hmem⟩ := List.mem_flatMap.mp hm
      have eb := (List.mem_replicate.mp hmem).2
      have nd : a.letter ∉ as.map Run.letter := (List.nodup_cons.mp hn).1
      exact nd (List.mem_map.mpr ⟨b, hb, eb.symm⟩)
    simp [Run.word, List.count_eq_zero_of_not_mem nomem]
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => simp
    | cons b bs =>
      have z := head_exp b bs (py _ (by simp))
      rw [← h] at z
      contradiction
  | cons a as ih =>
    cases ys with
    | nil =>
      have z := head_exp a as (px _ (by simp))
      rw [h] at z
      contradiction
    | cons b bs =>
      have l : a.letter = b.letter := Option.some.inj
        ((head_exp a as (px _ (by simp))).symm.trans
         ((congrArg List.head? h).trans (head_exp b bs (py _ (by simp)))))
      have c : a.size = b.size := by
        calc
          a.size = ((a :: as).flatMap Run.word).count a.letter := (count_head a as hx).symm
          _ = ((b :: bs).flatMap Run.word).count b.letter := by rw [h, l]
          _ = b.size := count_head b bs hy
      have words : a.word = b.word := by simp [Run.word,l,c]
      simp only [List.flatMap_cons, words, List.append_cancel_left_eq] at h
      obtain ⟨il,is⟩ := ih (List.nodup_cons.mp hx).2 (List.nodup_cons.mp hy).2
        (fun x hm => px x (List.mem_cons_of_mem _ hm))
        (fun y hm => py y (List.mem_cons_of_mem _ hm)) h
      simp [l,c,il,is]

end ZiminF34.L2
