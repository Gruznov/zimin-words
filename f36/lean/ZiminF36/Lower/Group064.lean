import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer064 :
    strictStarts anchor 512 32768 (chunk064.word ++ chunk065.word) = true := by decide +kernel

theorem range064 : coveredStarts anchor 512 32768 (witness.drop 32768) = true :=
  ofBuffer 64 (by decide) chunk064 chunk065 rfl buffer064

private theorem buffer065 :
    strictStarts anchor 512 33280 (chunk065.word ++ chunk066.word) = true := by decide +kernel

theorem range065 : coveredStarts anchor 512 33280 (witness.drop 33280) = true :=
  ofBuffer 65 (by decide) chunk065 chunk066 rfl buffer065

private theorem buffer066 :
    strictStarts anchor 512 33792 (chunk066.word ++ chunk067.word) = true := by decide +kernel

theorem range066 : coveredStarts anchor 512 33792 (witness.drop 33792) = true :=
  ofBuffer 66 (by decide) chunk066 chunk067 rfl buffer066

private theorem buffer067 :
    strictStarts anchor 512 34304 (chunk067.word ++ chunk068.word) = true := by decide +kernel

theorem range067 : coveredStarts anchor 512 34304 (witness.drop 34304) = true :=
  ofBuffer 67 (by decide) chunk067 chunk068 rfl buffer067

private theorem buffer068 :
    strictStarts anchor 512 34816 (chunk068.word ++ chunk069.word) = true := by decide +kernel

theorem range068 : coveredStarts anchor 512 34816 (witness.drop 34816) = true :=
  ofBuffer 68 (by decide) chunk068 chunk069 rfl buffer068

private theorem buffer069 :
    strictStarts anchor 512 35328 (chunk069.word ++ chunk070.word) = true := by decide +kernel

theorem range069 : coveredStarts anchor 512 35328 (witness.drop 35328) = true :=
  ofBuffer 69 (by decide) chunk069 chunk070 rfl buffer069

private theorem buffer070 :
    strictStarts anchor 512 35840 (chunk070.word ++ chunk071.word) = true := by decide +kernel

theorem range070 : coveredStarts anchor 512 35840 (witness.drop 35840) = true :=
  ofBuffer 70 (by decide) chunk070 chunk071 rfl buffer070

private theorem buffer071 :
    strictStarts anchor 512 36352 (chunk071.word ++ chunk072.word) = true := by decide +kernel

theorem range071 : coveredStarts anchor 512 36352 (witness.drop 36352) = true :=
  ofBuffer 71 (by decide) chunk071 chunk072 rfl buffer071

end ZiminF36.Lower
