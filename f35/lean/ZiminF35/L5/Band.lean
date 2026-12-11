import ZiminF35.L5.Payment

namespace ZiminF35.L5
open L3 L4

private theorem triple_in_band {w k pid J} (hk : k ∈ chains w 3) (ep : k.pieceId=pid) (hp : (pieces w)[pid]?=some J) {i} (hi : i<countSteps k) :
    let band := rankThreeBand (pieceRuns w J) k.first k.last
    band.length=countSteps k+2 ∧ (read w k i).internal=(band.drop i).take 3 := by
  have A := read_at hk hi
  obtain ⟨o⟩ := scan_origin (mem_members.mp A.1).1
  have ck := (mem_members.mp A.1).2
  have cp := (chain_fields o).1; rw [ck,ep] at cp
  have gp := o.piece_at; rw [← cp,hp] at gp
  have pj := Option.some.inj gp
  have R := (member_rank A.1).trans (chain_data hk).1
  have C := o.maximal_chain; rw [R,ck,← pj] at C
  obtain ⟨_,len,triples⟩ := rank_three_windows C
  obtain ⟨s,v,hs,eq⟩ := triples i hi
  have st := o.step_at; rw [← pj,A.2,hs] at st
  rw [Option.some.inj st] at eq
  exact ⟨len, (Transition.ret.inj eq).2⟩

def widthBit (r : Run) := r.size == 2
private theorem bit_at {a : Charge} {u : Nat} (h : u<a.internal.length) :
    (width (key a) u == 2)=widthBit a.internal[u] := by simp [width,widthBit,key,block,List.getElem?_eq_getElem,h]; omega

/-- The two seeds and the N appended bits are precisely the N+2 strictly
internal widths of the L3 band, with width two encoded by true. -/
theorem physical_band {w k J} (hk : k ∈ chains w 3) (hp : (pieces w)[k.pieceId]?=some J) :
    let c := physical w k
    c.first :: c.second :: c.rest = (rankThreeBand (pieceRuns w J) k.first k.last).map widthBit := by
  let band := rankThreeBand (pieceRuns w J) k.first k.last
  have B := chain_bounds hk
  have pos : 0 < countSteps k := by unfold countSteps; omega
  obtain ⟨len,_⟩ := triple_in_band hk rfl hp pos
  change band.length = _ at len
  have lookup (i u : Nat) (hi : i<countSteps k) (hu : u<3) :
      (width (key (read w k i)) u == 2) = widthBit (band[i+u]'(by omega)) := by
    have E := (triple_in_band hk rfl hp hi).2
    change (read w k i).internal = (band.drop i).take 3 at E
    have R := (member_rank (read_at hk hi).1).trans (chain_data hk).1
    rw [bit_at (by omega)]
    congr 1; simp [E,List.getElem_drop]
  have head : (marksIn w k).head?=some (key (read w k 0)) := by rw [List.head?_eq_getElem?,List.getElem?_eq_getElem (by simpa using pos),mark_at]
  change _ = band.map widthBit
  apply List.ext_getElem
  · simp [physical,model,len,Nat.add_comm]; omega
  · intro j hj hj'
    cases j with
    | zero => simpa [model,physical,head,address] using lookup 0 0 pos (by decide)
    | succ j => cases j with
      | zero => simpa [model,physical,head,address] using lookup 0 1 pos (by decide)
      | succ i =>
        have hi : i<countSteps k := by simp [physical,model] at hj; omega
        simpa [physical,model,address] using lookup i 2 hi (by decide)

/-- Multiplicities are unchanged under the explicit reflection of literal marks. -/
theorem multiplicity_opposite {w k} (hk : k ∈ chains w 3) (m : Mark) :
    multiplicity w.reverse (opposite w k) (reflectMark m)=multiplicity w k m := by
  have count {v h} (H : h ∈ chains v 3) (u : Mark) : multiplicity v h u = ((marksIn v h).count u : Int) := by
    have nd := (charges_nodup H).filter (fun a => decide (key a=u))
    have setEq : ((charges v h).filter (fun a => decide (key a=u))).toFinset = fiber (members v h) u := by
      ext a; simp [fiber,← charges_set H]
    unfold multiplicity; rw [← setEq,List.toFinset_card_of_nodup nd]
    have eq (xs : List Charge) : (xs.filter (fun a => decide (key a=u))).length = (xs.map key).count u := by
      induction xs with
      | nil => rfl
      | cons a xs ih => by_cases e : key a=u <;> simp [e,ih,List.count_cons]
    exact_mod_cast eq (charges v h)
  rw [count (opposite_chain hk),count hk,marks_opposite hk]
  have inj : Function.Injective reflectMark := fun a b e => by simpa using congrArg reflectMark e
  simp [List.count_map_of_injective _ _ inj]

/-- Reversal preserves every strictly internal width of the maximal band. -/
theorem band_reverse {w k J K} (hk : k ∈ chains w 3) (hp : (pieces w)[k.pieceId]?=some J)
    (hq : (pieces w.reverse)[(opposite w k).pieceId]?=some K) :
    let band := rankThreeBand (pieceRuns w J) k.first k.last
    let back := rankThreeBand (pieceRuns w.reverse K) (opposite w k).first (opposite w k).last
    back.map shape = (band.map shape).reverse := by
  obtain ⟨K',h,H⟩ := piece_mirror hp
  change (pieces w.reverse)[(pieces w).length-1-k.pieceId]? = some K at hq
  rw [hq] at h; cases Option.some.inj h
  have B := chain_bounds hk
  have n : runCount w k.pieceId = (pieceRuns w J).length := by simp [runCount,hp]
  have P : 0 < countSteps k := by unfold countSteps; omega
  have A := (triple_in_band hk rfl hp P).1
  have D := (triple_in_band (opposite_chain hk) rfl hq (by rw [opposite_count hk]; exact P)).1
  rw [opposite_count hk] at D
  dsimp only
  apply List.ext_getElem
  · simp [A,D]
  · intro j hj hq'
    rw [List.getElem_reverse]; simp only [List.getElem_map,List.getElem_take,List.getElem_drop,List.length_map,A,rankThreeBand]
    have I : j < countSteps k+2 := by simpa [D] using hj
    let i := k.first-3+(countSteps k+2-1-j)
    let t := (opposite w k).first-3+j
    have E : i+t+1=(pieceRuns w J).length := by dsimp [i,t,opposite,countSteps] at *; omega
    have match' := H.inside i t E (by dsimp [i]; omega) (by dsimp [t,opposite]; omega)
    have LL := H.length_eq
    rw [List.getElem?_eq_getElem (by simp; omega),List.getElem?_eq_getElem (by simp; omega)] at match'
    simp only [rankThreeBand] at A
    simpa only [A,i,t,List.getElem_map] using Option.some.inj match'

end ZiminF35.L5
