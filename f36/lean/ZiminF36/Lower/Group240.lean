import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer240 :
    strictStarts anchor 512 122880 (chunk240.word ++ chunk241.word) = true := by decide +kernel

theorem range240 : coveredStarts anchor 512 122880 (witness.drop 122880) = true :=
  ofBuffer 240 (by decide) chunk240 chunk241 rfl buffer240

private theorem buffer241 :
    strictStarts anchor 512 123392 (chunk241.word ++ chunk242.word) = true := by decide +kernel

theorem range241 : coveredStarts anchor 512 123392 (witness.drop 123392) = true :=
  ofBuffer 241 (by decide) chunk241 chunk242 rfl buffer241

private theorem buffer242 :
    strictStarts anchor 512 123904 (chunk242.word ++ chunk243.word) = true := by decide +kernel

theorem range242 : coveredStarts anchor 512 123904 (witness.drop 123904) = true :=
  ofBuffer 242 (by decide) chunk242 chunk243 rfl buffer242

private theorem buffer243 :
    strictStarts anchor 512 124416 (chunk243.word ++ chunk244.word) = true := by decide +kernel

theorem range243 : coveredStarts anchor 512 124416 (witness.drop 124416) = true :=
  ofBuffer 243 (by decide) chunk243 chunk244 rfl buffer243

end ZiminF36.Lower
