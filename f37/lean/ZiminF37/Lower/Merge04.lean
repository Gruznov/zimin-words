import ZiminF37.Lower.Merge03

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem span1025_1032 : coveredStarts anchor 3584 524800 (witness.drop 524800) = true :=
  join 524800 1536 2048 span1025_1028 span1028_1032

theorem span1019_1032 : coveredStarts anchor 6656 521728 (witness.drop 521728) = true :=
  join 521728 3072 3584 span1019_1025 span1025_1032

theorem span1006_1032 : coveredStarts anchor 13312 515072 (witness.drop 515072) = true :=
  join 515072 6656 6656 span1006_1019 span1019_1032

theorem span1033_1035 : coveredStarts anchor 1024 528896 (witness.drop 528896) = true :=
  join 528896 512 512 range1033 range1034

theorem span1032_1035 : coveredStarts anchor 1536 528384 (witness.drop 528384) = true :=
  join 528384 512 1024 range1032 span1033_1035

theorem span1036_1038 : coveredStarts anchor 1024 530432 (witness.drop 530432) = true :=
  join 530432 512 512 range1036 range1037

theorem span1035_1038 : coveredStarts anchor 1536 529920 (witness.drop 529920) = true :=
  join 529920 512 1024 range1035 span1036_1038

theorem span1032_1038 : coveredStarts anchor 3072 528384 (witness.drop 528384) = true :=
  join 528384 1536 1536 span1032_1035 span1035_1038

theorem span1039_1041 : coveredStarts anchor 1024 531968 (witness.drop 531968) = true :=
  join 531968 512 512 range1039 range1040

theorem span1038_1041 : coveredStarts anchor 1536 531456 (witness.drop 531456) = true :=
  join 531456 512 1024 range1038 span1039_1041

theorem span1041_1043 : coveredStarts anchor 1024 532992 (witness.drop 532992) = true :=
  join 532992 512 512 range1041 range1042

theorem span1043_1045 : coveredStarts anchor 1024 534016 (witness.drop 534016) = true :=
  join 534016 512 512 range1043 range1044

theorem span1041_1045 : coveredStarts anchor 2048 532992 (witness.drop 532992) = true :=
  join 532992 1024 1024 span1041_1043 span1043_1045

theorem span1038_1045 : coveredStarts anchor 3584 531456 (witness.drop 531456) = true :=
  join 531456 1536 2048 span1038_1041 span1041_1045

theorem span1032_1045 : coveredStarts anchor 6656 528384 (witness.drop 528384) = true :=
  join 528384 3072 3584 span1032_1038 span1038_1045

theorem span1046_1048 : coveredStarts anchor 1024 535552 (witness.drop 535552) = true :=
  join 535552 512 512 range1046 range1047

theorem span1045_1048 : coveredStarts anchor 1536 535040 (witness.drop 535040) = true :=
  join 535040 512 1024 range1045 span1046_1048

theorem span1048_1050 : coveredStarts anchor 1024 536576 (witness.drop 536576) = true :=
  join 536576 512 512 range1048 range1049

theorem span1050_1052 : coveredStarts anchor 1024 537600 (witness.drop 537600) = true :=
  join 537600 512 512 range1050 range1051

theorem span1048_1052 : coveredStarts anchor 2048 536576 (witness.drop 536576) = true :=
  join 536576 1024 1024 span1048_1050 span1050_1052

theorem span1045_1052 : coveredStarts anchor 3584 535040 (witness.drop 535040) = true :=
  join 535040 1536 2048 span1045_1048 span1048_1052

theorem span1053_1055 : coveredStarts anchor 1024 539136 (witness.drop 539136) = true :=
  join 539136 512 512 range1053 range1054

theorem span1052_1055 : coveredStarts anchor 1536 538624 (witness.drop 538624) = true :=
  join 538624 512 1024 range1052 span1053_1055

theorem span1055_1057 : coveredStarts anchor 1024 540160 (witness.drop 540160) = true :=
  join 540160 512 512 range1055 range1056

theorem span1057_1059 : coveredStarts anchor 1024 541184 (witness.drop 541184) = true :=
  join 541184 512 512 range1057 range1058

theorem span1055_1059 : coveredStarts anchor 2048 540160 (witness.drop 540160) = true :=
  join 540160 1024 1024 span1055_1057 span1057_1059

theorem span1052_1059 : coveredStarts anchor 3584 538624 (witness.drop 538624) = true :=
  join 538624 1536 2048 span1052_1055 span1055_1059

theorem span1045_1059 : coveredStarts anchor 7168 535040 (witness.drop 535040) = true :=
  join 535040 3584 3584 span1045_1052 span1052_1059

theorem span1032_1059 : coveredStarts anchor 13824 528384 (witness.drop 528384) = true :=
  join 528384 6656 7168 span1032_1045 span1045_1059

theorem span1006_1059 : coveredStarts anchor 27136 515072 (witness.drop 515072) = true :=
  join 515072 13312 13824 span1006_1032 span1032_1059

theorem span0953_1059 : coveredStarts anchor 54272 487936 (witness.drop 487936) = true :=
  join 487936 27136 27136 span0953_1006 span1006_1059

