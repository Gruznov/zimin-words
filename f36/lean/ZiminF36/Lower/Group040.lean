import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer040 :
    strictStarts anchor 512 20480 (chunk040.word ++ chunk041.word) = true := by decide +kernel

theorem range040 : coveredStarts anchor 512 20480 (witness.drop 20480) = true :=
  ofBuffer 40 (by decide) chunk040 chunk041 rfl buffer040

private theorem buffer041 :
    strictStarts anchor 512 20992 (chunk041.word ++ chunk042.word) = true := by decide +kernel

theorem range041 : coveredStarts anchor 512 20992 (witness.drop 20992) = true :=
  ofBuffer 41 (by decide) chunk041 chunk042 rfl buffer041

private theorem buffer042 :
    strictStarts anchor 512 21504 (chunk042.word ++ chunk043.word) = true := by decide +kernel

theorem range042 : coveredStarts anchor 512 21504 (witness.drop 21504) = true :=
  ofBuffer 42 (by decide) chunk042 chunk043 rfl buffer042

private theorem buffer043 :
    strictStarts anchor 512 22016 (chunk043.word ++ chunk044.word) = true := by decide +kernel

theorem range043 : coveredStarts anchor 512 22016 (witness.drop 22016) = true :=
  ofBuffer 43 (by decide) chunk043 chunk044 rfl buffer043

private theorem buffer044 :
    strictStarts anchor 512 22528 (chunk044.word ++ chunk045.word) = true := by decide +kernel

theorem range044 : coveredStarts anchor 512 22528 (witness.drop 22528) = true :=
  ofBuffer 44 (by decide) chunk044 chunk045 rfl buffer044

private theorem buffer045 :
    strictStarts anchor 512 23040 (chunk045.word ++ chunk046.word) = true := by decide +kernel

theorem range045 : coveredStarts anchor 512 23040 (witness.drop 23040) = true :=
  ofBuffer 45 (by decide) chunk045 chunk046 rfl buffer045

private theorem buffer046 :
    strictStarts anchor 512 23552 (chunk046.word ++ chunk047.word) = true := by decide +kernel

theorem range046 : coveredStarts anchor 512 23552 (witness.drop 23552) = true :=
  ofBuffer 46 (by decide) chunk046 chunk047 rfl buffer046

private theorem buffer047 :
    strictStarts anchor 512 24064 (chunk047.word ++ chunk048.word) = true := by decide +kernel

theorem range047 : coveredStarts anchor 512 24064 (witness.drop 24064) = true :=
  ofBuffer 47 (by decide) chunk047 chunk048 rfl buffer047

end ZiminF36.Lower
