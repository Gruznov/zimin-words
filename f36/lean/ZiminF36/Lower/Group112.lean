import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer112 :
    strictStarts anchor 512 57344 (chunk112.word ++ chunk113.word) = true := by decide +kernel

theorem range112 : coveredStarts anchor 512 57344 (witness.drop 57344) = true :=
  ofBuffer 112 (by decide) chunk112 chunk113 rfl buffer112

private theorem buffer113 :
    strictStarts anchor 512 57856 (chunk113.word ++ chunk114.word) = true := by decide +kernel

theorem range113 : coveredStarts anchor 512 57856 (witness.drop 57856) = true :=
  ofBuffer 113 (by decide) chunk113 chunk114 rfl buffer113

private theorem buffer114 :
    strictStarts anchor 512 58368 (chunk114.word ++ chunk115.word) = true := by decide +kernel

theorem range114 : coveredStarts anchor 512 58368 (witness.drop 58368) = true :=
  ofBuffer 114 (by decide) chunk114 chunk115 rfl buffer114

private theorem buffer115 :
    strictStarts anchor 512 58880 (chunk115.word ++ chunk116.word) = true := by decide +kernel

theorem range115 : coveredStarts anchor 512 58880 (witness.drop 58880) = true :=
  ofBuffer 115 (by decide) chunk115 chunk116 rfl buffer115

private theorem buffer116 :
    strictStarts anchor 512 59392 (chunk116.word ++ chunk117.word) = true := by decide +kernel

theorem range116 : coveredStarts anchor 512 59392 (witness.drop 59392) = true :=
  ofBuffer 116 (by decide) chunk116 chunk117 rfl buffer116

private theorem buffer117 :
    strictStarts anchor 512 59904 (chunk117.word ++ chunk118.word) = true := by decide +kernel

theorem range117 : coveredStarts anchor 512 59904 (witness.drop 59904) = true :=
  ofBuffer 117 (by decide) chunk117 chunk118 rfl buffer117

private theorem buffer118 :
    strictStarts anchor 512 60416 (chunk118.word ++ chunk119.word) = true := by decide +kernel

theorem range118 : coveredStarts anchor 512 60416 (witness.drop 60416) = true :=
  ofBuffer 118 (by decide) chunk118 chunk119 rfl buffer118

private theorem buffer119 :
    strictStarts anchor 512 60928 (chunk119.word ++ chunk120.word) = true := by decide +kernel

theorem range119 : coveredStarts anchor 512 60928 (witness.drop 60928) = true :=
  ofBuffer 119 (by decide) chunk119 chunk120 rfl buffer119

end ZiminF36.Lower