theorem span0847_1059 : coveredStarts anchor 108544 433664 (witness.drop 433664) = true :=
  join 433664 54272 54272 span0847_0953 span0953_1059

theorem span1060_1062 : coveredStarts anchor 1024 542720 (witness.drop 542720) = true :=
  join 542720 512 512 range1060 range1061

theorem span1059_1062 : coveredStarts anchor 1536 542208 (witness.drop 542208) = true :=
  join 542208 512 1024 range1059 span1060_1062

theorem span1063_1065 : coveredStarts anchor 1024 544256 (witness.drop 544256) = true :=
  join 544256 512 512 range1063 range1064

theorem span1062_1065 : coveredStarts anchor 1536 543744 (witness.drop 543744) = true :=
  join 543744 512 1024 range1062 span1063_1065

theorem span1059_1065 : coveredStarts anchor 3072 542208 (witness.drop 542208) = true :=
  join 542208 1536 1536 span1059_1062 span1062_1065

theorem span1066_1068 : coveredStarts anchor 1024 545792 (witness.drop 545792) = true :=
  join 545792 512 512 range1066 range1067

theorem span1065_1068 : coveredStarts anchor 1536 545280 (witness.drop 545280) = true :=
  join 545280 512 1024 range1065 span1066_1068

theorem span1068_1070 : coveredStarts anchor 1024 546816 (witness.drop 546816) = true :=
  join 546816 512 512 range1068 range1069

theorem span1070_1072 : coveredStarts anchor 1024 547840 (witness.drop 547840) = true :=
  join 547840 512 512 range1070 range1071

theorem span1068_1072 : coveredStarts anchor 2048 546816 (witness.drop 546816) = true :=
  join 546816 1024 1024 span1068_1070 span1070_1072

theorem span1065_1072 : coveredStarts anchor 3584 545280 (witness.drop 545280) = true :=
  join 545280 1536 2048 span1065_1068 span1068_1072

theorem span1059_1072 : coveredStarts anchor 6656 542208 (witness.drop 542208) = true :=
  join 542208 3072 3584 span1059_1065 span1065_1072

theorem span1073_1075 : coveredStarts anchor 1024 549376 (witness.drop 549376) = true :=
  join 549376 512 512 range1073 range1074

theorem span1072_1075 : coveredStarts anchor 1536 548864 (witness.drop 548864) = true :=
  join 548864 512 1024 range1072 span1073_1075

theorem span1076_1078 : coveredStarts anchor 1024 550912 (witness.drop 550912) = true :=
  join 550912 512 512 range1076 range1077

theorem span1075_1078 : coveredStarts anchor 1536 550400 (witness.drop 550400) = true :=
  join 550400 512 1024 range1075 span1076_1078

theorem span1072_1078 : coveredStarts anchor 3072 548864 (witness.drop 548864) = true :=
  join 548864 1536 1536 span1072_1075 span1075_1078

theorem span1079_1081 : coveredStarts anchor 1024 552448 (witness.drop 552448) = true :=
  join 552448 512 512 range1079 range1080

theorem span1078_1081 : coveredStarts anchor 1536 551936 (witness.drop 551936) = true :=
  join 551936 512 1024 range1078 span1079_1081

theorem span1081_1083 : coveredStarts anchor 1024 553472 (witness.drop 553472) = true :=
  join 553472 512 512 range1081 range1082

theorem span1083_1085 : coveredStarts anchor 1024 554496 (witness.drop 554496) = true :=
  join 554496 512 512 range1083 range1084

theorem span1081_1085 : coveredStarts anchor 2048 553472 (witness.drop 553472) = true :=
  join 553472 1024 1024 span1081_1083 span1083_1085

theorem span1078_1085 : coveredStarts anchor 3584 551936 (witness.drop 551936) = true :=
  join 551936 1536 2048 span1078_1081 span1081_1085

theorem span1072_1085 : coveredStarts anchor 6656 548864 (witness.drop 548864) = true :=
  join 548864 3072 3584 span1072_1078 span1078_1085

theorem span1059_1085 : coveredStarts anchor 13312 542208 (witness.drop 542208) = true :=
  join 542208 6656 6656 span1059_1072 span1072_1085

theorem span1086_1088 : coveredStarts anchor 1024 556032 (witness.drop 556032) = true :=
  join 556032 512 512 range1086 range1087

theorem span1085_1088 : coveredStarts anchor 1536 555520 (witness.drop 555520) = true :=
  join 555520 512 1024 range1085 span1086_1088

theorem span1089_1091 : coveredStarts anchor 1024 557568 (witness.drop 557568) = true :=
  join 557568 512 512 range1089 range1090

theorem span1088_1091 : coveredStarts anchor 1536 557056 (witness.drop 557056) = true :=
  join 557056 512 1024 range1088 span1089_1091

theorem span1085_1091 : coveredStarts anchor 3072 555520 (witness.drop 555520) = true :=
  join 555520 1536 1536 span1085_1088 span1088_1091

theorem span1092_1094 : coveredStarts anchor 1024 559104 (witness.drop 559104) = true :=
  join 559104 512 512 range1092 range1093

