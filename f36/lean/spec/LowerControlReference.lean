import RangeReference

namespace ZiminF36.Controls

def endpointBlock : List Letter := [3,4,4,5,5,0,0,1,1,2,3]

axiom endpoint315 :
    firstBlock (witness.drop 304) = some endpointBlock ∧
    firstBlock (witness.drop 315) = some endpointBlock ∧
    anchor endpointBlock = 304 ∧ endpointBlock.length = 11 ∧
    anchor endpointBlock + endpointBlock.length = 315 ∧
    coveredStarts anchor 1 315 (witness.drop 315) = true

axiom lastTwelve :
    (witness.drop 125262).length = 12 ∧
    (∀ j : Fin 12, firstBlock ((witness.drop 125262).drop j.val) = none) ∧
    coveredStarts anchor 12 125262 (witness.drop 125262) = true ∧
    strictStarts anchor 12 125262 (witness.drop 125262) = false

axiom gapOne :
    OccursAt ([0,1,0] : List Letter) [0,1,0,2,0,1,0] 0 ∧
    OccursAt ([0,1,0] : List Letter) [0,1,0,2,0,1,0] 4 ∧
    (4 : Nat) - 0 = ([0,1,0] : List Letter).length + 1 ∧
    Contains 3 ([0,1,0,2,0,1,0] : List Letter)

axiom wrongOffset512 :
    coveredStarts anchor 1 512 (witness.drop 512) = true ∧
    coveredStarts anchor 1 514 (witness.drop 512) = false

end ZiminF36.Controls
