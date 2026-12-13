import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer160 :
    strictStarts anchor 512 81920 (chunk160.word ++ chunk161.word) = true := by decide +kernel

theorem range160 : coveredStarts anchor 512 81920 (witness.drop 81920) = true :=
  ofBuffer 160 (by decide) chunk160 chunk161 rfl buffer160

private theorem buffer161 :
    strictStarts anchor 512 82432 (chunk161.word ++ chunk162.word) = true := by decide +kernel

theorem range161 : coveredStarts anchor 512 82432 (witness.drop 82432) = true :=
  ofBuffer 161 (by decide) chunk161 chunk162 rfl buffer161

private theorem buffer162 :
    strictStarts anchor 512 82944 (chunk162.word ++ chunk163.word) = true := by decide +kernel

theorem range162 : coveredStarts anchor 512 82944 (witness.drop 82944) = true :=
  ofBuffer 162 (by decide) chunk162 chunk163 rfl buffer162

private theorem buffer163 :
    strictStarts anchor 512 83456 (chunk163.word ++ chunk164.word) = true := by decide +kernel

theorem range163 : coveredStarts anchor 512 83456 (witness.drop 83456) = true :=
  ofBuffer 163 (by decide) chunk163 chunk164 rfl buffer163

private theorem buffer164 :
    strictStarts anchor 512 83968 (chunk164.word ++ chunk165.word) = true := by decide +kernel

theorem range164 : coveredStarts anchor 512 83968 (witness.drop 83968) = true :=
  ofBuffer 164 (by decide) chunk164 chunk165 rfl buffer164

private theorem buffer165 :
    strictStarts anchor 512 84480 (chunk165.word ++ chunk166.word) = true := by decide +kernel

theorem range165 : coveredStarts anchor 512 84480 (witness.drop 84480) = true :=
  ofBuffer 165 (by decide) chunk165 chunk166 rfl buffer165

private theorem buffer166 :
    strictStarts anchor 512 84992 (chunk166.word ++ chunk167.word) = true := by decide +kernel

theorem range166 : coveredStarts anchor 512 84992 (witness.drop 84992) = true :=
  ofBuffer 166 (by decide) chunk166 chunk167 rfl buffer166

private theorem buffer167 :
    strictStarts anchor 512 85504 (chunk167.word ++ chunk168.word) = true := by decide +kernel

theorem range167 : coveredStarts anchor 512 85504 (witness.drop 85504) = true :=
  ofBuffer 167 (by decide) chunk167 chunk168 rfl buffer167

end ZiminF36.Lower