theorem span1091_1094 : coveredStarts anchor 1536 558592 (witness.drop 558592) = true :=
  join 558592 512 1024 range1091 span1092_1094

theorem span1094_1096 : coveredStarts anchor 1024 560128 (witness.drop 560128) = true :=
  join 560128 512 512 range1094 range1095

theorem span1096_1098 : coveredStarts anchor 1024 561152 (witness.drop 561152) = true :=
  join 561152 512 512 range1096 range1097

theorem span1094_1098 : coveredStarts anchor 2048 560128 (witness.drop 560128) = true :=
  join 560128 1024 1024 span1094_1096 span1096_1098

theorem span1091_1098 : coveredStarts anchor 3584 558592 (witness.drop 558592) = true :=
  join 558592 1536 2048 span1091_1094 span1094_1098

theorem span1085_1098 : coveredStarts anchor 6656 555520 (witness.drop 555520) = true :=
  join 555520 3072 3584 span1085_1091 span1091_1098

theorem span1099_1101 : coveredStarts anchor 1024 562688 (witness.drop 562688) = true :=
  join 562688 512 512 range1099 range1100

theorem span1098_1101 : coveredStarts anchor 1536 562176 (witness.drop 562176) = true :=
  join 562176 512 1024 range1098 span1099_1101

theorem span1101_1103 : coveredStarts anchor 1024 563712 (witness.drop 563712) = true :=
  join 563712 512 512 range1101 range1102

theorem span1103_1105 : coveredStarts anchor 1024 564736 (witness.drop 564736) = true :=
  join 564736 512 512 range1103 range1104

theorem span1101_1105 : coveredStarts anchor 2048 563712 (witness.drop 563712) = true :=
  join 563712 1024 1024 span1101_1103 span1103_1105

theorem span1098_1105 : coveredStarts anchor 3584 562176 (witness.drop 562176) = true :=
  join 562176 1536 2048 span1098_1101 span1101_1105

theorem span1106_1108 : coveredStarts anchor 1024 566272 (witness.drop 566272) = true :=
  join 566272 512 512 range1106 range1107

theorem span1105_1108 : coveredStarts anchor 1536 565760 (witness.drop 565760) = true :=
  join 565760 512 1024 range1105 span1106_1108

theorem span1108_1110 : coveredStarts anchor 1024 567296 (witness.drop 567296) = true :=
  join 567296 512 512 range1108 range1109

theorem span1110_1112 : coveredStarts anchor 1024 568320 (witness.drop 568320) = true :=
  join 568320 512 512 range1110 range1111

theorem span1108_1112 : coveredStarts anchor 2048 567296 (witness.drop 567296) = true :=
  join 567296 1024 1024 span1108_1110 span1110_1112

theorem span1105_1112 : coveredStarts anchor 3584 565760 (witness.drop 565760) = true :=
  join 565760 1536 2048 span1105_1108 span1108_1112

theorem span1098_1112 : coveredStarts anchor 7168 562176 (witness.drop 562176) = true :=
  join 562176 3584 3584 span1098_1105 span1105_1112

theorem span1085_1112 : coveredStarts anchor 13824 555520 (witness.drop 555520) = true :=
  join 555520 6656 7168 span1085_1098 span1098_1112

theorem span1059_1112 : coveredStarts anchor 27136 542208 (witness.drop 542208) = true :=
  join 542208 13312 13824 span1059_1085 span1085_1112

theorem span1113_1115 : coveredStarts anchor 1024 569856 (witness.drop 569856) = true :=
  join 569856 512 512 range1113 range1114

theorem span1112_1115 : coveredStarts anchor 1536 569344 (witness.drop 569344) = true :=
  join 569344 512 1024 range1112 span1113_1115

theorem span1116_1118 : coveredStarts anchor 1024 571392 (witness.drop 571392) = true :=
  join 571392 512 512 range1116 range1117

theorem span1115_1118 : coveredStarts anchor 1536 570880 (witness.drop 570880) = true :=
  join 570880 512 1024 range1115 span1116_1118

theorem span1112_1118 : coveredStarts anchor 3072 569344 (witness.drop 569344) = true :=
  join 569344 1536 1536 span1112_1115 span1115_1118

theorem span1119_1121 : coveredStarts anchor 1024 572928 (witness.drop 572928) = true :=
  join 572928 512 512 range1119 range1120

theorem span1118_1121 : coveredStarts anchor 1536 572416 (witness.drop 572416) = true :=
  join 572416 512 1024 range1118 span1119_1121

theorem span1121_1123 : coveredStarts anchor 1024 573952 (witness.drop 573952) = true :=
  join 573952 512 512 range1121 range1122

theorem span1123_1125 : coveredStarts anchor 1024 574976 (witness.drop 574976) = true :=
  join 574976 512 512 range1123 range1124

theorem span1121_1125 : coveredStarts anchor 2048 573952 (witness.drop 573952) = true :=
  join 573952 1024 1024 span1121_1123 span1123_1125

theorem span1118_1125 : coveredStarts anchor 3584 572416 (witness.drop 572416) = true :=
  join 572416 1536 2048 span1118_1121 span1121_1125

