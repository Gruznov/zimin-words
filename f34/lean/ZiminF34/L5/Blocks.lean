import ZiminF34.L5.Widths
import ZiminF34.L5.Address
import ZiminF34.L5.Cube

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

def blockLetters (w : List Letter) (k : ChainId) := List.ofFn (fun r : Fin 4 => letter w k (1+r.val))
def blockFun (w : List Letter) (k : ChainId) (j : Nat) : WidthFn := fun c =>
  x w k (8*j + 1 + (blockLetters w k).idxOf c) == 2

def widthOf (b : Bool) : Nat := if b then 2 else 1
def orderMark (σ : List Letter) (c : Letter) (f : WidthFn) : Mark :=
  ⟨c,((σ.rotateLeft (σ.idxOf c)).tail).map (fun d => (d,widthOf (f d)))⟩

theorem letter_period {w k} (hk : k ∈ chains w 3) {m : Nat} (hm : m+4 ≤ L4.nReturns k+3) :
    letter w k (m+4) = letter w k m := by
  have B := source_bounds hk
  let j := k.first+m
  have lo : k.first ≤ j := by dsimp [j]; omega
  have hi : j ≤ k.last := by unfold L4.nReturns at hm; dsimp [j]; omega
  have eq := (read_order_three hk lo hi).2.1.symm
  change atLetter w k (k.first-4+(m+4)) = atLetter w k (k.first-4+m)
  convert eq using 1 <;> congr 1 <;> dsimp [j] <;> omega

theorem letter_residue {w k} (hk : k ∈ chains w 3) (m : Nat) (hm : m ≤ L4.nReturns k+3) :
    letter w k m = letter w k (m % 4) := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    by_cases small : m < 4
    · rw [Nat.mod_eq_of_lt small]
    · have eq := letter_period hk (m := m-4) (by omega)
      have rec := ih (m-4) (by omega) (by omega)
      rw [show m-4+4=m by omega] at eq
      exact eq.trans (rec.trans (congrArg (letter w k) (by omega)))

theorem width_digit {w k} (hk : k ∈ chains w 3) {m : Nat} (hm : m ≤ L4.nReturns k+3) :
    x w k m = 1 ∨ x w k m = 2 := by
  obtain ⟨r,rr⟩ := supporting_run hk hm
  obtain ⟨J,pc,rs⟩ := physical_piece hk
  have mem := List.mem_of_getElem? rr
  change r ∈ L4.runsAt w k at mem
  rw [rs] at mem
  have short := piece_run_short (List.mem_of_getElem? pc) mem
  simp [x,rr]; omega

private theorem index_quad : ∀ a b c d : Letter, [a,b,c,d].Nodup →
    ∀ i : Fin 4, [a,b,c,d].idxOf ([a,b,c,d][i.val]?.getD 0) = i.val := by decide +kernel

theorem block_tuple {w k} (hk : k ∈ chains w 3) :
    (blockLetters w k).Nodup ∧ (blockLetters w k).length = 4 := by
  have B := source_bounds hk
  have h := read_order_three hk (j := k.first) (by rfl) B.2.1
  let l := atLetter w k
  have d : [l (k.first-3),l (k.first-2),l (k.first-1),l k.first].Nodup := by
    rw [← show l (k.first-4) = l k.first from h.2.1]
    simpa [List.nodup_cons,List.mem_cons,ne_comm,and_assoc,and_left_comm,and_comm] using h.1
  have v (i : Nat) : letter w k i = l (k.first-4+i) := rfl
  simp [blockLetters,List.ofFn_succ,v,show k.first-4+1=k.first-3 by omega,
    show k.first-4+2=k.first-2 by omega,show k.first-4+3=k.first-1 by omega,
    show k.first-4+4=k.first by omega,d]

theorem block_decode {w k j} (hw : Free 3 w) (hk : k ∈ chains w 3) (hd : Doubled w k)
    (hj : j < L4.nReturns k / 8) {i : Nat} (lo : 1 ≤ i) (hi : i ≤ 6) :
    widthOf (blockFun w k j (letter w k (8*j+i))) = x w k (8*j+i) := by
  let r := (i-1)%4
  have hr : r < 4 := Nat.mod_lt _ (by decide)
  have letEq : letter w k (8*j+i) = letter w k (1+r) := by
    rw [letter_residue hk (8*j+i) (by omega),letter_residue hk (1+r) (by omega)]
    congr 1; dsimp [r]; omega
  have idx : (blockLetters w k).idxOf (letter w k (1+r)) = r := by
    have nd := (block_tuple hk).1
    let V := blockLetters w k
    have length := (block_tuple hk).2
    have atR : V[r]?.getD 0 = letter w k (1+r) := by
      rcases (show r=0 ∨ r=1 ∨ r=2 ∨ r=3 by omega) with e|e|e|e <;> simp [V,blockLetters,e]
    rw [← atR]
    change V.idxOf _ = r
    match eq : V with
    | [a,b,c,d] =>
      have d' : [a,b,c,d].Nodup := eq ▸ nd
      exact index_quad _ _ _ _ d' ⟨r,hr⟩
    | [] | [_] | [_,_] | [_,_,_] | _ :: _ :: _ :: _ :: _ :: _ => simp [← show V = blockLetters w k from rfl,eq] at length
  have widthEq : x w k (8*j+1+r) = x w k (8*j+i) := by
    by_cases small : i ≤ 4
    · congr 1; dsimp [r]; omega
    · have eql := block_widths hw hk hd (s := i-4) hj (by omega) (by omega)
      convert eql.symm using 1 <;> congr 1 <;> dsimp [r] <;> omega
  rw [letEq]
  simp only [blockFun,idx,widthEq]
  rcases width_digit hk (m := 8*j+i) (by omega) with z|z <;> simp [widthOf,z]

