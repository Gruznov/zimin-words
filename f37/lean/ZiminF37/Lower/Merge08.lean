import ZiminF37.Lower.Merge07

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem span2054_2058 : coveredStarts anchor 2048 1051648 (witness.drop 1051648) = true :=
  join 1051648 1024 1024 span2054_2056 span2056_2058

theorem span2051_2058 : coveredStarts anchor 3584 1050112 (witness.drop 1050112) = true :=
  join 1050112 1536 2048 span2051_2054 span2054_2058

theorem span2059_2061 : coveredStarts anchor 1024 1054208 (witness.drop 1054208) = true :=
  join 1054208 512 512 range2059 range2060

theorem span2058_2061 : coveredStarts anchor 1536 1053696 (witness.drop 1053696) = true :=
  join 1053696 512 1024 range2058 span2059_2061

theorem span2061_2063 : coveredStarts anchor 1024 1055232 (witness.drop 1055232) = true :=
  join 1055232 512 512 range2061 range2062

theorem span2063_2065 : coveredStarts anchor 1024 1056256 (witness.drop 1056256) = true :=
  join 1056256 512 512 range2063 range2064

theorem span2061_2065 : coveredStarts anchor 2048 1055232 (witness.drop 1055232) = true :=
  join 1055232 1024 1024 span2061_2063 span2063_2065

theorem span2058_2065 : coveredStarts anchor 3584 1053696 (witness.drop 1053696) = true :=
  join 1053696 1536 2048 span2058_2061 span2061_2065

theorem span2051_2065 : coveredStarts anchor 7168 1050112 (witness.drop 1050112) = true :=
  join 1050112 3584 3584 span2051_2058 span2058_2065

theorem span2038_2065 : coveredStarts anchor 13824 1043456 (witness.drop 1043456) = true :=
  join 1043456 6656 7168 span2038_2051 span2051_2065

theorem span2012_2065 : coveredStarts anchor 27136 1030144 (witness.drop 1030144) = true :=
  join 1030144 13312 13824 span2012_2038 span2038_2065

theorem span2066_2068 : coveredStarts anchor 1024 1057792 (witness.drop 1057792) = true :=
  join 1057792 512 512 range2066 range2067

theorem span2065_2068 : coveredStarts anchor 1536 1057280 (witness.drop 1057280) = true :=
  join 1057280 512 1024 range2065 span2066_2068

theorem span2069_2071 : coveredStarts anchor 1024 1059328 (witness.drop 1059328) = true :=
  join 1059328 512 512 range2069 range2070

theorem span2068_2071 : coveredStarts anchor 1536 1058816 (witness.drop 1058816) = true :=
  join 1058816 512 1024 range2068 span2069_2071

theorem span2065_2071 : coveredStarts anchor 3072 1057280 (witness.drop 1057280) = true :=
  join 1057280 1536 1536 span2065_2068 span2068_2071

theorem span2072_2074 : coveredStarts anchor 1024 1060864 (witness.drop 1060864) = true :=
  join 1060864 512 512 range2072 range2073

theorem span2071_2074 : coveredStarts anchor 1536 1060352 (witness.drop 1060352) = true :=
  join 1060352 512 1024 range2071 span2072_2074

theorem span2074_2076 : coveredStarts anchor 1024 1061888 (witness.drop 1061888) = true :=
  join 1061888 512 512 range2074 range2075

theorem span2076_2078 : coveredStarts anchor 1024 1062912 (witness.drop 1062912) = true :=
  join 1062912 512 512 range2076 range2077

theorem span2074_2078 : coveredStarts anchor 2048 1061888 (witness.drop 1061888) = true :=
  join 1061888 1024 1024 span2074_2076 span2076_2078

theorem span2071_2078 : coveredStarts anchor 3584 1060352 (witness.drop 1060352) = true :=
  join 1060352 1536 2048 span2071_2074 span2074_2078

theorem span2065_2078 : coveredStarts anchor 6656 1057280 (witness.drop 1057280) = true :=
  join 1057280 3072 3584 span2065_2071 span2071_2078

theorem span2079_2081 : coveredStarts anchor 1024 1064448 (witness.drop 1064448) = true :=
  join 1064448 512 512 range2079 range2080

theorem span2078_2081 : coveredStarts anchor 1536 1063936 (witness.drop 1063936) = true :=
  join 1063936 512 1024 range2078 span2079_2081

theorem span2082_2084 : coveredStarts anchor 1024 1065984 (witness.drop 1065984) = true :=
  join 1065984 512 512 range2082 range2083

theorem span2081_2084 : coveredStarts anchor 1536 1065472 (witness.drop 1065472) = true :=
  join 1065472 512 1024 range2081 span2082_2084

theorem span2078_2084 : coveredStarts anchor 3072 1063936 (witness.drop 1063936) = true :=
  join 1063936 1536 1536 span2078_2081 span2081_2084

theorem span2085_2087 : coveredStarts anchor 1024 1067520 (witness.drop 1067520) = true :=
  join 1067520 512 512 range2085 range2086

theorem span2084_2087 : coveredStarts anchor 1536 1067008 (witness.drop 1067008) = true :=
  join 1067008 512 1024 range2084 span2085_2087

theorem span2087_2089 : coveredStarts anchor 1024 1068544 (witness.drop 1068544) = true :=
  join 1068544 512 512 range2087 range2088

