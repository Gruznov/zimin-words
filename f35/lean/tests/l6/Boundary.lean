import ZiminF35.L5.Final
import ZiminF35.CheckFree

/- Concrete tests of the hypotheses. No proof modules import this file. -/
open ZiminF35 (Free free_of_checkFree)
open ZiminF35.L2 ZiminF35.L3 ZiminF35.L4 ZiminF35.L5
namespace BoundaryWords

set_option maxRecDepth 100000
set_option maxHeartbeats 8000000

def abcd : List Letter := [0,1,2,3]
theorem abcd_mem : abcd ∈ orders := by
  refine Finset.mem_image.mpr ⟨⟨0,[(1,1),(2,1),(3,1)]⟩,
    mem_marks.mpr ⟨rfl,?_,by decide⟩,by decide⟩
  intro b hb
  simp at hb
  rcases hb with rfl | rfl | rfl <;> exact Or.inl rfl

-- Read the same sum off the list without evaluating a large Finset equality.
def keep (τ : List Letter) (a : Charge) :=
  a.internal.length == 3 && (key a).order == τ

theorem payment (w τ : List Letter) :
    orderPay w τ = (((scan w).filter (keep τ)).map pay).sum := by
  have e : ((scan w).filter (keep τ)).toFinset = byOrder w 3 τ := by
    ext a
    simp [keep,byOrder,mem_row,and_assoc]
  have h := sum_nodup _ ((scan_nodup w).filter (keep τ)) pay
  rw [e] at h
  exact h.symm

def Covered (w : List Letter) : Prop :=
  let cs := family w abcd
  let ps := cs.map Chain.direct
  (∀ c ∈ cs, c.Legal) ∧ Separate ps ∧ union ps = full ∧
    (sumF ps : Int) ≤ 4 * orderLoss w abcd ∧
    (sumR ps : Int) ≤ 4 * orderLoss w.reverse (revOrder abcd)

-- edaabcdaabcdaabceabbcdabbcdabbcdebccdabccdabccdaecddabcddabcddabeabbccdaabbccdaabbccdecddaabbcddaabbcddaabebccddaabccddaabccddaeabbccddabbccddabbccde
def w0 : List Letter :=
  [4,3,0,0,1,2,3,0,0,1,2,3,0,0,1,2,4,0,1,1,2,3,0,1,1,
   2,3,0,1,1,2,3,4,1,2,2,3,0,1,2,2,3,0,1,2,2,3,0,4,2,
   3,3,0,1,2,3,3,0,1,2,3,3,0,1,4,0,1,1,2,2,3,0,0,1,1,
   2,2,3,0,0,1,1,2,2,3,4,2,3,3,0,0,1,1,2,3,3,0,0,1,1,
   2,3,3,0,0,1,4,1,2,2,3,3,0,0,1,2,2,3,3,0,0,1,2,2,3,
   3,0,4,0,1,1,2,2,3,3,0,1,1,2,2,3,3,0,1,1,2,2,3,4]

theorem free0 : Free 3 w0 := free_of_checkFree (by decide +kernel)
#print axioms BoundaryWords.free0

theorem boundary0 : orderLoss w0 abcd = 0 ∧
    orderLoss w0.reverse (revOrder abcd) = 4 := by
  constructor <;> rw [orderLoss, payment] <;> decide +kernel
#print axioms BoundaryWords.boundary0

theorem covered0 : Covered w0 :=
  transfer free0 abcd_mem (by rw [boundary0.1]; decide)
#print axioms BoundaryWords.covered0

-- edaabcdaabcdaabcedabbcdabbcdabbcebccdabccdabccdaecddabcddabcddabeabbccdaabbccdaabbccdecddaabbcddaabbcddaabebccddaabccddaabccddaeabbccddabbccddabbccde
def w1 : List Letter :=
  [4,3,0,0,1,2,3,0,0,1,2,3,0,0,1,2,4,3,0,1,1,2,3,0,1,
   1,2,3,0,1,1,2,4,1,2,2,3,0,1,2,2,3,0,1,2,2,3,0,4,2,
   3,3,0,1,2,3,3,0,1,2,3,3,0,1,4,0,1,1,2,2,3,0,0,1,1,
   2,2,3,0,0,1,1,2,2,3,4,2,3,3,0,0,1,1,2,3,3,0,0,1,1,
   2,3,3,0,0,1,4,1,2,2,3,3,0,0,1,2,2,3,3,0,0,1,2,2,3,
   3,0,4,0,1,1,2,2,3,3,0,1,1,2,2,3,3,0,1,1,2,2,3,4]

theorem free1 : Free 3 w1 := free_of_checkFree (by decide +kernel)
#print axioms BoundaryWords.free1

