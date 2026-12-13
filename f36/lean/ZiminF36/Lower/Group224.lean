import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer224 :
    strictStarts anchor 512 114688 (chunk224.word ++ chunk225.word) = true := by decide +kernel

theorem range224 : coveredStarts anchor 512 114688 (witness.drop 114688) = true :=
  ofBuffer 224 (by decide) chunk224 chunk225 rfl buffer224

private theorem buffer225 :
    strictStarts anchor 512 115200 (chunk225.word ++ chunk226.word) = true := by decide +kernel

theorem range225 : coveredStarts anchor 512 115200 (witness.drop 115200) = true :=
  ofBuffer 225 (by decide) chunk225 chunk226 rfl buffer225

private theorem buffer226 :
    strictStarts anchor 512 115712 (chunk226.word ++ chunk227.word) = true := by decide +kernel

theorem range226 : coveredStarts anchor 512 115712 (witness.drop 115712) = true :=
  ofBuffer 226 (by decide) chunk226 chunk227 rfl buffer226

private theorem buffer227 :
    strictStarts anchor 512 116224 (chunk227.word ++ chunk228.word) = true := by decide +kernel

theorem range227 : coveredStarts anchor 512 116224 (witness.drop 116224) = true :=
  ofBuffer 227 (by decide) chunk227 chunk228 rfl buffer227

private theorem buffer228 :
    strictStarts anchor 512 116736 (chunk228.word ++ chunk229.word) = true := by decide +kernel

theorem range228 : coveredStarts anchor 512 116736 (witness.drop 116736) = true :=
  ofBuffer 228 (by decide) chunk228 chunk229 rfl buffer228

private theorem buffer229 :
    strictStarts anchor 512 117248 (chunk229.word ++ chunk230.word) = true := by decide +kernel

theorem range229 : coveredStarts anchor 512 117248 (witness.drop 117248) = true :=
  ofBuffer 229 (by decide) chunk229 chunk230 rfl buffer229

private theorem buffer230 :
    strictStarts anchor 512 117760 (chunk230.word ++ chunk231.word) = true := by decide +kernel

theorem range230 : coveredStarts anchor 512 117760 (witness.drop 117760) = true :=
  ofBuffer 230 (by decide) chunk230 chunk231 rfl buffer230

private theorem buffer231 :
    strictStarts anchor 512 118272 (chunk231.word ++ chunk232.word) = true := by decide +kernel

theorem range231 : coveredStarts anchor 512 118272 (witness.drop 118272) = true :=
  ofBuffer 231 (by decide) chunk231 chunk232 rfl buffer231

end ZiminF36.Lower
