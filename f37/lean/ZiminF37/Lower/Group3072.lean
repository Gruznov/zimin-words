import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer3072 : strictStarts anchor 512 1572864 (chunk3072.word ++ chunk3073.word) = true := by
  decide +kernel

theorem range3072 : coveredStarts anchor 512 1572864 (witness.drop 1572864) = true :=
  ofBuffer 1572864 chunk3072 chunk3073 at3072_3073 at3073_3074 size3072_3073 buffer3072

private theorem buffer3073 : strictStarts anchor 512 1573376 (chunk3073.word ++ chunk3074.word) = true := by
  decide +kernel

theorem range3073 : coveredStarts anchor 512 1573376 (witness.drop 1573376) = true :=
  ofBuffer 1573376 chunk3073 chunk3074 at3073_3074 at3074_3075 size3073_3074 buffer3073

private theorem buffer3074 : strictStarts anchor 512 1573888 (chunk3074.word ++ chunk3075.word) = true := by
  decide +kernel

theorem range3074 : coveredStarts anchor 512 1573888 (witness.drop 1573888) = true :=
  ofBuffer 1573888 chunk3074 chunk3075 at3074_3075 at3075_3076 size3074_3075 buffer3074

private theorem buffer3075 : strictStarts anchor 512 1574400 (chunk3075.word ++ chunk3076.word) = true := by
  decide +kernel

theorem range3075 : coveredStarts anchor 512 1574400 (witness.drop 1574400) = true :=
  ofBuffer 1574400 chunk3075 chunk3076 at3075_3076 at3076_3077 size3075_3076 buffer3075

private theorem buffer3076 : strictStarts anchor 512 1574912 (chunk3076.word ++ chunk3077.word) = true := by
  decide +kernel

theorem range3076 : coveredStarts anchor 512 1574912 (witness.drop 1574912) = true :=
  ofBuffer 1574912 chunk3076 chunk3077 at3076_3077 at3077_3078 size3076_3077 buffer3076

private theorem buffer3077 : strictStarts anchor 512 1575424 (chunk3077.word ++ chunk3078.word) = true := by
  decide +kernel

theorem range3077 : coveredStarts anchor 512 1575424 (witness.drop 1575424) = true :=
  ofBuffer 1575424 chunk3077 chunk3078 at3077_3078 at3078_3079 size3077_3078 buffer3077

private theorem buffer3078 : strictStarts anchor 512 1575936 (chunk3078.word ++ chunk3079.word) = true := by
  decide +kernel

theorem range3078 : coveredStarts anchor 512 1575936 (witness.drop 1575936) = true :=
  ofBuffer 1575936 chunk3078 chunk3079 at3078_3079 at3079_3080 size3078_3079 buffer3078

private theorem buffer3079 : strictStarts anchor 512 1576448 (chunk3079.word ++ chunk3080.word) = true := by
  decide +kernel

theorem range3079 : coveredStarts anchor 512 1576448 (witness.drop 1576448) = true :=
  ofBuffer 1576448 chunk3079 chunk3080 at3079_3080 at3080_3081 size3079_3080 buffer3079

private theorem buffer3080 : strictStarts anchor 512 1576960 (chunk3080.word ++ chunk3081.word) = true := by
  decide +kernel

theorem range3080 : coveredStarts anchor 512 1576960 (witness.drop 1576960) = true :=
  ofBuffer 1576960 chunk3080 chunk3081 at3080_3081 at3081_3082 size3080_3081 buffer3080

private theorem buffer3081 : strictStarts anchor 512 1577472 (chunk3081.word ++ chunk3082.word) = true := by
  decide +kernel

theorem range3081 : coveredStarts anchor 512 1577472 (witness.drop 1577472) = true :=
  ofBuffer 1577472 chunk3081 chunk3082 at3081_3082 at3082_3083 size3081_3082 buffer3081

private theorem buffer3082 : strictStarts anchor 512 1577984 (chunk3082.word ++ chunk3083.word) = true := by
  decide +kernel

theorem range3082 : coveredStarts anchor 512 1577984 (witness.drop 1577984) = true :=
  ofBuffer 1577984 chunk3082 chunk3083 at3082_3083 at3083_3084 size3082_3083 buffer3082

private theorem buffer3083 : strictStarts anchor 512 1578496 (chunk3083.word ++ chunk3084.word) = true := by
  decide +kernel

theorem range3083 : coveredStarts anchor 512 1578496 (witness.drop 1578496) = true :=
  ofBuffer 1578496 chunk3083 chunk3084 at3083_3084 at3084_3085 size3083_3084 buffer3083

private theorem buffer3084 : strictStarts anchor 512 1579008 (chunk3084.word ++ chunk3085.word) = true := by
  decide +kernel

theorem range3084 : coveredStarts anchor 512 1579008 (witness.drop 1579008) = true :=
  ofBuffer 1579008 chunk3084 chunk3085 at3084_3085 at3085_3086 size3084_3085 buffer3084

private theorem buffer3085 : strictStarts anchor 512 1579520 (chunk3085.word ++ chunk3086.word) = true := by
  decide +kernel

theorem range3085 : coveredStarts anchor 512 1579520 (witness.drop 1579520) = true :=
  ofBuffer 1579520 chunk3085 chunk3086 at3085_3086 at3086_3087 size3085_3086 buffer3085

private theorem buffer3086 : strictStarts anchor 512 1580032 (chunk3086.word ++ chunk3087.word) = true := by
  decide +kernel

theorem range3086 : coveredStarts anchor 512 1580032 (witness.drop 1580032) = true :=
  ofBuffer 1580032 chunk3086 chunk3087 at3086_3087 at3087_3088 size3086_3087 buffer3086

private theorem buffer3087 : strictStarts anchor 512 1580544 (chunk3087.word ++ chunk3088.word) = true := by
  decide +kernel

theorem range3087 : coveredStarts anchor 512 1580544 (witness.drop 1580544) = true :=
  ofBuffer 1580544 chunk3087 chunk3088 at3087_3088 at3088_3089 size3087_3088 buffer3087

end ZiminF37.Lower
