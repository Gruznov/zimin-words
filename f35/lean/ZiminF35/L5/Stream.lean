import ZiminF35.L5.Reading
import ZiminF35.L5.Address

namespace ZiminF35.L5
open L3 L4

private def emptyMark : Mark := ⟨0,[]⟩
def model (ms : List Mark) : L2.Chain :=
  let u := address (ms.headD emptyMark)
  ⟨u.1,u.2.1,u.2.2.1,ms.map fun m => (address m).2.2.2⟩
def physical (w k) := model (marksIn w k)

def Adjacent (a b : Mark) := (address b).1=(address a).1+1 ∧
  (address b).2.1=(address a).2.2.1 ∧ (address b).2.2.1=(address a).2.2.2

theorem adjacent_marks {w k} (hk : k ∈ chains w 3) : (marksIn w k).Chain' Adjacent := by
  apply List.chain'_iff_forall_rel_of_append_cons_cons.mpr
  intro a b p s eq
  have atA : (marksIn w k)[p.length]?=some a := by rw [eq]; simp
  have atB : (marksIn w k)[p.length+1]?=some b := by rw [eq,List.getElem?_append_right (by omega)]; simp
  obtain ⟨ia,ea⟩ := List.getElem?_eq_some_iff.mp atA
  obtain ⟨ib,eb⟩ := List.getElem?_eq_some_iff.mp atB
  rw [← ea,← eb,mark_at,mark_at]
  have A := read_at hk (by simpa using ia); have B := read_at hk (by simpa using ib)
  have ix : (read w k (p.length+1)).runId=(read w k p.length).runId+1 := by omega
  obtain ⟨x,y⟩ := adjacent_widths A.1 B.1 (chain_data hk).1 ix
  exact ⟨next_phase A.1 B.1 (chain_data hk).1 ix,congrArg (· == (2:Int)) x,congrArg (· == (2:Int)) y⟩

theorem model_labels {ms : List Mark} (h : ms.Chain' Adjacent) : (model ms).labels=ms.map code := by
  cases ms with
  | nil => rfl
  | cons a xs =>
    induction xs generalizing a with
    | nil => rfl
    | cons b xs ih =>
      obtain ⟨⟨ph,x,y⟩,chain⟩ := List.chain'_cons.mp h
      have E := ih b chain
      change L2.labels (address b).1 (address b).2.1 (address b).2.2.1 _ = _ at E
      change code a :: L2.labels ((address a).1+1) (address a).2.2.1 (address a).2.2.2 _ = _
      rw [← ph,← x,← y]; exact congrArg (List.cons (code a)) E

theorem physical_labels {w k} (hk : k ∈ chains w 3) : (physical w k).labels=(marksIn w k).map code := model_labels (adjacent_marks hk)

private theorem spaced_from (all : List Nat) (dist : ∀ i j (hi : i<all.length) (hj : j<all.length), i<j → all[i]=all[j] → j=i+4)
    (pre todo : List Nat) (eq : all=pre++todo) : L2.Spaced pre.reverse todo := by
  induction todo generalizing pre with
  | nil => trivial
  | cons x xs ih =>
    constructor
    · intro d atD
      have hd := (List.getElem?_eq_some_iff.mp atD).1
      rw [List.length_reverse] at hd
      let i := pre.length-1-d
      have iP : i<pre.length := by dsimp [i]; omega
      have left : all[i]? = some x := by
        rw [eq,List.getElem?_append_left iP]; rwa [List.getElem?_reverse' (j:=i) (by dsimp [i]; omega)] at atD
      have right : all[pre.length]? = some x := by rw [eq]; simp
      obtain ⟨hi,ai⟩ := List.getElem?_eq_some_iff.mp left
      obtain ⟨hj,aj⟩ := List.getElem?_eq_some_iff.mp right
      have E := dist _ _ hi hj iP (ai.trans aj.symm)
      dsimp [i] at E; omega
    · simpa using ih (pre++[x]) (by simp [eq,List.append_assoc])

theorem physical_spaced {w k} (hw : Free 3 w) (hk : k ∈ chains w 3) : L2.Spaced [] (physical w k).labels := by
  rw [physical_labels hk]
  apply spaced_from _ _ [] _ rfl
  intro i j hi hj lt eq
  simp only [List.nil_append,List.length_map,marksIn_length] at hi hj
  simp only [List.nil_append,List.getElem_map,mark_at] at eq
  have A := read_at hk hi; have B := read_at hk hj
  have HA := mem_members.mp A.1; have HB := mem_members.mp B.1
  have legal {a} (h : a ∈ members w k) := used_legal hk (Finset.mem_image_of_mem key h)
  have ke := code_unique (legal A.1) (legal B.1) (chain_order HB.1 HA.1 (HA.2.trans HB.2.symm)) eq
  have ra := (member_rank A.1).trans (chain_data hk).1
  rcases key_repeat hw HA.1 HB.1 ke with e|⟨_,e|e⟩
  · have := congrArg Charge.runId e; omega
  · omega
  · have rb := (member_rank B.1).trans (chain_data hk).1; omega

theorem physical_legal {w k} (hw : Free 3 w) (hk : k ∈ chains w 3) (upper : countSteps k ≤ 16) : (physical w k).Legal := by
  have B := chain_bounds hk
  refine ⟨?_,?_,physical_spaced hw hk⟩ <;> simp [physical,model,countSteps] at upper ⊢ <;> omega

end ZiminF35.L5
