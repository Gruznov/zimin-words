import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer072 :
    strictStarts anchor 512 36864 (chunk072.word ++ chunk073.word) = true := by decide +kernel

theorem range072 : coveredStarts anchor 512 36864 (witness.drop 36864) = true :=
  ofBuffer 72 (by decide) chunk072 chunk073 rfl buffer072

private theorem buffer073 :
    strictStarts anchor 512 37376 (chunk073.word ++ chunk074.word) = true := by decide +kernel

theorem range073 : coveredStarts anchor 512 37376 (witness.drop 37376) = true :=
  ofBuffer 73 (by decide) chunk073 chunk074 rfl buffer073

private theorem buffer074 :
    strictStarts anchor 512 37888 (chunk074.word ++ chunk075.word) = true := by decide +kernel

theorem range074 : coveredStarts anchor 512 37888 (witness.drop 37888) = true :=
  ofBuffer 74 (by decide) chunk074 chunk075 rfl buffer074

private theorem buffer075 :
    strictStarts anchor 512 38400 (chunk075.word ++ chunk076.word) = true := by decide +kernel

theorem range075 : coveredStarts anchor 512 38400 (witness.drop 38400) = true :=
  ofBuffer 75 (by decide) chunk075 chunk076 rfl buffer075

private theorem buffer076 :
    strictStarts anchor 512 38912 (chunk076.word ++ chunk077.word) = true := by decide +kernel

theorem range076 : coveredStarts anchor 512 38912 (witness.drop 38912) = true :=
  ofBuffer 76 (by decide) chunk076 chunk077 rfl buffer076

private theorem buffer077 :
    strictStarts anchor 512 39424 (chunk077.word ++ chunk078.word) = true := by decide +kernel

theorem range077 : coveredStarts anchor 512 39424 (witness.drop 39424) = true :=
  ofBuffer 77 (by decide) chunk077 chunk078 rfl buffer077

private theorem buffer078 :
    strictStarts anchor 512 39936 (chunk078.word ++ chunk079.word) = true := by decide +kernel

theorem range078 : coveredStarts anchor 512 39936 (witness.drop 39936) = true :=
  ofBuffer 78 (by decide) chunk078 chunk079 rfl buffer078

private theorem buffer079 :
    strictStarts anchor 512 40448 (chunk079.word ++ chunk080.word) = true := by decide +kernel

theorem range079 : coveredStarts anchor 512 40448 (witness.drop 40448) = true :=
  ofBuffer 79 (by decide) chunk079 chunk080 rfl buffer079

end ZiminF36.Lower
