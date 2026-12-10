import ZiminF34.Cover
import ZiminF34.Anchors

namespace ZiminF34

set_option maxRecDepth 8192 in
theorem witness_checked : covered anchor 0 witness = true := by decide +kernel

theorem witness_free : Free 3 witness := free_of_covered anchor witness_checked

theorem lower_bound : ∃ w : List Letter, w.length = 1098 ∧ Free 3 w :=
  ⟨witness, witness_length, witness_free⟩

theorem lower_bound_morphic :
    ∃ w : List Letter, w.length = 1098 ∧ ¬ ∃ v, MorphicInstance 3 v ∧ Factor v w :=
  ⟨witness, witness_length, (free_iff_morphic (by decide)).mp witness_free⟩

end ZiminF34
