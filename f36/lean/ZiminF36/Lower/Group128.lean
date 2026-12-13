import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer128 :
    strictStarts anchor 512 65536 (chunk128.word ++ chunk129.word) = true := by decide +kernel

theorem range128 : coveredStarts anchor 512 65536 (witness.drop 65536) = true :=
  ofBuffer 128 (by decide) chunk128 chunk129 rfl buffer128

private theorem buffer129 :
    strictStarts anchor 512 66048 (chunk129.word ++ chunk130.word) = true := by decide +kernel

theorem range129 : coveredStarts anchor 512 66048 (witness.drop 66048) = true :=
  ofBuffer 129 (by decide) chunk129 chunk130 rfl buffer129

private theorem buffer130 :
    strictStarts anchor 512 66560 (chunk130.word ++ chunk131.word) = true := by decide +kernel

theorem range130 : coveredStarts anchor 512 66560 (witness.drop 66560) = true :=
  ofBuffer 130 (by decide) chunk130 chunk131 rfl buffer130

private theorem buffer131 :
    strictStarts anchor 512 67072 (chunk131.word ++ chunk132.word) = true := by decide +kernel

theorem range131 : coveredStarts anchor 512 67072 (witness.drop 67072) = true :=
  ofBuffer 131 (by decide) chunk131 chunk132 rfl buffer131

private theorem buffer132 :
    strictStarts anchor 512 67584 (chunk132.word ++ chunk133.word) = true := by decide +kernel

theorem range132 : coveredStarts anchor 512 67584 (witness.drop 67584) = true :=
  ofBuffer 132 (by decide) chunk132 chunk133 rfl buffer132

private theorem buffer133 :
    strictStarts anchor 512 68096 (chunk133.word ++ chunk134.word) = true := by decide +kernel

theorem range133 : coveredStarts anchor 512 68096 (witness.drop 68096) = true :=
  ofBuffer 133 (by decide) chunk133 chunk134 rfl buffer133

private theorem buffer134 :
    strictStarts anchor 512 68608 (chunk134.word ++ chunk135.word) = true := by decide +kernel

theorem range134 : coveredStarts anchor 512 68608 (witness.drop 68608) = true :=
  ofBuffer 134 (by decide) chunk134 chunk135 rfl buffer134

private theorem buffer135 :
    strictStarts anchor 512 69120 (chunk135.word ++ chunk136.word) = true := by decide +kernel

theorem range135 : coveredStarts anchor 512 69120 (witness.drop 69120) = true :=
  ofBuffer 135 (by decide) chunk135 chunk136 rfl buffer135

end ZiminF36.Lower
