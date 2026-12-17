import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer2160 : strictStarts anchor 512 1105920 (chunk2160.word ++ chunk2161.word) = true := by
  decide +kernel

theorem range2160 : coveredStarts anchor 512 1105920 (witness.drop 1105920) = true :=
  ofBuffer 1105920 chunk2160 chunk2161 at2160_2161 at2161_2162 size2160_2161 buffer2160

private theorem buffer2161 : strictStarts anchor 512 1106432 (chunk2161.word ++ chunk2162.word) = true := by
  decide +kernel

theorem range2161 : coveredStarts anchor 512 1106432 (witness.drop 1106432) = true :=
  ofBuffer 1106432 chunk2161 chunk2162 at2161_2162 at2162_2163 size2161_2162 buffer2161

private theorem buffer2162 : strictStarts anchor 512 1106944 (chunk2162.word ++ chunk2163.word) = true := by
  decide +kernel

theorem range2162 : coveredStarts anchor 512 1106944 (witness.drop 1106944) = true :=
  ofBuffer 1106944 chunk2162 chunk2163 at2162_2163 at2163_2164 size2162_2163 buffer2162

private theorem buffer2163 : strictStarts anchor 512 1107456 (chunk2163.word ++ chunk2164.word) = true := by
  decide +kernel

theorem range2163 : coveredStarts anchor 512 1107456 (witness.drop 1107456) = true :=
  ofBuffer 1107456 chunk2163 chunk2164 at2163_2164 at2164_2165 size2163_2164 buffer2163

private theorem buffer2164 : strictStarts anchor 512 1107968 (chunk2164.word ++ chunk2165.word) = true := by
  decide +kernel

theorem range2164 : coveredStarts anchor 512 1107968 (witness.drop 1107968) = true :=
  ofBuffer 1107968 chunk2164 chunk2165 at2164_2165 at2165_2166 size2164_2165 buffer2164

private theorem buffer2165 : strictStarts anchor 512 1108480 (chunk2165.word ++ chunk2166.word) = true := by
  decide +kernel

theorem range2165 : coveredStarts anchor 512 1108480 (witness.drop 1108480) = true :=
  ofBuffer 1108480 chunk2165 chunk2166 at2165_2166 at2166_2167 size2165_2166 buffer2165

private theorem buffer2166 : strictStarts anchor 512 1108992 (chunk2166.word ++ chunk2167.word) = true := by
  decide +kernel

theorem range2166 : coveredStarts anchor 512 1108992 (witness.drop 1108992) = true :=
  ofBuffer 1108992 chunk2166 chunk2167 at2166_2167 at2167_2168 size2166_2167 buffer2166

private theorem buffer2167 : strictStarts anchor 512 1109504 (chunk2167.word ++ chunk2168.word) = true := by
  decide +kernel

theorem range2167 : coveredStarts anchor 512 1109504 (witness.drop 1109504) = true :=
  ofBuffer 1109504 chunk2167 chunk2168 at2167_2168 at2168_2169 size2167_2168 buffer2167

private theorem buffer2168 : strictStarts anchor 512 1110016 (chunk2168.word ++ chunk2169.word) = true := by
  decide +kernel

theorem range2168 : coveredStarts anchor 512 1110016 (witness.drop 1110016) = true :=
  ofBuffer 1110016 chunk2168 chunk2169 at2168_2169 at2169_2170 size2168_2169 buffer2168

private theorem buffer2169 : strictStarts anchor 512 1110528 (chunk2169.word ++ chunk2170.word) = true := by
  decide +kernel

theorem range2169 : coveredStarts anchor 512 1110528 (witness.drop 1110528) = true :=
  ofBuffer 1110528 chunk2169 chunk2170 at2169_2170 at2170_2171 size2169_2170 buffer2169

private theorem buffer2170 : strictStarts anchor 512 1111040 (chunk2170.word ++ chunk2171.word) = true := by
  decide +kernel

theorem range2170 : coveredStarts anchor 512 1111040 (witness.drop 1111040) = true :=
  ofBuffer 1111040 chunk2170 chunk2171 at2170_2171 at2171_2172 size2170_2171 buffer2170

private theorem buffer2171 : strictStarts anchor 512 1111552 (chunk2171.word ++ chunk2172.word) = true := by
  decide +kernel

theorem range2171 : coveredStarts anchor 512 1111552 (witness.drop 1111552) = true :=
  ofBuffer 1111552 chunk2171 chunk2172 at2171_2172 at2172_2173 size2171_2172 buffer2171

private theorem buffer2172 : strictStarts anchor 512 1112064 (chunk2172.word ++ chunk2173.word) = true := by
  decide +kernel

theorem range2172 : coveredStarts anchor 512 1112064 (witness.drop 1112064) = true :=
  ofBuffer 1112064 chunk2172 chunk2173 at2172_2173 at2173_2174 size2172_2173 buffer2172

private theorem buffer2173 : strictStarts anchor 512 1112576 (chunk2173.word ++ chunk2174.word) = true := by
  decide +kernel

theorem range2173 : coveredStarts anchor 512 1112576 (witness.drop 1112576) = true :=
  ofBuffer 1112576 chunk2173 chunk2174 at2173_2174 at2174_2175 size2173_2174 buffer2173

private theorem buffer2174 : strictStarts anchor 512 1113088 (chunk2174.word ++ chunk2175.word) = true := by
  decide +kernel

theorem range2174 : coveredStarts anchor 512 1113088 (witness.drop 1113088) = true :=
  ofBuffer 1113088 chunk2174 chunk2175 at2174_2175 at2175_2176 size2174_2175 buffer2174

private theorem buffer2175 : strictStarts anchor 512 1113600 (chunk2175.word ++ chunk2176.word) = true := by
  decide +kernel

theorem range2175 : coveredStarts anchor 512 1113600 (witness.drop 1113600) = true :=
  ofBuffer 1113600 chunk2175 chunk2176 at2175_2176 at2176_2177 size2175_2176 buffer2175

end ZiminF37.Lower
