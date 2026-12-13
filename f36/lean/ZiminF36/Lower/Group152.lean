import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer152 :
    strictStarts anchor 512 77824 (chunk152.word ++ chunk153.word) = true := by decide +kernel

theorem range152 : coveredStarts anchor 512 77824 (witness.drop 77824) = true :=
  ofBuffer 152 (by decide) chunk152 chunk153 rfl buffer152

private theorem buffer153 :
    strictStarts anchor 512 78336 (chunk153.word ++ chunk154.word) = true := by decide +kernel

theorem range153 : coveredStarts anchor 512 78336 (witness.drop 78336) = true :=
  ofBuffer 153 (by decide) chunk153 chunk154 rfl buffer153

private theorem buffer154 :
    strictStarts anchor 512 78848 (chunk154.word ++ chunk155.word) = true := by decide +kernel

theorem range154 : coveredStarts anchor 512 78848 (witness.drop 78848) = true :=
  ofBuffer 154 (by decide) chunk154 chunk155 rfl buffer154

private theorem buffer155 :
    strictStarts anchor 512 79360 (chunk155.word ++ chunk156.word) = true := by decide +kernel

theorem range155 : coveredStarts anchor 512 79360 (witness.drop 79360) = true :=
  ofBuffer 155 (by decide) chunk155 chunk156 rfl buffer155

private theorem buffer156 :
    strictStarts anchor 512 79872 (chunk156.word ++ chunk157.word) = true := by decide +kernel

theorem range156 : coveredStarts anchor 512 79872 (witness.drop 79872) = true :=
  ofBuffer 156 (by decide) chunk156 chunk157 rfl buffer156

private theorem buffer157 :
    strictStarts anchor 512 80384 (chunk157.word ++ chunk158.word) = true := by decide +kernel

theorem range157 : coveredStarts anchor 512 80384 (witness.drop 80384) = true :=
  ofBuffer 157 (by decide) chunk157 chunk158 rfl buffer157

private theorem buffer158 :
    strictStarts anchor 512 80896 (chunk158.word ++ chunk159.word) = true := by decide +kernel

theorem range158 : coveredStarts anchor 512 80896 (witness.drop 80896) = true :=
  ofBuffer 158 (by decide) chunk158 chunk159 rfl buffer158

private theorem buffer159 :
    strictStarts anchor 512 81408 (chunk159.word ++ chunk160.word) = true := by decide +kernel

theorem range159 : coveredStarts anchor 512 81408 (witness.drop 81408) = true :=
  ofBuffer 159 (by decide) chunk159 chunk160 rfl buffer159

end ZiminF36.Lower