theorem span1112_1125 : coveredStarts anchor 6656 569344 (witness.drop 569344) = true :=
  join 569344 3072 3584 span1112_1118 span1118_1125

theorem span1126_1128 : coveredStarts anchor 1024 576512 (witness.drop 576512) = true :=
  join 576512 512 512 range1126 range1127

theorem span1125_1128 : coveredStarts anchor 1536 576000 (witness.drop 576000) = true :=
  join 576000 512 1024 range1125 span1126_1128

theorem span1129_1131 : coveredStarts anchor 1024 578048 (witness.drop 578048) = true :=
  join 578048 512 512 range1129 range1130

theorem span1128_1131 : coveredStarts anchor 1536 577536 (witness.drop 577536) = true :=
  join 577536 512 1024 range1128 span1129_1131

theorem span1125_1131 : coveredStarts anchor 3072 576000 (witness.drop 576000) = true :=
  join 576000 1536 1536 span1125_1128 span1128_1131

theorem span1132_1134 : coveredStarts anchor 1024 579584 (witness.drop 579584) = true :=
  join 579584 512 512 range1132 range1133

theorem span1131_1134 : coveredStarts anchor 1536 579072 (witness.drop 579072) = true :=
  join 579072 512 1024 range1131 span1132_1134

theorem span1134_1136 : coveredStarts anchor 1024 580608 (witness.drop 580608) = true :=
  join 580608 512 512 range1134 range1135

theorem span1136_1138 : coveredStarts anchor 1024 581632 (witness.drop 581632) = true :=
  join 581632 512 512 range1136 range1137

theorem span1134_1138 : coveredStarts anchor 2048 580608 (witness.drop 580608) = true :=
  join 580608 1024 1024 span1134_1136 span1136_1138

theorem span1131_1138 : coveredStarts anchor 3584 579072 (witness.drop 579072) = true :=
  join 579072 1536 2048 span1131_1134 span1134_1138

theorem span1125_1138 : coveredStarts anchor 6656 576000 (witness.drop 576000) = true :=
  join 576000 3072 3584 span1125_1131 span1131_1138

theorem span1112_1138 : coveredStarts anchor 13312 569344 (witness.drop 569344) = true :=
  join 569344 6656 6656 span1112_1125 span1125_1138

theorem span1139_1141 : coveredStarts anchor 1024 583168 (witness.drop 583168) = true :=
  join 583168 512 512 range1139 range1140

theorem span1138_1141 : coveredStarts anchor 1536 582656 (witness.drop 582656) = true :=
  join 582656 512 1024 range1138 span1139_1141

theorem span1142_1144 : coveredStarts anchor 1024 584704 (witness.drop 584704) = true :=
  join 584704 512 512 range1142 range1143

theorem span1141_1144 : coveredStarts anchor 1536 584192 (witness.drop 584192) = true :=
  join 584192 512 1024 range1141 span1142_1144

theorem span1138_1144 : coveredStarts anchor 3072 582656 (witness.drop 582656) = true :=
  join 582656 1536 1536 span1138_1141 span1141_1144

theorem span1145_1147 : coveredStarts anchor 1024 586240 (witness.drop 586240) = true :=
  join 586240 512 512 range1145 range1146

theorem span1144_1147 : coveredStarts anchor 1536 585728 (witness.drop 585728) = true :=
  join 585728 512 1024 range1144 span1145_1147

theorem span1147_1149 : coveredStarts anchor 1024 587264 (witness.drop 587264) = true :=
  join 587264 512 512 range1147 range1148

theorem span1149_1151 : coveredStarts anchor 1024 588288 (witness.drop 588288) = true :=
  join 588288 512 512 range1149 range1150

theorem span1147_1151 : coveredStarts anchor 2048 587264 (witness.drop 587264) = true :=
  join 587264 1024 1024 span1147_1149 span1149_1151

theorem span1144_1151 : coveredStarts anchor 3584 585728 (witness.drop 585728) = true :=
  join 585728 1536 2048 span1144_1147 span1147_1151

theorem span1138_1151 : coveredStarts anchor 6656 582656 (witness.drop 582656) = true :=
  join 582656 3072 3584 span1138_1144 span1144_1151

theorem span1152_1154 : coveredStarts anchor 1024 589824 (witness.drop 589824) = true :=
  join 589824 512 512 range1152 range1153

theorem span1151_1154 : coveredStarts anchor 1536 589312 (witness.drop 589312) = true :=
  join 589312 512 1024 range1151 span1152_1154

theorem span1154_1156 : coveredStarts anchor 1024 590848 (witness.drop 590848) = true :=
  join 590848 512 512 range1154 range1155

theorem span1156_1158 : coveredStarts anchor 1024 591872 (witness.drop 591872) = true :=
  join 591872 512 512 range1156 range1157

theorem span1154_1158 : coveredStarts anchor 2048 590848 (witness.drop 590848) = true :=
  join 590848 1024 1024 span1154_1156 span1156_1158

theorem span1151_1158 : coveredStarts anchor 3584 589312 (witness.drop 589312) = true :=
  join 589312 1536 2048 span1151_1154 span1154_1158

theorem span1159_1161 : coveredStarts anchor 1024 593408 (witness.drop 593408) = true :=
  join 593408 512 512 range1159 range1160

