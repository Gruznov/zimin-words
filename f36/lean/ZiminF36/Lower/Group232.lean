import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer232 :
    strictStarts anchor 512 118784 (chunk232.word ++ chunk233.word) = true := by decide +kernel

theorem range232 : coveredStarts anchor 512 118784 (witness.drop 118784) = true :=
  ofBuffer 232 (by decide) chunk232 chunk233 rfl buffer232

private theorem buffer233 :
    strictStarts anchor 512 119296 (chunk233.word ++ chunk234.word) = true := by decide +kernel

theorem range233 : coveredStarts anchor 512 119296 (witness.drop 119296) = true :=
  ofBuffer 233 (by decide) chunk233 chunk234 rfl buffer233

private theorem buffer234 :
    strictStarts anchor 512 119808 (chunk234.word ++ chunk235.word) = true := by decide +kernel

theorem range234 : coveredStarts anchor 512 119808 (witness.drop 119808) = true :=
  ofBuffer 234 (by decide) chunk234 chunk235 rfl buffer234

private theorem buffer235 :
    strictStarts anchor 512 120320 (chunk235.word ++ chunk236.word) = true := by decide +kernel

theorem range235 : coveredStarts anchor 512 120320 (witness.drop 120320) = true :=
  ofBuffer 235 (by decide) chunk235 chunk236 rfl buffer235

private theorem buffer236 :
    strictStarts anchor 512 120832 (chunk236.word ++ chunk237.word) = true := by decide +kernel

theorem range236 : coveredStarts anchor 512 120832 (witness.drop 120832) = true :=
  ofBuffer 236 (by decide) chunk236 chunk237 rfl buffer236

private theorem buffer237 :
    strictStarts anchor 512 121344 (chunk237.word ++ chunk238.word) = true := by decide +kernel

theorem range237 : coveredStarts anchor 512 121344 (witness.drop 121344) = true :=
  ofBuffer 237 (by decide) chunk237 chunk238 rfl buffer237

private theorem buffer238 :
    strictStarts anchor 512 121856 (chunk238.word ++ chunk239.word) = true := by decide +kernel

theorem range238 : coveredStarts anchor 512 121856 (witness.drop 121856) = true :=
  ofBuffer 238 (by decide) chunk238 chunk239 rfl buffer238

private theorem buffer239 :
    strictStarts anchor 512 122368 (chunk239.word ++ chunk240.word) = true := by decide +kernel

theorem range239 : coveredStarts anchor 512 122368 (witness.drop 122368) = true :=
  ofBuffer 239 (by decide) chunk239 chunk240 rfl buffer239

end ZiminF36.Lower
