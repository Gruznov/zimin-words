import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer0006 : strictStarts anchor 512 3072 (chunk0006.word ++ chunk0007.word) = true := by
  decide +kernel

theorem range0006 : coveredStarts anchor 512 3072 (witness.drop 3072) = true :=
  ofBuffer 3072 chunk0006 chunk0007 at0006_0007 at0007_0008 size0006_0007 buffer0006

private theorem buffer0007 : strictStarts anchor 512 3584 (chunk0007.word ++ chunk0008.word) = true := by
  decide +kernel

theorem range0007 : coveredStarts anchor 512 3584 (witness.drop 3584) = true :=
  ofBuffer 3584 chunk0007 chunk0008 at0007_0008 at0008_0009 size0007_0008 buffer0007

private theorem buffer0008 : strictStarts anchor 512 4096 (chunk0008.word ++ chunk0009.word) = true := by
  decide +kernel

theorem range0008 : coveredStarts anchor 512 4096 (witness.drop 4096) = true :=
  ofBuffer 4096 chunk0008 chunk0009 at0008_0009 at0009_0010 size0008_0009 buffer0008

private theorem buffer0009 : strictStarts anchor 512 4608 (chunk0009.word ++ chunk0010.word) = true := by
  decide +kernel

theorem range0009 : coveredStarts anchor 512 4608 (witness.drop 4608) = true :=
  ofBuffer 4608 chunk0009 chunk0010 at0009_0010 at0010_0011 size0009_0010 buffer0009

private theorem buffer0010 : strictStarts anchor 512 5120 (chunk0010.word ++ chunk0011.word) = true := by
  decide +kernel

theorem range0010 : coveredStarts anchor 512 5120 (witness.drop 5120) = true :=
  ofBuffer 5120 chunk0010 chunk0011 at0010_0011 at0011_0012 size0010_0011 buffer0010

private theorem buffer0011 : strictStarts anchor 512 5632 (chunk0011.word ++ chunk0012.word) = true := by
  decide +kernel

theorem range0011 : coveredStarts anchor 512 5632 (witness.drop 5632) = true :=
  ofBuffer 5632 chunk0011 chunk0012 at0011_0012 at0012_0013 size0011_0012 buffer0011

private theorem buffer0012 : strictStarts anchor 512 6144 (chunk0012.word ++ chunk0013.word) = true := by
  decide +kernel

theorem range0012 : coveredStarts anchor 512 6144 (witness.drop 6144) = true :=
  ofBuffer 6144 chunk0012 chunk0013 at0012_0013 at0013_0014 size0012_0013 buffer0012

private theorem buffer0013 : strictStarts anchor 512 6656 (chunk0013.word ++ chunk0014.word) = true := by
  decide +kernel

theorem range0013 : coveredStarts anchor 512 6656 (witness.drop 6656) = true :=
  ofBuffer 6656 chunk0013 chunk0014 at0013_0014 at0014_0015 size0013_0014 buffer0013

private theorem buffer0015 : strictStarts anchor 512 7680 (chunk0015.word ++ chunk0016.word) = true := by
  decide +kernel

theorem range0015 : coveredStarts anchor 512 7680 (witness.drop 7680) = true :=
  ofBuffer 7680 chunk0015 chunk0016 at0015_0016 at0016_0017 size0015_0016 buffer0015

end ZiminF37.Lower
