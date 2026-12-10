import ZiminF34.L4.Prefix

namespace ZiminF34.L4

def number (C : Chain) (t : Kind) := ((labels C).filter (·.2 = t)).card
structure Profile where
  n11 : Nat
  n12 : Nat
  n21 : Nat
  n22 : Nat
  debt : Int
  tips : Nat
  deriving DecidableEq, Repr

def profile (C : Chain) : Profile :=
  ⟨number C (false,false),number C (false,true),number C (true,false),
   number C (true,true),delta C,endCount C⟩

def shape : Fin 9 → Profile
  | 0 => ⟨0,0,0,1,2,0⟩
  | 1 => ⟨0,0,0,3,0,0⟩
  | 2 => ⟨0,0,1,0,1,1⟩
  | 3 => ⟨0,1,1,1,1,0⟩
  | 4 => ⟨1,0,0,0,1,2⟩
  | 5 => ⟨1,1,1,0,0,0⟩
  | 6 => ⟨1,1,1,0,3,2⟩
  | 7 => ⟨3,0,0,0,0,2⟩
  | _ => ⟨3,0,0,0,3,2⟩

def withinTable (table : Fin 9 → Profile) (C : Chain) : Bool :=
  if 4 ≤ delta C then true else decide (∃ i : Fin 9, table i = profile C)

def within := withinTable shape

def admissiblePrefix : List Token → Bool
  | [] => true
  | m :: ms => !(ms.take 2).contains m && !(ms.drop 3).contains m && admissiblePrefix ms

theorem prefix_guard {xs : List Token} (h : Spaced xs) : admissiblePrefix xs = true := by
  induction xs with
  | nil => rfl
  | cons m xs ih =>
    have gap {j : Nat} (hj : j < xs.length) (e : xs[j] = m) : j = 2 := by
      have H := h ⟨0,by simp⟩ ⟨j+1,by simp [hj]⟩ (by change 0 < j+1; omega) (by simpa using e.symm)
      change j+1 = 0+3 at H
      omega
    have old : m ∉ xs.take 2 := by
      intro hm
      obtain ⟨j,hj,e⟩ := List.mem_iff_getElem.mp hm
      have L := hj; simp at L
      have := gap (by omega : j < xs.length) (by simpa using e)
      omega
    have far : m ∉ xs.drop 3 := by
      intro hm
      obtain ⟨j,hj,e⟩ := List.mem_iff_getElem.mp hm
      have L := hj; simp at L
      have := gap (by omega : 3+j < xs.length) (by simpa using e)
      omega
    have tail : Spaced xs := by
      intro i j ij e
      have H := h i.succ j.succ (Fin.succ_lt_succ_iff.mpr ij) (by simpa using e)
      change j.val+1 = (i.val+1)+3 at H
      omega
    simp [admissiblePrefix,old,far,ih tail]

def push (C : Chain) (b : Bool) : Chain := {C with tail := C.tail ++ [b]}

def verify : Nat → Chain → Bool
  | 0,C => !admissiblePrefix (trace C) || decide (4 ≤ lower C.phase C.first C.tail)
  | n+1,C => !admissiblePrefix (trace C) ||
      ((C.tail.isEmpty || within C) && verify n (push C false) && verify n (push C true))

private theorem trunc_guard (C : Chain) (rest : List Bool)
    (h : Valid {C with tail := C.tail ++ rest}) : admissiblePrefix (trace C) = true := by
  let D := {C with tail := C.tail ++ rest}
  apply prefix_guard
  have H := h.2
  have T : (trace D).take C.tail.length = trace C := by
    change (walk _ _ _).take _ = _
    rw [← walk_take]; simp [D,trace]
  rw [← T]
  apply spaced_prefix (ys := (trace D).drop C.tail.length)
  simpa using H

theorem verify_sound (n : Nat) (C : Chain) (pass : verify n C = true) (rest : List Bool)
    (h : Valid {C with tail := C.tail ++ rest}) :
    within {C with tail := C.tail ++ rest} = true := by
  induction n generalizing C rest with
  | zero =>
    let D := {C with tail := C.tail ++ rest}
    have eq : D.tail.take C.tail.length = C.tail := by simp [D]
    simp [verify,trunc_guard C rest h] at pass
    have H := prefix_lower D h C.tail.length
    rw [eq] at H
    change 4 ≤ lower D.phase D.first C.tail at pass
    change within D = true
    simp [within,withinTable,show 4 ≤ delta D by omega]
  | succ n ih =>
    simp only [verify,trunc_guard C rest h,Bool.not_true,Bool.false_or,Bool.and_eq_true] at pass
    rcases rest with _|⟨b,bs⟩
    · simp [Valid] at h
      simpa [h.1] using pass.1.1
    · have P : verify n (push C b) = true := by cases b <;> aesop
      have H : Valid {push C b with tail := (push C b).tail ++ bs} := by
        simpa [push,List.append_assoc] using h
      -- Apply the induction hypothesis to the one-bit longer prefix.
      simpa [push,List.append_assoc] using ih (push C b) P bs H

theorem verify_node {n : Nat} {C : Chain}
    (here : (!admissiblePrefix (trace C) || C.tail.isEmpty || within C) = true)
    (lo : verify n (push C false) = true) (hi : verify n (push C true) = true) :
    verify (n+1) C = true := by
  simpa [verify,lo,hi,Bool.or_assoc] using here

end ZiminF34.L4
