import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer120 :
    strictStarts anchor 512 61440 (chunk120.word ++ chunk121.word) = true := by decide +kernel

theorem range120 : coveredStarts anchor 512 61440 (witness.drop 61440) = true :=
  ofBuffer 120 (by decide) chunk120 chunk121 rfl buffer120

private theorem buffer121 :
    strictStarts anchor 512 61952 (chunk121.word ++ chunk122.word) = true := by decide +kernel

theorem range121 : coveredStarts anchor 512 61952 (witness.drop 61952) = true :=
  ofBuffer 121 (by decide) chunk121 chunk122 rfl buffer121

private theorem buffer122 :
    strictStarts anchor 512 62464 (chunk122.word ++ chunk123.word) = true := by decide +kernel

theorem range122 : coveredStarts anchor 512 62464 (witness.drop 62464) = true :=
  ofBuffer 122 (by decide) chunk122 chunk123 rfl buffer122

private theorem buffer123 :
    strictStarts anchor 512 62976 (chunk123.word ++ chunk124.word) = true := by decide +kernel

theorem range123 : coveredStarts anchor 512 62976 (witness.drop 62976) = true :=
  ofBuffer 123 (by decide) chunk123 chunk124 rfl buffer123

private theorem buffer124 :
    strictStarts anchor 512 63488 (chunk124.word ++ chunk125.word) = true := by decide +kernel

theorem range124 : coveredStarts anchor 512 63488 (witness.drop 63488) = true :=
  ofBuffer 124 (by decide) chunk124 chunk125 rfl buffer124

private theorem buffer125 :
    strictStarts anchor 512 64000 (chunk125.word ++ chunk126.word) = true := by decide +kernel

theorem range125 : coveredStarts anchor 512 64000 (witness.drop 64000) = true :=
  ofBuffer 125 (by decide) chunk125 chunk126 rfl buffer125

private theorem buffer126 :
    strictStarts anchor 512 64512 (chunk126.word ++ chunk127.word) = true := by decide +kernel

theorem range126 : coveredStarts anchor 512 64512 (witness.drop 64512) = true :=
  ofBuffer 126 (by decide) chunk126 chunk127 rfl buffer126

private theorem buffer127 :
    strictStarts anchor 512 65024 (chunk127.word ++ chunk128.word) = true := by decide +kernel

theorem range127 : coveredStarts anchor 512 65024 (witness.drop 65024) = true :=
  ofBuffer 127 (by decide) chunk127 chunk128 rfl buffer127

end ZiminF36.Lower
