import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer176 :
    strictStarts anchor 512 90112 (chunk176.word ++ chunk177.word) = true := by decide +kernel

theorem range176 : coveredStarts anchor 512 90112 (witness.drop 90112) = true :=
  ofBuffer 176 (by decide) chunk176 chunk177 rfl buffer176

private theorem buffer177 :
    strictStarts anchor 512 90624 (chunk177.word ++ chunk178.word) = true := by decide +kernel

theorem range177 : coveredStarts anchor 512 90624 (witness.drop 90624) = true :=
  ofBuffer 177 (by decide) chunk177 chunk178 rfl buffer177

private theorem buffer178 :
    strictStarts anchor 512 91136 (chunk178.word ++ chunk179.word) = true := by decide +kernel

theorem range178 : coveredStarts anchor 512 91136 (witness.drop 91136) = true :=
  ofBuffer 178 (by decide) chunk178 chunk179 rfl buffer178

private theorem buffer179 :
    strictStarts anchor 512 91648 (chunk179.word ++ chunk180.word) = true := by decide +kernel

theorem range179 : coveredStarts anchor 512 91648 (witness.drop 91648) = true :=
  ofBuffer 179 (by decide) chunk179 chunk180 rfl buffer179

private theorem buffer180 :
    strictStarts anchor 512 92160 (chunk180.word ++ chunk181.word) = true := by decide +kernel

theorem range180 : coveredStarts anchor 512 92160 (witness.drop 92160) = true :=
  ofBuffer 180 (by decide) chunk180 chunk181 rfl buffer180

private theorem buffer181 :
    strictStarts anchor 512 92672 (chunk181.word ++ chunk182.word) = true := by decide +kernel

theorem range181 : coveredStarts anchor 512 92672 (witness.drop 92672) = true :=
  ofBuffer 181 (by decide) chunk181 chunk182 rfl buffer181

private theorem buffer182 :
    strictStarts anchor 512 93184 (chunk182.word ++ chunk183.word) = true := by decide +kernel

theorem range182 : coveredStarts anchor 512 93184 (witness.drop 93184) = true :=
  ofBuffer 182 (by decide) chunk182 chunk183 rfl buffer182

private theorem buffer183 :
    strictStarts anchor 512 93696 (chunk183.word ++ chunk184.word) = true := by decide +kernel

theorem range183 : coveredStarts anchor 512 93696 (witness.drop 93696) = true :=
  ofBuffer 183 (by decide) chunk183 chunk184 rfl buffer183

end ZiminF36.Lower
