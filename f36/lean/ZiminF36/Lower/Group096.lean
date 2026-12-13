import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer097 :
    strictStarts anchor 512 49664 (chunk097.word ++ chunk098.word) = true := by decide +kernel

theorem range097 : coveredStarts anchor 512 49664 (witness.drop 49664) = true :=
  ofBuffer 97 (by decide) chunk097 chunk098 rfl buffer097

private theorem buffer098 :
    strictStarts anchor 512 50176 (chunk098.word ++ chunk099.word) = true := by decide +kernel

theorem range098 : coveredStarts anchor 512 50176 (witness.drop 50176) = true :=
  ofBuffer 98 (by decide) chunk098 chunk099 rfl buffer098

private theorem buffer099 :
    strictStarts anchor 512 50688 (chunk099.word ++ chunk100.word) = true := by decide +kernel

theorem range099 : coveredStarts anchor 512 50688 (witness.drop 50688) = true :=
  ofBuffer 99 (by decide) chunk099 chunk100 rfl buffer099

private theorem buffer100 :
    strictStarts anchor 512 51200 (chunk100.word ++ chunk101.word) = true := by decide +kernel

theorem range100 : coveredStarts anchor 512 51200 (witness.drop 51200) = true :=
  ofBuffer 100 (by decide) chunk100 chunk101 rfl buffer100

private theorem buffer101 :
    strictStarts anchor 512 51712 (chunk101.word ++ chunk102.word) = true := by decide +kernel

theorem range101 : coveredStarts anchor 512 51712 (witness.drop 51712) = true :=
  ofBuffer 101 (by decide) chunk101 chunk102 rfl buffer101

private theorem buffer102 :
    strictStarts anchor 512 52224 (chunk102.word ++ chunk103.word) = true := by decide +kernel

theorem range102 : coveredStarts anchor 512 52224 (witness.drop 52224) = true :=
  ofBuffer 102 (by decide) chunk102 chunk103 rfl buffer102

private theorem buffer103 :
    strictStarts anchor 512 52736 (chunk103.word ++ chunk104.word) = true := by decide +kernel

theorem range103 : coveredStarts anchor 512 52736 (witness.drop 52736) = true :=
  ofBuffer 103 (by decide) chunk103 chunk104 rfl buffer103

end ZiminF36.Lower
