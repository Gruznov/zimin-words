import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer088 :
    strictStarts anchor 512 45056 (chunk088.word ++ chunk089.word) = true := by decide +kernel

theorem range088 : coveredStarts anchor 512 45056 (witness.drop 45056) = true :=
  ofBuffer 88 (by decide) chunk088 chunk089 rfl buffer088

private theorem buffer089 :
    strictStarts anchor 512 45568 (chunk089.word ++ chunk090.word) = true := by decide +kernel

theorem range089 : coveredStarts anchor 512 45568 (witness.drop 45568) = true :=
  ofBuffer 89 (by decide) chunk089 chunk090 rfl buffer089

private theorem buffer090 :
    strictStarts anchor 512 46080 (chunk090.word ++ chunk091.word) = true := by decide +kernel

theorem range090 : coveredStarts anchor 512 46080 (witness.drop 46080) = true :=
  ofBuffer 90 (by decide) chunk090 chunk091 rfl buffer090

private theorem buffer091 :
    strictStarts anchor 512 46592 (chunk091.word ++ chunk092.word) = true := by decide +kernel

theorem range091 : coveredStarts anchor 512 46592 (witness.drop 46592) = true :=
  ofBuffer 91 (by decide) chunk091 chunk092 rfl buffer091

private theorem buffer092 :
    strictStarts anchor 512 47104 (chunk092.word ++ chunk093.word) = true := by decide +kernel

theorem range092 : coveredStarts anchor 512 47104 (witness.drop 47104) = true :=
  ofBuffer 92 (by decide) chunk092 chunk093 rfl buffer092

private theorem buffer093 :
    strictStarts anchor 512 47616 (chunk093.word ++ chunk094.word) = true := by decide +kernel

theorem range093 : coveredStarts anchor 512 47616 (witness.drop 47616) = true :=
  ofBuffer 93 (by decide) chunk093 chunk094 rfl buffer093

private theorem buffer094 :
    strictStarts anchor 512 48128 (chunk094.word ++ chunk095.word) = true := by decide +kernel

theorem range094 : coveredStarts anchor 512 48128 (witness.drop 48128) = true :=
  ofBuffer 94 (by decide) chunk094 chunk095 rfl buffer094

private theorem buffer095 :
    strictStarts anchor 512 48640 (chunk095.word ++ chunk096.word) = true := by decide +kernel

theorem range095 : coveredStarts anchor 512 48640 (witness.drop 48640) = true :=
  ofBuffer 95 (by decide) chunk095 chunk096 rfl buffer095

end ZiminF36.Lower
