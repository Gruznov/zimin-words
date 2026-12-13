import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer216 :
    strictStarts anchor 512 110592 (chunk216.word ++ chunk217.word) = true := by decide +kernel

theorem range216 : coveredStarts anchor 512 110592 (witness.drop 110592) = true :=
  ofBuffer 216 (by decide) chunk216 chunk217 rfl buffer216

private theorem buffer217 :
    strictStarts anchor 512 111104 (chunk217.word ++ chunk218.word) = true := by decide +kernel

theorem range217 : coveredStarts anchor 512 111104 (witness.drop 111104) = true :=
  ofBuffer 217 (by decide) chunk217 chunk218 rfl buffer217

private theorem buffer218 :
    strictStarts anchor 512 111616 (chunk218.word ++ chunk219.word) = true := by decide +kernel

theorem range218 : coveredStarts anchor 512 111616 (witness.drop 111616) = true :=
  ofBuffer 218 (by decide) chunk218 chunk219 rfl buffer218

private theorem buffer219 :
    strictStarts anchor 512 112128 (chunk219.word ++ chunk220.word) = true := by decide +kernel

theorem range219 : coveredStarts anchor 512 112128 (witness.drop 112128) = true :=
  ofBuffer 219 (by decide) chunk219 chunk220 rfl buffer219

private theorem buffer220 :
    strictStarts anchor 512 112640 (chunk220.word ++ chunk221.word) = true := by decide +kernel

theorem range220 : coveredStarts anchor 512 112640 (witness.drop 112640) = true :=
  ofBuffer 220 (by decide) chunk220 chunk221 rfl buffer220

private theorem buffer221 :
    strictStarts anchor 512 113152 (chunk221.word ++ chunk222.word) = true := by decide +kernel

theorem range221 : coveredStarts anchor 512 113152 (witness.drop 113152) = true :=
  ofBuffer 221 (by decide) chunk221 chunk222 rfl buffer221

private theorem buffer222 :
    strictStarts anchor 512 113664 (chunk222.word ++ chunk223.word) = true := by decide +kernel

theorem range222 : coveredStarts anchor 512 113664 (witness.drop 113664) = true :=
  ofBuffer 222 (by decide) chunk222 chunk223 rfl buffer222

private theorem buffer223 :
    strictStarts anchor 512 114176 (chunk223.word ++ chunk224.word) = true := by decide +kernel

theorem range223 : coveredStarts anchor 512 114176 (witness.drop 114176) = true :=
  ofBuffer 223 (by decide) chunk223 chunk224 rfl buffer223

end ZiminF36.Lower
