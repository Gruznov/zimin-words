import ZiminF35.L2.Catalog

namespace ZiminF35.L2

def union : List Profile → Mask
  | [] => 0
  | p :: ps => p.mask ||| union ps

/-- Each new mask is disjoint from the union of all later masks. -/
def Separate : List Profile → Prop
  | [] => True
  | p :: ps => p.mask &&& union ps = 0 ∧ Separate ps

private theorem and_union_members (m : Mask) (ps : List Profile) :
    m &&& union ps = 0 ↔ ∀ p ∈ ps, m &&& p.mask = 0 := by
  induction ps with
  | nil => simp [union]
  | cons p ps ih =>
    have distrib : m &&& (p.mask ||| union ps) = (m &&& p.mask) ||| (m &&& union ps) := by
      apply BitVec.eq_of_getLsbD_eq
      intro i hi
      simp only [BitVec.getLsbD_and, BitVec.getLsbD_or]
      cases m.getLsbD i <;> rfl
    have zeroOr (x y : Mask) : x ||| y = 0 ↔ x = 0 ∧ y = 0 := BitVec.or_eq_zero_iff
    simp only [union,distrib,zeroOr,ih,List.forall_mem_cons]

theorem separate_iff_pairwise (ps : List Profile) :
    Separate ps ↔ ps.Pairwise (fun p q => p.mask &&& q.mask = 0) := by
  induction ps with
  | nil => simp [Separate]
  | cons p ps ih => simp only [Separate,and_union_members,ih,List.pairwise_cons]

def sumF (ps : List Profile) := (ps.map Profile.f).sum
def sumR (ps : List Profile) := (ps.map Profile.r).sum

theorem union_append (l r : List Profile) : union (l ++ r) = union l ||| union r := by
  induction l with
  | nil => simp [union]
  | cons p l ih => simp only [List.cons_append,union,ih,BitVec.or_assoc]

theorem bit_member {ps : List Profile} {i : Nat} (h : (union ps).getLsbD i = true) :
    ∃ p ∈ ps, p.mask.getLsbD i = true := by
  induction ps with
  | nil => simp [union] at h
  | cons p ps ih =>
    simp only [union, BitVec.getLsbD_or, Bool.or_eq_true] at h
    rcases h with hp | ht
    · exact ⟨p,List.mem_cons_self,hp⟩
    · obtain ⟨q,hq,hb⟩ := ih ht
      exact ⟨q,List.mem_cons_of_mem _ hq,hb⟩

private theorem disjoint_remove (q p t : Mask) (hq : q &&& (p ||| t) = 0)
    (hp : p &&& t = 0) : q &&& t = 0 ∧ p &&& (q ||| t) = 0 := by
  constructor <;> apply BitVec.eq_of_getLsbD_eq <;> intro i hi <;>
    have h₁ := congrArg (fun m : Mask => m.getLsbD i) hq <;>
    have h₂ := congrArg (fun m : Mask => m.getLsbD i) hp <;>
    have hz : (0 : Mask).getLsbD i = false := by simp [BitVec.getLsbD]
  all_goals
    simp only [hz,BitVec.getLsbD_and,BitVec.getLsbD_or,BitVec.getLsbD_zero] at h₁ h₂ ⊢
    revert h₁ h₂
    cases q.getLsbD i <;> cases p.getLsbD i <;> cases t.getLsbD i <;> decide

private theorem remove_bits (p t : Mask) (hd : p &&& t = 0) :
    p &&& (p ||| t) = p ∧ (p ||| t) ^^^ p = t := by
  constructor <;> apply BitVec.eq_of_getLsbD_eq <;> intro i hi <;>
    have h := congrArg (fun m : Mask => m.getLsbD i) hd <;>
    have hz : (0 : Mask).getLsbD i = false := by simp [BitVec.getLsbD]
  all_goals
    simp only [hz,BitVec.getLsbD_and,BitVec.getLsbD_or,BitVec.getLsbD_xor,BitVec.getLsbD_zero] at h ⊢
    revert h
    cases p.getLsbD i <;> cases t.getLsbD i <;> decide

theorem remove_one (l : List Profile) (p : Profile) (r : List Profile)
    (h : Separate (l ++ p :: r)) :
    Separate (l ++ r) ∧ p.mask &&& union (l ++ r) = 0 ∧
      union (l ++ p :: r) = p.mask ||| union (l ++ r) := by
  induction l with
  | nil => exact ⟨h.2,h.1,rfl⟩
  | cons q l ih =>
    obtain ⟨hq,hr⟩ := h
    obtain ⟨hs,hp,he⟩ := ih hr
    simp only [List.cons_append,Separate,union]
    change q.mask &&& union (l ++ p :: r) = 0 at hq
    rw [he] at hq ⊢
    have hd := disjoint_remove _ _ _ hq hp
    exact ⟨⟨hd.1,hs⟩,hd.2,by rw [← BitVec.or_assoc, BitVec.or_comm q.mask p.mask, BitVec.or_assoc]⟩

def pivot (t : Mask) := ((List.range 32).find? (fun i => t.getLsbD i)).getD 0

/-- True certifies rejection. Exhaustion of search depth or an empty remainder cannot certify it. -/
def rejects : Nat → Mask → Nat → Nat → Bool
  | 0, _, _, _ => false
  | fuel+1, t, z, v =>
    let i := pivot t
    t.getLsbD i && catalog.all (fun p =>
      if p.mask.getLsbD i && (p.mask &&& t == p.mask) && decide (p.f ≤ z ∧ p.r ≤ v)
      then rejects fuel (t ^^^ p.mask) (z-p.f) (v-p.r) else true)

theorem rejects_sound (fuel : Nat) (ps : List Profile)
    (members : ∀ p ∈ ps, p ∈ catalog) (sep : Separate ps) (z v : Nat)
    (hf : sumF ps ≤ z) (hr : sumR ps ≤ v) : rejects fuel (union ps) z v ≠ true := by
  induction fuel generalizing ps z v with
  | zero => simp [rejects]
  | succ fuel ih =>
    intro h
    simp only [rejects, Bool.and_eq_true, List.all_eq_true] at h
    obtain ⟨p,hp,hbit⟩ := bit_member h.1
    have branch := h.2 p (members p hp)
    obtain ⟨l,r,rfl⟩ := List.append_of_mem hp
    obtain ⟨sepr,disj,un⟩ := remove_one l p r sep
    have fsplit : sumF (l ++ p :: r) = p.f + sumF (l ++ r) := by simp [sumF]; omega
    have rsplit : sumR (l ++ p :: r) = p.r + sumR (l ++ r) := by simp [sumR]; omega
    have fits : p.mask &&& union (l ++ p :: r) = p.mask := by rw [un]; exact (remove_bits _ _ disj).1
    have diff : union (l ++ p :: r) ^^^ p.mask = union (l ++ r) := by rw [un]; exact (remove_bits _ _ disj).2
    have prices : p.f ≤ z ∧ p.r ≤ v := by omega
    simp only [hbit,fits,beq_self_eq_true,decide_eq_true prices,Bool.and_self,ite_true,diff] at branch
    apply ih (l ++ r) (fun q hq => members q (by
      simp only [List.mem_append,List.mem_cons] at hq ⊢; tauto)) sepr (z-p.f) (v-p.r)
      (by omega) (by omega) branch

end ZiminF35.L2