theorem span2089_2091 : coveredStarts anchor 1024 1069568 (witness.drop 1069568) = true :=
  join 1069568 512 512 range2089 range2090

theorem span2087_2091 : coveredStarts anchor 2048 1068544 (witness.drop 1068544) = true :=
  join 1068544 1024 1024 span2087_2089 span2089_2091

theorem span2084_2091 : coveredStarts anchor 3584 1067008 (witness.drop 1067008) = true :=
  join 1067008 1536 2048 span2084_2087 span2087_2091

theorem span2078_2091 : coveredStarts anchor 6656 1063936 (witness.drop 1063936) = true :=
  join 1063936 3072 3584 span2078_2084 span2084_2091

theorem span2065_2091 : coveredStarts anchor 13312 1057280 (witness.drop 1057280) = true :=
  join 1057280 6656 6656 span2065_2078 span2078_2091

theorem span2092_2094 : coveredStarts anchor 1024 1071104 (witness.drop 1071104) = true :=
  join 1071104 512 512 range2092 range2093

theorem span2091_2094 : coveredStarts anchor 1536 1070592 (witness.drop 1070592) = true :=
  join 1070592 512 1024 range2091 span2092_2094

theorem span2095_2097 : coveredStarts anchor 1024 1072640 (witness.drop 1072640) = true :=
  join 1072640 512 512 range2095 range2096

theorem span2094_2097 : coveredStarts anchor 1536 1072128 (witness.drop 1072128) = true :=
  join 1072128 512 1024 range2094 span2095_2097

theorem span2091_2097 : coveredStarts anchor 3072 1070592 (witness.drop 1070592) = true :=
  join 1070592 1536 1536 span2091_2094 span2094_2097

theorem span2098_2100 : coveredStarts anchor 1024 1074176 (witness.drop 1074176) = true :=
  join 1074176 512 512 range2098 range2099

theorem span2097_2100 : coveredStarts anchor 1536 1073664 (witness.drop 1073664) = true :=
  join 1073664 512 1024 range2097 span2098_2100

theorem span2100_2102 : coveredStarts anchor 1024 1075200 (witness.drop 1075200) = true :=
  join 1075200 512 512 range2100 range2101

theorem span2102_2104 : coveredStarts anchor 1024 1076224 (witness.drop 1076224) = true :=
  join 1076224 512 512 range2102 range2103

theorem span2100_2104 : coveredStarts anchor 2048 1075200 (witness.drop 1075200) = true :=
  join 1075200 1024 1024 span2100_2102 span2102_2104

theorem span2097_2104 : coveredStarts anchor 3584 1073664 (witness.drop 1073664) = true :=
  join 1073664 1536 2048 span2097_2100 span2100_2104

theorem span2091_2104 : coveredStarts anchor 6656 1070592 (witness.drop 1070592) = true :=
  join 1070592 3072 3584 span2091_2097 span2097_2104

theorem span2105_2107 : coveredStarts anchor 1024 1077760 (witness.drop 1077760) = true :=
  join 1077760 512 512 range2105 range2106

theorem span2104_2107 : coveredStarts anchor 1536 1077248 (witness.drop 1077248) = true :=
  join 1077248 512 1024 range2104 span2105_2107

theorem span2107_2109 : coveredStarts anchor 1024 1078784 (witness.drop 1078784) = true :=
  join 1078784 512 512 range2107 range2108

theorem span2109_2111 : coveredStarts anchor 1024 1079808 (witness.drop 1079808) = true :=
  join 1079808 512 512 range2109 range2110

theorem span2107_2111 : coveredStarts anchor 2048 1078784 (witness.drop 1078784) = true :=
  join 1078784 1024 1024 span2107_2109 span2109_2111

theorem span2104_2111 : coveredStarts anchor 3584 1077248 (witness.drop 1077248) = true :=
  join 1077248 1536 2048 span2104_2107 span2107_2111

theorem span2112_2114 : coveredStarts anchor 1024 1081344 (witness.drop 1081344) = true :=
  join 1081344 512 512 range2112 range2113

theorem span2111_2114 : coveredStarts anchor 1536 1080832 (witness.drop 1080832) = true :=
  join 1080832 512 1024 range2111 span2112_2114

theorem span2114_2116 : coveredStarts anchor 1024 1082368 (witness.drop 1082368) = true :=
  join 1082368 512 512 range2114 range2115

theorem span2116_2118 : coveredStarts anchor 1024 1083392 (witness.drop 1083392) = true :=
  join 1083392 512 512 range2116 range2117

theorem span2114_2118 : coveredStarts anchor 2048 1082368 (witness.drop 1082368) = true :=
  join 1082368 1024 1024 span2114_2116 span2116_2118

theorem span2111_2118 : coveredStarts anchor 3584 1080832 (witness.drop 1080832) = true :=
  join 1080832 1536 2048 span2111_2114 span2114_2118

theorem span2104_2118 : coveredStarts anchor 7168 1077248 (witness.drop 1077248) = true :=
  join 1077248 3584 3584 span2104_2111 span2111_2118

theorem span2091_2118 : coveredStarts anchor 13824 1070592 (witness.drop 1070592) = true :=
  join 1070592 6656 7168 span2091_2104 span2104_2118

theorem span2065_2118 : coveredStarts anchor 27136 1057280 (witness.drop 1057280) = true :=
  join 1057280 13312 13824 span2065_2091 span2091_2118

