import LiteralReference
import RangeReference

namespace ZiminF37

axiom witness_all_starts : coveredStarts anchor 1735692 0 witness = true
axiom coverage_length : 3389 * 512 + 524 = witness.length
axiom witness_exhausted : witness.drop 1735692 = []
axiom witness_checked : covered anchor 0 witness = true
axiom excludes_shorter_upper : ¬ ∀ w : List Letter, Free 3 w → w.length ≤ 1735691

end ZiminF37
