import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer136 :
    strictStarts anchor 512 69632 (chunk136.word ++ chunk137.word) = true := by decide +kernel

theorem range136 : coveredStarts anchor 512 69632 (witness.drop 69632) = true :=
  ofBuffer 136 (by decide) chunk136 chunk137 rfl buffer136

private theorem buffer137 :
    strictStarts anchor 512 70144 (chunk137.word ++ chunk138.word) = true := by decide +kernel

theorem range137 : coveredStarts anchor 512 70144 (witness.drop 70144) = true :=
  ofBuffer 137 (by decide) chunk137 chunk138 rfl buffer137

private theorem buffer138 :
    strictStarts anchor 512 70656 (chunk138.word ++ chunk139.word) = true := by decide +kernel

theorem range138 : coveredStarts anchor 512 70656 (witness.drop 70656) = true :=
  ofBuffer 138 (by decide) chunk138 chunk139 rfl buffer138

private theorem buffer139 :
    strictStarts anchor 512 71168 (chunk139.word ++ chunk140.word) = true := by decide +kernel

theorem range139 : coveredStarts anchor 512 71168 (witness.drop 71168) = true :=
  ofBuffer 139 (by decide) chunk139 chunk140 rfl buffer139

private theorem buffer140 :
    strictStarts anchor 512 71680 (chunk140.word ++ chunk141.word) = true := by decide +kernel

theorem range140 : coveredStarts anchor 512 71680 (witness.drop 71680) = true :=
  ofBuffer 140 (by decide) chunk140 chunk141 rfl buffer140

private theorem buffer141 :
    strictStarts anchor 512 72192 (chunk141.word ++ chunk142.word) = true := by decide +kernel

theorem range141 : coveredStarts anchor 512 72192 (witness.drop 72192) = true :=
  ofBuffer 141 (by decide) chunk141 chunk142 rfl buffer141

private theorem buffer142 :
    strictStarts anchor 512 72704 (chunk142.word ++ chunk143.word) = true := by decide +kernel

theorem range142 : coveredStarts anchor 512 72704 (witness.drop 72704) = true :=
  ofBuffer 142 (by decide) chunk142 chunk143 rfl buffer142

private theorem buffer143 :
    strictStarts anchor 512 73216 (chunk143.word ++ chunk144.word) = true := by decide +kernel

theorem range143 : coveredStarts anchor 512 73216 (witness.drop 73216) = true :=
  ofBuffer 143 (by decide) chunk143 chunk144 rfl buffer143

end ZiminF36.Lower