end ZiminF34.L5

namespace ZiminF34.L5
open L2 L3

theorem row_mark {w k i a} (hk : k ∈ chains w 3) (ha : a ∈ members w k)
    (ix : a.runId = k.first+i) :
    let l := letter w k
    let v := x w k
    key a = ⟨l i,[(l (i+1),v (i+1)),(l (i+2),v (i+2)),(l (i+3),v (i+3))]⟩ := by
  obtain ⟨o⟩ := scan_origin (mem_members.mp ha).1
  have rank := (member_rank ha).trans (chain_data hk).1
  obtain ⟨b,c,d,mid⟩ : ∃ b c d, a.internal = [b,c,d] := by
    match h : a.internal with
    | [b,c,d] => exact ⟨b,c,d,rfl⟩
    | [] | [_] | [_,_] | _ :: _ :: _ :: _ :: _ => simp [h] at rank
  have pc := o.piece_at
  rw [← (chain_fields o).1,(mem_members.mp ha).2] at pc
  have idx := o.run_id
  have B := source_bounds hk
  have old := key_outer o
  have shift : k.first-4+i = o.pre.length := by omega
  have shift' (j : Nat) : k.first-4+(i+j) = o.pre.length+j := by omega
  dsimp only
  cases eq : key a with
  | mk outer middle =>
    have outerEq := congrArg Mark.outer eq
    have oe : outer = o.old.letter := outerEq.symm.trans old
    have midEq := congrArg Mark.middle eq
    change a.internal.map block = middle at midEq
    simp [letter,x,runAt,L4.runsAt,pc,o.layout,mid,shift,shift',List.getElem?_append_right,
      oe,← midEq,block]

private theorem read_mark : ∀ a b c d : Letter, [a,b,c,d].Nodup → ∀ f : WidthFn,
    orderMark (cycle [a,b,c,d]) a f =
      ⟨a,[(b,widthOf (f b)),(c,widthOf (f c)),(d,widthOf (f d))]⟩ := by decide +kernel

theorem block_mark {w k b r} (hw : Free 3 w) (hk : k ∈ chains w 3) (hd : Doubled w k)
    (hb : b < L4.nReturns k / 8) (hr : r < 4) :
    markAt w k (8*b+r) = some (orderMark (chainOrder w k) (letter w k r) (blockFun w k b)) := by
  let i := 8*b+r
  have hi : i < L4.nReturns k := by dsimp [i]; omega
  obtain ⟨a,ha,ix⟩ := member_offset hk hi
  have row := row_mark hk ha ix
  have C := chainOrder_eq hk ha
  have distinct := (mem_marks.mp (used_legal hk (Finset.mem_image_of_mem key ha))).2.2
  rw [row] at C distinct
  simp only [Mark.order,Mark.letters,List.map_cons,List.map_nil] at C distinct
  have L : letter w k i = letter w k r := by
    rw [letter_residue hk i (by omega),show i%4=r by dsimp [i]; omega]
  rw [markAt_eq ha ix,C,← L,read_mark _ _ _ _ distinct,row]
  have wd (j : Nat) (lo : 1 ≤ j) (hu : j ≤ 3) :
      widthOf (blockFun w k b (letter w k (i+j))) = x w k (i+j) := by
    have eq : i+j=8*b+(r+j) := by dsimp [i]; omega
    rw [eq]
    exact block_decode hw hk hd hb (by omega) (by omega)
  simp [wd 1 (by decide) (by decide),wd 2 (by decide) (by decide),wd 3 (by decide) (by decide)]

theorem phase_exists {w k} (hk : k ∈ chains w 3) (c : Letter) :
    ∃ r < 4, letter w k r = c := by
  have B := source_bounds hk
  have nd := (read_order_three hk (j := k.first) (by rfl) B.2.1).1
  let l := letter w k
  have E (i : Nat) : l i = atLetter w k (k.first-4+i) := rfl
  have n : [l 0,l 1,l 2,l 3].Nodup := by
    simpa [E,show k.first-4+1=k.first-3 by omega,show k.first-4+2=k.first-2 by omega,
      show k.first-4+3=k.first-1 by omega] using nd
  have all : ∀ a b d e c : Letter, [a,b,d,e].Nodup → c=a ∨ c=b ∨ c=d ∨ c=e := by decide +kernel
  rcases all _ _ _ _ c n with h|h|h|h
  · exact ⟨0,by decide,h.symm⟩
  · exact ⟨1,by decide,h.symm⟩
  · exact ⟨2,by decide,h.symm⟩
  · exact ⟨3,by decide,h.symm⟩

theorem doubled_block_ends {w k b} (hw : Free 3 w) (hk : k ∈ chains w 3) (hd : Doubled w k)
    (hb : b < L4.nReturns k / 8) (r : Nat) (hr : r=1 ∨ r=2) :
    widthOf (blockFun w k b (letter w k r)) = x w k r := by
  have period := letter_residue hk (8*b+r) (by omega)
  have rem : (8*b+r)%4=r := by omega
  rw [rem] at period
  rw [← period,block_decode hw hk hd hb (by omega) (by omega)]
  exact fixed_widths hw hk hd hr rem (by omega)

end ZiminF34.L5
