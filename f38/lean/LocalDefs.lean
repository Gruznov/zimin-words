import Init

/-! A reference run scanner. All starts count letters from zero. -/
namespace ZiminF38.Pilot.Local

abbrev L := Fin 8
abbrev Run := L × Bool  -- true means two letters
abbrev Mark := List Run × Nat

def extra (x : L) (b : Bool) : List L := if b then [x] else []
def burst (r : Run) : List L := r.1 :: extra r.1 r.2
def emit (s : List Run) : List L := s.flatMap burst
def width (s : List Run) : Nat := (emit s).length
def names (s : List Run) : List L := s.map Prod.fst

/-- Decompose at the rightmost run of name x. -/
def nearest : List Run → L → Option (List Run × Bool × List Run)
  | [], _ => none
  | r :: rs, x =>
    match nearest rs x with
    | none => if r.1 = x then some ([], r.2, rs) else none
    | some (p, b, m) => some (r :: p, b, m)

/-- Emit at the first letter of a new run. Only one letter of each end run
belongs to the literal mark; the final letter is implicit in the key. -/
def one (s : List Run) (x : L) : List Mark :=
  match nearest s x with
  | none => []
  | some (p, b, m) =>
    if m ≠ [] ∧ (names m).Nodup then
      [((x, false) :: m, width p + (extra x b).length)]
    else []

def scan (s : List Run) : List Run → List Mark
  | [] => []
  | r :: rs => one s r.1 ++ scan (s ++ [r]) rs

def shift (d : Nat) (xs : List Mark) : List Mark := xs.map fun k => (k.1, d + k.2)
def suffix8 (s : List Run) : List Run := s.drop (s.length - 8)

end ZiminF38.Pilot.Local
