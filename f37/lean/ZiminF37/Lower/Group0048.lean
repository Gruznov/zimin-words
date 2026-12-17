import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer0048 : strictStarts anchor 512 24576 (chunk0048.word ++ chunk0049.word) = true := by
  decide +kernel

theorem range0048 : coveredStarts anchor 512 24576 (witness.drop 24576) = true :=
  ofBuffer 24576 chunk0048 chunk0049 at0048_0049 at0049_0050 size0048_0049 buffer0048

private theorem buffer0049 : strictStarts anchor 512 25088 (chunk0049.word ++ chunk0050.word) = true := by
  decide +kernel

theorem range0049 : coveredStarts anchor 512 25088 (witness.drop 25088) = true :=
  ofBuffer 25088 chunk0049 chunk0050 at0049_0050 at0050_0051 size0049_0050 buffer0049

private theorem buffer0050 : strictStarts anchor 512 25600 (chunk0050.word ++ chunk0051.word) = true := by
  decide +kernel

theorem range0050 : coveredStarts anchor 512 25600 (witness.drop 25600) = true :=
  ofBuffer 25600 chunk0050 chunk0051 at0050_0051 at0051_0052 size0050_0051 buffer0050

private theorem buffer0051 : strictStarts anchor 512 26112 (chunk0051.word ++ chunk0052.word) = true := by
  decide +kernel

theorem range0051 : coveredStarts anchor 512 26112 (witness.drop 26112) = true :=
  ofBuffer 26112 chunk0051 chunk0052 at0051_0052 at0052_0053 size0051_0052 buffer0051

private theorem buffer0052 : strictStarts anchor 512 26624 (chunk0052.word ++ chunk0053.word) = true := by
  decide +kernel

theorem range0052 : coveredStarts anchor 512 26624 (witness.drop 26624) = true :=
  ofBuffer 26624 chunk0052 chunk0053 at0052_0053 at0053_0054 size0052_0053 buffer0052

private theorem buffer0053 : strictStarts anchor 512 27136 (chunk0053.word ++ chunk0054.word) = true := by
  decide +kernel

theorem range0053 : coveredStarts anchor 512 27136 (witness.drop 27136) = true :=
  ofBuffer 27136 chunk0053 chunk0054 at0053_0054 at0054_0055 size0053_0054 buffer0053

private theorem buffer0054 : strictStarts anchor 512 27648 (chunk0054.word ++ chunk0055.word) = true := by
  decide +kernel

theorem range0054 : coveredStarts anchor 512 27648 (witness.drop 27648) = true :=
  ofBuffer 27648 chunk0054 chunk0055 at0054_0055 at0055_0056 size0054_0055 buffer0054

private theorem buffer0055 : strictStarts anchor 512 28160 (chunk0055.word ++ chunk0056.word) = true := by
  decide +kernel

theorem range0055 : coveredStarts anchor 512 28160 (witness.drop 28160) = true :=
  ofBuffer 28160 chunk0055 chunk0056 at0055_0056 at0056_0057 size0055_0056 buffer0055

private theorem buffer0056 : strictStarts anchor 512 28672 (chunk0056.word ++ chunk0057.word) = true := by
  decide +kernel

theorem range0056 : coveredStarts anchor 512 28672 (witness.drop 28672) = true :=
  ofBuffer 28672 chunk0056 chunk0057 at0056_0057 at0057_0058 size0056_0057 buffer0056

private theorem buffer0057 : strictStarts anchor 512 29184 (chunk0057.word ++ chunk0058.word) = true := by
  decide +kernel

theorem range0057 : coveredStarts anchor 512 29184 (witness.drop 29184) = true :=
  ofBuffer 29184 chunk0057 chunk0058 at0057_0058 at0058_0059 size0057_0058 buffer0057

private theorem buffer0058 : strictStarts anchor 512 29696 (chunk0058.word ++ chunk0059.word) = true := by
  decide +kernel

theorem range0058 : coveredStarts anchor 512 29696 (witness.drop 29696) = true :=
  ofBuffer 29696 chunk0058 chunk0059 at0058_0059 at0059_0060 size0058_0059 buffer0058

private theorem buffer0059 : strictStarts anchor 512 30208 (chunk0059.word ++ chunk0060.word) = true := by
  decide +kernel

theorem range0059 : coveredStarts anchor 512 30208 (witness.drop 30208) = true :=
  ofBuffer 30208 chunk0059 chunk0060 at0059_0060 at0060_0061 size0059_0060 buffer0059

private theorem buffer0060 : strictStarts anchor 512 30720 (chunk0060.word ++ chunk0061.word) = true := by
  decide +kernel

theorem range0060 : coveredStarts anchor 512 30720 (witness.drop 30720) = true :=
  ofBuffer 30720 chunk0060 chunk0061 at0060_0061 at0061_0062 size0060_0061 buffer0060

private theorem buffer0061 : strictStarts anchor 512 31232 (chunk0061.word ++ chunk0062.word) = true := by
  decide +kernel

theorem range0061 : coveredStarts anchor 512 31232 (witness.drop 31232) = true :=
  ofBuffer 31232 chunk0061 chunk0062 at0061_0062 at0062_0063 size0061_0062 buffer0061

private theorem buffer0062 : strictStarts anchor 512 31744 (chunk0062.word ++ chunk0063.word) = true := by
  decide +kernel

theorem range0062 : coveredStarts anchor 512 31744 (witness.drop 31744) = true :=
  ofBuffer 31744 chunk0062 chunk0063 at0062_0063 at0063_0064 size0062_0063 buffer0062

private theorem buffer0063 : strictStarts anchor 512 32256 (chunk0063.word ++ chunk0064.word) = true := by
  decide +kernel

theorem range0063 : coveredStarts anchor 512 32256 (witness.drop 32256) = true :=
  ofBuffer 32256 chunk0063 chunk0064 at0063_0064 at0064_0065 size0063_0064 buffer0063

end ZiminF37.Lower
