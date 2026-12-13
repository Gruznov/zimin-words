import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer048 :
    strictStarts anchor 512 24576 (chunk048.word ++ chunk049.word) = true := by decide +kernel

theorem range048 : coveredStarts anchor 512 24576 (witness.drop 24576) = true :=
  ofBuffer 48 (by decide) chunk048 chunk049 rfl buffer048

private theorem buffer049 :
    strictStarts anchor 512 25088 (chunk049.word ++ chunk050.word) = true := by decide +kernel

theorem range049 : coveredStarts anchor 512 25088 (witness.drop 25088) = true :=
  ofBuffer 49 (by decide) chunk049 chunk050 rfl buffer049

private theorem buffer050 :
    strictStarts anchor 512 25600 (chunk050.word ++ chunk051.word) = true := by decide +kernel

theorem range050 : coveredStarts anchor 512 25600 (witness.drop 25600) = true :=
  ofBuffer 50 (by decide) chunk050 chunk051 rfl buffer050

private theorem buffer051 :
    strictStarts anchor 512 26112 (chunk051.word ++ chunk052.word) = true := by decide +kernel

theorem range051 : coveredStarts anchor 512 26112 (witness.drop 26112) = true :=
  ofBuffer 51 (by decide) chunk051 chunk052 rfl buffer051

private theorem buffer052 :
    strictStarts anchor 512 26624 (chunk052.word ++ chunk053.word) = true := by decide +kernel

theorem range052 : coveredStarts anchor 512 26624 (witness.drop 26624) = true :=
  ofBuffer 52 (by decide) chunk052 chunk053 rfl buffer052

private theorem buffer053 :
    strictStarts anchor 512 27136 (chunk053.word ++ chunk054.word) = true := by decide +kernel

theorem range053 : coveredStarts anchor 512 27136 (witness.drop 27136) = true :=
  ofBuffer 53 (by decide) chunk053 chunk054 rfl buffer053

private theorem buffer054 :
    strictStarts anchor 512 27648 (chunk054.word ++ chunk055.word) = true := by decide +kernel

theorem range054 : coveredStarts anchor 512 27648 (witness.drop 27648) = true :=
  ofBuffer 54 (by decide) chunk054 chunk055 rfl buffer054

private theorem buffer055 :
    strictStarts anchor 512 28160 (chunk055.word ++ chunk056.word) = true := by decide +kernel

theorem range055 : coveredStarts anchor 512 28160 (witness.drop 28160) = true :=
  ofBuffer 55 (by decide) chunk055 chunk056 rfl buffer055

end ZiminF36.Lower
