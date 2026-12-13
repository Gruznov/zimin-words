import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer080 :
    strictStarts anchor 512 40960 (chunk080.word ++ chunk081.word) = true := by decide +kernel

theorem range080 : coveredStarts anchor 512 40960 (witness.drop 40960) = true :=
  ofBuffer 80 (by decide) chunk080 chunk081 rfl buffer080

private theorem buffer081 :
    strictStarts anchor 512 41472 (chunk081.word ++ chunk082.word) = true := by decide +kernel

theorem range081 : coveredStarts anchor 512 41472 (witness.drop 41472) = true :=
  ofBuffer 81 (by decide) chunk081 chunk082 rfl buffer081

private theorem buffer082 :
    strictStarts anchor 512 41984 (chunk082.word ++ chunk083.word) = true := by decide +kernel

theorem range082 : coveredStarts anchor 512 41984 (witness.drop 41984) = true :=
  ofBuffer 82 (by decide) chunk082 chunk083 rfl buffer082

private theorem buffer083 :
    strictStarts anchor 512 42496 (chunk083.word ++ chunk084.word) = true := by decide +kernel

theorem range083 : coveredStarts anchor 512 42496 (witness.drop 42496) = true :=
  ofBuffer 83 (by decide) chunk083 chunk084 rfl buffer083

private theorem buffer084 :
    strictStarts anchor 512 43008 (chunk084.word ++ chunk085.word) = true := by decide +kernel

theorem range084 : coveredStarts anchor 512 43008 (witness.drop 43008) = true :=
  ofBuffer 84 (by decide) chunk084 chunk085 rfl buffer084

private theorem buffer085 :
    strictStarts anchor 512 43520 (chunk085.word ++ chunk086.word) = true := by decide +kernel

theorem range085 : coveredStarts anchor 512 43520 (witness.drop 43520) = true :=
  ofBuffer 85 (by decide) chunk085 chunk086 rfl buffer085

private theorem buffer086 :
    strictStarts anchor 512 44032 (chunk086.word ++ chunk087.word) = true := by decide +kernel

theorem range086 : coveredStarts anchor 512 44032 (witness.drop 44032) = true :=
  ofBuffer 86 (by decide) chunk086 chunk087 rfl buffer086

private theorem buffer087 :
    strictStarts anchor 512 44544 (chunk087.word ++ chunk088.word) = true := by decide +kernel

theorem range087 : coveredStarts anchor 512 44544 (witness.drop 44544) = true :=
  ofBuffer 87 (by decide) chunk087 chunk088 rfl buffer087

end ZiminF36.Lower
