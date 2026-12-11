import ZiminF35.L5.Mirror
import ZiminF35.L4.Final

namespace ZiminF35.L5
open L3 L4

def reflectMark (m : Mark) : Mark := ⟨m.outer,m.middle.reverse⟩
@[simp] theorem reflectMark_twice (m : Mark) : reflectMark (reflectMark m) = m := by simp [reflectMark]

def WindowAt (rs : List Run) (j : Nat) (m : Mark) := ∃ pre a b c d e post,
    rs = pre ++ a::b::c::d::e::post ∧ j = pre.length+4 ∧
    Distinct [a,b,c,d] ∧ a.letter=e.letter ∧ m=⟨a.letter,[shape b,shape c,shape d]⟩

theorem window_rank {rs j} : (∃ s, (steps rs)[j]? = some s ∧ s.rank=3) ↔ ∃ m, WindowAt rs j m := by
  constructor
  · rintro ⟨s,h,rank⟩
    obtain ⟨p,a,mid,e,q,layout,idx,len,nd,eq⟩ := (rank_iff_window h (by decide : 0<3)).mp rank
    match mid with
    | [b,c,d] => exact ⟨_,p,a,b,c,d,e,q,layout,idx,nd,eq,rfl⟩
    | [] | [_] | [_,_] | _::_::_::_::_ => simp at len
  · rintro ⟨_,p,a,b,c,d,e,q,rfl,rfl,nd,eq,rfl⟩
    have st := step_at_append (p++[a,b,c,d]) e q
    rw [show (p++[a,b,c,d]).length=p.length+4 by simp] at st
    rw [show p++[a,b,c,d]++e::q=p++a::b::c::d::e::q by simp] at st
    exact ⟨_,st,(rank_iff_window st (by decide)).mpr ⟨p,a,[b,c,d],e,q,rfl,rfl,rfl,nd,eq⟩⟩

theorem window_charge {w pid J j m} (hp : (pieces w)[pid]? = some J) (h : WindowAt (pieceRuns w J) j m) :
    ∃ a ∈ scan w, a.pieceId=pid ∧ a.runId=j ∧ a.internal.length=3 ∧ key a=m := by
  obtain ⟨p,a,b,c,d,e,q,layout,rfl,nd,eq,rfl⟩ := h
  have st := step_at_append (p++[a,b,c,d]) e q
  have C := classify_periodic p (mid:=[b,c,d]) nd eq
  change classify (longest (p++[a,b,c,d])) e.letter = _ at C
  rw [C,show p++[a,b,c,d]++e::q=pieceRuns w J by simpa using layout.symm] at st
  obtain ⟨z,hz,hp,hi,_,hg,_,_,lab⟩ := every_return_charged hp (List.mem_of_getElem? st) (show Transition.ret a [b,c,d] = _ from rfl)
  exact ⟨z,hz,hp,by simpa using hi,by simp [hg],by simp [key,lab,hg,shape,block]⟩

theorem charge_window {w a} (o : ChargeOrigin w a) (hr : a.internal.length=3) : WindowAt (pieceRuns w o.piece) a.runId (key a) := by
  match he : a.internal with
  | [b,c,d] =>
    refine ⟨o.pre,o.old,b,c,d,o.closing,o.post,by simpa [he] using o.layout,by simpa [he] using o.run_id,by simpa [he] using o.distinct,o.letter_eq,?_⟩
    simp [key,o.label_eq,he,shape,block]
  | [] | [_] | [_,_] | _::_::_::_::_ => simp [he] at hr

private theorem at_offset {α β} (pre rest : List α) (f : α → β) (i : Nat) :
    ((pre++rest).map f)[pre.length+i]? = (rest.map f)[i]? := by
  rw [List.map_append,List.getElem?_append_right (by simp)]
  simp

private theorem opposite_layout {xs ys} (H : Mirror xs ys) {pre a b c d e post}
    (layout : xs = pre++a::b::c::d::e::post) :
    ∃ u v x y z t q, ys = u++v::x::y::z::t::q ∧ u.length=post.length ∧
      v.letter=e.letter ∧ shape x=shape d ∧ shape y=shape c ∧ shape z=shape b ∧ t.letter=a.letter := by
  have len := H.length_eq
  rw [layout] at len
  simp only [List.length_append,List.length_cons] at len
  let u := ys.take post.length
  have hu : u.length=post.length := by simp [u]; omega
  have split : ys = u++ys.drop post.length := (List.take_append_drop ..).symm
  have size := List.length_drop (i:=post.length) (l:=ys)
  match eq : ys.drop post.length with
  | v::x::y::z::t::q =>
    rw [eq] at split
    refine ⟨u,v,x,y,z,t,q,split,hu,?_,?_,?_,?_,?_⟩
    · have h := H.letter_at (i:=pre.length+4) (j:=u.length+0) (by simp [layout]; omega)
      rw [layout,split,at_offset,at_offset] at h
      exact Option.some.inj h
    · have h := H.inside (pre.length+3) (u.length+1) (by simp [layout]; omega) (by omega) (by omega)
      rw [layout,split,at_offset,at_offset] at h
      exact Option.some.inj h
    · have h := H.inside (pre.length+2) (u.length+2) (by simp [layout]; omega) (by omega) (by omega)
      rw [layout,split,at_offset,at_offset] at h
      exact Option.some.inj h
    · have h := H.inside (pre.length+1) (u.length+3) (by simp [layout]; omega) (by omega) (by omega)
      rw [layout,split,at_offset,at_offset] at h
      exact Option.some.inj h
    · have h := H.letter_at (i:=pre.length+0) (j:=u.length+4) (by simp [layout]; omega)
      rw [layout,split,at_offset,at_offset] at h
      exact Option.some.inj h
  | [] | [_] | [_,_] | [_,_,_] | [_,_,_,_] => simp [eq] at size; omega

theorem mirror_window {xs ys j m} (H : Mirror xs ys) (h : WindowAt xs j m) : WindowAt ys (xs.length+3-j) (reflectMark m) := by
  obtain ⟨p,a,b,c,d,e,q,L,idx,nd,ae,rfl⟩ := h
  obtain ⟨u,v,x,y,z,t,q',M,ulen,ve,xd,yc,zb,ta⟩ := opposite_layout H L
  have xf := congrArg Prod.fst xd; have yf := congrArg Prod.fst yc; have zf := congrArg Prod.fst zb
  change x.letter=d.letter at xf; change y.letter=c.letter at yf; change z.letter=b.letter at zf
  refine ⟨u,v,x,y,z,t,q',M,by simp [L,idx,ulen]; omega,?_,by rw [ve,← ae,ta],?_⟩
  · simp [Distinct,List.nodup_cons] at nd ⊢
    rw [ve,← ae,xf,yf,zf]; tauto
  · simp [reflectMark,xd,yc,zb,ve,ae]

theorem window_range {rs j m} (h : WindowAt rs j m) : 4 ≤ j ∧ j < rs.length := by
  obtain ⟨p,_,_,_,_,_,_,rfl,rfl,_⟩ := h
  simp

end ZiminF35.L5
