import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer024 :
    strictStarts anchor 512 12288 (chunk024.word ++ chunk025.word) = true := by decide +kernel

theorem range024 : coveredStarts anchor 512 12288 (witness.drop 12288) = true :=
  ofBuffer 24 (by decide) chunk024 chunk025 rfl buffer024

private theorem buffer025 :
    strictStarts anchor 512 12800 (chunk025.word ++ chunk026.word) = true := by decide +kernel

theorem range025 : coveredStarts anchor 512 12800 (witness.drop 12800) = true :=
  ofBuffer 25 (by decide) chunk025 chunk026 rfl buffer025

private theorem buffer026 :
    strictStarts anchor 512 13312 (chunk026.word ++ chunk027.word) = true := by decide +kernel

theorem range026 : coveredStarts anchor 512 13312 (witness.drop 13312) = true :=
  ofBuffer 26 (by decide) chunk026 chunk027 rfl buffer026

private theorem buffer027 :
    strictStarts anchor 512 13824 (chunk027.word ++ chunk028.word) = true := by decide +kernel

theorem range027 : coveredStarts anchor 512 13824 (witness.drop 13824) = true :=
  ofBuffer 27 (by decide) chunk027 chunk028 rfl buffer027

private theorem buffer028 :
    strictStarts anchor 512 14336 (chunk028.word ++ chunk029.word) = true := by decide +kernel

theorem range028 : coveredStarts anchor 512 14336 (witness.drop 14336) = true :=
  ofBuffer 28 (by decide) chunk028 chunk029 rfl buffer028

private theorem buffer029 :
    strictStarts anchor 512 14848 (chunk029.word ++ chunk030.word) = true := by decide +kernel

theorem range029 : coveredStarts anchor 512 14848 (witness.drop 14848) = true :=
  ofBuffer 29 (by decide) chunk029 chunk030 rfl buffer029

private theorem buffer030 :
    strictStarts anchor 512 15360 (chunk030.word ++ chunk031.word) = true := by decide +kernel

theorem range030 : coveredStarts anchor 512 15360 (witness.drop 15360) = true :=
  ofBuffer 30 (by decide) chunk030 chunk031 rfl buffer030

private theorem buffer031 :
    strictStarts anchor 512 15872 (chunk031.word ++ chunk032.word) = true := by decide +kernel

theorem range031 : coveredStarts anchor 512 15872 (witness.drop 15872) = true :=
  ofBuffer 31 (by decide) chunk031 chunk032 rfl buffer031

end ZiminF36.Lower