theorem span2012_2118 : coveredStarts anchor 54272 1030144 (witness.drop 1030144) = true :=
  join 1030144 27136 27136 span2012_2065 span2065_2118

theorem span1906_2118 : coveredStarts anchor 108544 975872 (witness.drop 975872) = true :=
  join 975872 54272 54272 span1906_2012 span2012_2118

theorem span1695_2118 : coveredStarts anchor 216576 867840 (witness.drop 867840) = true :=
  join 867840 108032 108544 span1695_1906 span1906_2118

theorem span2119_2121 : coveredStarts anchor 1024 1084928 (witness.drop 1084928) = true :=
  join 1084928 512 512 range2119 range2120

theorem span2118_2121 : coveredStarts anchor 1536 1084416 (witness.drop 1084416) = true :=
  join 1084416 512 1024 range2118 span2119_2121

theorem span2122_2124 : coveredStarts anchor 1024 1086464 (witness.drop 1086464) = true :=
  join 1086464 512 512 range2122 range2123

theorem span2121_2124 : coveredStarts anchor 1536 1085952 (witness.drop 1085952) = true :=
  join 1085952 512 1024 range2121 span2122_2124

theorem span2118_2124 : coveredStarts anchor 3072 1084416 (witness.drop 1084416) = true :=
  join 1084416 1536 1536 span2118_2121 span2121_2124

theorem span2125_2127 : coveredStarts anchor 1024 1088000 (witness.drop 1088000) = true :=
  join 1088000 512 512 range2125 range2126

theorem span2124_2127 : coveredStarts anchor 1536 1087488 (witness.drop 1087488) = true :=
  join 1087488 512 1024 range2124 span2125_2127

theorem span2127_2129 : coveredStarts anchor 1024 1089024 (witness.drop 1089024) = true :=
  join 1089024 512 512 range2127 range2128

theorem span2129_2131 : coveredStarts anchor 1024 1090048 (witness.drop 1090048) = true :=
  join 1090048 512 512 range2129 range2130

theorem span2127_2131 : coveredStarts anchor 2048 1089024 (witness.drop 1089024) = true :=
  join 1089024 1024 1024 span2127_2129 span2129_2131

theorem span2124_2131 : coveredStarts anchor 3584 1087488 (witness.drop 1087488) = true :=
  join 1087488 1536 2048 span2124_2127 span2127_2131

theorem span2118_2131 : coveredStarts anchor 6656 1084416 (witness.drop 1084416) = true :=
  join 1084416 3072 3584 span2118_2124 span2124_2131

theorem span2132_2134 : coveredStarts anchor 1024 1091584 (witness.drop 1091584) = true :=
  join 1091584 512 512 range2132 range2133

theorem span2131_2134 : coveredStarts anchor 1536 1091072 (witness.drop 1091072) = true :=
  join 1091072 512 1024 range2131 span2132_2134

theorem span2135_2137 : coveredStarts anchor 1024 1093120 (witness.drop 1093120) = true :=
  join 1093120 512 512 range2135 range2136

theorem span2134_2137 : coveredStarts anchor 1536 1092608 (witness.drop 1092608) = true :=
  join 1092608 512 1024 range2134 span2135_2137

theorem span2131_2137 : coveredStarts anchor 3072 1091072 (witness.drop 1091072) = true :=
  join 1091072 1536 1536 span2131_2134 span2134_2137

theorem span2138_2140 : coveredStarts anchor 1024 1094656 (witness.drop 1094656) = true :=
  join 1094656 512 512 range2138 range2139

theorem span2137_2140 : coveredStarts anchor 1536 1094144 (witness.drop 1094144) = true :=
  join 1094144 512 1024 range2137 span2138_2140

theorem span2140_2142 : coveredStarts anchor 1024 1095680 (witness.drop 1095680) = true :=
  join 1095680 512 512 range2140 range2141

theorem span2142_2144 : coveredStarts anchor 1024 1096704 (witness.drop 1096704) = true :=
  join 1096704 512 512 range2142 range2143

theorem span2140_2144 : coveredStarts anchor 2048 1095680 (witness.drop 1095680) = true :=
  join 1095680 1024 1024 span2140_2142 span2142_2144

theorem span2137_2144 : coveredStarts anchor 3584 1094144 (witness.drop 1094144) = true :=
  join 1094144 1536 2048 span2137_2140 span2140_2144

theorem span2131_2144 : coveredStarts anchor 6656 1091072 (witness.drop 1091072) = true :=
  join 1091072 3072 3584 span2131_2137 span2137_2144

theorem span2118_2144 : coveredStarts anchor 13312 1084416 (witness.drop 1084416) = true :=
  join 1084416 6656 6656 span2118_2131 span2131_2144

theorem span2145_2147 : coveredStarts anchor 1024 1098240 (witness.drop 1098240) = true :=
  join 1098240 512 512 range2145 range2146

theorem span2144_2147 : coveredStarts anchor 1536 1097728 (witness.drop 1097728) = true :=
  join 1097728 512 1024 range2144 span2145_2147

theorem span2148_2150 : coveredStarts anchor 1024 1099776 (witness.drop 1099776) = true :=
  join 1099776 512 512 range2148 range2149

theorem span2147_2150 : coveredStarts anchor 1536 1099264 (witness.drop 1099264) = true :=
  join 1099264 512 1024 range2147 span2148_2150

