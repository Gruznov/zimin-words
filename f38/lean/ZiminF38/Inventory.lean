import Packed

/-!
Preservation and separation for the L0 inventories. In particular, a repeated
projection of a supplementary key is not an error. Empty bit zero is needed
on the two unique columns to exclude every failure below a clean parent.
-/
namespace ZiminF38.Pilot.Packed

def Apart (x y : Nat) : Prop :=
  ∀ ⦃i : Nat⦄, x.testBit i = true → y.testBit i = true → False

structure Included (a b : Inventory) : Prop where
  main : ∀ ⦃i : Nat⦄, a.main.testBit i = true → b.main.testBit i = true
  raw : ∀ ⦃i : Nat⦄, a.raw.testBit i = true → b.raw.testBit i = true
  images : ∀ ⦃i : Nat⦄, a.images.testBit i = true → b.images.testBit i = true

structure Separated (a b : Inventory) : Prop where
  main_main : Apart a.main b.main
  raw_raw : Apart a.raw b.raw
  main_images : Apart a.main b.images
  images_main : Apart a.images b.main

theorem Included.refl (a : Inventory) : Included a a :=
  ⟨fun _ h => h, fun _ h => h, fun _ h => h⟩

theorem Included.trans {a b c : Inventory} (h : Included a b) (k : Included b c) :
    Included a c :=
  ⟨fun _ p => k.main (h.main p), fun _ p => k.raw (h.raw p), fun _ p => k.images (h.images p)⟩

theorem Separated.symm {a b : Inventory} (h : Separated a b) : Separated b a :=
  ⟨fun _ p q => h.main_main q p, fun _ p q => h.raw_raw q p,
   fun _ p q => h.images_main q p, fun _ p q => h.main_images q p⟩

theorem Separated.mono {a b x y : Inventory}
    (h : Separated a b) (p : Included x a) (q : Included y b) : Separated x y :=
  ⟨fun _ s t => h.main_main (p.main s) (q.main t),
   fun _ s t => h.raw_raw (p.raw s) (q.raw t),
   fun _ s t => h.main_images (p.main s) (q.images t),
   fun _ s t => h.images_main (p.images s) (q.main t)⟩

theorem apart_iff {a b : Nat} : Apart a b ↔ (a &&& b) = 0 := by
  constructor
  · intro h
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and]
    have hn := @h i
    cases ea : a.testBit i <;> cases eb : b.testBit i <;> simp_all
  · intro h i p q
    have e := congrArg (fun x : Nat => x.testBit i) h
    simp [Nat.testBit_and, p, q] at e

private theorem mod_zero_iff (a : Nat) : a % 2 = 0 ↔ a.testBit 0 = false := by
  rw [Nat.testBit_zero, Bool.eq_false_iff, ne_eq, decide_eq_true_eq]
  omega

theorem clean_iff {a : Inventory} : clean a = true ↔
    a.main.testBit 0 = false ∧ a.raw.testBit 0 = false ∧ Apart a.main a.images := by
  rw [clean, Bool.and_eq_true, beq_iff_eq, beq_iff_eq, apart_iff, mod_zero_iff,
      Nat.testBit_or, Bool.or_eq_false_iff, and_assoc]

theorem clean_bad : clean bad = false := by decide +kernel

theorem same_iff {a b : Inventory} : same a b = true ↔ a = b := by
  cases a; cases b
  simp [same, and_assoc]

theorem check_iff {a b : Inventory} : check a b = true ↔ a = b ∧ clean b = true := by
  rw [check, Bool.and_eq_true, same_iff]

theorem Included.clean {a b : Inventory} (i : Included a b)
    (h : clean b = true) : clean a = true := by
  obtain ⟨m, r, d⟩ := clean_iff.mp h
  refine clean_iff.mpr ⟨Bool.eq_false_iff.mpr ?_, Bool.eq_false_iff.mpr ?_, ?_⟩
  · exact fun p => Bool.eq_false_iff.mp m (i.main p)
  · exact fun p => Bool.eq_false_iff.mp r (i.raw p)
  · exact fun _ p q => d (i.main p) (i.images q)

private theorem unique_ok {a b : Nat} (h : (unionUnique a b).testBit 0 = false) :
    Apart a b ∧ unionUnique a b = a ||| b := by
  unfold unionUnique at h ⊢
  split
  · next e => exact ⟨apart_iff.mpr (beq_iff_eq.mp e), rfl⟩
  · next e => rw [if_neg e] at h; contradiction

