import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer002 :
    strictStarts anchor 512 1024 (chunk002.word ++ chunk003.word) = true := by decide +kernel

theorem range002 : coveredStarts anchor 512 1024 (witness.drop 1024) = true :=
  ofBuffer 2 (by decide) chunk002 chunk003 rfl buffer002

private theorem buffer006 :
    strictStarts anchor 512 3072 (chunk006.word ++ chunk007.word) = true := by decide +kernel

theorem range006 : coveredStarts anchor 512 3072 (witness.drop 3072) = true :=
  ofBuffer 6 (by decide) chunk006 chunk007 rfl buffer006

private theorem buffer007 :
    strictStarts anchor 512 3584 (chunk007.word ++ chunk008.word) = true := by decide +kernel

theorem range007 : coveredStarts anchor 512 3584 (witness.drop 3584) = true :=
  ofBuffer 7 (by decide) chunk007 chunk008 rfl buffer007

end ZiminF36.Lower
