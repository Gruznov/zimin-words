import ZiminF35.L2.Model

/-! A statement in terms of consecutive length triples, distances in the input,
and sums over the set of distinct labels. No queue or search certificate occurs
in this interface. History indices count backwards, so index 3 means distance 4. -/
namespace ZiminF35.L2

def labels (p : Fin 4) (a b : Bool) : List Bool → List Nat
  | [] => []
  | c :: cs => label p a b c :: labels (p+1) b c cs

def Chain.labels (c : Chain) := L2.labels c.phase c.first c.second c.rest

def Spaced (past : List Nat) : List Nat → Prop
  | [] => True
  | k :: ks => (∀ j, past[j]? = some k → j = 3) ∧ Spaced (k :: past) ks

def Chain.Legal (c : Chain) := 1 ≤ c.rest.length ∧ c.rest.length ≤ 16 ∧ Spaced [] c.labels

def bits : List Nat → Mask
  | [] => 0
  | k :: ks => bit k ||| bits ks

def reversedTriple (u : Nat) := 4 * (u % 2) + 2 * ((u/2) % 2) + u / 4
def weightF (k : Nat) := 8 * middle k + gamma (k / 4)
def weightR (k : Nat) := 8 * middle k + gamma (reversedTriple (k / 4))
def weightSum (w : Nat → Nat) (hist : List Nat) := ∑ k ∈ hist.toFinset, w k
def midSum (hist : List Nat) := (hist.map middle).sum

def Chain.direct (c : Chain) : Profile :=
  let ks := c.labels
  ⟨bits ks, weightSum weightF ks - 4 * (lengthOf c.first + midSum ks),
    weightSum weightR ks - 4 * (lengthOf (c.rest.getLastD c.second) + midSum ks)⟩

private theorem label_bounds (p : Fin 4) (a b c : Bool) :
    label p a b c < 32 ∧ label p a b c / 4 = triple a b c ∧
    reversedTriple (triple a b c) = triple c b a := by
  obtain ⟨p,h⟩ := p
  cases a <;> cases b <;> cases c <;> simp [label,triple,reversedTriple] <;> omega

private theorem bits_test (hist : List Nat) {k : Nat} (hk : k < 32) :
    (bits hist).getLsbD k = true ↔ k ∈ hist := by
  induction hist with
  | nil => simp [bits]
  | cons j js ih =>
    simp [bits,bit,BitVec.getLsbD_or,ih,hk]
    have hh : (bits js)[k] = true ↔ k ∈ js := by simpa [hk] using ih
    rw [hh, show (j ≤ k ∧ k - j = 0) ↔ k = j by omega]

