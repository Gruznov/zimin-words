import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer008 :
    strictStarts anchor 512 4096 (chunk008.word ++ chunk009.word) = true := by decide +kernel

theorem range008 : coveredStarts anchor 512 4096 (witness.drop 4096) = true :=
  ofBuffer 8 (by decide) chunk008 chunk009 rfl buffer008

private theorem buffer009 :
    strictStarts anchor 512 4608 (chunk009.word ++ chunk010.word) = true := by decide +kernel

theorem range009 : coveredStarts anchor 512 4608 (witness.drop 4608) = true :=
  ofBuffer 9 (by decide) chunk009 chunk010 rfl buffer009

private theorem buffer010 :
    strictStarts anchor 512 5120 (chunk010.word ++ chunk011.word) = true := by decide +kernel

theorem range010 : coveredStarts anchor 512 5120 (witness.drop 5120) = true :=
  ofBuffer 10 (by decide) chunk010 chunk011 rfl buffer010

private theorem buffer011 :
    strictStarts anchor 512 5632 (chunk011.word ++ chunk012.word) = true := by decide +kernel

theorem range011 : coveredStarts anchor 512 5632 (witness.drop 5632) = true :=
  ofBuffer 11 (by decide) chunk011 chunk012 rfl buffer011

private theorem buffer012 :
    strictStarts anchor 512 6144 (chunk012.word ++ chunk013.word) = true := by decide +kernel

theorem range012 : coveredStarts anchor 512 6144 (witness.drop 6144) = true :=
  ofBuffer 12 (by decide) chunk012 chunk013 rfl buffer012

private theorem buffer013 :
    strictStarts anchor 512 6656 (chunk013.word ++ chunk014.word) = true := by decide +kernel

theorem range013 : coveredStarts anchor 512 6656 (witness.drop 6656) = true :=
  ofBuffer 13 (by decide) chunk013 chunk014 rfl buffer013

private theorem buffer014 :
    strictStarts anchor 512 7168 (chunk014.word ++ chunk015.word) = true := by decide +kernel

theorem range014 : coveredStarts anchor 512 7168 (witness.drop 7168) = true :=
  ofBuffer 14 (by decide) chunk014 chunk015 rfl buffer014

private theorem buffer015 :
    strictStarts anchor 512 7680 (chunk015.word ++ chunk016.word) = true := by decide +kernel

theorem range015 : coveredStarts anchor 512 7680 (witness.drop 7680) = true :=
  ofBuffer 15 (by decide) chunk015 chunk016 rfl buffer015

end ZiminF36.Lower
