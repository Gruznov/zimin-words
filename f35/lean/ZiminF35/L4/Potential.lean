import ZiminF35.L3.Final

namespace ZiminF35.L4
open L3

def phi : List Run → Int
  | [] => 10
  | [v] => 10 - (v.size : Int)
  | [_,v] => 8 - (v.size : Int)
  | [_,_,v] => 6 - (v.size : Int)
  | [_,_,u,v] => 6 - (u.size : Int) - v.size
  | [_,_,t,u,v] => 6 - (t.size : Int) - u.size - v.size
  | _ => 0

def credit : List Run → Int
  | [_] => 8
  | [_,_] => 6
  | [_,_,v] => 6 - (v.size : Int)
  | [_,_,u,v] => 6 - (u.size : Int) - v.size
  | _ => 0

def pay (a : Charge) : Int := credit a.internal - phi a.before

def afterState (s : Step) : List Run :=
  match s.transition with
  | .ret _ mid => mid ++ [s.closing]
  | _ => s.before ++ [s.closing]

def slack (s : Step) : Int :=
  match s.transition with
  | .ret .. => 0
  | _ => phi s.before - phi (afterState s) - (s.closing.size : Int)

def net (s : Step) : Int := (s.closing.size : Int) - phi s.before + phi (afterState s)

def finalPhi (w : List Letter) (J : Span) := phi (longest (pieceRuns w J))
def pieceSlack (w : List Letter) (J : Span) := ((steps (pieceRuns w J)).map slack).sum

theorem phi_nonneg (rs : List Run) (h : ∀ r ∈ rs, r.size ≤ 2) : 0 ≤ phi rs := by
  match rs with
  | [] => decide
  | [x] | [x,y] | [x,y,z] | [x,y,z,t] | [x,y,z,t,v] => simp_all [phi]; omega
  | _ :: _ :: _ :: _ :: _ :: _ :: _ => rfl

theorem credit_eq (mid : List Run) (r : Run) (hl : 1 ≤ mid.length ∧ mid.length ≤ 4) :
    credit mid = (r.size : Int) + phi (mid ++ [r]) := by
  match mid with
  | [] | _ :: _ :: _ :: _ :: _ :: _ => simp at hl
  | [_] | [_,_] | [_,_,_] | [_,_,_,_] => simp [credit,phi]

theorem state_after (rs : List Run) (s : Step) (hs : s ∈ steps rs) :
    afterState s = longest (rs.take (s.runId+1)) := by
  obtain ⟨hit,hb,_,h⟩ := step_state hs
  obtain ⟨hi,he⟩ := List.getElem?_eq_some_iff.mp hit
  rw [List.take_succ_eq_append_getElem hi, he]
  cases hr : s.transition with
  | first =>
    rw [hr] at h
    simpa [afterState,hr,h.2.1] using h.2.2.symm
  | newLetter =>
    rw [hr] at h
    simpa [afterState, hr] using h.2.2.symm
  | ret old mid =>
    rw [hr] at h
    simpa [afterState, hr] using h.2.2.symm

theorem nonreturn_slack {w : List Letter} {J : Span} (hj : J ∈ pieces w)
    {s : Step} (hs : s ∈ steps (pieceRuns w J)) : 0 ≤ slack s := by
  let rs := pieceRuns w J
  obtain ⟨hclose,hb,_,ht⟩ := step_state hs
  have hc := piece_run_short hj (List.mem_of_getElem? hclose)
  have short (r : Run) (hr : r ∈ s.before) : r.size ≤ 2 := by
    rw [hb] at hr
    exact (piece_run_short hj (List.mem_of_mem_take ((longest_spec _).1.sublist.subset hr))).2
  have ha := state_after rs s hs
  have len : (afterState s).length ≤ 5 := ha ▸ longest_length_le_five _
  cases he : s.transition with
  | ret old mid => simp [slack, he]
  | first | newLetter =>
    simp [slack,he,afterState] at len ⊢
    match eb : s.before with
    | [] => simp [phi]
    | [a] => have hu := short a (by simp [eb]); simp [phi]; omega
    | [a,b] => have hu := short b (by simp [eb]); simp [phi]; omega
    | [a,b,c] => simp [phi]
    | [a,b,c,d] => simp [phi]
    | a :: b :: c :: d :: e :: rest => simp [eb] at len

theorem local_account {w : List Letter} {J : Span} (hj : J ∈ pieces w)
    {s : Step} (hs : s ∈ steps (pieceRuns w J)) (pid : Nat) (all : List Step) :
    net s = ((s.charge pid all).map pay).getD 0 - slack s := by
  cases h : s.transition with
  | first | newLetter => simp [net,slack,Step.charge,h]; omega
  | ret old mid =>
    obtain ⟨idx,hi,ej⟩ := List.mem_iff_getElem.mp hj
    have ij : (pieces w)[idx]? = some J := by simpa [← ej] using List.getElem?_eq_getElem hi
    obtain ⟨a,ha,_,_,_,hm,_⟩ := every_return_charged ij hs h
    obtain ⟨o⟩ := scan_origin ha
    have hl := o.rank_bounds
    rw [hm] at hl
    have e := credit_eq mid s.closing hl
    simp [net, slack, afterState, pay, Step.charge, h]
    omega

end ZiminF35.L4