theorem span1158_1161 : coveredStarts anchor 1536 592896 (witness.drop 592896) = true :=
  join 592896 512 1024 range1158 span1159_1161

theorem span1161_1163 : coveredStarts anchor 1024 594432 (witness.drop 594432) = true :=
  join 594432 512 512 range1161 range1162

theorem span1163_1165 : coveredStarts anchor 1024 595456 (witness.drop 595456) = true :=
  join 595456 512 512 range1163 range1164

theorem span1161_1165 : coveredStarts anchor 2048 594432 (witness.drop 594432) = true :=
  join 594432 1024 1024 span1161_1163 span1163_1165

theorem span1158_1165 : coveredStarts anchor 3584 592896 (witness.drop 592896) = true :=
  join 592896 1536 2048 span1158_1161 span1161_1165

theorem span1151_1165 : coveredStarts anchor 7168 589312 (witness.drop 589312) = true :=
  join 589312 3584 3584 span1151_1158 span1158_1165

theorem span1138_1165 : coveredStarts anchor 13824 582656 (witness.drop 582656) = true :=
  join 582656 6656 7168 span1138_1151 span1151_1165

theorem span1112_1165 : coveredStarts anchor 27136 569344 (witness.drop 569344) = true :=
  join 569344 13312 13824 span1112_1138 span1138_1165

theorem span1059_1165 : coveredStarts anchor 54272 542208 (witness.drop 542208) = true :=
  join 542208 27136 27136 span1059_1112 span1112_1165

theorem span1166_1168 : coveredStarts anchor 1024 596992 (witness.drop 596992) = true :=
  join 596992 512 512 range1166 range1167

theorem span1165_1168 : coveredStarts anchor 1536 596480 (witness.drop 596480) = true :=
  join 596480 512 1024 range1165 span1166_1168

theorem span1169_1171 : coveredStarts anchor 1024 598528 (witness.drop 598528) = true :=
  join 598528 512 512 range1169 range1170

theorem span1168_1171 : coveredStarts anchor 1536 598016 (witness.drop 598016) = true :=
  join 598016 512 1024 range1168 span1169_1171

theorem span1165_1171 : coveredStarts anchor 3072 596480 (witness.drop 596480) = true :=
  join 596480 1536 1536 span1165_1168 span1168_1171

theorem span1172_1174 : coveredStarts anchor 1024 600064 (witness.drop 600064) = true :=
  join 600064 512 512 range1172 range1173

theorem span1171_1174 : coveredStarts anchor 1536 599552 (witness.drop 599552) = true :=
  join 599552 512 1024 range1171 span1172_1174

theorem span1174_1176 : coveredStarts anchor 1024 601088 (witness.drop 601088) = true :=
  join 601088 512 512 range1174 range1175

theorem span1176_1178 : coveredStarts anchor 1024 602112 (witness.drop 602112) = true :=
  join 602112 512 512 range1176 range1177

theorem span1174_1178 : coveredStarts anchor 2048 601088 (witness.drop 601088) = true :=
  join 601088 1024 1024 span1174_1176 span1176_1178

theorem span1171_1178 : coveredStarts anchor 3584 599552 (witness.drop 599552) = true :=
  join 599552 1536 2048 span1171_1174 span1174_1178

theorem span1165_1178 : coveredStarts anchor 6656 596480 (witness.drop 596480) = true :=
  join 596480 3072 3584 span1165_1171 span1171_1178

theorem span1179_1181 : coveredStarts anchor 1024 603648 (witness.drop 603648) = true :=
  join 603648 512 512 range1179 range1180

theorem span1178_1181 : coveredStarts anchor 1536 603136 (witness.drop 603136) = true :=
  join 603136 512 1024 range1178 span1179_1181

theorem span1182_1184 : coveredStarts anchor 1024 605184 (witness.drop 605184) = true :=
  join 605184 512 512 range1182 range1183

theorem span1181_1184 : coveredStarts anchor 1536 604672 (witness.drop 604672) = true :=
  join 604672 512 1024 range1181 span1182_1184

theorem span1178_1184 : coveredStarts anchor 3072 603136 (witness.drop 603136) = true :=
  join 603136 1536 1536 span1178_1181 span1181_1184

theorem span1185_1187 : coveredStarts anchor 1024 606720 (witness.drop 606720) = true :=
  join 606720 512 512 range1185 range1186

theorem span1184_1187 : coveredStarts anchor 1536 606208 (witness.drop 606208) = true :=
  join 606208 512 1024 range1184 span1185_1187

theorem span1187_1189 : coveredStarts anchor 1024 607744 (witness.drop 607744) = true :=
  join 607744 512 512 range1187 range1188

theorem span1189_1191 : coveredStarts anchor 1024 608768 (witness.drop 608768) = true :=
  join 608768 512 512 range1189 range1190

theorem span1187_1191 : coveredStarts anchor 2048 607744 (witness.drop 607744) = true :=
  join 607744 1024 1024 span1187_1189 span1189_1191

theorem span1184_1191 : coveredStarts anchor 3584 606208 (witness.drop 606208) = true :=
  join 606208 1536 2048 span1184_1187 span1187_1191

