import Mathlib.Algebra.BigOperators.Fin

/-! Four phases, with length one encoded by false and length two by true.
The stream is the first two lengths followed by one new length per return. -/
namespace ZiminF35.L2

abbrev Mask := BitVec 32

def lengthOf (b : Bool) : Nat := b.toNat + 1
theorem length_le_two (b : Bool) : lengthOf b ≤ 2 := by cases b <;> decide

def triple (a b c : Bool) : Nat := a.toNat + 2 * b.toNat + 4 * c.toNat
def gamma : Nat → Nat
  | 0 => 1 | 1 => 4 | 2 => 1 | 3 => 1 | 4 => 2 | 5 => 4 | 6 => 1 | _ => 2

def label (phase : Nat) (a b c : Bool) := 4 * triple a b c + phase
def middle (k : Nat) := (k / 8) % 2 + 1

theorem middle_label (p : Fin 4) (a b c : Bool) :
    middle (label p a b c) = lengthOf b := by
  obtain ⟨p,h⟩ := p
  cases a <;> cases b <;> cases c <;> simp [middle,label,triple,lengthOf] <;> omega

structure Profile where
  mask : Mask
  f : Nat
  r : Nat
  deriving DecidableEq, Repr, Inhabited

structure Chain where
  phase : Fin 4
  first : Bool
  second : Bool
  rest : List Bool
  deriving Repr

/-- Single occurrences that can still be paired, oldest first. -/
structure Queue where
  q0 : Option Nat := none
  q1 : Option Nat := none
  q2 : Option Nat := none
  q3 : Option Nat := none
  deriving Inhabited

def Queue.shift (q : Queue) (k : Option Nat) : Queue := ⟨q.q1,q.q2,q.q3,k⟩
def fee : Option Nat → Nat
  | none => 0
  | some k => 4 * middle k
def Queue.reserve (q : Queue) := fee q.q0 + fee q.q1 + fee q.q2 + fee q.q3

structure State where
  phase : Fin 4
  a : Bool
  b : Bool
  mask : Mask := 0
  weightsF : Nat := 0
  weightsR : Nat := 0
  middles : Nat := 0
  queue : Queue := {}
  deriving Inhabited

def initial (p : Fin 4) (a b : Bool) : State := {phase := p, a := a, b := b}
def bit (k : Nat) : Mask := (1 : Mask) <<< k

/-- A new label contributes its weight once. A repeated label must be the
still unpaired occurrence exactly four steps back; it consumes that occurrence. -/
def next (s : State) (c : Bool) : Option State :=
  let k := label s.phase s.a s.b c
  let m := lengthOf s.b
  let t : State := {s with phase := s.phase + 1, a := s.b, b := c, middles := s.middles + m}
  if s.mask.getLsbD k then
    if s.queue.q0 = some k then some {t with queue := s.queue.shift none} else none
  else some {t with mask := s.mask ||| bit k, queue := s.queue.shift (some k),
                    weightsF := s.weightsF + 8*m + gamma (triple s.a s.b c),
                    weightsR := s.weightsR + 8*m + gamma (triple c s.b s.a)}

def walk (s : State) : List Bool → Option State
  | [] => some s
  | b :: bs => (next s b).bind (fun t => walk t bs)

def Chain.run (c : Chain) := walk (initial c.phase c.first c.second) c.rest
def Chain.Admissible (c : Chain) := 1 ≤ c.rest.length ∧ c.rest.length ≤ 16 ∧ c.run.isSome
def forwardPay (a : Bool) (s : State) := 4 * (lengthOf a + s.middles)
def reversePay (s : State) := 4 * (lengthOf s.b + s.middles)
def profile (a : Bool) (s : State) : Profile :=
  ⟨s.mask, s.weightsF - forwardPay a s, s.weightsR - reversePay s⟩
def Chain.profile (c : Chain) := ZiminF35.L2.profile c.first (c.run.getD default)

-- Lower bounds on both weight sums after allowing every pending label to pair.
def floorF (s : State) : Int := (s.weightsF : Int) - 4 * s.middles - s.queue.reserve
def floorR (s : State) : Int := (s.weightsR : Int) - 4 * s.middles - s.queue.reserve

theorem floors_next {s t : State} {c : Bool} (h : next s c = some t) :
    floorF s ≤ floorF t ∧ floorR s ≤ floorR t := by
  simp only [next] at h
  split at h
  · split at h
    · rename_i eq
      cases h
      simp only [floorF, floorR, Queue.reserve, Queue.shift, eq, fee, middle_label]
      push_cast
      omega
    · contradiction
  · cases h
    simp only [floorF, floorR, Queue.reserve, Queue.shift, fee, middle_label]
    push_cast
    omega

end ZiminF35.L2
