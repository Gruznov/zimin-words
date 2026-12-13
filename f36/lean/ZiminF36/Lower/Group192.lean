import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer192 :
    strictStarts anchor 512 98304 (chunk192.word ++ chunk193.word) = true := by decide +kernel

theorem range192 : coveredStarts anchor 512 98304 (witness.drop 98304) = true :=
  ofBuffer 192 (by decide) chunk192 chunk193 rfl buffer192

private theorem buffer193 :
    strictStarts anchor 512 98816 (chunk193.word ++ chunk194.word) = true := by decide +kernel

theorem range193 : coveredStarts anchor 512 98816 (witness.drop 98816) = true :=
  ofBuffer 193 (by decide) chunk193 chunk194 rfl buffer193

private theorem buffer194 :
    strictStarts anchor 512 99328 (chunk194.word ++ chunk195.word) = true := by decide +kernel

theorem range194 : coveredStarts anchor 512 99328 (witness.drop 99328) = true :=
  ofBuffer 194 (by decide) chunk194 chunk195 rfl buffer194

private theorem buffer195 :
    strictStarts anchor 512 99840 (chunk195.word ++ chunk196.word) = true := by decide +kernel

theorem range195 : coveredStarts anchor 512 99840 (witness.drop 99840) = true :=
  ofBuffer 195 (by decide) chunk195 chunk196 rfl buffer195

private theorem buffer196 :
    strictStarts anchor 512 100352 (chunk196.word ++ chunk197.word) = true := by decide +kernel

theorem range196 : coveredStarts anchor 512 100352 (witness.drop 100352) = true :=
  ofBuffer 196 (by decide) chunk196 chunk197 rfl buffer196

private theorem buffer197 :
    strictStarts anchor 512 100864 (chunk197.word ++ chunk198.word) = true := by decide +kernel

theorem range197 : coveredStarts anchor 512 100864 (witness.drop 100864) = true :=
  ofBuffer 197 (by decide) chunk197 chunk198 rfl buffer197

private theorem buffer198 :
    strictStarts anchor 512 101376 (chunk198.word ++ chunk199.word) = true := by decide +kernel

theorem range198 : coveredStarts anchor 512 101376 (witness.drop 101376) = true :=
  ofBuffer 198 (by decide) chunk198 chunk199 rfl buffer198

private theorem buffer199 :
    strictStarts anchor 512 101888 (chunk199.word ++ chunk200.word) = true := by decide +kernel

theorem range199 : coveredStarts anchor 512 101888 (witness.drop 101888) = true :=
  ofBuffer 199 (by decide) chunk199 chunk200 rfl buffer199

end ZiminF36.Lower