theorem boundary1 : orderLoss w1 abcd = 1 ∧
    orderLoss w1.reverse (revOrder abcd) = 3 := by
  constructor <;> rw [orderLoss, payment] <;> decide +kernel
#print axioms BoundaryWords.boundary1

theorem covered1 : Covered w1 :=
  transfer free1 abcd_mem (by rw [boundary1.1])
#print axioms BoundaryWords.covered1

-- ecdaabcdaabcdaabedabbcdabbcdabbcebccdabccdabccdaecddabcddabcddabeabbccdaabbccdaabbccdecddaabbcddaabbcddaabebccddaabccddaabccddaeabbccddabbccddabbccde
def w2 : List Letter :=
  [4,2,3,0,0,1,2,3,0,0,1,2,3,0,0,1,4,3,0,1,1,2,3,0,1,
   1,2,3,0,1,1,2,4,1,2,2,3,0,1,2,2,3,0,1,2,2,3,0,4,2,
   3,3,0,1,2,3,3,0,1,2,3,3,0,1,4,0,1,1,2,2,3,0,0,1,1,
   2,2,3,0,0,1,1,2,2,3,4,2,3,3,0,0,1,1,2,3,3,0,0,1,1,
   2,3,3,0,0,1,4,1,2,2,3,3,0,0,1,2,2,3,3,0,0,1,2,2,3,
   3,0,4,0,1,1,2,2,3,3,0,1,1,2,2,3,3,0,1,1,2,2,3,4]

theorem free2 : Free 3 w2 := free_of_checkFree (by decide +kernel)
#print axioms BoundaryWords.free2

theorem boundary2 : orderLoss w2 abcd = 2 ∧
    orderLoss w2.reverse (revOrder abcd) = 2 := by
  constructor <;> rw [orderLoss, payment] <;> decide +kernel
#print axioms BoundaryWords.boundary2

-- ebccddabbccddabbccddaeabbccdaabbccdaabbccdedaabbcddaabbcddaabbcebccddaabccddaabccddaedabbcdabbcdabbceabccdabccdabccdecddabcddabcddabecdaabcdaabcdaabe
def w3 : List Letter :=
  [4,1,2,2,3,3,0,1,1,2,2,3,3,0,1,1,2,2,3,3,0,4,0,1,1,
   2,2,3,0,0,1,1,2,2,3,0,0,1,1,2,2,3,4,3,0,0,1,1,2,3,
   3,0,0,1,1,2,3,3,0,0,1,1,2,4,1,2,2,3,3,0,0,1,2,2,3,
   3,0,0,1,2,2,3,3,0,4,3,0,1,1,2,3,0,1,1,2,3,0,1,1,2,
   4,0,1,2,2,3,0,1,2,2,3,0,1,2,2,3,4,2,3,3,0,1,2,3,3,
   0,1,2,3,3,0,1,4,2,3,0,0,1,2,3,0,0,1,2,3,0,0,1,4]

theorem free3 : Free 3 w3 := free_of_checkFree (by decide +kernel)
#print axioms BoundaryWords.free3

theorem boundary3 : orderLoss w3 abcd = 3 ∧
    orderLoss w3.reverse (revOrder abcd) = 1 := by
  constructor <;> rw [orderLoss, payment] <;> decide +kernel
#print axioms BoundaryWords.boundary3

-- ebccddabbccddabbccddaeabbccdaabbccdaabbccdedaabbcddaabbcddaabbcebccddaabccddaabccddaedabbcdabbcdabbceabccdabccdabccdebcddabcddabcddaecdaabcdaabcdaabe
def w4 : List Letter :=
  [4,1,2,2,3,3,0,1,1,2,2,3,3,0,1,1,2,2,3,3,0,4,0,1,1,
   2,2,3,0,0,1,1,2,2,3,0,0,1,1,2,2,3,4,3,0,0,1,1,2,3,
   3,0,0,1,1,2,3,3,0,0,1,1,2,4,1,2,2,3,3,0,0,1,2,2,3,
   3,0,0,1,2,2,3,3,0,4,3,0,1,1,2,3,0,1,1,2,3,0,1,1,2,
   4,0,1,2,2,3,0,1,2,2,3,0,1,2,2,3,4,1,2,3,3,0,1,2,3,
   3,0,1,2,3,3,0,4,2,3,0,0,1,2,3,0,0,1,2,3,0,0,1,4]

theorem free4 : Free 3 w4 := free_of_checkFree (by decide +kernel)
#print axioms BoundaryWords.free4

theorem boundary4 : orderLoss w4 abcd = 4 ∧
    orderLoss w4.reverse (revOrder abcd) = 0 := by
  constructor <;> rw [orderLoss, payment] <;> decide +kernel
#print axioms BoundaryWords.boundary4

end BoundaryWords
