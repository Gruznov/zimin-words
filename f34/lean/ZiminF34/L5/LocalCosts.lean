import ZiminF34.L5.Capacity

set_option maxRecDepth 8192

namespace ZiminF34.L5
open L2 L3

/-- Recover any suffix before a step at its actual positions. -/
theorem before_layout {rs : List Run} {t : Step} {tail : List Run}
    (ht : t ∈ steps rs) (hs : tail <:+ t.before) :
    ∃ pre post, rs = pre ++ tail ++ post ∧ t.runId = pre.length + tail.length := by
  obtain ⟨index,before,_,_⟩ := step_state ht
  have suf := hs.trans (before ▸ (longest_spec (rs.take t.runId)).1)
  obtain ⟨pre,pr⟩ := suf
  have len := congrArg List.length pr
  have bound := (List.getElem?_eq_some_iff.mp index).1
  simp [Nat.min_eq_left (Nat.le_of_lt bound)] at len
  exact ⟨pre,rs.drop t.runId,by rw [pr,List.take_append_drop],by omega⟩

theorem entry_slack {w k} (hk : k ∈ chains w 3)
    (dest : destination w (k,.entry) = .inl (.slack k.pieceId (k.first-2))) :
    ∃ t, (seqAt w k)[k.first-2]? = some t ∧ t.transition = .newLetter ∧
      t.before.length = 2 ∧ slack t = 2 - (endWidth w (k,.entry) : Int) := by
  obtain ⟨t,u,ht,hu,ue,ul,T⟩ := entry_steps hk
  rcases T with ⟨te,tl⟩|r
  · have a := new_step_table (List.mem_of_getElem? ht) (.inr te)
    obtain ⟨v,z,h,sl⟩ : ∃ v z, t.before = [v,z] ∧ slack t = 2 - (z.size : Int) := by
      rcases a with ⟨e,_⟩|⟨_,e,_⟩|H|⟨_,_,_,e,_⟩
      · simp [e] at tl
      · simp [e] at tl
      · exact H
      · simp [e] at tl
    obtain ⟨pre,post,rs,pos⟩ := before_layout (List.mem_of_getElem? ht)
      (tail := [v,z]) (by rw [h])
    have ix := step_index ht
    have B := source_bounds hk
    have idx : k.first-3 = pre.length+1 := by simp at pos; omega
    refine ⟨t,ht,te,tl,?_⟩
    simp [endWidth,markedRun,markedIndex,rs,idx,sl,List.append_assoc,List.getElem?_append_right]
  · simp [destination,ht,r] at dest

