import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer104 :
    strictStarts anchor 512 53248 (chunk104.word ++ chunk105.word) = true := by decide +kernel

theorem range104 : coveredStarts anchor 512 53248 (witness.drop 53248) = true :=
  ofBuffer 104 (by decide) chunk104 chunk105 rfl buffer104

private theorem buffer105 :
    strictStarts anchor 512 53760 (chunk105.word ++ chunk106.word) = true := by decide +kernel

theorem range105 : coveredStarts anchor 512 53760 (witness.drop 53760) = true :=
  ofBuffer 105 (by decide) chunk105 chunk106 rfl buffer105

private theorem buffer106 :
    strictStarts anchor 512 54272 (chunk106.word ++ chunk107.word) = true := by decide +kernel

theorem range106 : coveredStarts anchor 512 54272 (witness.drop 54272) = true :=
  ofBuffer 106 (by decide) chunk106 chunk107 rfl buffer106

private theorem buffer107 :
    strictStarts anchor 512 54784 (chunk107.word ++ chunk108.word) = true := by decide +kernel

theorem range107 : coveredStarts anchor 512 54784 (witness.drop 54784) = true :=
  ofBuffer 107 (by decide) chunk107 chunk108 rfl buffer107

private theorem buffer108 :
    strictStarts anchor 512 55296 (chunk108.word ++ chunk109.word) = true := by decide +kernel

theorem range108 : coveredStarts anchor 512 55296 (witness.drop 55296) = true :=
  ofBuffer 108 (by decide) chunk108 chunk109 rfl buffer108

private theorem buffer109 :
    strictStarts anchor 512 55808 (chunk109.word ++ chunk110.word) = true := by decide +kernel

theorem range109 : coveredStarts anchor 512 55808 (witness.drop 55808) = true :=
  ofBuffer 109 (by decide) chunk109 chunk110 rfl buffer109

private theorem buffer110 :
    strictStarts anchor 512 56320 (chunk110.word ++ chunk111.word) = true := by decide +kernel

theorem range110 : coveredStarts anchor 512 56320 (witness.drop 56320) = true :=
  ofBuffer 110 (by decide) chunk110 chunk111 rfl buffer110

private theorem buffer111 :
    strictStarts anchor 512 56832 (chunk111.word ++ chunk112.word) = true := by decide +kernel

theorem range111 : coveredStarts anchor 512 56832 (witness.drop 56832) = true :=
  ofBuffer 111 (by decide) chunk111 chunk112 rfl buffer111

end ZiminF36.Lower