theorem span2144_2150 : coveredStarts anchor 3072 1097728 (witness.drop 1097728) = true :=
  join 1097728 1536 1536 span2144_2147 span2147_2150

theorem span2151_2153 : coveredStarts anchor 1024 1101312 (witness.drop 1101312) = true :=
  join 1101312 512 512 range2151 range2152

theorem span2150_2153 : coveredStarts anchor 1536 1100800 (witness.drop 1100800) = true :=
  join 1100800 512 1024 range2150 span2151_2153

theorem span2153_2155 : coveredStarts anchor 1024 1102336 (witness.drop 1102336) = true :=
  join 1102336 512 512 range2153 range2154

theorem span2155_2157 : coveredStarts anchor 1024 1103360 (witness.drop 1103360) = true :=
  join 1103360 512 512 range2155 range2156

theorem span2153_2157 : coveredStarts anchor 2048 1102336 (witness.drop 1102336) = true :=
  join 1102336 1024 1024 span2153_2155 span2155_2157

theorem span2150_2157 : coveredStarts anchor 3584 1100800 (witness.drop 1100800) = true :=
  join 1100800 1536 2048 span2150_2153 span2153_2157

theorem span2144_2157 : coveredStarts anchor 6656 1097728 (witness.drop 1097728) = true :=
  join 1097728 3072 3584 span2144_2150 span2150_2157

theorem span2158_2160 : coveredStarts anchor 1024 1104896 (witness.drop 1104896) = true :=
  join 1104896 512 512 range2158 range2159

theorem span2157_2160 : coveredStarts anchor 1536 1104384 (witness.drop 1104384) = true :=
  join 1104384 512 1024 range2157 span2158_2160

theorem span2160_2162 : coveredStarts anchor 1024 1105920 (witness.drop 1105920) = true :=
  join 1105920 512 512 range2160 range2161

theorem span2162_2164 : coveredStarts anchor 1024 1106944 (witness.drop 1106944) = true :=
  join 1106944 512 512 range2162 range2163

theorem span2160_2164 : coveredStarts anchor 2048 1105920 (witness.drop 1105920) = true :=
  join 1105920 1024 1024 span2160_2162 span2162_2164

theorem span2157_2164 : coveredStarts anchor 3584 1104384 (witness.drop 1104384) = true :=
  join 1104384 1536 2048 span2157_2160 span2160_2164

theorem span2165_2167 : coveredStarts anchor 1024 1108480 (witness.drop 1108480) = true :=
  join 1108480 512 512 range2165 range2166

theorem span2164_2167 : coveredStarts anchor 1536 1107968 (witness.drop 1107968) = true :=
  join 1107968 512 1024 range2164 span2165_2167

theorem span2167_2169 : coveredStarts anchor 1024 1109504 (witness.drop 1109504) = true :=
  join 1109504 512 512 range2167 range2168

theorem span2169_2171 : coveredStarts anchor 1024 1110528 (witness.drop 1110528) = true :=
  join 1110528 512 512 range2169 range2170

theorem span2167_2171 : coveredStarts anchor 2048 1109504 (witness.drop 1109504) = true :=
  join 1109504 1024 1024 span2167_2169 span2169_2171

theorem span2164_2171 : coveredStarts anchor 3584 1107968 (witness.drop 1107968) = true :=
  join 1107968 1536 2048 span2164_2167 span2167_2171

theorem span2157_2171 : coveredStarts anchor 7168 1104384 (witness.drop 1104384) = true :=
  join 1104384 3584 3584 span2157_2164 span2164_2171

theorem span2144_2171 : coveredStarts anchor 13824 1097728 (witness.drop 1097728) = true :=
  join 1097728 6656 7168 span2144_2157 span2157_2171

theorem span2118_2171 : coveredStarts anchor 27136 1084416 (witness.drop 1084416) = true :=
  join 1084416 13312 13824 span2118_2144 span2144_2171

theorem span2172_2174 : coveredStarts anchor 1024 1112064 (witness.drop 1112064) = true :=
  join 1112064 512 512 range2172 range2173

theorem span2171_2174 : coveredStarts anchor 1536 1111552 (witness.drop 1111552) = true :=
  join 1111552 512 1024 range2171 span2172_2174

theorem span2175_2177 : coveredStarts anchor 1024 1113600 (witness.drop 1113600) = true :=
  join 1113600 512 512 range2175 range2176

theorem span2174_2177 : coveredStarts anchor 1536 1113088 (witness.drop 1113088) = true :=
  join 1113088 512 1024 range2174 span2175_2177

theorem span2171_2177 : coveredStarts anchor 3072 1111552 (witness.drop 1111552) = true :=
  join 1111552 1536 1536 span2171_2174 span2174_2177

theorem span2178_2180 : coveredStarts anchor 1024 1115136 (witness.drop 1115136) = true :=
  join 1115136 512 512 range2178 range2179

theorem span2177_2180 : coveredStarts anchor 1536 1114624 (witness.drop 1114624) = true :=
  join 1114624 512 1024 range2177 span2178_2180

theorem span2180_2182 : coveredStarts anchor 1024 1116160 (witness.drop 1116160) = true :=
  join 1116160 512 512 range2180 range2181

theorem span2182_2184 : coveredStarts anchor 1024 1117184 (witness.drop 1117184) = true :=
  join 1117184 512 512 range2182 range2183

theorem span2180_2184 : coveredStarts anchor 2048 1116160 (witness.drop 1116160) = true :=
  join 1116160 1024 1024 span2180_2182 span2182_2184