private theorem bits_insert (hist : List Nat) {k : Nat} (hk : k ∈ hist) :
    bit k ||| bits hist = bits hist := by
  induction hist with
  | nil => simp at hk
  | cons j js ih =>
    rcases List.mem_cons.mp hk with rfl | h
    · simp [bits, ← BitVec.or_assoc]
    · have h' := ih h
      simp only [bits]
      rw [← BitVec.or_assoc, BitVec.or_comm (bit k) (bit j), BitVec.or_assoc, h']

private def Waiting (o : Option Nat) (i : Nat) (hist : List Nat) : Prop :=
  ∀ k, o = some k ↔ hist[i]? = some k ∧ k ∉ hist.drop (i+1)

private structure Agrees (s : State) (hist : List Nat) : Prop where
  mask : s.mask = bits hist
  wf : s.weightsF = weightSum weightF hist
  wr : s.weightsR = weightSum weightR hist
  mid : s.middles = midSum hist
  w0 : Waiting s.queue.q0 3 hist
  w1 : Waiting s.queue.q1 2 hist
  w2 : Waiting s.queue.q2 1 hist
  w3 : Waiting s.queue.q3 0 hist

private theorem initial_agrees (p : Fin 4) (a b : Bool) : Agrees (initial p a b) [] := by
  constructor <;> simp [initial, bits, weightSum, midSum, Waiting]

private theorem wait_shift {o i hist} (w : Waiting o i hist) (k : Nat) :
    Waiting o (i+1) (k::hist) := by simpa [Waiting] using w

private theorem step_agrees (s : State) (hist : List Nat) (hs : Agrees s hist) (c : Bool)
    (legal : ∀ j, hist[j]? = some (label s.phase s.a s.b c) → j = 3) :
    ∃ t, next s c = some t ∧ Agrees t (label s.phase s.a s.b c :: hist) ∧
      t.phase = s.phase+1 ∧ t.a = s.b ∧ t.b = c := by
  let k := label s.phase s.a s.b c
  obtain ⟨bound,index,rev⟩ := label_bounds s.phase s.a s.b c
  have mid := middle_label s.phase s.a s.b c
  have mem := (bits_test hist bound)
  rw [← hs.mask] at mem
  by_cases h : k ∈ hist
  · have seen := mem.mpr h
    obtain ⟨j,hj⟩ := List.mem_iff_getElem?.mp h
    have old : s.queue.q0 = some k := (hs.w0 k).mpr ⟨by simpa [← legal j hj] using hj, by
      intro hx
      obtain ⟨i,hi⟩ := List.mem_iff_getElem?.mp hx
      rw [List.getElem?_drop] at hi
      have := legal _ hi
      omega⟩
    dsimp [k] at old h
    simp only [next,seen,old,↓reduceIte,Option.some.injEq,exists_eq_left']
    refine ⟨?_,True.intro,True.intro,True.intro⟩
    constructor
    · simpa only [bits,bits_insert hist h] using hs.mask
    · simpa [weightSum,Finset.insert_eq_of_mem (List.mem_toFinset.mpr h)] using hs.wf
    · simpa [weightSum,Finset.insert_eq_of_mem (List.mem_toFinset.mpr h)] using hs.wr
    · simp [hs.mid,midSum,mid,Nat.add_comm]
    · exact wait_shift hs.w1 k
    · exact wait_shift hs.w2 k
    · exact wait_shift hs.w3 k
    · simp [Waiting,Queue.shift,h]
  · have unseen : s.mask.getLsbD k = false := Bool.eq_false_iff.mpr (fun x => h (mem.mp x))
    dsimp [k] at unseen
    simp only [next,unseen,Bool.false_eq_true,↓reduceIte,Option.some.injEq,exists_eq_left']
    refine ⟨?_,True.intro,True.intro,True.intro⟩
    constructor
    · simp [bits,hs.mask,BitVec.or_comm]
    · simp [hs.wf,weightSum,weightF,k,mid,index,Finset.sum_insert (by simpa [k] using h : k ∉ hist.toFinset),Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
    · simp [hs.wr,weightSum,weightR,k,mid,index,rev,Finset.sum_insert (by simpa [k] using h : k ∉ hist.toFinset),Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
    · simp [hs.mid,midSum,mid,Nat.add_comm]
    · exact wait_shift hs.w1 k
    · exact wait_shift hs.w2 k
    · exact wait_shift hs.w3 k
    · simpa [Waiting,Queue.shift,k] using (show ∀ j, k = j ↔ k = j ∧ j ∉ hist from
        fun j => ⟨fun e => ⟨e,e ▸ h⟩,And.left⟩)

private theorem agree_walk (xs : List Bool) (s : State) (hist : List Nat) (inv : Agrees s hist)
    (legal : Spaced hist (labels s.phase s.a s.b xs)) :
    ∃ t, walk s xs = some t ∧ Agrees t ((labels s.phase s.a s.b xs).reverse ++ hist) ∧
       t.b = xs.getLastD s.b := by
  induction xs generalizing s hist with
  | nil => exact ⟨s,rfl,inv,rfl⟩
  | cons c cs ih =>
    obtain ⟨now,later⟩ := legal
    obtain ⟨u,hn,hu,hp,ha,hb⟩ := step_agrees s hist inv c now
    obtain ⟨t,hw,ht,last⟩ := ih u _ hu (by simpa only [hp,ha,hb] using later)
    exact ⟨t,by simp [walk,hn,hw],by simpa [labels,hp,ha,hb,List.append_assoc] using ht,
      by simpa only [List.getLastD_cons,hb] using last⟩

private theorem bits_append (xs ys : List Nat) : bits (xs ++ ys) = bits xs ||| bits ys := by
  induction xs with
  | nil => simp [bits]
  | cons k ks ih => simp only [List.cons_append,bits,ih,BitVec.or_assoc]

private theorem bits_reverse (xs : List Nat) : bits xs.reverse = bits xs := by
  induction xs with
  | nil => rfl
  | cons k ks ih => simp [bits,bits_append,ih,BitVec.or_comm]

/-- Every length sequence satisfying the distance rule is accepted, with precisely
the distinct-label mask and costs specified by the two directional formulas. -/
theorem reference_agreement (c : Chain) (h : c.Legal) :
    c.Admissible ∧ c.profile = c.direct ∧
    ∃ t, c.run = some t ∧ t.weightsF = weightSum weightF c.labels ∧
      t.weightsR = weightSum weightR c.labels ∧ t.middles = midSum c.labels ∧
      t.b = c.rest.getLastD c.second := by
  obtain ⟨pos,len,legal⟩ := h
  obtain ⟨t,hw,ht,last⟩ := agree_walk c.rest _ [] (initial_agrees c.phase c.first c.second) legal
  change c.run = some t at hw
  change t.b = c.rest.getLastD c.second at last
  change Agrees t (c.labels.reverse ++ []) at ht
  simp only [List.append_nil] at ht
  have mask : t.mask = bits c.labels := ht.mask.trans (bits_reverse _)
  have wf : t.weightsF = weightSum weightF c.labels := by simpa [weightSum] using ht.wf
  have wr : t.weightsR = weightSum weightR c.labels := by simpa [weightSum] using ht.wr
  have mid : t.middles = midSum c.labels := by simpa [midSum, List.map_reverse] using ht.mid
  exact ⟨⟨pos,len,by simp [hw]⟩,by simp [Chain.profile,hw,profile,Chain.direct,
    forwardPay,reversePay,mask,wf,wr,mid,last],t,hw,wf,wr,mid,last⟩

end ZiminF35.L2
