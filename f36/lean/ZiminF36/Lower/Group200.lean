import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer201 :
    strictStarts anchor 512 102912 (chunk201.word ++ chunk202.word) = true := by decide +kernel

theorem range201 : coveredStarts anchor 512 102912 (witness.drop 102912) = true :=
  ofBuffer 201 (by decide) chunk201 chunk202 rfl buffer201

private theorem buffer202 :
    strictStarts anchor 512 103424 (chunk202.word ++ chunk203.word) = true := by decide +kernel

theorem range202 : coveredStarts anchor 512 103424 (witness.drop 103424) = true :=
  ofBuffer 202 (by decide) chunk202 chunk203 rfl buffer202

private theorem buffer203 :
    strictStarts anchor 512 103936 (chunk203.word ++ chunk204.word) = true := by decide +kernel

theorem range203 : coveredStarts anchor 512 103936 (witness.drop 103936) = true :=
  ofBuffer 203 (by decide) chunk203 chunk204 rfl buffer203

private theorem buffer204 :
    strictStarts anchor 512 104448 (chunk204.word ++ chunk205.word) = true := by decide +kernel

theorem range204 : coveredStarts anchor 512 104448 (witness.drop 104448) = true :=
  ofBuffer 204 (by decide) chunk204 chunk205 rfl buffer204

private theorem buffer205 :
    strictStarts anchor 512 104960 (chunk205.word ++ chunk206.word) = true := by decide +kernel

theorem range205 : coveredStarts anchor 512 104960 (witness.drop 104960) = true :=
  ofBuffer 205 (by decide) chunk205 chunk206 rfl buffer205

private theorem buffer206 :
    strictStarts anchor 512 105472 (chunk206.word ++ chunk207.word) = true := by decide +kernel

theorem range206 : coveredStarts anchor 512 105472 (witness.drop 105472) = true :=
  ofBuffer 206 (by decide) chunk206 chunk207 rfl buffer206

private theorem buffer207 :
    strictStarts anchor 512 105984 (chunk207.word ++ chunk208.word) = true := by decide +kernel

theorem range207 : coveredStarts anchor 512 105984 (witness.drop 105984) = true :=
  ofBuffer 207 (by decide) chunk207 chunk208 rfl buffer207

end ZiminF36.Lower