theorem span2177_2184 : coveredStarts anchor 3584 1114624 (witness.drop 1114624) = true :=
  join 1114624 1536 2048 span2177_2180 span2180_2184

theorem span2171_2184 : coveredStarts anchor 6656 1111552 (witness.drop 1111552) = true :=
  join 1111552 3072 3584 span2171_2177 span2177_2184

theorem span2185_2187 : coveredStarts anchor 1024 1118720 (witness.drop 1118720) = true :=
  join 1118720 512 512 range2185 range2186

theorem span2184_2187 : coveredStarts anchor 1536 1118208 (witness.drop 1118208) = true :=
  join 1118208 512 1024 range2184 span2185_2187

theorem span2188_2190 : coveredStarts anchor 1024 1120256 (witness.drop 1120256) = true :=
  join 1120256 512 512 range2188 range2189

theorem span2187_2190 : coveredStarts anchor 1536 1119744 (witness.drop 1119744) = true :=
  join 1119744 512 1024 range2187 span2188_2190

theorem span2184_2190 : coveredStarts anchor 3072 1118208 (witness.drop 1118208) = true :=
  join 1118208 1536 1536 span2184_2187 span2187_2190

theorem span2191_2193 : coveredStarts anchor 1024 1121792 (witness.drop 1121792) = true :=
  join 1121792 512 512 range2191 range2192

theorem span2190_2193 : coveredStarts anchor 1536 1121280 (witness.drop 1121280) = true :=
  join 1121280 512 1024 range2190 span2191_2193

theorem span2193_2195 : coveredStarts anchor 1024 1122816 (witness.drop 1122816) = true :=
  join 1122816 512 512 range2193 range2194

theorem span2195_2197 : coveredStarts anchor 1024 1123840 (witness.drop 1123840) = true :=
  join 1123840 512 512 range2195 range2196

theorem span2193_2197 : coveredStarts anchor 2048 1122816 (witness.drop 1122816) = true :=
  join 1122816 1024 1024 span2193_2195 span2195_2197

theorem span2190_2197 : coveredStarts anchor 3584 1121280 (witness.drop 1121280) = true :=
  join 1121280 1536 2048 span2190_2193 span2193_2197

theorem span2184_2197 : coveredStarts anchor 6656 1118208 (witness.drop 1118208) = true :=
  join 1118208 3072 3584 span2184_2190 span2190_2197

theorem span2171_2197 : coveredStarts anchor 13312 1111552 (witness.drop 1111552) = true :=
  join 1111552 6656 6656 span2171_2184 span2184_2197

theorem span2198_2200 : coveredStarts anchor 1024 1125376 (witness.drop 1125376) = true :=
  join 1125376 512 512 range2198 range2199

theorem span2197_2200 : coveredStarts anchor 1536 1124864 (witness.drop 1124864) = true :=
  join 1124864 512 1024 range2197 span2198_2200

theorem span2201_2203 : coveredStarts anchor 1024 1126912 (witness.drop 1126912) = true :=
  join 1126912 512 512 range2201 range2202

theorem span2200_2203 : coveredStarts anchor 1536 1126400 (witness.drop 1126400) = true :=
  join 1126400 512 1024 range2200 span2201_2203

theorem span2197_2203 : coveredStarts anchor 3072 1124864 (witness.drop 1124864) = true :=
  join 1124864 1536 1536 span2197_2200 span2200_2203

theorem span2204_2206 : coveredStarts anchor 1024 1128448 (witness.drop 1128448) = true :=
  join 1128448 512 512 range2204 range2205

theorem span2203_2206 : coveredStarts anchor 1536 1127936 (witness.drop 1127936) = true :=
  join 1127936 512 1024 range2203 span2204_2206

theorem span2206_2208 : coveredStarts anchor 1024 1129472 (witness.drop 1129472) = true :=
  join 1129472 512 512 range2206 range2207

theorem span2208_2210 : coveredStarts anchor 1024 1130496 (witness.drop 1130496) = true :=
  join 1130496 512 512 range2208 range2209

theorem span2206_2210 : coveredStarts anchor 2048 1129472 (witness.drop 1129472) = true :=
  join 1129472 1024 1024 span2206_2208 span2208_2210

theorem span2203_2210 : coveredStarts anchor 3584 1127936 (witness.drop 1127936) = true :=
  join 1127936 1536 2048 span2203_2206 span2206_2210

theorem span2197_2210 : coveredStarts anchor 6656 1124864 (witness.drop 1124864) = true :=
  join 1124864 3072 3584 span2197_2203 span2203_2210

theorem span2211_2213 : coveredStarts anchor 1024 1132032 (witness.drop 1132032) = true :=
  join 1132032 512 512 range2211 range2212

theorem span2210_2213 : coveredStarts anchor 1536 1131520 (witness.drop 1131520) = true :=
  join 1131520 512 1024 range2210 span2211_2213

theorem span2213_2215 : coveredStarts anchor 1024 1133056 (witness.drop 1133056) = true :=
  join 1133056 512 512 range2213 range2214

theorem span2215_2217 : coveredStarts anchor 1024 1134080 (witness.drop 1134080) = true :=
  join 1134080 512 512 range2215 range2216

theorem span2213_2217 : coveredStarts anchor 2048 1133056 (witness.drop 1133056) = true :=
  join 1133056 1024 1024 span2213_2215 span2215_2217

