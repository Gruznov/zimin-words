import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer208 :
    strictStarts anchor 512 106496 (chunk208.word ++ chunk209.word) = true := by decide +kernel

theorem range208 : coveredStarts anchor 512 106496 (witness.drop 106496) = true :=
  ofBuffer 208 (by decide) chunk208 chunk209 rfl buffer208

private theorem buffer209 :
    strictStarts anchor 512 107008 (chunk209.word ++ chunk210.word) = true := by decide +kernel

theorem range209 : coveredStarts anchor 512 107008 (witness.drop 107008) = true :=
  ofBuffer 209 (by decide) chunk209 chunk210 rfl buffer209

private theorem buffer210 :
    strictStarts anchor 512 107520 (chunk210.word ++ chunk211.word) = true := by decide +kernel

theorem range210 : coveredStarts anchor 512 107520 (witness.drop 107520) = true :=
  ofBuffer 210 (by decide) chunk210 chunk211 rfl buffer210

private theorem buffer211 :
    strictStarts anchor 512 108032 (chunk211.word ++ chunk212.word) = true := by decide +kernel

theorem range211 : coveredStarts anchor 512 108032 (witness.drop 108032) = true :=
  ofBuffer 211 (by decide) chunk211 chunk212 rfl buffer211

private theorem buffer212 :
    strictStarts anchor 512 108544 (chunk212.word ++ chunk213.word) = true := by decide +kernel

theorem range212 : coveredStarts anchor 512 108544 (witness.drop 108544) = true :=
  ofBuffer 212 (by decide) chunk212 chunk213 rfl buffer212

private theorem buffer213 :
    strictStarts anchor 512 109056 (chunk213.word ++ chunk214.word) = true := by decide +kernel

theorem range213 : coveredStarts anchor 512 109056 (witness.drop 109056) = true :=
  ofBuffer 213 (by decide) chunk213 chunk214 rfl buffer213

private theorem buffer214 :
    strictStarts anchor 512 109568 (chunk214.word ++ chunk215.word) = true := by decide +kernel

theorem range214 : coveredStarts anchor 512 109568 (witness.drop 109568) = true :=
  ofBuffer 214 (by decide) chunk214 chunk215 rfl buffer214

private theorem buffer215 :
    strictStarts anchor 512 110080 (chunk215.word ++ chunk216.word) = true := by decide +kernel

theorem range215 : coveredStarts anchor 512 110080 (witness.drop 110080) = true :=
  ofBuffer 215 (by decide) chunk215 chunk216 rfl buffer215

end ZiminF36.Lower
