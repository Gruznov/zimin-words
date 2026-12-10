import ZiminF34.L5.Matching

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

def runAt (w : List Letter) (k : ChainId) (m : Nat) := (L4.runsAt w k)[k.first-4+m]?
def x (w : List Letter) (k : ChainId) (m : Nat) := ((runAt w k m).map (fun r : Run => r.size)).getD 0
def letter (w : List Letter) (k : ChainId) (m : Nat) := ((runAt w k m).map Run.letter).getD 0

theorem supporting_run {w k} (hk : k ∈ chains w 3) {m} (hi : m ≤ L4.nReturns k + 3) :
    ∃ r, runAt w k m = some r := by
  have B := source_bounds hk
  apply interval_read hk
  unfold L4.nReturns at hi
  omega

theorem end_widths {w k} (hk : k ∈ chains w 3) :
    endWidth w (k,.entry) = x w k 1 ∧ endWidth w (k,.exit) = x w k (L4.nReturns k+2) := by
  have B := source_bounds hk
  have i : k.first-4+1 = k.first-3 := by omega
  have j : k.first-4+(L4.nReturns k+2) = k.last-1 := by unfold L4.nReturns; omega
  simp [endWidth,markedRun,markedIndex,x,runAt,i,j]

/-- The window and the entire supporting list come from the same real charge. -/
theorem row_widths {w k a i} (hk : k ∈ chains w 3) (ha : a ∈ members w k)
    (ix : a.runId = k.first+i) :
    ∀ t < 3, width (key a) t = (x w k (i+1+t) : Int) := by
  obtain ⟨o⟩ := scan_origin (mem_members.mp ha).1
  have rank := (member_rank ha).trans (chain_data hk).1
  obtain ⟨b,c,d,mid⟩ : ∃ b c d, a.internal = [b,c,d] := by
    match h : a.internal with
    | [b,c,d] => exact ⟨b,c,d,rfl⟩
    | [] | [_] | [_,_] | _ :: _ :: _ :: _ :: _ => simp [h] at rank
  have pc := o.piece_at
  rw [← (chain_fields o).1,(mem_members.mp ha).2] at pc
  have L : L4.runsAt w k = o.pre ++ o.old :: b :: c :: d :: o.closing :: o.post := by
    simp [L4.runsAt,pc,o.layout,mid]
  have h := o.run_id
  have B := source_bounds hk
  intro t ht
  have pos : k.first-4+(i+1+t) = o.pre.length+(1+t) := by omega
  rcases (show t=0 ∨ t=1 ∨ t=2 by omega) with rfl | rfl | rfl <;>
    simp [width,key,mid,block,x,runAt,pos,L,List.getElem?_append_right]

theorem same_widths {w k i j} (hk : k ∈ chains w 3) (hi : i < L4.nReturns k)
    (hj : j < L4.nReturns k) (hm : markAt w k i = markAt w k j) {t : Nat} (ht : t < 3) :
    x w k (i+1+t) = x w k (j+1+t) := by
  obtain ⟨a,ha,ia⟩ := member_offset hk hi
  obtain ⟨b,hb,ib⟩ := member_offset hk hj
  rw [markAt_eq ha ia,markAt_eq hb ib] at hm
  have e : width (key a) t = width (key b) t := congrArg (width · t) (Option.some.inj hm)
  rw [row_widths hk ha ia t ht,row_widths hk hb ib t ht] at e
  exact_mod_cast e

theorem block_widths {w k} (hw : Free 3 w) (hk : k ∈ chains w 3) (hd : Doubled w k)
    {b s : Nat} (hb : b < L4.nReturns k / 8) (lo : 1 ≤ s) (hi : s ≤ 6) :
    x w k (8*b+s+4) = x w k (8*b+s) := by
  let r := min 3 (s-1)
  let t := s-1-r
  have h : r < 4 ∧ t < 3 ∧ r+1+t = s := by dsimp [t,r]; omega
  have i : 8*b+r < L4.nReturns k := by omega
  obtain ⟨j,eq⟩ := physical_pairs hw hk hd h.1 b i
  have z := (same_widths hk i j eq h.2.1).symm
  convert z using 1 <;> congr 1 <;> omega

/-- Two links per block propagate a single residue through arbitrarily many blocks. -/
theorem propagate {v : Nat → Nat} {B r : Nat}
    (link : ∀ b < B, v (8*b+r+4) = v (8*b+r) ∧ v (8*b+r+8) = v (8*b+r+4)) :
    ∀ j ≤ 2*B, v (4*j+r) = v r := by
  intro j
  induction j with
  | zero => simp
  | succ j ih =>
    intro bound
    have H := link (j/2) (by omega)
    rw [← ih (by omega : j ≤ 2*B)]
    rcases (show j%2=0 ∨ j%2=1 by omega) with e | e
    · convert H.1 using 1 <;> congr 1 <;> omega
    · convert H.2 using 1 <;> congr 1 <;> omega

theorem fixed_widths {w k} (hw : Free 3 w) (hk : k ∈ chains w 3) (hd : Doubled w k)
    {r m : Nat} (hr : r = 1 ∨ r = 2) (hm : m % 4 = r) (bound : m ≤ L4.nReturns k + r) :
    x w k m = x w k r := by
  have dv := eight_dvd hw hk hd
  obtain ⟨B,hB⟩ := dv
  have eq := propagate (v := x w k) (B := B) (r := r) (by
    intro b hb
    have bnd : b < L4.nReturns k / 8 := by omega
    refine ⟨block_widths hw hk hd bnd (by omega) (by omega),?_⟩
    have h := block_widths hw hk hd (s := r+4) bnd (by omega) (by omega)
    convert h using 1 <;> congr 1 <;> omega) (m/4) (by omega)
  convert eq using 1 <;> congr 1 <;> omega

theorem doubled_ends {w k} (hw : Free 3 w) (hk : k ∈ chains w 3) (hd : Doubled w k) :
    endWidth w (k,.entry) = x w k 1 ∧ endWidth w (k,.exit) = x w k 2 := by
  obtain ⟨B,hB⟩ := eight_dvd hw hk hd
  exact ⟨(end_widths hk).1,(end_widths hk).2.trans
    (fixed_widths hw hk hd (.inr rfl) (by omega) (by omega))⟩

end ZiminF34.L5