theorem span2210_2217 : coveredStarts anchor 3584 1131520 (witness.drop 1131520) = true :=
  join 1131520 1536 2048 span2210_2213 span2213_2217

theorem span2218_2220 : coveredStarts anchor 1024 1135616 (witness.drop 1135616) = true :=
  join 1135616 512 512 range2218 range2219

theorem span2217_2220 : coveredStarts anchor 1536 1135104 (witness.drop 1135104) = true :=
  join 1135104 512 1024 range2217 span2218_2220

theorem span2220_2222 : coveredStarts anchor 1024 1136640 (witness.drop 1136640) = true :=
  join 1136640 512 512 range2220 range2221

theorem span2222_2224 : coveredStarts anchor 1024 1137664 (witness.drop 1137664) = true :=
  join 1137664 512 512 range2222 range2223

theorem span2220_2224 : coveredStarts anchor 2048 1136640 (witness.drop 1136640) = true :=
  join 1136640 1024 1024 span2220_2222 span2222_2224

theorem span2217_2224 : coveredStarts anchor 3584 1135104 (witness.drop 1135104) = true :=
  join 1135104 1536 2048 span2217_2220 span2220_2224

theorem span2210_2224 : coveredStarts anchor 7168 1131520 (witness.drop 1131520) = true :=
  join 1131520 3584 3584 span2210_2217 span2217_2224

theorem span2197_2224 : coveredStarts anchor 13824 1124864 (witness.drop 1124864) = true :=
  join 1124864 6656 7168 span2197_2210 span2210_2224

theorem span2171_2224 : coveredStarts anchor 27136 1111552 (witness.drop 1111552) = true :=
  join 1111552 13312 13824 span2171_2197 span2197_2224

theorem span2118_2224 : coveredStarts anchor 54272 1084416 (witness.drop 1084416) = true :=
  join 1084416 27136 27136 span2118_2171 span2171_2224

theorem span2225_2227 : coveredStarts anchor 1024 1139200 (witness.drop 1139200) = true :=
  join 1139200 512 512 range2225 range2226

theorem span2224_2227 : coveredStarts anchor 1536 1138688 (witness.drop 1138688) = true :=
  join 1138688 512 1024 range2224 span2225_2227

theorem span2228_2230 : coveredStarts anchor 1024 1140736 (witness.drop 1140736) = true :=
  join 1140736 512 512 range2228 range2229

theorem span2227_2230 : coveredStarts anchor 1536 1140224 (witness.drop 1140224) = true :=
  join 1140224 512 1024 range2227 span2228_2230

theorem span2224_2230 : coveredStarts anchor 3072 1138688 (witness.drop 1138688) = true :=
  join 1138688 1536 1536 span2224_2227 span2227_2230

theorem span2231_2233 : coveredStarts anchor 1024 1142272 (witness.drop 1142272) = true :=
  join 1142272 512 512 range2231 range2232

theorem span2230_2233 : coveredStarts anchor 1536 1141760 (witness.drop 1141760) = true :=
  join 1141760 512 1024 range2230 span2231_2233

theorem span2233_2235 : coveredStarts anchor 1024 1143296 (witness.drop 1143296) = true :=
  join 1143296 512 512 range2233 range2234

theorem span2235_2237 : coveredStarts anchor 1024 1144320 (witness.drop 1144320) = true :=
  join 1144320 512 512 range2235 range2236

theorem span2233_2237 : coveredStarts anchor 2048 1143296 (witness.drop 1143296) = true :=
  join 1143296 1024 1024 span2233_2235 span2235_2237

theorem span2230_2237 : coveredStarts anchor 3584 1141760 (witness.drop 1141760) = true :=
  join 1141760 1536 2048 span2230_2233 span2233_2237

theorem span2224_2237 : coveredStarts anchor 6656 1138688 (witness.drop 1138688) = true :=
  join 1138688 3072 3584 span2224_2230 span2230_2237

theorem span2238_2240 : coveredStarts anchor 1024 1145856 (witness.drop 1145856) = true :=
  join 1145856 512 512 range2238 range2239

theorem span2237_2240 : coveredStarts anchor 1536 1145344 (witness.drop 1145344) = true :=
  join 1145344 512 1024 range2237 span2238_2240

theorem span2241_2243 : coveredStarts anchor 1024 1147392 (witness.drop 1147392) = true :=
  join 1147392 512 512 range2241 range2242

theorem span2240_2243 : coveredStarts anchor 1536 1146880 (witness.drop 1146880) = true :=
  join 1146880 512 1024 range2240 span2241_2243

theorem span2237_2243 : coveredStarts anchor 3072 1145344 (witness.drop 1145344) = true :=
  join 1145344 1536 1536 span2237_2240 span2240_2243

theorem span2244_2246 : coveredStarts anchor 1024 1148928 (witness.drop 1148928) = true :=
  join 1148928 512 512 range2244 range2245

theorem span2243_2246 : coveredStarts anchor 1536 1148416 (witness.drop 1148416) = true :=
  join 1148416 512 1024 range2243 span2244_2246

theorem span2246_2248 : coveredStarts anchor 1024 1149952 (witness.drop 1149952) = true :=
  join 1149952 512 512 range2246 range2247

theorem span2248_2250 : coveredStarts anchor 1024 1150976 (witness.drop 1150976) = true :=
  join 1150976 512 512 range2248 range2249