theorem span1178_1191 : coveredStarts anchor 6656 603136 (witness.drop 603136) = true :=
  join 603136 3072 3584 span1178_1184 span1184_1191

theorem span1165_1191 : coveredStarts anchor 13312 596480 (witness.drop 596480) = true :=
  join 596480 6656 6656 span1165_1178 span1178_1191

theorem span1192_1194 : coveredStarts anchor 1024 610304 (witness.drop 610304) = true :=
  join 610304 512 512 range1192 range1193

theorem span1191_1194 : coveredStarts anchor 1536 609792 (witness.drop 609792) = true :=
  join 609792 512 1024 range1191 span1192_1194

theorem span1195_1197 : coveredStarts anchor 1024 611840 (witness.drop 611840) = true :=
  join 611840 512 512 range1195 range1196

theorem span1194_1197 : coveredStarts anchor 1536 611328 (witness.drop 611328) = true :=
  join 611328 512 1024 range1194 span1195_1197

theorem span1191_1197 : coveredStarts anchor 3072 609792 (witness.drop 609792) = true :=
  join 609792 1536 1536 span1191_1194 span1194_1197

theorem span1198_1200 : coveredStarts anchor 1024 613376 (witness.drop 613376) = true :=
  join 613376 512 512 range1198 range1199

theorem span1197_1200 : coveredStarts anchor 1536 612864 (witness.drop 612864) = true :=
  join 612864 512 1024 range1197 span1198_1200

theorem span1200_1202 : coveredStarts anchor 1024 614400 (witness.drop 614400) = true :=
  join 614400 512 512 range1200 range1201

theorem span1202_1204 : coveredStarts anchor 1024 615424 (witness.drop 615424) = true :=
  join 615424 512 512 range1202 range1203

theorem span1200_1204 : coveredStarts anchor 2048 614400 (witness.drop 614400) = true :=
  join 614400 1024 1024 span1200_1202 span1202_1204

theorem span1197_1204 : coveredStarts anchor 3584 612864 (witness.drop 612864) = true :=
  join 612864 1536 2048 span1197_1200 span1200_1204

theorem span1191_1204 : coveredStarts anchor 6656 609792 (witness.drop 609792) = true :=
  join 609792 3072 3584 span1191_1197 span1197_1204

theorem span1205_1207 : coveredStarts anchor 1024 616960 (witness.drop 616960) = true :=
  join 616960 512 512 range1205 range1206

theorem span1204_1207 : coveredStarts anchor 1536 616448 (witness.drop 616448) = true :=
  join 616448 512 1024 range1204 span1205_1207

theorem span1207_1209 : coveredStarts anchor 1024 617984 (witness.drop 617984) = true :=
  join 617984 512 512 range1207 range1208

theorem span1209_1211 : coveredStarts anchor 1024 619008 (witness.drop 619008) = true :=
  join 619008 512 512 range1209 range1210

theorem span1207_1211 : coveredStarts anchor 2048 617984 (witness.drop 617984) = true :=
  join 617984 1024 1024 span1207_1209 span1209_1211

theorem span1204_1211 : coveredStarts anchor 3584 616448 (witness.drop 616448) = true :=
  join 616448 1536 2048 span1204_1207 span1207_1211

theorem span1212_1214 : coveredStarts anchor 1024 620544 (witness.drop 620544) = true :=
  join 620544 512 512 range1212 range1213

theorem span1211_1214 : coveredStarts anchor 1536 620032 (witness.drop 620032) = true :=
  join 620032 512 1024 range1211 span1212_1214

theorem span1214_1216 : coveredStarts anchor 1024 621568 (witness.drop 621568) = true :=
  join 621568 512 512 range1214 range1215

theorem span1216_1218 : coveredStarts anchor 1024 622592 (witness.drop 622592) = true :=
  join 622592 512 512 range1216 range1217

theorem span1214_1218 : coveredStarts anchor 2048 621568 (witness.drop 621568) = true :=
  join 621568 1024 1024 span1214_1216 span1216_1218

theorem span1211_1218 : coveredStarts anchor 3584 620032 (witness.drop 620032) = true :=
  join 620032 1536 2048 span1211_1214 span1214_1218

theorem span1204_1218 : coveredStarts anchor 7168 616448 (witness.drop 616448) = true :=
  join 616448 3584 3584 span1204_1211 span1211_1218

theorem span1191_1218 : coveredStarts anchor 13824 609792 (witness.drop 609792) = true :=
  join 609792 6656 7168 span1191_1204 span1204_1218

theorem span1165_1218 : coveredStarts anchor 27136 596480 (witness.drop 596480) = true :=
  join 596480 13312 13824 span1165_1191 span1191_1218

theorem span1219_1221 : coveredStarts anchor 1024 624128 (witness.drop 624128) = true :=
  join 624128 512 512 range1219 range1220

theorem span1218_1221 : coveredStarts anchor 1536 623616 (witness.drop 623616) = true :=
  join 623616 512 1024 range1218 span1219_1221

theorem span1222_1224 : coveredStarts anchor 1024 625664 (witness.drop 625664) = true :=
  join 625664 512 512 range1222 range1223

