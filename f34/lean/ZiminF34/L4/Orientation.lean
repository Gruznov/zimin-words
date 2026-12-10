import ZiminF34.L4.Model

namespace ZiminF34.L4
open L3

def letterAt (τ : List Letter) (c : Phase) := τ[c.val]?.getD 0
def phaseOf (τ : List Letter) (c : Letter) : Phase :=
  if τ[0]? = some c then 0 else if τ[1]? = some c then 1 else 2
def decode (τ : List Letter) (t : Token) : Mark :=
  ⟨letterAt τ t.1,[(letterAt τ (next t.1),wid t.2.1),(letterAt τ (next (next t.1)),wid t.2.2)]⟩
def encode (τ : List Letter) (m : Mark) : Token :=
  (phaseOf τ m.outer,decide (width m 0 = 2),decide (width m 1 = 2))

theorem triple_phases : ∀ τ ∈ triples, τ.length = 3 ∧
    ∀ c : Phase, τ[c.val]? = some (letterAt τ c) ∧ phaseOf τ (letterAt τ c) = c := by
  decide +kernel

theorem decoded_legal : ∀ τ ∈ triples, ∀ t : Token, decode τ t ∈ classMarks 2 τ := by
  decide +kernel

theorem widths_decode (τ : List Letter) (t : Token) :
    width (decode τ t) 0 = (wid t.2.1 : Int) ∧ width (decode τ t) 1 = (wid t.2.2 : Int) :=
  ⟨rfl,rfl⟩

theorem encode_decode {τ} (ht : τ ∈ triples) (t : Token) : encode τ (decode τ t) = t := by
  obtain ⟨s,a,b⟩ := t
  change (phaseOf τ (letterAt τ s),decide ((wid a : Int) = 2),decide ((wid b : Int) = 2)) = _
  rw [((triple_phases τ ht).2 s).2]
  cases a <;> cases b <;> rfl

theorem decode_injective {τ} (ht : τ ∈ triples) : Function.Injective (decode τ) :=
  fun _ _ h => (encode_decode ht _).symm.trans ((congrArg (encode τ) h).trans (encode_decode ht _))

theorem decode_image {τ} (ht : τ ∈ triples) : Finset.univ.image (decode τ) = classMarks 2 τ := by
  apply Finset.eq_of_subset_of_card_le
  · intro m hm
    obtain ⟨t,_,rfl⟩ := Finset.mem_image.mp hm
    exact decoded_legal τ ht t
  · rw [Finset.card_image_of_injective _ (decode_injective ht),(finite_budgets.2.2.2.2.2.2.1 τ ht).1]
    decide

theorem decode_encode {τ m} (ht : τ ∈ triples) (hm : m ∈ classMarks 2 τ) :
    decode τ (encode τ m) = m := by
  rw [← decode_image ht] at hm
  obtain ⟨t,_,rfl⟩ := Finset.mem_image.mp hm
  rw [encode_decode ht]

def tokenEquiv {τ} (ht : τ ∈ triples) : Token ≃ {m // m ∈ classMarks 2 τ} where
  toFun t := ⟨decode τ t,decoded_legal τ ht t⟩
  invFun m := encode τ m.val
  left_inv := encode_decode ht
  right_inv m := Subtype.ext (decode_encode ht m.property)

theorem weight_decode (τ : List Letter) (m : Token) : wt (decode τ m) = weight m := rfl
theorem literal_decode (τ : List Letter) (s : Phase) (a b : Bool) :
    (decode τ (s,a,b)).spell = letterAt τ s ::
      (List.replicate (wid a) (letterAt τ (next s)) ++
        List.replicate (wid b) (letterAt τ (next (next s))) ++ [letterAt τ s]) := by
  simp [decode,Mark.spell,List.append_assoc]

end ZiminF34.L4