theorem span2246_2250 : coveredStarts anchor 2048 1149952 (witness.drop 1149952) = true :=
  join 1149952 1024 1024 span2246_2248 span2248_2250

theorem span2243_2250 : coveredStarts anchor 3584 1148416 (witness.drop 1148416) = true :=
  join 1148416 1536 2048 span2243_2246 span2246_2250

theorem span2237_2250 : coveredStarts anchor 6656 1145344 (witness.drop 1145344) = true :=
  join 1145344 3072 3584 span2237_2243 span2243_2250

theorem span2224_2250 : coveredStarts anchor 13312 1138688 (witness.drop 1138688) = true :=
  join 1138688 6656 6656 span2224_2237 span2237_2250

theorem span2251_2253 : coveredStarts anchor 1024 1152512 (witness.drop 1152512) = true :=
  join 1152512 512 512 range2251 range2252

theorem span2250_2253 : coveredStarts anchor 1536 1152000 (witness.drop 1152000) = true :=
  join 1152000 512 1024 range2250 span2251_2253

theorem span2254_2256 : coveredStarts anchor 1024 1154048 (witness.drop 1154048) = true :=
  join 1154048 512 512 range2254 range2255

theorem span2253_2256 : coveredStarts anchor 1536 1153536 (witness.drop 1153536) = true :=
  join 1153536 512 1024 range2253 span2254_2256

theorem span2250_2256 : coveredStarts anchor 3072 1152000 (witness.drop 1152000) = true :=
  join 1152000 1536 1536 span2250_2253 span2253_2256

theorem span2257_2259 : coveredStarts anchor 1024 1155584 (witness.drop 1155584) = true :=
  join 1155584 512 512 range2257 range2258

theorem span2256_2259 : coveredStarts anchor 1536 1155072 (witness.drop 1155072) = true :=
  join 1155072 512 1024 range2256 span2257_2259

theorem span2259_2261 : coveredStarts anchor 1024 1156608 (witness.drop 1156608) = true :=
  join 1156608 512 512 range2259 range2260

theorem span2261_2263 : coveredStarts anchor 1024 1157632 (witness.drop 1157632) = true :=
  join 1157632 512 512 range2261 range2262

theorem span2259_2263 : coveredStarts anchor 2048 1156608 (witness.drop 1156608) = true :=
  join 1156608 1024 1024 span2259_2261 span2261_2263

theorem span2256_2263 : coveredStarts anchor 3584 1155072 (witness.drop 1155072) = true :=
  join 1155072 1536 2048 span2256_2259 span2259_2263

theorem span2250_2263 : coveredStarts anchor 6656 1152000 (witness.drop 1152000) = true :=
  join 1152000 3072 3584 span2250_2256 span2256_2263

theorem span2264_2266 : coveredStarts anchor 1024 1159168 (witness.drop 1159168) = true :=
  join 1159168 512 512 range2264 range2265

theorem span2263_2266 : coveredStarts anchor 1536 1158656 (witness.drop 1158656) = true :=
  join 1158656 512 1024 range2263 span2264_2266

theorem span2266_2268 : coveredStarts anchor 1024 1160192 (witness.drop 1160192) = true :=
  join 1160192 512 512 range2266 range2267

theorem span2268_2270 : coveredStarts anchor 1024 1161216 (witness.drop 1161216) = true :=
  join 1161216 512 512 range2268 range2269

theorem span2266_2270 : coveredStarts anchor 2048 1160192 (witness.drop 1160192) = true :=
  join 1160192 1024 1024 span2266_2268 span2268_2270

theorem span2263_2270 : coveredStarts anchor 3584 1158656 (witness.drop 1158656) = true :=
  join 1158656 1536 2048 span2263_2266 span2266_2270

theorem span2271_2273 : coveredStarts anchor 1024 1162752 (witness.drop 1162752) = true :=
  join 1162752 512 512 range2271 range2272

theorem span2270_2273 : coveredStarts anchor 1536 1162240 (witness.drop 1162240) = true :=
  join 1162240 512 1024 range2270 span2271_2273

theorem span2273_2275 : coveredStarts anchor 1024 1163776 (witness.drop 1163776) = true :=
  join 1163776 512 512 range2273 range2274

theorem span2275_2277 : coveredStarts anchor 1024 1164800 (witness.drop 1164800) = true :=
  join 1164800 512 512 range2275 range2276

theorem span2273_2277 : coveredStarts anchor 2048 1163776 (witness.drop 1163776) = true :=
  join 1163776 1024 1024 span2273_2275 span2275_2277

theorem span2270_2277 : coveredStarts anchor 3584 1162240 (witness.drop 1162240) = true :=
  join 1162240 1536 2048 span2270_2273 span2273_2277

theorem span2263_2277 : coveredStarts anchor 7168 1158656 (witness.drop 1158656) = true :=
  join 1158656 3584 3584 span2263_2270 span2270_2277

theorem span2250_2277 : coveredStarts anchor 13824 1152000 (witness.drop 1152000) = true :=
  join 1152000 6656 7168 span2250_2263 span2263_2277

theorem span2224_2277 : coveredStarts anchor 27136 1138688 (witness.drop 1138688) = true :=
  join 1138688 13312 13824 span2224_2250 span2250_2277

theorem span2278_2280 : coveredStarts anchor 1024 1166336 (witness.drop 1166336) = true :=
  join 1166336 512 512 range2278 range2279

