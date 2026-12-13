import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer144 :
    strictStarts anchor 512 73728 (chunk144.word ++ chunk145.word) = true := by decide +kernel

theorem range144 : coveredStarts anchor 512 73728 (witness.drop 73728) = true :=
  ofBuffer 144 (by decide) chunk144 chunk145 rfl buffer144

private theorem buffer145 :
    strictStarts anchor 512 74240 (chunk145.word ++ chunk146.word) = true := by decide +kernel

theorem range145 : coveredStarts anchor 512 74240 (witness.drop 74240) = true :=
  ofBuffer 145 (by decide) chunk145 chunk146 rfl buffer145

private theorem buffer146 :
    strictStarts anchor 512 74752 (chunk146.word ++ chunk147.word) = true := by decide +kernel

theorem range146 : coveredStarts anchor 512 74752 (witness.drop 74752) = true :=
  ofBuffer 146 (by decide) chunk146 chunk147 rfl buffer146

private theorem buffer147 :
    strictStarts anchor 512 75264 (chunk147.word ++ chunk148.word) = true := by decide +kernel

theorem range147 : coveredStarts anchor 512 75264 (witness.drop 75264) = true :=
  ofBuffer 147 (by decide) chunk147 chunk148 rfl buffer147

private theorem buffer148 :
    strictStarts anchor 512 75776 (chunk148.word ++ chunk149.word) = true := by decide +kernel

theorem range148 : coveredStarts anchor 512 75776 (witness.drop 75776) = true :=
  ofBuffer 148 (by decide) chunk148 chunk149 rfl buffer148

private theorem buffer149 :
    strictStarts anchor 512 76288 (chunk149.word ++ chunk150.word) = true := by decide +kernel

theorem range149 : coveredStarts anchor 512 76288 (witness.drop 76288) = true :=
  ofBuffer 149 (by decide) chunk149 chunk150 rfl buffer149

private theorem buffer150 :
    strictStarts anchor 512 76800 (chunk150.word ++ chunk151.word) = true := by decide +kernel

theorem range150 : coveredStarts anchor 512 76800 (witness.drop 76800) = true :=
  ofBuffer 150 (by decide) chunk150 chunk151 rfl buffer150

private theorem buffer151 :
    strictStarts anchor 512 77312 (chunk151.word ++ chunk152.word) = true := by decide +kernel

theorem range151 : coveredStarts anchor 512 77312 (witness.drop 77312) = true :=
  ofBuffer 151 (by decide) chunk151 chunk152 rfl buffer151

end ZiminF36.Lower