theorem span1221_1224 : coveredStarts anchor 1536 625152 (witness.drop 625152) = true :=
  join 625152 512 1024 range1221 span1222_1224

theorem span1218_1224 : coveredStarts anchor 3072 623616 (witness.drop 623616) = true :=
  join 623616 1536 1536 span1218_1221 span1221_1224

theorem span1225_1227 : coveredStarts anchor 1024 627200 (witness.drop 627200) = true :=
  join 627200 512 512 range1225 range1226

theorem span1224_1227 : coveredStarts anchor 1536 626688 (witness.drop 626688) = true :=
  join 626688 512 1024 range1224 span1225_1227

theorem span1227_1229 : coveredStarts anchor 1024 628224 (witness.drop 628224) = true :=
  join 628224 512 512 range1227 range1228

theorem span1229_1231 : coveredStarts anchor 1024 629248 (witness.drop 629248) = true :=
  join 629248 512 512 range1229 range1230

theorem span1227_1231 : coveredStarts anchor 2048 628224 (witness.drop 628224) = true :=
  join 628224 1024 1024 span1227_1229 span1229_1231

theorem span1224_1231 : coveredStarts anchor 3584 626688 (witness.drop 626688) = true :=
  join 626688 1536 2048 span1224_1227 span1227_1231

theorem span1218_1231 : coveredStarts anchor 6656 623616 (witness.drop 623616) = true :=
  join 623616 3072 3584 span1218_1224 span1224_1231

theorem span1232_1234 : coveredStarts anchor 1024 630784 (witness.drop 630784) = true :=
  join 630784 512 512 range1232 range1233

theorem span1231_1234 : coveredStarts anchor 1536 630272 (witness.drop 630272) = true :=
  join 630272 512 1024 range1231 span1232_1234

theorem span1235_1237 : coveredStarts anchor 1024 632320 (witness.drop 632320) = true :=
  join 632320 512 512 range1235 range1236

theorem span1234_1237 : coveredStarts anchor 1536 631808 (witness.drop 631808) = true :=
  join 631808 512 1024 range1234 span1235_1237

theorem span1231_1237 : coveredStarts anchor 3072 630272 (witness.drop 630272) = true :=
  join 630272 1536 1536 span1231_1234 span1234_1237

theorem span1238_1240 : coveredStarts anchor 1024 633856 (witness.drop 633856) = true :=
  join 633856 512 512 range1238 range1239

theorem span1237_1240 : coveredStarts anchor 1536 633344 (witness.drop 633344) = true :=
  join 633344 512 1024 range1237 span1238_1240

theorem span1240_1242 : coveredStarts anchor 1024 634880 (witness.drop 634880) = true :=
  join 634880 512 512 range1240 range1241

theorem span1242_1244 : coveredStarts anchor 1024 635904 (witness.drop 635904) = true :=
  join 635904 512 512 range1242 range1243

theorem span1240_1244 : coveredStarts anchor 2048 634880 (witness.drop 634880) = true :=
  join 634880 1024 1024 span1240_1242 span1242_1244

theorem span1237_1244 : coveredStarts anchor 3584 633344 (witness.drop 633344) = true :=
  join 633344 1536 2048 span1237_1240 span1240_1244

theorem span1231_1244 : coveredStarts anchor 6656 630272 (witness.drop 630272) = true :=
  join 630272 3072 3584 span1231_1237 span1237_1244

theorem span1218_1244 : coveredStarts anchor 13312 623616 (witness.drop 623616) = true :=
  join 623616 6656 6656 span1218_1231 span1231_1244

theorem span1245_1247 : coveredStarts anchor 1024 637440 (witness.drop 637440) = true :=
  join 637440 512 512 range1245 range1246

theorem span1244_1247 : coveredStarts anchor 1536 636928 (witness.drop 636928) = true :=
  join 636928 512 1024 range1244 span1245_1247

theorem span1248_1250 : coveredStarts anchor 1024 638976 (witness.drop 638976) = true :=
  join 638976 512 512 range1248 range1249

theorem span1247_1250 : coveredStarts anchor 1536 638464 (witness.drop 638464) = true :=
  join 638464 512 1024 range1247 span1248_1250

theorem span1244_1250 : coveredStarts anchor 3072 636928 (witness.drop 636928) = true :=
  join 636928 1536 1536 span1244_1247 span1247_1250

theorem span1251_1253 : coveredStarts anchor 1024 640512 (witness.drop 640512) = true :=
  join 640512 512 512 range1251 range1252

theorem span1250_1253 : coveredStarts anchor 1536 640000 (witness.drop 640000) = true :=
  join 640000 512 1024 range1250 span1251_1253

theorem span1253_1255 : coveredStarts anchor 1024 641536 (witness.drop 641536) = true :=
  join 641536 512 512 range1253 range1254

theorem span1255_1257 : coveredStarts anchor 1024 642560 (witness.drop 642560) = true :=
  join 642560 512 512 range1255 range1256

theorem span1253_1257 : coveredStarts anchor 2048 641536 (witness.drop 641536) = true :=
  join 641536 1024 1024 span1253_1255 span1255_1257