theorem span2277_2280 : coveredStarts anchor 1536 1165824 (witness.drop 1165824) = true :=
  join 1165824 512 1024 range2277 span2278_2280

theorem span2281_2283 : coveredStarts anchor 1024 1167872 (witness.drop 1167872) = true :=
  join 1167872 512 512 range2281 range2282

theorem span2280_2283 : coveredStarts anchor 1536 1167360 (witness.drop 1167360) = true :=
  join 1167360 512 1024 range2280 span2281_2283

theorem span2277_2283 : coveredStarts anchor 3072 1165824 (witness.drop 1165824) = true :=
  join 1165824 1536 1536 span2277_2280 span2280_2283

theorem span2284_2286 : coveredStarts anchor 1024 1169408 (witness.drop 1169408) = true :=
  join 1169408 512 512 range2284 range2285

theorem span2283_2286 : coveredStarts anchor 1536 1168896 (witness.drop 1168896) = true :=
  join 1168896 512 1024 range2283 span2284_2286

theorem span2286_2288 : coveredStarts anchor 1024 1170432 (witness.drop 1170432) = true :=
  join 1170432 512 512 range2286 range2287

theorem span2288_2290 : coveredStarts anchor 1024 1171456 (witness.drop 1171456) = true :=
  join 1171456 512 512 range2288 range2289

theorem span2286_2290 : coveredStarts anchor 2048 1170432 (witness.drop 1170432) = true :=
  join 1170432 1024 1024 span2286_2288 span2288_2290

theorem span2283_2290 : coveredStarts anchor 3584 1168896 (witness.drop 1168896) = true :=
  join 1168896 1536 2048 span2283_2286 span2286_2290

theorem span2277_2290 : coveredStarts anchor 6656 1165824 (witness.drop 1165824) = true :=
  join 1165824 3072 3584 span2277_2283 span2283_2290

theorem span2291_2293 : coveredStarts anchor 1024 1172992 (witness.drop 1172992) = true :=
  join 1172992 512 512 range2291 range2292

theorem span2290_2293 : coveredStarts anchor 1536 1172480 (witness.drop 1172480) = true :=
  join 1172480 512 1024 range2290 span2291_2293

theorem span2294_2296 : coveredStarts anchor 1024 1174528 (witness.drop 1174528) = true :=
  join 1174528 512 512 range2294 range2295

theorem span2293_2296 : coveredStarts anchor 1536 1174016 (witness.drop 1174016) = true :=
  join 1174016 512 1024 range2293 span2294_2296

theorem span2290_2296 : coveredStarts anchor 3072 1172480 (witness.drop 1172480) = true :=
  join 1172480 1536 1536 span2290_2293 span2293_2296

theorem span2297_2299 : coveredStarts anchor 1024 1176064 (witness.drop 1176064) = true :=
  join 1176064 512 512 range2297 range2298

theorem span2296_2299 : coveredStarts anchor 1536 1175552 (witness.drop 1175552) = true :=
  join 1175552 512 1024 range2296 span2297_2299

theorem span2299_2301 : coveredStarts anchor 1024 1177088 (witness.drop 1177088) = true :=
  join 1177088 512 512 range2299 range2300

theorem span2301_2303 : coveredStarts anchor 1024 1178112 (witness.drop 1178112) = true :=
  join 1178112 512 512 range2301 range2302

theorem span2299_2303 : coveredStarts anchor 2048 1177088 (witness.drop 1177088) = true :=
  join 1177088 1024 1024 span2299_2301 span2301_2303

theorem span2296_2303 : coveredStarts anchor 3584 1175552 (witness.drop 1175552) = true :=
  join 1175552 1536 2048 span2296_2299 span2299_2303

theorem span2290_2303 : coveredStarts anchor 6656 1172480 (witness.drop 1172480) = true :=
  join 1172480 3072 3584 span2290_2296 span2296_2303

theorem span2277_2303 : coveredStarts anchor 13312 1165824 (witness.drop 1165824) = true :=
  join 1165824 6656 6656 span2277_2290 span2290_2303

theorem span2304_2306 : coveredStarts anchor 1024 1179648 (witness.drop 1179648) = true :=
  join 1179648 512 512 range2304 range2305

theorem span2303_2306 : coveredStarts anchor 1536 1179136 (witness.drop 1179136) = true :=
  join 1179136 512 1024 range2303 span2304_2306

theorem span2307_2309 : coveredStarts anchor 1024 1181184 (witness.drop 1181184) = true :=
  join 1181184 512 512 range2307 range2308

theorem span2306_2309 : coveredStarts anchor 1536 1180672 (witness.drop 1180672) = true :=
  join 1180672 512 1024 range2306 span2307_2309

theorem span2303_2309 : coveredStarts anchor 3072 1179136 (witness.drop 1179136) = true :=
  join 1179136 1536 1536 span2303_2306 span2306_2309

theorem span2310_2312 : coveredStarts anchor 1024 1182720 (witness.drop 1182720) = true :=
  join 1182720 512 512 range2310 range2311

theorem span2309_2312 : coveredStarts anchor 1536 1182208 (witness.drop 1182208) = true :=
  join 1182208 512 1024 range2309 span2310_2312

theorem span2312_2314 : coveredStarts anchor 1024 1183744 (witness.drop 1183744) = true :=
  join 1183744 512 512 range2312 range2313

end ZiminF37.Lower
