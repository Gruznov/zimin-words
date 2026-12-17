import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer0002 : strictStarts anchor 512 1024 (chunk0002.word ++ chunk0003.word) = true := by
  decide +kernel

theorem range0002 : coveredStarts anchor 512 1024 (witness.drop 1024) = true :=
  ofBuffer 1024 chunk0002 chunk0003 at0002_0003 at0003_0004 size0002_0003 buffer0002

private theorem buffer0003 : strictStarts anchor 512 1536 (chunk0003.word ++ chunk0004.word) = true := by
  decide +kernel

theorem range0003 : coveredStarts anchor 512 1536 (witness.drop 1536) = true :=
  ofBuffer 1536 chunk0003 chunk0004 at0003_0004 at0004_0005 size0003_0004 buffer0003

private theorem buffer0004 : strictStarts anchor 512 2048 (chunk0004.word ++ chunk0005.word) = true := by
  decide +kernel

theorem range0004 : coveredStarts anchor 512 2048 (witness.drop 2048) = true :=
  ofBuffer 2048 chunk0004 chunk0005 at0004_0005 at0005_0006 size0004_0005 buffer0004

private theorem buffer0005 : strictStarts anchor 512 2560 (chunk0005.word ++ chunk0006.word) = true := by
  decide +kernel

theorem range0005 : coveredStarts anchor 512 2560 (witness.drop 2560) = true :=
  ofBuffer 2560 chunk0005 chunk0006 at0005_0006 at0006_0007 size0005_0006 buffer0005

end ZiminF37.Lower