theorem join_left {a b : Inventory} (h : clean (join a b) = true) : Included a (join a b) := by
  obtain ⟨m,r,_⟩ := clean_iff.mp h
  have em := (unique_ok (a := a.main) (b := b.main) m).2
  have er := (unique_ok (a := a.raw) (b := b.raw) r).2
  constructor <;> intro i hi <;> simp [join, em, er, Nat.testBit_or, hi]

theorem join_right {a b : Inventory} (h : clean (join a b) = true) : Included b (join a b) := by
  obtain ⟨m,r,_⟩ := clean_iff.mp h
  have em := (unique_ok (a := a.main) (b := b.main) m).2
  have er := (unique_ok (a := a.raw) (b := b.raw) r).2
  constructor <;> intro i hi <;> simp [join, em, er, Nat.testBit_or, hi]

theorem clean_join {a b : Inventory} (h : clean (join a b) = true) :
    clean a = true ∧ clean b = true := ⟨(join_left h).clean h, (join_right h).clean h⟩

theorem join_separated {a b : Inventory} (h : clean (join a b) = true) : Separated a b := by
  obtain ⟨m, r, d⟩ := clean_iff.mp h
  exact ⟨(unique_ok m).1, (unique_ok r).1,
         fun _ p q => d ((join_left h).main p) ((join_right h).images q),
         fun _ p q => d ((join_right h).main q) ((join_left h).images p)⟩

theorem group_main (r w : Nat) :
    (group true r w).main.testBit (slot r w) = true := by
  simp [group, Nat.testBit_shiftLeft]

theorem group_extra {r w : Nat} (h : clean (group false r w) = true) :
    (group false r w).raw.testBit (exactSlot r w) = true ∧
    (group false r w).images.testBit (slot r w) = true := by
  simp only [group, Bool.false_eq_true, if_false] at h ⊢
  split
  · simp [Nat.testBit_shiftLeft]
  · next e => rw [if_neg e, clean_bad] at h; contradiction

theorem combine_included {xs : List Inventory} (h : clean (combine xs) = true)
    {x : Inventory} (hx : x ∈ xs) : Included x (combine xs) := by
  induction xs with
  | nil => cases hx
  | cons y ys ih =>
    rw [combine] at h ⊢
    rcases List.mem_cons.mp hx with rfl | hz
    · exact join_left h
    · exact (ih (clean_join h).2 hz).trans (join_right h)

theorem clean_of_combine {xs : List Inventory} (h : clean (combine xs) = true)
    {x : Inventory} (hx : x ∈ xs) : clean x = true := (combine_included h hx).clean h

/-- All pairs, including nonadjacent summaries, obey the same separation rules. -/
theorem combine_pairwise {xs : List Inventory} (h : clean (combine xs) = true) :
    xs.Pairwise Separated := by
  induction xs with
  | nil => exact List.Pairwise.nil
  | cons x xs ih =>
    rw [combine] at h
    refine List.pairwise_cons.mpr ⟨?_, ih (clean_join h).2⟩
    intro y hy
    exact (join_separated h).mono (.refl _) (combine_included (clean_join h).2 hy)

theorem join_of_separated {a b : Inventory} (d : Separated a b) :
    join a b = ⟨a.main ||| b.main, a.raw ||| b.raw, a.images ||| b.images⟩ := by
  simp [join, unionUnique, apart_iff.mp d.main_main, apart_iff.mp d.raw_raw]

theorem clean_join_iff {a b : Inventory} :
    clean (join a b) = true ↔ clean a = true ∧ clean b = true ∧ Separated a b := by
  constructor
  · intro h
    exact ⟨(clean_join h).1, (clean_join h).2, join_separated h⟩
  · rintro ⟨ha,hb,d⟩
    obtain ⟨ma,ra,da⟩ := clean_iff.mp ha
    obtain ⟨mb,rb,db⟩ := clean_iff.mp hb
    rw [join_of_separated d, clean_iff]
    refine ⟨by simp only [Nat.testBit_or, ma, mb, Bool.or_self],
            by simp only [Nat.testBit_or, ra, rb, Bool.or_self], ?_⟩
    intro i p q
    simp only [Nat.testBit_or, Bool.or_eq_true] at p q
    rcases p with p | p <;> rcases q with q | q
    · exact da p q
    · exact d.main_images p q
    · exact d.images_main q p
    · exact db p q

