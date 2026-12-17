import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer0080 : strictStarts anchor 512 40960 (chunk0080.word ++ chunk0081.word) = true := by
  decide +kernel

theorem range0080 : coveredStarts anchor 512 40960 (witness.drop 40960) = true :=
  ofBuffer 40960 chunk0080 chunk0081 at0080_0081 at0081_0082 size0080_0081 buffer0080

private theorem buffer0081 : strictStarts anchor 512 41472 (chunk0081.word ++ chunk0082.word) = true := by
  decide +kernel

theorem range0081 : coveredStarts anchor 512 41472 (witness.drop 41472) = true :=
  ofBuffer 41472 chunk0081 chunk0082 at0081_0082 at0082_0083 size0081_0082 buffer0081

private theorem buffer0082 : strictStarts anchor 512 41984 (chunk0082.word ++ chunk0083.word) = true := by
  decide +kernel

theorem range0082 : coveredStarts anchor 512 41984 (witness.drop 41984) = true :=
  ofBuffer 41984 chunk0082 chunk0083 at0082_0083 at0083_0084 size0082_0083 buffer0082

private theorem buffer0083 : strictStarts anchor 512 42496 (chunk0083.word ++ chunk0084.word) = true := by
  decide +kernel

theorem range0083 : coveredStarts anchor 512 42496 (witness.drop 42496) = true :=
  ofBuffer 42496 chunk0083 chunk0084 at0083_0084 at0084_0085 size0083_0084 buffer0083

private theorem buffer0084 : strictStarts anchor 512 43008 (chunk0084.word ++ chunk0085.word) = true := by
  decide +kernel

theorem range0084 : coveredStarts anchor 512 43008 (witness.drop 43008) = true :=
  ofBuffer 43008 chunk0084 chunk0085 at0084_0085 at0085_0086 size0084_0085 buffer0084

private theorem buffer0085 : strictStarts anchor 512 43520 (chunk0085.word ++ chunk0086.word) = true := by
  decide +kernel

theorem range0085 : coveredStarts anchor 512 43520 (witness.drop 43520) = true :=
  ofBuffer 43520 chunk0085 chunk0086 at0085_0086 at0086_0087 size0085_0086 buffer0085

private theorem buffer0086 : strictStarts anchor 512 44032 (chunk0086.word ++ chunk0087.word) = true := by
  decide +kernel

theorem range0086 : coveredStarts anchor 512 44032 (witness.drop 44032) = true :=
  ofBuffer 44032 chunk0086 chunk0087 at0086_0087 at0087_0088 size0086_0087 buffer0086

private theorem buffer0087 : strictStarts anchor 512 44544 (chunk0087.word ++ chunk0088.word) = true := by
  decide +kernel

theorem range0087 : coveredStarts anchor 512 44544 (witness.drop 44544) = true :=
  ofBuffer 44544 chunk0087 chunk0088 at0087_0088 at0088_0089 size0087_0088 buffer0087

private theorem buffer0088 : strictStarts anchor 512 45056 (chunk0088.word ++ chunk0089.word) = true := by
  decide +kernel

theorem range0088 : coveredStarts anchor 512 45056 (witness.drop 45056) = true :=
  ofBuffer 45056 chunk0088 chunk0089 at0088_0089 at0089_0090 size0088_0089 buffer0088

private theorem buffer0089 : strictStarts anchor 512 45568 (chunk0089.word ++ chunk0090.word) = true := by
  decide +kernel

theorem range0089 : coveredStarts anchor 512 45568 (witness.drop 45568) = true :=
  ofBuffer 45568 chunk0089 chunk0090 at0089_0090 at0090_0091 size0089_0090 buffer0089

private theorem buffer0090 : strictStarts anchor 512 46080 (chunk0090.word ++ chunk0091.word) = true := by
  decide +kernel

theorem range0090 : coveredStarts anchor 512 46080 (witness.drop 46080) = true :=
  ofBuffer 46080 chunk0090 chunk0091 at0090_0091 at0091_0092 size0090_0091 buffer0090

private theorem buffer0091 : strictStarts anchor 512 46592 (chunk0091.word ++ chunk0092.word) = true := by
  decide +kernel

theorem range0091 : coveredStarts anchor 512 46592 (witness.drop 46592) = true :=
  ofBuffer 46592 chunk0091 chunk0092 at0091_0092 at0092_0093 size0091_0092 buffer0091

private theorem buffer0092 : strictStarts anchor 512 47104 (chunk0092.word ++ chunk0093.word) = true := by
  decide +kernel

theorem range0092 : coveredStarts anchor 512 47104 (witness.drop 47104) = true :=
  ofBuffer 47104 chunk0092 chunk0093 at0092_0093 at0093_0094 size0092_0093 buffer0092

private theorem buffer0093 : strictStarts anchor 512 47616 (chunk0093.word ++ chunk0094.word) = true := by
  decide +kernel

theorem range0093 : coveredStarts anchor 512 47616 (witness.drop 47616) = true :=
  ofBuffer 47616 chunk0093 chunk0094 at0093_0094 at0094_0095 size0093_0094 buffer0093

private theorem buffer0094 : strictStarts anchor 512 48128 (chunk0094.word ++ chunk0095.word) = true := by
  decide +kernel

theorem range0094 : coveredStarts anchor 512 48128 (witness.drop 48128) = true :=
  ofBuffer 48128 chunk0094 chunk0095 at0094_0095 at0095_0096 size0094_0095 buffer0094

private theorem buffer0095 : strictStarts anchor 512 48640 (chunk0095.word ++ chunk0096.word) = true := by
  decide +kernel

theorem range0095 : coveredStarts anchor 512 48640 (witness.drop 48640) = true :=
  ofBuffer 48640 chunk0095 chunk0096 at0095_0096 at0096_0097 size0095_0096 buffer0095

end ZiminF37.Lower