/-- The extra allowance in the first payment can be reduced from four to three
when its physical old run has width one at a four-run entrance. -/
theorem one_strict {w k g} (hw : Free 3 w) (hk : k ∈ chains w 1)
    (hg : g ∈ members w k) (ig : g.runId = k.first)
    (entry : pay g ≤ width (key g) 0 + 3) : 1 ≤ deltaOne w k := by
  classical
  have base : chainPay w k ≤ (∑ m ∈ used w k, multiplicity w k m * width m 0) + 3 := by
    have le (a) (ha : a ∈ members w k) : pay a ≤ width (key a) 0 + if a=g then 3 else 0 := by
      by_cases e : a = g
      · simpa [e] using entry
      · have diff : a.runId ≠ a.chain.first := by
          intro h
          apply e
          apply eq_at_index (mem_members.mp ha).1 (mem_members.mp hg).1
            ((mem_members.mp ha).2.trans (mem_members.mp hg).2.symm)
          rw [(mem_members.mp ha).2] at h; omega
        have eq := (price_one (mem_members.mp ha).1 ((member_rank ha).trans (chain_data hk).1)).2.2.2 diff
        simp [e,eq]
    have sum := Finset.sum_le_sum le
    rw [Finset.sum_add_distrib,Finset.sum_ite_eq',if_pos hg,group_const (members w k) (fun m => width m 0)] at sum
    exact sum
  have gm : key g ∈ used w k := Finset.mem_image_of_mem _ hg
  have pos (m) (hm : m ∈ used w k) : 0 ≤ rhoOne w k m := (by decide : (0:Int) ≤ 2).trans (rho_one_low hw hk hm)
  have saving : 4 ≤ ∑ m ∈ used w k, rhoOne w k m := by
    by_cases h : multiplicity w k (key g) ≤ 1
    · have lo := (price_one (mem_members.mp hg).1 ((member_rank hg).trans (chain_data hk).1)).1.1
      have e := mul_le_mul_of_nonneg_right h (show 0 ≤ width (key g) 0 by omega)
      have := Finset.single_le_sum pos gm
      dsimp only [rhoOne,beta] at this ⊢
      omega
    · obtain ⟨d,hd,_,di⟩ := entry_repeat hw hk hg ig (by omega)
      have hi := (L4.member_interval hd).2
      obtain ⟨b,hb,bi⟩ := member_at hk (i := k.first+1) (by omega) (by omega)
      have bm : key b ∈ used w k := Finset.mem_image_of_mem _ hb
      have ne := different_keys hw hk hg hb (by omega) (by omega)
      have sub : {key g, key b} ⊆ used w k := by
        intro m hm
        simp only [Finset.mem_insert,Finset.mem_singleton] at hm
        rcases hm with rfl | rfl <;> assumption
      have S := Finset.sum_le_sum_of_subset_of_nonneg sub (fun m hm _ => pos m hm)
      simp [ne] at S
      have := rho_one_low hw hk gm
      have := rho_one_low hw hk bm
      omega
  simp only [rhoOne,Finset.sum_sub_distrib] at saving
  dsimp only [deltaOne]; omega

end ZiminF34.L5

namespace ZiminF34.L5
open L2 L3

theorem short_read {w a} (ha : a ∈ shortEnds w) :
    (markedRun w a).map (fun r : Run => r.size) = some 1 := by
  have h := (Finset.mem_filter.mp ha).2
  cases eq : markedRun w a with
  | none => simp [endWidth,eq] at h
  | some r => simpa [endWidth,eq] using h

theorem one_short_old {w k} (hw : Free 3 w) (hk : k ∈ chains w 1)
    (narrow : ((L4.runsAt w k)[k.first-2]?).map (fun r : Run => r.size) = some 1) :
    1 ≤ deltaOne w k := by
  obtain ⟨g,hg,ig⟩ := entry_exists hk
  apply one_strict hw hk hg ig
  obtain ⟨o⟩ := scan_origin (mem_members.mp hg).1
  obtain ⟨v,hv⟩ := List.length_eq_one_iff.mp ((member_rank hg).trans (chain_data hk).1)
  have pc := o.piece_at
  rw [← (chain_fields o).1,(mem_members.mp hg).2] at pc
  have idx : k.first = o.pre.length+2 := by have H := o.run_id; simp [hv] at H; omega
  have old : o.old.size = 1 := by
    simpa [L4.runsAt,pc,idx,o.layout,hv,List.getElem?_append_right] using narrow
  obtain ⟨pre,pr⟩ := o.suffix
  have len := o.before_eq ▸ longest_length_le_four _
  rw [← pr,hv] at len
  match pre with
  | [] | [_] | [_,_] =>
    simp [pay,width,key,hv,← pr,phi,credit,block,old] <;> omega
  | _ :: _ :: _ :: _ => simp at len

/-- At the final run of a piece, identify the exact two summands in its
potential, without assuming that either marked run is short. -/
theorem terminal_formula {w k J} (hk : k ∈ chains w 3)
    (pc : (pieces w)[k.pieceId]? = some J) (fin : (L4.runsAt w k).length = k.last+1) :
    finalPhi w J = 4 - (endWidth w (k,.exit) : Int) -
      ((((L4.runsAt w k)[k.last]?).map (fun r : Run => r.size)).getD 0 : Int) := by
  have B := source_bounds hk
  obtain ⟨a,ha,ix⟩ := member_at hk (i := k.last) B.2.1 (by rfl)
  obtain ⟨o⟩ := scan_origin (mem_members.mp ha).1
  have eq := o.piece_at
  rw [← (chain_fields o).1,(mem_members.mp ha).2,pc] at eq
  have same := Option.some.inj eq
  have rank := (member_rank ha).trans (chain_data hk).1
  obtain ⟨b,c,d,mid⟩ : ∃ b c d, a.internal = [b,c,d] := by
    match h : a.internal with
    | [b,c,d] => exact ⟨b,c,d,rfl⟩
    | [] | [_] | [_,_] | _ :: _ :: _ :: _ :: _ => simp [h] at rank
  have idx : k.last = o.pre.length+4 := by have := o.run_id; omega
  have runs : L4.runsAt w k = o.pre ++ o.old :: b :: c :: d :: o.closing :: o.post := by
    simp [L4.runsAt,pc,same,o.layout,mid]
  have next := state_after _ _ (List.mem_of_getElem? o.step_at)
  change a.internal ++ [o.closing] = longest ((pieceRuns w o.piece).take (a.runId+1)) at next
  have length : (pieceRuns w o.piece).length = a.runId+1 := by simpa [L4.runsAt,pc,same,ix] using fin
  rw [← length,List.take_length] at next
  simp [finalPhi,same,← next,mid,phi,endWidth,markedRun,markedIndex,runs,idx,
    show o.pre.length+4-1 = o.pre.length+3 by omega,List.getElem?_append_right]

theorem terminal_cost {w k} (hk : k ∈ chains w 3) (ha : (k,Side.exit) ∈ shortEnds w)
    (fin : (L4.runsAt w k).length = k.last+1) {J} (pc : (pieces w)[k.pieceId]? = some J) :
    1 ≤ finalPhi w J := by
  obtain ⟨r,rr⟩ := interval_read hk (le_refl k.last)
  have size := piece_run_short (List.mem_of_getElem? pc) (r := r)
    (by simpa [L4.runsAt,pc] using List.mem_of_getElem? rr)
  have endOne := (Finset.mem_filter.mp ha).2
  have formula := terminal_formula hk pc fin
  simp [rr,endOne] at formula
  omega

end ZiminF34.L5
