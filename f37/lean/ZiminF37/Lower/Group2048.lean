import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer2048 : strictStarts anchor 512 1048576 (chunk2048.word ++ chunk2049.word) = true := by
  decide +kernel

theorem range2048 : coveredStarts anchor 512 1048576 (witness.drop 1048576) = true :=
  ofBuffer 1048576 chunk2048 chunk2049 at2048_2049 at2049_2050 size2048_2049 buffer2048

private theorem buffer2049 : strictStarts anchor 512 1049088 (chunk2049.word ++ chunk2050.word) = true := by
  decide +kernel

theorem range2049 : coveredStarts anchor 512 1049088 (witness.drop 1049088) = true :=
  ofBuffer 1049088 chunk2049 chunk2050 at2049_2050 at2050_2051 size2049_2050 buffer2049

private theorem buffer2050 : strictStarts anchor 512 1049600 (chunk2050.word ++ chunk2051.word) = true := by
  decide +kernel

theorem range2050 : coveredStarts anchor 512 1049600 (witness.drop 1049600) = true :=
  ofBuffer 1049600 chunk2050 chunk2051 at2050_2051 at2051_2052 size2050_2051 buffer2050

private theorem buffer2051 : strictStarts anchor 512 1050112 (chunk2051.word ++ chunk2052.word) = true := by
  decide +kernel

theorem range2051 : coveredStarts anchor 512 1050112 (witness.drop 1050112) = true :=
  ofBuffer 1050112 chunk2051 chunk2052 at2051_2052 at2052_2053 size2051_2052 buffer2051

private theorem buffer2052 : strictStarts anchor 512 1050624 (chunk2052.word ++ chunk2053.word) = true := by
  decide +kernel

theorem range2052 : coveredStarts anchor 512 1050624 (witness.drop 1050624) = true :=
  ofBuffer 1050624 chunk2052 chunk2053 at2052_2053 at2053_2054 size2052_2053 buffer2052

private theorem buffer2053 : strictStarts anchor 512 1051136 (chunk2053.word ++ chunk2054.word) = true := by
  decide +kernel

theorem range2053 : coveredStarts anchor 512 1051136 (witness.drop 1051136) = true :=
  ofBuffer 1051136 chunk2053 chunk2054 at2053_2054 at2054_2055 size2053_2054 buffer2053

private theorem buffer2054 : strictStarts anchor 512 1051648 (chunk2054.word ++ chunk2055.word) = true := by
  decide +kernel

theorem range2054 : coveredStarts anchor 512 1051648 (witness.drop 1051648) = true :=
  ofBuffer 1051648 chunk2054 chunk2055 at2054_2055 at2055_2056 size2054_2055 buffer2054

private theorem buffer2055 : strictStarts anchor 512 1052160 (chunk2055.word ++ chunk2056.word) = true := by
  decide +kernel

theorem range2055 : coveredStarts anchor 512 1052160 (witness.drop 1052160) = true :=
  ofBuffer 1052160 chunk2055 chunk2056 at2055_2056 at2056_2057 size2055_2056 buffer2055

private theorem buffer2056 : strictStarts anchor 512 1052672 (chunk2056.word ++ chunk2057.word) = true := by
  decide +kernel

theorem range2056 : coveredStarts anchor 512 1052672 (witness.drop 1052672) = true :=
  ofBuffer 1052672 chunk2056 chunk2057 at2056_2057 at2057_2058 size2056_2057 buffer2056

private theorem buffer2057 : strictStarts anchor 512 1053184 (chunk2057.word ++ chunk2058.word) = true := by
  decide +kernel

theorem range2057 : coveredStarts anchor 512 1053184 (witness.drop 1053184) = true :=
  ofBuffer 1053184 chunk2057 chunk2058 at2057_2058 at2058_2059 size2057_2058 buffer2057

private theorem buffer2058 : strictStarts anchor 512 1053696 (chunk2058.word ++ chunk2059.word) = true := by
  decide +kernel

theorem range2058 : coveredStarts anchor 512 1053696 (witness.drop 1053696) = true :=
  ofBuffer 1053696 chunk2058 chunk2059 at2058_2059 at2059_2060 size2058_2059 buffer2058

private theorem buffer2059 : strictStarts anchor 512 1054208 (chunk2059.word ++ chunk2060.word) = true := by
  decide +kernel

theorem range2059 : coveredStarts anchor 512 1054208 (witness.drop 1054208) = true :=
  ofBuffer 1054208 chunk2059 chunk2060 at2059_2060 at2060_2061 size2059_2060 buffer2059

private theorem buffer2060 : strictStarts anchor 512 1054720 (chunk2060.word ++ chunk2061.word) = true := by
  decide +kernel

theorem range2060 : coveredStarts anchor 512 1054720 (witness.drop 1054720) = true :=
  ofBuffer 1054720 chunk2060 chunk2061 at2060_2061 at2061_2062 size2060_2061 buffer2060

private theorem buffer2061 : strictStarts anchor 512 1055232 (chunk2061.word ++ chunk2062.word) = true := by
  decide +kernel

theorem range2061 : coveredStarts anchor 512 1055232 (witness.drop 1055232) = true :=
  ofBuffer 1055232 chunk2061 chunk2062 at2061_2062 at2062_2063 size2061_2062 buffer2061

private theorem buffer2062 : strictStarts anchor 512 1055744 (chunk2062.word ++ chunk2063.word) = true := by
  decide +kernel

theorem range2062 : coveredStarts anchor 512 1055744 (witness.drop 1055744) = true :=
  ofBuffer 1055744 chunk2062 chunk2063 at2062_2063 at2063_2064 size2062_2063 buffer2062

private theorem buffer2063 : strictStarts anchor 512 1056256 (chunk2063.word ++ chunk2064.word) = true := by
  decide +kernel

theorem range2063 : coveredStarts anchor 512 1056256 (witness.drop 1056256) = true :=
  ofBuffer 1056256 chunk2063 chunk2064 at2063_2064 at2064_2065 size2063_2064 buffer2063

end ZiminF37.Lower