theorem combine_bits {xs : List Inventory} (h : clean (combine xs) = true) (i : Nat) :
    ((combine xs).main.testBit i = true ↔ ∃ x ∈ xs, x.main.testBit i = true) ∧
    ((combine xs).raw.testBit i = true ↔ ∃ x ∈ xs, x.raw.testBit i = true) ∧
    ((combine xs).images.testBit i = true ↔ ∃ x ∈ xs, x.images.testBit i = true) := by
  induction xs with
  | nil => simp [combine]
  | cons x xs ih =>
    rw [combine] at h ⊢
    obtain ⟨m, r, p⟩ := ih (clean_join h).2
    rw [join_of_separated (join_separated h)]
    simp [Nat.testBit_or, m, r, p]

theorem clean_combine_iff {xs : List Inventory} :
    clean (combine xs) = true ↔ (∀ x ∈ xs, clean x = true) ∧ xs.Pairwise Separated := by
  constructor
  · intro h
    exact ⟨fun _ hx => clean_of_combine h hx, combine_pairwise h⟩
  · induction xs with
    | nil => intro; decide +kernel
    | cons x xs ih =>
      rintro ⟨all, pw⟩
      obtain ⟨d, rest⟩ := List.pairwise_cons.mp pw
      have ht := ih ⟨fun z hz => all z (List.mem_cons_of_mem _ hz),rest⟩
      rw [combine]
      refine clean_join_iff.mpr ⟨all x (.head _), ht, ?_⟩
      constructor <;> intro i p q
      · obtain ⟨z,hz,hb⟩ := (combine_bits ht i).1.mp q
        exact (d z hz).main_main p hb
      · obtain ⟨z,hz,hb⟩ := (combine_bits ht i).2.1.mp q
        exact (d z hz).raw_raw p hb
      · obtain ⟨z,hz,hb⟩ := (combine_bits ht i).2.2.mp q
        exact (d z hz).main_images p hb
      · obtain ⟨z,hz,hb⟩ := (combine_bits ht i).1.mp q
        exact (d z hz).images_main p hb

/-- The suffix (including its high bits) at each call of `readRow` in `page`. -/
def rows : Nat → Nat → List Nat
  | 0, _ => []
  | n+1, v => v :: rows n (v >>> 152)

theorem rows_length (n v : Nat) : (rows n v).length = n := by
  induction n generalizing v with
  | zero => rfl
  | succ n ih => simp [rows, ih]

def Summary (xs : List Nat) (a : Inventory) : Prop :=
  (∀ x ∈ xs, Included (readRow x) a) ∧
  xs.Pairwise (fun i j => Separated (readRow i) (readRow j))

theorem join_summary {xs ys : List Nat} {a b : Inventory}
    (h : clean (join a b) = true) (hx : Summary xs a) (hy : Summary ys b) :
    Summary (xs ++ ys) (join a b) := by
  constructor
  · intro x m
    rcases List.mem_append.mp m with u | v
    · exact (hx.1 x u).trans (join_left h)
    · exact (hy.1 x v).trans (join_right h)
  · refine List.pairwise_append.mpr ⟨hx.2, hy.2, ?_⟩
    intro x u y v
    exact (join_separated h).mono (hx.1 x u) (hy.1 y v)

theorem page_summary {n v : Nat} (h : clean (page n v) = true) :
    Summary (rows n v) (page n v) := by
  induction n generalizing v with
  | zero => simp [rows, Summary]
  | succ n ih =>
    rw [page] at h ⊢
    have single : Summary [v] (readRow v) := by
      exact ⟨fun x m => by rw [List.mem_singleton.mp m]; exact .refl _, by simp⟩
    exact join_summary h single (ih (clean_join h).2)

theorem page_included {n v x : Nat} (h : clean (page n v) = true) (m : x ∈ rows n v) :
    Included (readRow x) (page n v) := (page_summary h).1 _ m

theorem page_pairwise {n v : Nat} (h : clean (page n v) = true) :
    (rows n v).Pairwise (fun a b => Separated (readRow a) (readRow b)) :=
  (page_summary h).2

theorem combine_summary {xs : List (List Nat × Inventory)}
    (h : clean (combine (xs.map Prod.snd)) = true)
    (hs : ∀ s ∈ xs, Summary s.1 s.2) :
    Summary (xs.flatMap Prod.fst) (combine (xs.map Prod.snd)) := by
  induction xs with
  | nil => simp [Summary]
  | cons s xs ih =>
    simp only [List.map_cons, combine, List.flatMap_cons] at h ⊢
    exact join_summary h (hs s (.head _))
      (ih (clean_join h).2 (fun t m => hs t (List.mem_cons_of_mem _ m)))

end ZiminF38.Pilot.Packed