theorem span1250_1257 : coveredStarts anchor 3584 640000 (witness.drop 640000) = true :=
  join 640000 1536 2048 span1250_1253 span1253_1257

theorem span1244_1257 : coveredStarts anchor 6656 636928 (witness.drop 636928) = true :=
  join 636928 3072 3584 span1244_1250 span1250_1257

theorem span1258_1260 : coveredStarts anchor 1024 644096 (witness.drop 644096) = true :=
  join 644096 512 512 range1258 range1259

theorem span1257_1260 : coveredStarts anchor 1536 643584 (witness.drop 643584) = true :=
  join 643584 512 1024 range1257 span1258_1260

theorem span1260_1262 : coveredStarts anchor 1024 645120 (witness.drop 645120) = true :=
  join 645120 512 512 range1260 range1261

theorem span1262_1264 : coveredStarts anchor 1024 646144 (witness.drop 646144) = true :=
  join 646144 512 512 range1262 range1263

theorem span1260_1264 : coveredStarts anchor 2048 645120 (witness.drop 645120) = true :=
  join 645120 1024 1024 span1260_1262 span1262_1264

theorem span1257_1264 : coveredStarts anchor 3584 643584 (witness.drop 643584) = true :=
  join 643584 1536 2048 span1257_1260 span1260_1264

theorem span1265_1267 : coveredStarts anchor 1024 647680 (witness.drop 647680) = true :=
  join 647680 512 512 range1265 range1266

theorem span1264_1267 : coveredStarts anchor 1536 647168 (witness.drop 647168) = true :=
  join 647168 512 1024 range1264 span1265_1267

theorem span1267_1269 : coveredStarts anchor 1024 648704 (witness.drop 648704) = true :=
  join 648704 512 512 range1267 range1268

theorem span1269_1271 : coveredStarts anchor 1024 649728 (witness.drop 649728) = true :=
  join 649728 512 512 range1269 range1270

theorem span1267_1271 : coveredStarts anchor 2048 648704 (witness.drop 648704) = true :=
  join 648704 1024 1024 span1267_1269 span1269_1271

theorem span1264_1271 : coveredStarts anchor 3584 647168 (witness.drop 647168) = true :=
  join 647168 1536 2048 span1264_1267 span1267_1271

theorem span1257_1271 : coveredStarts anchor 7168 643584 (witness.drop 643584) = true :=
  join 643584 3584 3584 span1257_1264 span1264_1271

theorem span1244_1271 : coveredStarts anchor 13824 636928 (witness.drop 636928) = true :=
  join 636928 6656 7168 span1244_1257 span1257_1271

theorem span1218_1271 : coveredStarts anchor 27136 623616 (witness.drop 623616) = true :=
  join 623616 13312 13824 span1218_1244 span1244_1271

theorem span1165_1271 : coveredStarts anchor 54272 596480 (witness.drop 596480) = true :=
  join 596480 27136 27136 span1165_1218 span1218_1271

theorem span1059_1271 : coveredStarts anchor 108544 542208 (witness.drop 542208) = true :=
  join 542208 54272 54272 span1059_1165 span1165_1271

theorem span0847_1271 : coveredStarts anchor 217088 433664 (witness.drop 433664) = true :=
  join 433664 108544 108544 span0847_1059 span1059_1271

theorem span1272_1274 : coveredStarts anchor 1024 651264 (witness.drop 651264) = true :=
  join 651264 512 512 range1272 range1273

theorem span1271_1274 : coveredStarts anchor 1536 650752 (witness.drop 650752) = true :=
  join 650752 512 1024 range1271 span1272_1274

theorem span1275_1277 : coveredStarts anchor 1024 652800 (witness.drop 652800) = true :=
  join 652800 512 512 range1275 range1276

theorem span1274_1277 : coveredStarts anchor 1536 652288 (witness.drop 652288) = true :=
  join 652288 512 1024 range1274 span1275_1277

theorem span1271_1277 : coveredStarts anchor 3072 650752 (witness.drop 650752) = true :=
  join 650752 1536 1536 span1271_1274 span1274_1277

theorem span1278_1280 : coveredStarts anchor 1024 654336 (witness.drop 654336) = true :=
  join 654336 512 512 range1278 range1279

theorem span1277_1280 : coveredStarts anchor 1536 653824 (witness.drop 653824) = true :=
  join 653824 512 1024 range1277 span1278_1280

theorem span1280_1282 : coveredStarts anchor 1024 655360 (witness.drop 655360) = true :=
  join 655360 512 512 range1280 range1281

theorem span1282_1284 : coveredStarts anchor 1024 656384 (witness.drop 656384) = true :=
  join 656384 512 512 range1282 range1283

theorem span1280_1284 : coveredStarts anchor 2048 655360 (witness.drop 655360) = true :=
  join 655360 1024 1024 span1280_1282 span1282_1284

theorem span1277_1284 : coveredStarts anchor 3584 653824 (witness.drop 653824) = true :=
  join 653824 1536 2048 span1277_1280 span1280_1284

theorem span1271_1284 : coveredStarts anchor 6656 650752 (witness.drop 650752) = true :=
  join 650752 3072 3584 span1271_1277 span1277_1284

end ZiminF37.Lower
