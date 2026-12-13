import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer168 :
    strictStarts anchor 512 86016 (chunk168.word ++ chunk169.word) = true := by decide +kernel

theorem range168 : coveredStarts anchor 512 86016 (witness.drop 86016) = true :=
  ofBuffer 168 (by decide) chunk168 chunk169 rfl buffer168

private theorem buffer169 :
    strictStarts anchor 512 86528 (chunk169.word ++ chunk170.word) = true := by decide +kernel

theorem range169 : coveredStarts anchor 512 86528 (witness.drop 86528) = true :=
  ofBuffer 169 (by decide) chunk169 chunk170 rfl buffer169

private theorem buffer170 :
    strictStarts anchor 512 87040 (chunk170.word ++ chunk171.word) = true := by decide +kernel

theorem range170 : coveredStarts anchor 512 87040 (witness.drop 87040) = true :=
  ofBuffer 170 (by decide) chunk170 chunk171 rfl buffer170

private theorem buffer171 :
    strictStarts anchor 512 87552 (chunk171.word ++ chunk172.word) = true := by decide +kernel

theorem range171 : coveredStarts anchor 512 87552 (witness.drop 87552) = true :=
  ofBuffer 171 (by decide) chunk171 chunk172 rfl buffer171

private theorem buffer172 :
    strictStarts anchor 512 88064 (chunk172.word ++ chunk173.word) = true := by decide +kernel

theorem range172 : coveredStarts anchor 512 88064 (witness.drop 88064) = true :=
  ofBuffer 172 (by decide) chunk172 chunk173 rfl buffer172

private theorem buffer173 :
    strictStarts anchor 512 88576 (chunk173.word ++ chunk174.word) = true := by decide +kernel

theorem range173 : coveredStarts anchor 512 88576 (witness.drop 88576) = true :=
  ofBuffer 173 (by decide) chunk173 chunk174 rfl buffer173

private theorem buffer174 :
    strictStarts anchor 512 89088 (chunk174.word ++ chunk175.word) = true := by decide +kernel

theorem range174 : coveredStarts anchor 512 89088 (witness.drop 89088) = true :=
  ofBuffer 174 (by decide) chunk174 chunk175 rfl buffer174

private theorem buffer175 :
    strictStarts anchor 512 89600 (chunk175.word ++ chunk176.word) = true := by decide +kernel

theorem range175 : coveredStarts anchor 512 89600 (witness.drop 89600) = true :=
  ofBuffer 175 (by decide) chunk175 chunk176 rfl buffer175

end ZiminF36.Lower
