import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer004 :
    strictStarts anchor 512 2048 (chunk004.word ++ chunk005.word) = true := by decide +kernel

theorem range004 : coveredStarts anchor 512 2048 (witness.drop 2048) = true :=
  ofBuffer 4 (by decide) chunk004 chunk005 rfl buffer004

private theorem buffer005 :
    strictStarts anchor 512 2560 (chunk005.word ++ chunk006.word) = true := by decide +kernel

theorem range005 : coveredStarts anchor 512 2560 (witness.drop 2560) = true :=
  ofBuffer 5 (by decide) chunk005 chunk006 rfl buffer005

private theorem buffer200 :
    strictStarts anchor 512 102400 (chunk200.word ++ chunk201.word) = true := by decide +kernel

theorem range200 : coveredStarts anchor 512 102400 (witness.drop 102400) = true :=
  ofBuffer 200 (by decide) chunk200 chunk201 rfl buffer200

theorem pilotPair : coveredStarts anchor 1024 2048 (witness.drop 2048) = true :=
  join 2048 512 512 range004 range005

theorem pilotFar : coveredStarts anchor 512 102400 (witness.drop 102400) = true :=
  range200

end ZiminF36.Lower
