import ZiminF38.L1

/-! A leg is a verified path with a common mode, signed endpoint windows
and total expanded weight. All statements use the same L1 page suffixes.
Only window comparisons take 32-bit projections. -/

namespace ZiminF38.L2
open Pilot Bridge Local

structure Leg (xs : List Nat) (inv : Packed.Inventory) (b : Bool) (s t w : Nat) : Prop where
  cert : Certified xs inv
  mode : ∀ a ∈ xs, base a = b
  path : Route.Path src add (runs 8 s) xs (runs 8 t)
  weight : total xs = w

def Has (xs : List Nat) (s : Nat) : Prop := ∃ x ∈ xs, src x = runs 8 s

theorem has_left {xs ys s} (h : Has xs s) : Has (xs ++ ys) s := by
  obtain ⟨x,hx,e⟩ := h
  exact ⟨x,List.mem_append_left _ hx,e⟩

theorem has_right {xs ys s} (h : Has ys s) : Has (xs ++ ys) s := by
  obtain ⟨x,hx,e⟩ := h
  exact ⟨x,List.mem_append_right _ hx,e⟩

theorem mem_rows {n v i : Nat} (hi : i < n) :
    v >>> (152*i) ∈ Packed.rows n v := by
  induction n generalizing v i with
  | zero => omega
  | succ n ih =>
    rw [Packed.rows]
    cases i with
    | zero => simp
    | succ i =>
      refine List.mem_cons_of_mem _ ?_
      rw [show 152*(i+1) = 152 + 152*i by omega, Nat.shiftRight_add]
      exact ih (by omega)

theorem has_page {n v i s : Nat} (hi : i < n) (he : src (v >>> (152*i)) = runs 8 s) :
    Has (Packed.rows n v) s := ⟨_,mem_rows hi,he⟩

theorem total_append (xs ys : List Nat) :
    total (xs ++ ys) = total xs + total ys := by
  simp [total]

theorem leg_join {xs ys : List Nat} {a c inv : Packed.Inventory} {b : Bool} {s m t u w : Nat}
    (l : Leg xs a b s m u) (r : Leg ys c b m t w)
    (hc : Packed.check (Packed.join a c) inv = true) : Leg (xs ++ ys) inv b s t (u+w) := by
  refine ⟨certify_join l.cert r.cert hc, ?_, (Route.path_append src add).mpr
    ⟨_,l.path,r.path⟩, by rw [total_append,l.weight,r.weight]⟩
  intro x hx
  exact (List.mem_append.mp hx).elim (l.mode x) (r.mode x)

/-- Width of a string of 4-bit runs, counting the sign bit as one extra letter. -/
def letters : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, v => (if v.testBit 3 then 2 else 1) + letters n (v >>> 4)

theorem letters_eq (n v : Nat) : letters n v = width (runs n v) := by
  induction n generalizing v with
  | zero => rfl
  | succ n ih =>
    rw [letters, runs, ih]
    cases h : v.testBit 3 <;> simp [width, emit, burst, extra] <;> omega

/-- Every input must equal the preceding destination, including sign bits.
The L1 guard has checked the destination against the actual suffix. -/
def chain (b : Bool) : List Nat → Nat → Nat → Bool
  | [], s, t => s == t
  | v :: vs, s, t => base v == b && ((v >>> 24) % 4294967296 == s) &&
      chain b vs ((v >>> 120) % 4294967296) t

def charge (b : Bool) : List Nat → Nat
  | [] => 0
  | v :: vs =>
    (if b then 56 else 1) * letters ((v >>> 19) % 32) (v >>> 56) + charge b vs

def link (b : Bool) (n v s t w : Nat) : Bool :=
  let xs := Packed.rows n v
  chain b xs s t && charge b xs == w

theorem runs_mod (n v : Nat) : runs n (v % (16^n)) = runs n v := by
  induction n generalizing v with
  | zero => rfl
  | succ n ih =>
    have he : v % (16^(n+1)) % 16 = v % 16 := by
      rw [pow_succ, Nat.mod_mod_of_dvd _ (dvd_mul_left _ _)]
    have hx : v % (16^(n+1)) % 8 = v % 8 := by omega
    have hb : (v % (16^(n+1))).testBit 3 = v.testBit 3 := by
      change v % (16^(n+1)) % (2^4) = v % (2^4) at he
      have hh := congrArg (fun z : Nat => z.testBit 3) he
      simpa only [Nat.testBit_mod_two_pow,show decide (3 < 4) = true by rfl,Bool.true_and] using hh
    have hd : (v % (16^(n+1))) >>> 4 = (v >>> 4) % (16^n) := by
      rw [Nat.shiftRight_eq_div_pow,Nat.shiftRight_eq_div_pow,pow_succ,show 2^4 = 16 by rfl,
        Nat.mod_mul_left_div_self]
    rw [runs, runs, hb, hd, ih]
    congr 2
    exact Fin.ext hx

theorem chain_sound {xs : List Nat} {s t : Nat} {b : Bool}
    (hg : ∀ v ∈ xs, guardRow v = true) (h : chain b xs s t = true) :
    (∀ v ∈ xs, base v = b) ∧ Route.Path src add (runs 8 s) xs (runs 8 t) ∧
    total xs = charge b xs := by
  induction xs generalizing s with
  | nil =>
    simp only [chain, beq_iff_eq] at h
    subst t
    exact ⟨by simp, rfl, rfl⟩
  | cons v vs ih =>
    simp only [chain, Bool.and_eq_true, beq_iff_eq] at h
    obtain ⟨⟨hb,rfl⟩,ht⟩ := h
    obtain ⟨hm,hp,hw⟩ := ih (fun a ha => hg a (List.mem_cons_of_mem v ha)) ht
    refine ⟨?_, ?_, ?_⟩
    · intro a ha
      rcases List.mem_cons.mp ha with rfl | m
      · exact hb
      · exact hm a m
    · rw [Route.Path,(row_valid (hg v (by simp))).2]
      exact ⟨runs_mod 8 (v >>> 24), by rwa [show dest v = runs 8 ((v >>> 120) % 4294967296)
        from (runs_mod 8 (v >>> 120)).symm]⟩
    · rw [charge,letters_eq, ← hw]
      simp only [total,List.map_cons,List.sum_cons,cost,hb,add]

theorem leg_page {n v : Nat} {inv : Packed.Inventory} {b : Bool} {s t w : Nat}
    (hc : Certified (Packed.rows n v) inv) (h : link b n v s t w = true) :
    Leg (Packed.rows n v) inv b s t w := by
  simp only [link, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨hm,hp,hw⟩ := chain_sound hc.guarded h.1
  exact ⟨hc,hm,hp,hw.trans h.2⟩

end ZiminF38.L2
