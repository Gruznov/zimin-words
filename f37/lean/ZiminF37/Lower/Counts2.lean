import ZiminF37.Lower.Counts1

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem size1006_1007 : chunk1006.count = 512 := rfl

theorem size1007_1008 : chunk1007.count = 512 := rfl

def tree1006_1008 : PackedTree := .join chunk1006 chunk1007

theorem size1006_1008 : tree1006_1008.count = 1024 := countPair chunk1006 chunk1007 512 512 size1006_1007 size1007_1008

def tree1005_1008 : PackedTree := .join chunk1005 tree1006_1008

theorem size1005_1008 : tree1005_1008.count = 1536 := countPair chunk1005 tree1006_1008 512 1024 size1005_1006 size1006_1008

theorem size1008_1009 : chunk1008.count = 512 := rfl

theorem size1009_1010 : chunk1009.count = 512 := rfl

theorem size1010_1011 : chunk1010.count = 512 := rfl

def tree1009_1011 : PackedTree := .join chunk1009 chunk1010

theorem size1009_1011 : tree1009_1011.count = 1024 := countPair chunk1009 chunk1010 512 512 size1009_1010 size1010_1011

def tree1008_1011 : PackedTree := .join chunk1008 tree1009_1011

theorem size1008_1011 : tree1008_1011.count = 1536 := countPair chunk1008 tree1009_1011 512 1024 size1008_1009 size1009_1011

def tree1005_1011 : PackedTree := .join tree1005_1008 tree1008_1011

theorem size1005_1011 : tree1005_1011.count = 3072 := countPair tree1005_1008 tree1008_1011 1536 1536 size1005_1008 size1008_1011

def tree1000_1011 : PackedTree := .join tree1000_1005 tree1005_1011

theorem size1000_1011 : tree1000_1011.count = 5632 := countPair tree1000_1005 tree1005_1011 2560 3072 size1000_1005 size1005_1011

def tree0989_1011 : PackedTree := .join tree0989_1000 tree1000_1011

theorem size0989_1011 : tree0989_1011.count = 11264 := countPair tree0989_1000 tree1000_1011 5632 5632 size0989_1000 size1000_1011

def tree0968_1011 : PackedTree := .join tree0968_0989 tree0989_1011

theorem size0968_1011 : tree0968_1011.count = 22016 := countPair tree0968_0989 tree0989_1011 10752 11264 size0968_0989 size0989_1011

theorem size1011_1012 : chunk1011.count = 512 := rfl

theorem size1012_1013 : chunk1012.count = 512 := rfl

def tree1011_1013 : PackedTree := .join chunk1011 chunk1012

theorem size1011_1013 : tree1011_1013.count = 1024 := countPair chunk1011 chunk1012 512 512 size1011_1012 size1012_1013

theorem size1013_1014 : chunk1013.count = 512 := rfl

theorem size1014_1015 : chunk1014.count = 512 := rfl

theorem size1015_1016 : chunk1015.count = 512 := rfl

def tree1014_1016 : PackedTree := .join chunk1014 chunk1015

theorem size1014_1016 : tree1014_1016.count = 1024 := countPair chunk1014 chunk1015 512 512 size1014_1015 size1015_1016

def tree1013_1016 : PackedTree := .join chunk1013 tree1014_1016

theorem size1013_1016 : tree1013_1016.count = 1536 := countPair chunk1013 tree1014_1016 512 1024 size1013_1014 size1014_1016

def tree1011_1016 : PackedTree := .join tree1011_1013 tree1013_1016

theorem size1011_1016 : tree1011_1016.count = 2560 := countPair tree1011_1013 tree1013_1016 1024 1536 size1011_1013 size1013_1016

theorem size1016_1017 : chunk1016.count = 512 := rfl

theorem size1017_1018 : chunk1017.count = 512 := rfl

theorem size1018_1019 : chunk1018.count = 512 := rfl

def tree1017_1019 : PackedTree := .join chunk1017 chunk1018

theorem size1017_1019 : tree1017_1019.count = 1024 := countPair chunk1017 chunk1018 512 512 size1017_1018 size1018_1019

def tree1016_1019 : PackedTree := .join chunk1016 tree1017_1019

theorem size1016_1019 : tree1016_1019.count = 1536 := countPair chunk1016 tree1017_1019 512 1024 size1016_1017 size1017_1019

theorem size1019_1020 : chunk1019.count = 512 := rfl

theorem size1020_1021 : chunk1020.count = 512 := rfl

theorem size1021_1022 : chunk1021.count = 512 := rfl

def tree1020_1022 : PackedTree := .join chunk1020 chunk1021

theorem size1020_1022 : tree1020_1022.count = 1024 := countPair chunk1020 chunk1021 512 512 size1020_1021 size1021_1022

def tree1019_1022 : PackedTree := .join chunk1019 tree1020_1022

theorem size1019_1022 : tree1019_1022.count = 1536 := countPair chunk1019 tree1020_1022 512 1024 size1019_1020 size1020_1022

def tree1016_1022 : PackedTree := .join tree1016_1019 tree1019_1022

theorem size1016_1022 : tree1016_1022.count = 3072 := countPair tree1016_1019 tree1019_1022 1536 1536 size1016_1019 size1019_1022

def tree1011_1022 : PackedTree := .join tree1011_1016 tree1016_1022

theorem size1011_1022 : tree1011_1022.count = 5632 := countPair tree1011_1016 tree1016_1022 2560 3072 size1011_1016 size1016_1022

theorem size1022_1023 : chunk1022.count = 512 := rfl

theorem size1023_1024 : chunk1023.count = 512 := rfl

def tree1022_1024 : PackedTree := .join chunk1022 chunk1023

theorem size1022_1024 : tree1022_1024.count = 1024 := countPair chunk1022 chunk1023 512 512 size1022_1023 size1023_1024

theorem size1024_1025 : chunk1024.count = 512 := rfl

theorem size1025_1026 : chunk1025.count = 512 := rfl

theorem size1026_1027 : chunk1026.count = 512 := rfl

def tree1025_1027 : PackedTree := .join chunk1025 chunk1026

theorem size1025_1027 : tree1025_1027.count = 1024 := countPair chunk1025 chunk1026 512 512 size1025_1026 size1026_1027

def tree1024_1027 : PackedTree := .join chunk1024 tree1025_1027

theorem size1024_1027 : tree1024_1027.count = 1536 := countPair chunk1024 tree1025_1027 512 1024 size1024_1025 size1025_1027

def tree1022_1027 : PackedTree := .join tree1022_1024 tree1024_1027

theorem size1022_1027 : tree1022_1027.count = 2560 := countPair tree1022_1024 tree1024_1027 1024 1536 size1022_1024 size1024_1027

theorem size1027_1028 : chunk1027.count = 512 := rfl

theorem size1028_1029 : chunk1028.count = 512 := rfl

theorem size1029_1030 : chunk1029.count = 512 := rfl

def tree1028_1030 : PackedTree := .join chunk1028 chunk1029

theorem size1028_1030 : tree1028_1030.count = 1024 := countPair chunk1028 chunk1029 512 512 size1028_1029 size1029_1030

def tree1027_1030 : PackedTree := .join chunk1027 tree1028_1030

theorem size1027_1030 : tree1027_1030.count = 1536 := countPair chunk1027 tree1028_1030 512 1024 size1027_1028 size1028_1030

theorem size1030_1031 : chunk1030.count = 512 := rfl

theorem size1031_1032 : chunk1031.count = 512 := rfl

theorem size1032_1033 : chunk1032.count = 512 := rfl

def tree1031_1033 : PackedTree := .join chunk1031 chunk1032

theorem size1031_1033 : tree1031_1033.count = 1024 := countPair chunk1031 chunk1032 512 512 size1031_1032 size1032_1033

def tree1030_1033 : PackedTree := .join chunk1030 tree1031_1033

theorem size1030_1033 : tree1030_1033.count = 1536 := countPair chunk1030 tree1031_1033 512 1024 size1030_1031 size1031_1033

def tree1027_1033 : PackedTree := .join tree1027_1030 tree1030_1033

theorem size1027_1033 : tree1027_1033.count = 3072 := countPair tree1027_1030 tree1030_1033 1536 1536 size1027_1030 size1030_1033

def tree1022_1033 : PackedTree := .join tree1022_1027 tree1027_1033

theorem size1022_1033 : tree1022_1033.count = 5632 := countPair tree1022_1027 tree1027_1033 2560 3072 size1022_1027 size1027_1033

def tree1011_1033 : PackedTree := .join tree1011_1022 tree1022_1033

theorem size1011_1033 : tree1011_1033.count = 11264 := countPair tree1011_1022 tree1022_1033 5632 5632 size1011_1022 size1022_1033

theorem size1033_1034 : chunk1033.count = 512 := rfl

theorem size1034_1035 : chunk1034.count = 512 := rfl

def tree1033_1035 : PackedTree := .join chunk1033 chunk1034

theorem size1033_1035 : tree1033_1035.count = 1024 := countPair chunk1033 chunk1034 512 512 size1033_1034 size1034_1035

theorem size1035_1036 : chunk1035.count = 512 := rfl

theorem size1036_1037 : chunk1036.count = 512 := rfl

theorem size1037_1038 : chunk1037.count = 512 := rfl

def tree1036_1038 : PackedTree := .join chunk1036 chunk1037

theorem size1036_1038 : tree1036_1038.count = 1024 := countPair chunk1036 chunk1037 512 512 size1036_1037 size1037_1038

def tree1035_1038 : PackedTree := .join chunk1035 tree1036_1038

theorem size1035_1038 : tree1035_1038.count = 1536 := countPair chunk1035 tree1036_1038 512 1024 size1035_1036 size1036_1038

def tree1033_1038 : PackedTree := .join tree1033_1035 tree1035_1038

theorem size1033_1038 : tree1033_1038.count = 2560 := countPair tree1033_1035 tree1035_1038 1024 1536 size1033_1035 size1035_1038

theorem size1038_1039 : chunk1038.count = 512 := rfl

theorem size1039_1040 : chunk1039.count = 512 := rfl

theorem size1040_1041 : chunk1040.count = 512 := rfl

def tree1039_1041 : PackedTree := .join chunk1039 chunk1040

theorem size1039_1041 : tree1039_1041.count = 1024 := countPair chunk1039 chunk1040 512 512 size1039_1040 size1040_1041

def tree1038_1041 : PackedTree := .join chunk1038 tree1039_1041

theorem size1038_1041 : tree1038_1041.count = 1536 := countPair chunk1038 tree1039_1041 512 1024 size1038_1039 size1039_1041

theorem size1041_1042 : chunk1041.count = 512 := rfl

theorem size1042_1043 : chunk1042.count = 512 := rfl

theorem size1043_1044 : chunk1043.count = 512 := rfl

def tree1042_1044 : PackedTree := .join chunk1042 chunk1043

theorem size1042_1044 : tree1042_1044.count = 1024 := countPair chunk1042 chunk1043 512 512 size1042_1043 size1043_1044

def tree1041_1044 : PackedTree := .join chunk1041 tree1042_1044

theorem size1041_1044 : tree1041_1044.count = 1536 := countPair chunk1041 tree1042_1044 512 1024 size1041_1042 size1042_1044

def tree1038_1044 : PackedTree := .join tree1038_1041 tree1041_1044

theorem size1038_1044 : tree1038_1044.count = 3072 := countPair tree1038_1041 tree1041_1044 1536 1536 size1038_1041 size1041_1044

def tree1033_1044 : PackedTree := .join tree1033_1038 tree1038_1044

theorem size1033_1044 : tree1033_1044.count = 5632 := countPair tree1033_1038 tree1038_1044 2560 3072 size1033_1038 size1038_1044

theorem size1044_1045 : chunk1044.count = 512 := rfl

theorem size1045_1046 : chunk1045.count = 512 := rfl

def tree1044_1046 : PackedTree := .join chunk1044 chunk1045

theorem size1044_1046 : tree1044_1046.count = 1024 := countPair chunk1044 chunk1045 512 512 size1044_1045 size1045_1046

theorem size1046_1047 : chunk1046.count = 512 := rfl

theorem size1047_1048 : chunk1047.count = 512 := rfl

theorem size1048_1049 : chunk1048.count = 512 := rfl

def tree1047_1049 : PackedTree := .join chunk1047 chunk1048

theorem size1047_1049 : tree1047_1049.count = 1024 := countPair chunk1047 chunk1048 512 512 size1047_1048 size1048_1049

def tree1046_1049 : PackedTree := .join chunk1046 tree1047_1049

theorem size1046_1049 : tree1046_1049.count = 1536 := countPair chunk1046 tree1047_1049 512 1024 size1046_1047 size1047_1049

def tree1044_1049 : PackedTree := .join tree1044_1046 tree1046_1049

theorem size1044_1049 : tree1044_1049.count = 2560 := countPair tree1044_1046 tree1046_1049 1024 1536 size1044_1046 size1046_1049

theorem size1049_1050 : chunk1049.count = 512 := rfl

theorem size1050_1051 : chunk1050.count = 512 := rfl

theorem size1051_1052 : chunk1051.count = 512 := rfl

def tree1050_1052 : PackedTree := .join chunk1050 chunk1051

theorem size1050_1052 : tree1050_1052.count = 1024 := countPair chunk1050 chunk1051 512 512 size1050_1051 size1051_1052

def tree1049_1052 : PackedTree := .join chunk1049 tree1050_1052

theorem size1049_1052 : tree1049_1052.count = 1536 := countPair chunk1049 tree1050_1052 512 1024 size1049_1050 size1050_1052

theorem size1052_1053 : chunk1052.count = 512 := rfl

theorem size1053_1054 : chunk1053.count = 512 := rfl

theorem size1054_1055 : chunk1054.count = 512 := rfl

def tree1053_1055 : PackedTree := .join chunk1053 chunk1054

theorem size1053_1055 : tree1053_1055.count = 1024 := countPair chunk1053 chunk1054 512 512 size1053_1054 size1054_1055

def tree1052_1055 : PackedTree := .join chunk1052 tree1053_1055

theorem size1052_1055 : tree1052_1055.count = 1536 := countPair chunk1052 tree1053_1055 512 1024 size1052_1053 size1053_1055

def tree1049_1055 : PackedTree := .join tree1049_1052 tree1052_1055

theorem size1049_1055 : tree1049_1055.count = 3072 := countPair tree1049_1052 tree1052_1055 1536 1536 size1049_1052 size1052_1055

def tree1044_1055 : PackedTree := .join tree1044_1049 tree1049_1055

theorem size1044_1055 : tree1044_1055.count = 5632 := countPair tree1044_1049 tree1049_1055 2560 3072 size1044_1049 size1049_1055

def tree1033_1055 : PackedTree := .join tree1033_1044 tree1044_1055

theorem size1033_1055 : tree1033_1055.count = 11264 := countPair tree1033_1044 tree1044_1055 5632 5632 size1033_1044 size1044_1055

def tree1011_1055 : PackedTree := .join tree1011_1033 tree1033_1055

theorem size1011_1055 : tree1011_1055.count = 22528 := countPair tree1011_1033 tree1033_1055 11264 11264 size1011_1033 size1033_1055

def tree0968_1055 : PackedTree := .join tree0968_1011 tree1011_1055

theorem size0968_1055 : tree0968_1055.count = 44544 := countPair tree0968_1011 tree1011_1055 22016 22528 size0968_1011 size1011_1055

def tree0882_1055 : PackedTree := .join tree0882_0968 tree0968_1055

theorem size0882_1055 : tree0882_1055.count = 88576 := countPair tree0882_0968 tree0968_1055 44032 44544 size0882_0968 size0968_1055

def tree0709_1055 : PackedTree := .join tree0709_0882 tree0882_1055

theorem size0709_1055 : tree0709_1055.count = 177152 := countPair tree0709_0882 tree0882_1055 88576 88576 size0709_0882 size0882_1055

theorem size1055_1056 : chunk1055.count = 512 := rfl

theorem size1056_1057 : chunk1056.count = 512 := rfl

def tree1055_1057 : PackedTree := .join chunk1055 chunk1056

theorem size1055_1057 : tree1055_1057.count = 1024 := countPair chunk1055 chunk1056 512 512 size1055_1056 size1056_1057

theorem size1057_1058 : chunk1057.count = 512 := rfl

theorem size1058_1059 : chunk1058.count = 512 := rfl

theorem size1059_1060 : chunk1059.count = 512 := rfl

def tree1058_1060 : PackedTree := .join chunk1058 chunk1059

theorem size1058_1060 : tree1058_1060.count = 1024 := countPair chunk1058 chunk1059 512 512 size1058_1059 size1059_1060

def tree1057_1060 : PackedTree := .join chunk1057 tree1058_1060

theorem size1057_1060 : tree1057_1060.count = 1536 := countPair chunk1057 tree1058_1060 512 1024 size1057_1058 size1058_1060

def tree1055_1060 : PackedTree := .join tree1055_1057 tree1057_1060

theorem size1055_1060 : tree1055_1060.count = 2560 := countPair tree1055_1057 tree1057_1060 1024 1536 size1055_1057 size1057_1060

theorem size1060_1061 : chunk1060.count = 512 := rfl

theorem size1061_1062 : chunk1061.count = 512 := rfl

def tree1060_1062 : PackedTree := .join chunk1060 chunk1061

theorem size1060_1062 : tree1060_1062.count = 1024 := countPair chunk1060 chunk1061 512 512 size1060_1061 size1061_1062

theorem size1062_1063 : chunk1062.count = 512 := rfl

theorem size1063_1064 : chunk1063.count = 512 := rfl

theorem size1064_1065 : chunk1064.count = 512 := rfl

def tree1063_1065 : PackedTree := .join chunk1063 chunk1064

theorem size1063_1065 : tree1063_1065.count = 1024 := countPair chunk1063 chunk1064 512 512 size1063_1064 size1064_1065

def tree1062_1065 : PackedTree := .join chunk1062 tree1063_1065

theorem size1062_1065 : tree1062_1065.count = 1536 := countPair chunk1062 tree1063_1065 512 1024 size1062_1063 size1063_1065

def tree1060_1065 : PackedTree := .join tree1060_1062 tree1062_1065

theorem size1060_1065 : tree1060_1065.count = 2560 := countPair tree1060_1062 tree1062_1065 1024 1536 size1060_1062 size1062_1065

def tree1055_1065 : PackedTree := .join tree1055_1060 tree1060_1065

theorem size1055_1065 : tree1055_1065.count = 5120 := countPair tree1055_1060 tree1060_1065 2560 2560 size1055_1060 size1060_1065

theorem size1065_1066 : chunk1065.count = 512 := rfl

theorem size1066_1067 : chunk1066.count = 512 := rfl

def tree1065_1067 : PackedTree := .join chunk1065 chunk1066

theorem size1065_1067 : tree1065_1067.count = 1024 := countPair chunk1065 chunk1066 512 512 size1065_1066 size1066_1067

theorem size1067_1068 : chunk1067.count = 512 := rfl

theorem size1068_1069 : chunk1068.count = 512 := rfl

theorem size1069_1070 : chunk1069.count = 512 := rfl

def tree1068_1070 : PackedTree := .join chunk1068 chunk1069

theorem size1068_1070 : tree1068_1070.count = 1024 := countPair chunk1068 chunk1069 512 512 size1068_1069 size1069_1070

def tree1067_1070 : PackedTree := .join chunk1067 tree1068_1070

theorem size1067_1070 : tree1067_1070.count = 1536 := countPair chunk1067 tree1068_1070 512 1024 size1067_1068 size1068_1070

def tree1065_1070 : PackedTree := .join tree1065_1067 tree1067_1070

theorem size1065_1070 : tree1065_1070.count = 2560 := countPair tree1065_1067 tree1067_1070 1024 1536 size1065_1067 size1067_1070

theorem size1070_1071 : chunk1070.count = 512 := rfl

theorem size1071_1072 : chunk1071.count = 512 := rfl

theorem size1072_1073 : chunk1072.count = 512 := rfl

def tree1071_1073 : PackedTree := .join chunk1071 chunk1072

theorem size1071_1073 : tree1071_1073.count = 1024 := countPair chunk1071 chunk1072 512 512 size1071_1072 size1072_1073

def tree1070_1073 : PackedTree := .join chunk1070 tree1071_1073

theorem size1070_1073 : tree1070_1073.count = 1536 := countPair chunk1070 tree1071_1073 512 1024 size1070_1071 size1071_1073

theorem size1073_1074 : chunk1073.count = 512 := rfl

theorem size1074_1075 : chunk1074.count = 512 := rfl

theorem size1075_1076 : chunk1075.count = 512 := rfl

def tree1074_1076 : PackedTree := .join chunk1074 chunk1075

theorem size1074_1076 : tree1074_1076.count = 1024 := countPair chunk1074 chunk1075 512 512 size1074_1075 size1075_1076

def tree1073_1076 : PackedTree := .join chunk1073 tree1074_1076

theorem size1073_1076 : tree1073_1076.count = 1536 := countPair chunk1073 tree1074_1076 512 1024 size1073_1074 size1074_1076

def tree1070_1076 : PackedTree := .join tree1070_1073 tree1073_1076

theorem size1070_1076 : tree1070_1076.count = 3072 := countPair tree1070_1073 tree1073_1076 1536 1536 size1070_1073 size1073_1076

def tree1065_1076 : PackedTree := .join tree1065_1070 tree1070_1076

theorem size1065_1076 : tree1065_1076.count = 5632 := countPair tree1065_1070 tree1070_1076 2560 3072 size1065_1070 size1070_1076

def tree1055_1076 : PackedTree := .join tree1055_1065 tree1065_1076

theorem size1055_1076 : tree1055_1076.count = 10752 := countPair tree1055_1065 tree1065_1076 5120 5632 size1055_1065 size1065_1076

theorem size1076_1077 : chunk1076.count = 512 := rfl

theorem size1077_1078 : chunk1077.count = 512 := rfl

def tree1076_1078 : PackedTree := .join chunk1076 chunk1077

theorem size1076_1078 : tree1076_1078.count = 1024 := countPair chunk1076 chunk1077 512 512 size1076_1077 size1077_1078

theorem size1078_1079 : chunk1078.count = 512 := rfl

theorem size1079_1080 : chunk1079.count = 512 := rfl

theorem size1080_1081 : chunk1080.count = 512 := rfl

def tree1079_1081 : PackedTree := .join chunk1079 chunk1080

theorem size1079_1081 : tree1079_1081.count = 1024 := countPair chunk1079 chunk1080 512 512 size1079_1080 size1080_1081

def tree1078_1081 : PackedTree := .join chunk1078 tree1079_1081

theorem size1078_1081 : tree1078_1081.count = 1536 := countPair chunk1078 tree1079_1081 512 1024 size1078_1079 size1079_1081

def tree1076_1081 : PackedTree := .join tree1076_1078 tree1078_1081

theorem size1076_1081 : tree1076_1081.count = 2560 := countPair tree1076_1078 tree1078_1081 1024 1536 size1076_1078 size1078_1081

theorem size1081_1082 : chunk1081.count = 512 := rfl

theorem size1082_1083 : chunk1082.count = 512 := rfl

theorem size1083_1084 : chunk1083.count = 512 := rfl

def tree1082_1084 : PackedTree := .join chunk1082 chunk1083

theorem size1082_1084 : tree1082_1084.count = 1024 := countPair chunk1082 chunk1083 512 512 size1082_1083 size1083_1084

def tree1081_1084 : PackedTree := .join chunk1081 tree1082_1084

theorem size1081_1084 : tree1081_1084.count = 1536 := countPair chunk1081 tree1082_1084 512 1024 size1081_1082 size1082_1084

theorem size1084_1085 : chunk1084.count = 512 := rfl

theorem size1085_1086 : chunk1085.count = 512 := rfl

theorem size1086_1087 : chunk1086.count = 512 := rfl

def tree1085_1087 : PackedTree := .join chunk1085 chunk1086

theorem size1085_1087 : tree1085_1087.count = 1024 := countPair chunk1085 chunk1086 512 512 size1085_1086 size1086_1087

def tree1084_1087 : PackedTree := .join chunk1084 tree1085_1087

theorem size1084_1087 : tree1084_1087.count = 1536 := countPair chunk1084 tree1085_1087 512 1024 size1084_1085 size1085_1087

def tree1081_1087 : PackedTree := .join tree1081_1084 tree1084_1087

theorem size1081_1087 : tree1081_1087.count = 3072 := countPair tree1081_1084 tree1084_1087 1536 1536 size1081_1084 size1084_1087

def tree1076_1087 : PackedTree := .join tree1076_1081 tree1081_1087

theorem size1076_1087 : tree1076_1087.count = 5632 := countPair tree1076_1081 tree1081_1087 2560 3072 size1076_1081 size1081_1087

theorem size1087_1088 : chunk1087.count = 512 := rfl

theorem size1088_1089 : chunk1088.count = 512 := rfl

def tree1087_1089 : PackedTree := .join chunk1087 chunk1088

theorem size1087_1089 : tree1087_1089.count = 1024 := countPair chunk1087 chunk1088 512 512 size1087_1088 size1088_1089

theorem size1089_1090 : chunk1089.count = 512 := rfl

theorem size1090_1091 : chunk1090.count = 512 := rfl

theorem size1091_1092 : chunk1091.count = 512 := rfl

def tree1090_1092 : PackedTree := .join chunk1090 chunk1091

theorem size1090_1092 : tree1090_1092.count = 1024 := countPair chunk1090 chunk1091 512 512 size1090_1091 size1091_1092

def tree1089_1092 : PackedTree := .join chunk1089 tree1090_1092

theorem size1089_1092 : tree1089_1092.count = 1536 := countPair chunk1089 tree1090_1092 512 1024 size1089_1090 size1090_1092

def tree1087_1092 : PackedTree := .join tree1087_1089 tree1089_1092

theorem size1087_1092 : tree1087_1092.count = 2560 := countPair tree1087_1089 tree1089_1092 1024 1536 size1087_1089 size1089_1092

theorem size1092_1093 : chunk1092.count = 512 := rfl

theorem size1093_1094 : chunk1093.count = 512 := rfl

theorem size1094_1095 : chunk1094.count = 512 := rfl

def tree1093_1095 : PackedTree := .join chunk1093 chunk1094

theorem size1093_1095 : tree1093_1095.count = 1024 := countPair chunk1093 chunk1094 512 512 size1093_1094 size1094_1095

def tree1092_1095 : PackedTree := .join chunk1092 tree1093_1095

theorem size1092_1095 : tree1092_1095.count = 1536 := countPair chunk1092 tree1093_1095 512 1024 size1092_1093 size1093_1095

theorem size1095_1096 : chunk1095.count = 512 := rfl

theorem size1096_1097 : chunk1096.count = 512 := rfl

theorem size1097_1098 : chunk1097.count = 512 := rfl

def tree1096_1098 : PackedTree := .join chunk1096 chunk1097

theorem size1096_1098 : tree1096_1098.count = 1024 := countPair chunk1096 chunk1097 512 512 size1096_1097 size1097_1098

def tree1095_1098 : PackedTree := .join chunk1095 tree1096_1098

theorem size1095_1098 : tree1095_1098.count = 1536 := countPair chunk1095 tree1096_1098 512 1024 size1095_1096 size1096_1098

def tree1092_1098 : PackedTree := .join tree1092_1095 tree1095_1098

theorem size1092_1098 : tree1092_1098.count = 3072 := countPair tree1092_1095 tree1095_1098 1536 1536 size1092_1095 size1095_1098

def tree1087_1098 : PackedTree := .join tree1087_1092 tree1092_1098

theorem size1087_1098 : tree1087_1098.count = 5632 := countPair tree1087_1092 tree1092_1098 2560 3072 size1087_1092 size1092_1098

def tree1076_1098 : PackedTree := .join tree1076_1087 tree1087_1098

theorem size1076_1098 : tree1076_1098.count = 11264 := countPair tree1076_1087 tree1087_1098 5632 5632 size1076_1087 size1087_1098

def tree1055_1098 : PackedTree := .join tree1055_1076 tree1076_1098

theorem size1055_1098 : tree1055_1098.count = 22016 := countPair tree1055_1076 tree1076_1098 10752 11264 size1055_1076 size1076_1098

theorem size1098_1099 : chunk1098.count = 512 := rfl

theorem size1099_1100 : chunk1099.count = 512 := rfl

def tree1098_1100 : PackedTree := .join chunk1098 chunk1099

theorem size1098_1100 : tree1098_1100.count = 1024 := countPair chunk1098 chunk1099 512 512 size1098_1099 size1099_1100

theorem size1100_1101 : chunk1100.count = 512 := rfl

theorem size1101_1102 : chunk1101.count = 512 := rfl

theorem size1102_1103 : chunk1102.count = 512 := rfl

def tree1101_1103 : PackedTree := .join chunk1101 chunk1102

theorem size1101_1103 : tree1101_1103.count = 1024 := countPair chunk1101 chunk1102 512 512 size1101_1102 size1102_1103

def tree1100_1103 : PackedTree := .join chunk1100 tree1101_1103

theorem size1100_1103 : tree1100_1103.count = 1536 := countPair chunk1100 tree1101_1103 512 1024 size1100_1101 size1101_1103

def tree1098_1103 : PackedTree := .join tree1098_1100 tree1100_1103

theorem size1098_1103 : tree1098_1103.count = 2560 := countPair tree1098_1100 tree1100_1103 1024 1536 size1098_1100 size1100_1103

theorem size1103_1104 : chunk1103.count = 512 := rfl

theorem size1104_1105 : chunk1104.count = 512 := rfl

def tree1103_1105 : PackedTree := .join chunk1103 chunk1104

theorem size1103_1105 : tree1103_1105.count = 1024 := countPair chunk1103 chunk1104 512 512 size1103_1104 size1104_1105

theorem size1105_1106 : chunk1105.count = 512 := rfl

theorem size1106_1107 : chunk1106.count = 512 := rfl

theorem size1107_1108 : chunk1107.count = 512 := rfl

def tree1106_1108 : PackedTree := .join chunk1106 chunk1107

theorem size1106_1108 : tree1106_1108.count = 1024 := countPair chunk1106 chunk1107 512 512 size1106_1107 size1107_1108

def tree1105_1108 : PackedTree := .join chunk1105 tree1106_1108

theorem size1105_1108 : tree1105_1108.count = 1536 := countPair chunk1105 tree1106_1108 512 1024 size1105_1106 size1106_1108

def tree1103_1108 : PackedTree := .join tree1103_1105 tree1105_1108

theorem size1103_1108 : tree1103_1108.count = 2560 := countPair tree1103_1105 tree1105_1108 1024 1536 size1103_1105 size1105_1108

def tree1098_1108 : PackedTree := .join tree1098_1103 tree1103_1108

theorem size1098_1108 : tree1098_1108.count = 5120 := countPair tree1098_1103 tree1103_1108 2560 2560 size1098_1103 size1103_1108

theorem size1108_1109 : chunk1108.count = 512 := rfl

theorem size1109_1110 : chunk1109.count = 512 := rfl

def tree1108_1110 : PackedTree := .join chunk1108 chunk1109

theorem size1108_1110 : tree1108_1110.count = 1024 := countPair chunk1108 chunk1109 512 512 size1108_1109 size1109_1110

theorem size1110_1111 : chunk1110.count = 512 := rfl

theorem size1111_1112 : chunk1111.count = 512 := rfl

theorem size1112_1113 : chunk1112.count = 512 := rfl

def tree1111_1113 : PackedTree := .join chunk1111 chunk1112

theorem size1111_1113 : tree1111_1113.count = 1024 := countPair chunk1111 chunk1112 512 512 size1111_1112 size1112_1113

def tree1110_1113 : PackedTree := .join chunk1110 tree1111_1113

theorem size1110_1113 : tree1110_1113.count = 1536 := countPair chunk1110 tree1111_1113 512 1024 size1110_1111 size1111_1113

def tree1108_1113 : PackedTree := .join tree1108_1110 tree1110_1113

theorem size1108_1113 : tree1108_1113.count = 2560 := countPair tree1108_1110 tree1110_1113 1024 1536 size1108_1110 size1110_1113

theorem size1113_1114 : chunk1113.count = 512 := rfl

theorem size1114_1115 : chunk1114.count = 512 := rfl

theorem size1115_1116 : chunk1115.count = 512 := rfl

def tree1114_1116 : PackedTree := .join chunk1114 chunk1115

theorem size1114_1116 : tree1114_1116.count = 1024 := countPair chunk1114 chunk1115 512 512 size1114_1115 size1115_1116

def tree1113_1116 : PackedTree := .join chunk1113 tree1114_1116

theorem size1113_1116 : tree1113_1116.count = 1536 := countPair chunk1113 tree1114_1116 512 1024 size1113_1114 size1114_1116

theorem size1116_1117 : chunk1116.count = 512 := rfl

theorem size1117_1118 : chunk1117.count = 512 := rfl

theorem size1118_1119 : chunk1118.count = 512 := rfl

def tree1117_1119 : PackedTree := .join chunk1117 chunk1118

theorem size1117_1119 : tree1117_1119.count = 1024 := countPair chunk1117 chunk1118 512 512 size1117_1118 size1118_1119

def tree1116_1119 : PackedTree := .join chunk1116 tree1117_1119

theorem size1116_1119 : tree1116_1119.count = 1536 := countPair chunk1116 tree1117_1119 512 1024 size1116_1117 size1117_1119

def tree1113_1119 : PackedTree := .join tree1113_1116 tree1116_1119

theorem size1113_1119 : tree1113_1119.count = 3072 := countPair tree1113_1116 tree1116_1119 1536 1536 size1113_1116 size1116_1119

def tree1108_1119 : PackedTree := .join tree1108_1113 tree1113_1119

theorem size1108_1119 : tree1108_1119.count = 5632 := countPair tree1108_1113 tree1113_1119 2560 3072 size1108_1113 size1113_1119

def tree1098_1119 : PackedTree := .join tree1098_1108 tree1108_1119

theorem size1098_1119 : tree1098_1119.count = 10752 := countPair tree1098_1108 tree1108_1119 5120 5632 size1098_1108 size1108_1119

theorem size1119_1120 : chunk1119.count = 512 := rfl

theorem size1120_1121 : chunk1120.count = 512 := rfl

def tree1119_1121 : PackedTree := .join chunk1119 chunk1120

theorem size1119_1121 : tree1119_1121.count = 1024 := countPair chunk1119 chunk1120 512 512 size1119_1120 size1120_1121

theorem size1121_1122 : chunk1121.count = 512 := rfl

theorem size1122_1123 : chunk1122.count = 512 := rfl

theorem size1123_1124 : chunk1123.count = 512 := rfl

def tree1122_1124 : PackedTree := .join chunk1122 chunk1123

theorem size1122_1124 : tree1122_1124.count = 1024 := countPair chunk1122 chunk1123 512 512 size1122_1123 size1123_1124

def tree1121_1124 : PackedTree := .join chunk1121 tree1122_1124

theorem size1121_1124 : tree1121_1124.count = 1536 := countPair chunk1121 tree1122_1124 512 1024 size1121_1122 size1122_1124

def tree1119_1124 : PackedTree := .join tree1119_1121 tree1121_1124

theorem size1119_1124 : tree1119_1124.count = 2560 := countPair tree1119_1121 tree1121_1124 1024 1536 size1119_1121 size1121_1124

theorem size1124_1125 : chunk1124.count = 512 := rfl

theorem size1125_1126 : chunk1125.count = 512 := rfl

theorem size1126_1127 : chunk1126.count = 512 := rfl

def tree1125_1127 : PackedTree := .join chunk1125 chunk1126

theorem size1125_1127 : tree1125_1127.count = 1024 := countPair chunk1125 chunk1126 512 512 size1125_1126 size1126_1127

def tree1124_1127 : PackedTree := .join chunk1124 tree1125_1127

theorem size1124_1127 : tree1124_1127.count = 1536 := countPair chunk1124 tree1125_1127 512 1024 size1124_1125 size1125_1127

theorem size1127_1128 : chunk1127.count = 512 := rfl

theorem size1128_1129 : chunk1128.count = 512 := rfl

theorem size1129_1130 : chunk1129.count = 512 := rfl

def tree1128_1130 : PackedTree := .join chunk1128 chunk1129

theorem size1128_1130 : tree1128_1130.count = 1024 := countPair chunk1128 chunk1129 512 512 size1128_1129 size1129_1130

def tree1127_1130 : PackedTree := .join chunk1127 tree1128_1130

theorem size1127_1130 : tree1127_1130.count = 1536 := countPair chunk1127 tree1128_1130 512 1024 size1127_1128 size1128_1130

def tree1124_1130 : PackedTree := .join tree1124_1127 tree1127_1130

theorem size1124_1130 : tree1124_1130.count = 3072 := countPair tree1124_1127 tree1127_1130 1536 1536 size1124_1127 size1127_1130

def tree1119_1130 : PackedTree := .join tree1119_1124 tree1124_1130

theorem size1119_1130 : tree1119_1130.count = 5632 := countPair tree1119_1124 tree1124_1130 2560 3072 size1119_1124 size1124_1130

theorem size1130_1131 : chunk1130.count = 512 := rfl

theorem size1131_1132 : chunk1131.count = 512 := rfl

def tree1130_1132 : PackedTree := .join chunk1130 chunk1131

theorem size1130_1132 : tree1130_1132.count = 1024 := countPair chunk1130 chunk1131 512 512 size1130_1131 size1131_1132

theorem size1132_1133 : chunk1132.count = 512 := rfl

theorem size1133_1134 : chunk1133.count = 512 := rfl

theorem size1134_1135 : chunk1134.count = 512 := rfl

def tree1133_1135 : PackedTree := .join chunk1133 chunk1134

theorem size1133_1135 : tree1133_1135.count = 1024 := countPair chunk1133 chunk1134 512 512 size1133_1134 size1134_1135

def tree1132_1135 : PackedTree := .join chunk1132 tree1133_1135

theorem size1132_1135 : tree1132_1135.count = 1536 := countPair chunk1132 tree1133_1135 512 1024 size1132_1133 size1133_1135

def tree1130_1135 : PackedTree := .join tree1130_1132 tree1132_1135

theorem size1130_1135 : tree1130_1135.count = 2560 := countPair tree1130_1132 tree1132_1135 1024 1536 size1130_1132 size1132_1135

theorem size1135_1136 : chunk1135.count = 512 := rfl

theorem size1136_1137 : chunk1136.count = 512 := rfl

theorem size1137_1138 : chunk1137.count = 512 := rfl

def tree1136_1138 : PackedTree := .join chunk1136 chunk1137

theorem size1136_1138 : tree1136_1138.count = 1024 := countPair chunk1136 chunk1137 512 512 size1136_1137 size1137_1138

def tree1135_1138 : PackedTree := .join chunk1135 tree1136_1138

theorem size1135_1138 : tree1135_1138.count = 1536 := countPair chunk1135 tree1136_1138 512 1024 size1135_1136 size1136_1138

theorem size1138_1139 : chunk1138.count = 512 := rfl

theorem size1139_1140 : chunk1139.count = 512 := rfl

theorem size1140_1141 : chunk1140.count = 512 := rfl

def tree1139_1141 : PackedTree := .join chunk1139 chunk1140

theorem size1139_1141 : tree1139_1141.count = 1024 := countPair chunk1139 chunk1140 512 512 size1139_1140 size1140_1141

def tree1138_1141 : PackedTree := .join chunk1138 tree1139_1141

theorem size1138_1141 : tree1138_1141.count = 1536 := countPair chunk1138 tree1139_1141 512 1024 size1138_1139 size1139_1141

def tree1135_1141 : PackedTree := .join tree1135_1138 tree1138_1141

theorem size1135_1141 : tree1135_1141.count = 3072 := countPair tree1135_1138 tree1138_1141 1536 1536 size1135_1138 size1138_1141

def tree1130_1141 : PackedTree := .join tree1130_1135 tree1135_1141

theorem size1130_1141 : tree1130_1141.count = 5632 := countPair tree1130_1135 tree1135_1141 2560 3072 size1130_1135 size1135_1141

def tree1119_1141 : PackedTree := .join tree1119_1130 tree1130_1141

theorem size1119_1141 : tree1119_1141.count = 11264 := countPair tree1119_1130 tree1130_1141 5632 5632 size1119_1130 size1130_1141

def tree1098_1141 : PackedTree := .join tree1098_1119 tree1119_1141

theorem size1098_1141 : tree1098_1141.count = 22016 := countPair tree1098_1119 tree1119_1141 10752 11264 size1098_1119 size1119_1141

def tree1055_1141 : PackedTree := .join tree1055_1098 tree1098_1141

theorem size1055_1141 : tree1055_1141.count = 44032 := countPair tree1055_1098 tree1098_1141 22016 22016 size1055_1098 size1098_1141

theorem size1141_1142 : chunk1141.count = 512 := rfl

theorem size1142_1143 : chunk1142.count = 512 := rfl

def tree1141_1143 : PackedTree := .join chunk1141 chunk1142

theorem size1141_1143 : tree1141_1143.count = 1024 := countPair chunk1141 chunk1142 512 512 size1141_1142 size1142_1143

theorem size1143_1144 : chunk1143.count = 512 := rfl

theorem size1144_1145 : chunk1144.count = 512 := rfl

theorem size1145_1146 : chunk1145.count = 512 := rfl

def tree1144_1146 : PackedTree := .join chunk1144 chunk1145

theorem size1144_1146 : tree1144_1146.count = 1024 := countPair chunk1144 chunk1145 512 512 size1144_1145 size1145_1146

def tree1143_1146 : PackedTree := .join chunk1143 tree1144_1146

theorem size1143_1146 : tree1143_1146.count = 1536 := countPair chunk1143 tree1144_1146 512 1024 size1143_1144 size1144_1146

def tree1141_1146 : PackedTree := .join tree1141_1143 tree1143_1146

theorem size1141_1146 : tree1141_1146.count = 2560 := countPair tree1141_1143 tree1143_1146 1024 1536 size1141_1143 size1143_1146

theorem size1146_1147 : chunk1146.count = 512 := rfl

theorem size1147_1148 : chunk1147.count = 512 := rfl

def tree1146_1148 : PackedTree := .join chunk1146 chunk1147

theorem size1146_1148 : tree1146_1148.count = 1024 := countPair chunk1146 chunk1147 512 512 size1146_1147 size1147_1148

theorem size1148_1149 : chunk1148.count = 512 := rfl

theorem size1149_1150 : chunk1149.count = 512 := rfl

theorem size1150_1151 : chunk1150.count = 512 := rfl

def tree1149_1151 : PackedTree := .join chunk1149 chunk1150

theorem size1149_1151 : tree1149_1151.count = 1024 := countPair chunk1149 chunk1150 512 512 size1149_1150 size1150_1151

def tree1148_1151 : PackedTree := .join chunk1148 tree1149_1151

theorem size1148_1151 : tree1148_1151.count = 1536 := countPair chunk1148 tree1149_1151 512 1024 size1148_1149 size1149_1151

def tree1146_1151 : PackedTree := .join tree1146_1148 tree1148_1151

theorem size1146_1151 : tree1146_1151.count = 2560 := countPair tree1146_1148 tree1148_1151 1024 1536 size1146_1148 size1148_1151

def tree1141_1151 : PackedTree := .join tree1141_1146 tree1146_1151

theorem size1141_1151 : tree1141_1151.count = 5120 := countPair tree1141_1146 tree1146_1151 2560 2560 size1141_1146 size1146_1151

theorem size1151_1152 : chunk1151.count = 512 := rfl

theorem size1152_1153 : chunk1152.count = 512 := rfl

def tree1151_1153 : PackedTree := .join chunk1151 chunk1152

theorem size1151_1153 : tree1151_1153.count = 1024 := countPair chunk1151 chunk1152 512 512 size1151_1152 size1152_1153

theorem size1153_1154 : chunk1153.count = 512 := rfl

theorem size1154_1155 : chunk1154.count = 512 := rfl

theorem size1155_1156 : chunk1155.count = 512 := rfl

def tree1154_1156 : PackedTree := .join chunk1154 chunk1155

theorem size1154_1156 : tree1154_1156.count = 1024 := countPair chunk1154 chunk1155 512 512 size1154_1155 size1155_1156

def tree1153_1156 : PackedTree := .join chunk1153 tree1154_1156

theorem size1153_1156 : tree1153_1156.count = 1536 := countPair chunk1153 tree1154_1156 512 1024 size1153_1154 size1154_1156

def tree1151_1156 : PackedTree := .join tree1151_1153 tree1153_1156

theorem size1151_1156 : tree1151_1156.count = 2560 := countPair tree1151_1153 tree1153_1156 1024 1536 size1151_1153 size1153_1156

theorem size1156_1157 : chunk1156.count = 512 := rfl

theorem size1157_1158 : chunk1157.count = 512 := rfl

theorem size1158_1159 : chunk1158.count = 512 := rfl

def tree1157_1159 : PackedTree := .join chunk1157 chunk1158

theorem size1157_1159 : tree1157_1159.count = 1024 := countPair chunk1157 chunk1158 512 512 size1157_1158 size1158_1159

def tree1156_1159 : PackedTree := .join chunk1156 tree1157_1159

theorem size1156_1159 : tree1156_1159.count = 1536 := countPair chunk1156 tree1157_1159 512 1024 size1156_1157 size1157_1159

theorem size1159_1160 : chunk1159.count = 512 := rfl

theorem size1160_1161 : chunk1160.count = 512 := rfl

theorem size1161_1162 : chunk1161.count = 512 := rfl

def tree1160_1162 : PackedTree := .join chunk1160 chunk1161

theorem size1160_1162 : tree1160_1162.count = 1024 := countPair chunk1160 chunk1161 512 512 size1160_1161 size1161_1162

def tree1159_1162 : PackedTree := .join chunk1159 tree1160_1162

theorem size1159_1162 : tree1159_1162.count = 1536 := countPair chunk1159 tree1160_1162 512 1024 size1159_1160 size1160_1162

def tree1156_1162 : PackedTree := .join tree1156_1159 tree1159_1162

theorem size1156_1162 : tree1156_1162.count = 3072 := countPair tree1156_1159 tree1159_1162 1536 1536 size1156_1159 size1159_1162

def tree1151_1162 : PackedTree := .join tree1151_1156 tree1156_1162

theorem size1151_1162 : tree1151_1162.count = 5632 := countPair tree1151_1156 tree1156_1162 2560 3072 size1151_1156 size1156_1162

def tree1141_1162 : PackedTree := .join tree1141_1151 tree1151_1162

theorem size1141_1162 : tree1141_1162.count = 10752 := countPair tree1141_1151 tree1151_1162 5120 5632 size1141_1151 size1151_1162

theorem size1162_1163 : chunk1162.count = 512 := rfl

theorem size1163_1164 : chunk1163.count = 512 := rfl

def tree1162_1164 : PackedTree := .join chunk1162 chunk1163

theorem size1162_1164 : tree1162_1164.count = 1024 := countPair chunk1162 chunk1163 512 512 size1162_1163 size1163_1164

theorem size1164_1165 : chunk1164.count = 512 := rfl

theorem size1165_1166 : chunk1165.count = 512 := rfl

theorem size1166_1167 : chunk1166.count = 512 := rfl

def tree1165_1167 : PackedTree := .join chunk1165 chunk1166

theorem size1165_1167 : tree1165_1167.count = 1024 := countPair chunk1165 chunk1166 512 512 size1165_1166 size1166_1167

def tree1164_1167 : PackedTree := .join chunk1164 tree1165_1167

theorem size1164_1167 : tree1164_1167.count = 1536 := countPair chunk1164 tree1165_1167 512 1024 size1164_1165 size1165_1167

def tree1162_1167 : PackedTree := .join tree1162_1164 tree1164_1167

theorem size1162_1167 : tree1162_1167.count = 2560 := countPair tree1162_1164 tree1164_1167 1024 1536 size1162_1164 size1164_1167

theorem size1167_1168 : chunk1167.count = 512 := rfl

theorem size1168_1169 : chunk1168.count = 512 := rfl

theorem size1169_1170 : chunk1169.count = 512 := rfl

def tree1168_1170 : PackedTree := .join chunk1168 chunk1169

theorem size1168_1170 : tree1168_1170.count = 1024 := countPair chunk1168 chunk1169 512 512 size1168_1169 size1169_1170

def tree1167_1170 : PackedTree := .join chunk1167 tree1168_1170

theorem size1167_1170 : tree1167_1170.count = 1536 := countPair chunk1167 tree1168_1170 512 1024 size1167_1168 size1168_1170

theorem size1170_1171 : chunk1170.count = 512 := rfl

theorem size1171_1172 : chunk1171.count = 512 := rfl

theorem size1172_1173 : chunk1172.count = 512 := rfl

def tree1171_1173 : PackedTree := .join chunk1171 chunk1172

theorem size1171_1173 : tree1171_1173.count = 1024 := countPair chunk1171 chunk1172 512 512 size1171_1172 size1172_1173

def tree1170_1173 : PackedTree := .join chunk1170 tree1171_1173

theorem size1170_1173 : tree1170_1173.count = 1536 := countPair chunk1170 tree1171_1173 512 1024 size1170_1171 size1171_1173

def tree1167_1173 : PackedTree := .join tree1167_1170 tree1170_1173

theorem size1167_1173 : tree1167_1173.count = 3072 := countPair tree1167_1170 tree1170_1173 1536 1536 size1167_1170 size1170_1173

def tree1162_1173 : PackedTree := .join tree1162_1167 tree1167_1173

theorem size1162_1173 : tree1162_1173.count = 5632 := countPair tree1162_1167 tree1167_1173 2560 3072 size1162_1167 size1167_1173

theorem size1173_1174 : chunk1173.count = 512 := rfl

theorem size1174_1175 : chunk1174.count = 512 := rfl

def tree1173_1175 : PackedTree := .join chunk1173 chunk1174

theorem size1173_1175 : tree1173_1175.count = 1024 := countPair chunk1173 chunk1174 512 512 size1173_1174 size1174_1175

theorem size1175_1176 : chunk1175.count = 512 := rfl

theorem size1176_1177 : chunk1176.count = 512 := rfl

theorem size1177_1178 : chunk1177.count = 512 := rfl

def tree1176_1178 : PackedTree := .join chunk1176 chunk1177

theorem size1176_1178 : tree1176_1178.count = 1024 := countPair chunk1176 chunk1177 512 512 size1176_1177 size1177_1178

def tree1175_1178 : PackedTree := .join chunk1175 tree1176_1178

theorem size1175_1178 : tree1175_1178.count = 1536 := countPair chunk1175 tree1176_1178 512 1024 size1175_1176 size1176_1178

def tree1173_1178 : PackedTree := .join tree1173_1175 tree1175_1178

theorem size1173_1178 : tree1173_1178.count = 2560 := countPair tree1173_1175 tree1175_1178 1024 1536 size1173_1175 size1175_1178

theorem size1178_1179 : chunk1178.count = 512 := rfl

theorem size1179_1180 : chunk1179.count = 512 := rfl

theorem size1180_1181 : chunk1180.count = 512 := rfl

def tree1179_1181 : PackedTree := .join chunk1179 chunk1180

theorem size1179_1181 : tree1179_1181.count = 1024 := countPair chunk1179 chunk1180 512 512 size1179_1180 size1180_1181

def tree1178_1181 : PackedTree := .join chunk1178 tree1179_1181

theorem size1178_1181 : tree1178_1181.count = 1536 := countPair chunk1178 tree1179_1181 512 1024 size1178_1179 size1179_1181

theorem size1181_1182 : chunk1181.count = 512 := rfl

theorem size1182_1183 : chunk1182.count = 512 := rfl

theorem size1183_1184 : chunk1183.count = 512 := rfl

def tree1182_1184 : PackedTree := .join chunk1182 chunk1183

theorem size1182_1184 : tree1182_1184.count = 1024 := countPair chunk1182 chunk1183 512 512 size1182_1183 size1183_1184

def tree1181_1184 : PackedTree := .join chunk1181 tree1182_1184

theorem size1181_1184 : tree1181_1184.count = 1536 := countPair chunk1181 tree1182_1184 512 1024 size1181_1182 size1182_1184

def tree1178_1184 : PackedTree := .join tree1178_1181 tree1181_1184

theorem size1178_1184 : tree1178_1184.count = 3072 := countPair tree1178_1181 tree1181_1184 1536 1536 size1178_1181 size1181_1184

def tree1173_1184 : PackedTree := .join tree1173_1178 tree1178_1184

theorem size1173_1184 : tree1173_1184.count = 5632 := countPair tree1173_1178 tree1178_1184 2560 3072 size1173_1178 size1178_1184

def tree1162_1184 : PackedTree := .join tree1162_1173 tree1173_1184

theorem size1162_1184 : tree1162_1184.count = 11264 := countPair tree1162_1173 tree1173_1184 5632 5632 size1162_1173 size1173_1184

def tree1141_1184 : PackedTree := .join tree1141_1162 tree1162_1184

theorem size1141_1184 : tree1141_1184.count = 22016 := countPair tree1141_1162 tree1162_1184 10752 11264 size1141_1162 size1162_1184

theorem size1184_1185 : chunk1184.count = 512 := rfl

theorem size1185_1186 : chunk1185.count = 512 := rfl

def tree1184_1186 : PackedTree := .join chunk1184 chunk1185

theorem size1184_1186 : tree1184_1186.count = 1024 := countPair chunk1184 chunk1185 512 512 size1184_1185 size1185_1186

theorem size1186_1187 : chunk1186.count = 512 := rfl

theorem size1187_1188 : chunk1187.count = 512 := rfl

theorem size1188_1189 : chunk1188.count = 512 := rfl

def tree1187_1189 : PackedTree := .join chunk1187 chunk1188

theorem size1187_1189 : tree1187_1189.count = 1024 := countPair chunk1187 chunk1188 512 512 size1187_1188 size1188_1189

def tree1186_1189 : PackedTree := .join chunk1186 tree1187_1189

theorem size1186_1189 : tree1186_1189.count = 1536 := countPair chunk1186 tree1187_1189 512 1024 size1186_1187 size1187_1189

def tree1184_1189 : PackedTree := .join tree1184_1186 tree1186_1189

theorem size1184_1189 : tree1184_1189.count = 2560 := countPair tree1184_1186 tree1186_1189 1024 1536 size1184_1186 size1186_1189

theorem size1189_1190 : chunk1189.count = 512 := rfl

theorem size1190_1191 : chunk1190.count = 512 := rfl

theorem size1191_1192 : chunk1191.count = 512 := rfl

def tree1190_1192 : PackedTree := .join chunk1190 chunk1191

theorem size1190_1192 : tree1190_1192.count = 1024 := countPair chunk1190 chunk1191 512 512 size1190_1191 size1191_1192

def tree1189_1192 : PackedTree := .join chunk1189 tree1190_1192

theorem size1189_1192 : tree1189_1192.count = 1536 := countPair chunk1189 tree1190_1192 512 1024 size1189_1190 size1190_1192

theorem size1192_1193 : chunk1192.count = 512 := rfl

theorem size1193_1194 : chunk1193.count = 512 := rfl

theorem size1194_1195 : chunk1194.count = 512 := rfl

def tree1193_1195 : PackedTree := .join chunk1193 chunk1194

theorem size1193_1195 : tree1193_1195.count = 1024 := countPair chunk1193 chunk1194 512 512 size1193_1194 size1194_1195

def tree1192_1195 : PackedTree := .join chunk1192 tree1193_1195

theorem size1192_1195 : tree1192_1195.count = 1536 := countPair chunk1192 tree1193_1195 512 1024 size1192_1193 size1193_1195

def tree1189_1195 : PackedTree := .join tree1189_1192 tree1192_1195

theorem size1189_1195 : tree1189_1195.count = 3072 := countPair tree1189_1192 tree1192_1195 1536 1536 size1189_1192 size1192_1195

def tree1184_1195 : PackedTree := .join tree1184_1189 tree1189_1195

theorem size1184_1195 : tree1184_1195.count = 5632 := countPair tree1184_1189 tree1189_1195 2560 3072 size1184_1189 size1189_1195

theorem size1195_1196 : chunk1195.count = 512 := rfl

theorem size1196_1197 : chunk1196.count = 512 := rfl

def tree1195_1197 : PackedTree := .join chunk1195 chunk1196

theorem size1195_1197 : tree1195_1197.count = 1024 := countPair chunk1195 chunk1196 512 512 size1195_1196 size1196_1197

theorem size1197_1198 : chunk1197.count = 512 := rfl

theorem size1198_1199 : chunk1198.count = 512 := rfl

theorem size1199_1200 : chunk1199.count = 512 := rfl

def tree1198_1200 : PackedTree := .join chunk1198 chunk1199

theorem size1198_1200 : tree1198_1200.count = 1024 := countPair chunk1198 chunk1199 512 512 size1198_1199 size1199_1200

def tree1197_1200 : PackedTree := .join chunk1197 tree1198_1200

theorem size1197_1200 : tree1197_1200.count = 1536 := countPair chunk1197 tree1198_1200 512 1024 size1197_1198 size1198_1200

def tree1195_1200 : PackedTree := .join tree1195_1197 tree1197_1200

theorem size1195_1200 : tree1195_1200.count = 2560 := countPair tree1195_1197 tree1197_1200 1024 1536 size1195_1197 size1197_1200

theorem size1200_1201 : chunk1200.count = 512 := rfl

theorem size1201_1202 : chunk1201.count = 512 := rfl

theorem size1202_1203 : chunk1202.count = 512 := rfl

def tree1201_1203 : PackedTree := .join chunk1201 chunk1202

theorem size1201_1203 : tree1201_1203.count = 1024 := countPair chunk1201 chunk1202 512 512 size1201_1202 size1202_1203

def tree1200_1203 : PackedTree := .join chunk1200 tree1201_1203

theorem size1200_1203 : tree1200_1203.count = 1536 := countPair chunk1200 tree1201_1203 512 1024 size1200_1201 size1201_1203

theorem size1203_1204 : chunk1203.count = 512 := rfl

theorem size1204_1205 : chunk1204.count = 512 := rfl

theorem size1205_1206 : chunk1205.count = 512 := rfl

def tree1204_1206 : PackedTree := .join chunk1204 chunk1205

theorem size1204_1206 : tree1204_1206.count = 1024 := countPair chunk1204 chunk1205 512 512 size1204_1205 size1205_1206

def tree1203_1206 : PackedTree := .join chunk1203 tree1204_1206

theorem size1203_1206 : tree1203_1206.count = 1536 := countPair chunk1203 tree1204_1206 512 1024 size1203_1204 size1204_1206

def tree1200_1206 : PackedTree := .join tree1200_1203 tree1203_1206

theorem size1200_1206 : tree1200_1206.count = 3072 := countPair tree1200_1203 tree1203_1206 1536 1536 size1200_1203 size1203_1206

def tree1195_1206 : PackedTree := .join tree1195_1200 tree1200_1206

theorem size1195_1206 : tree1195_1206.count = 5632 := countPair tree1195_1200 tree1200_1206 2560 3072 size1195_1200 size1200_1206

def tree1184_1206 : PackedTree := .join tree1184_1195 tree1195_1206

theorem size1184_1206 : tree1184_1206.count = 11264 := countPair tree1184_1195 tree1195_1206 5632 5632 size1184_1195 size1195_1206

theorem size1206_1207 : chunk1206.count = 512 := rfl

theorem size1207_1208 : chunk1207.count = 512 := rfl

def tree1206_1208 : PackedTree := .join chunk1206 chunk1207

theorem size1206_1208 : tree1206_1208.count = 1024 := countPair chunk1206 chunk1207 512 512 size1206_1207 size1207_1208

theorem size1208_1209 : chunk1208.count = 512 := rfl

theorem size1209_1210 : chunk1209.count = 512 := rfl

theorem size1210_1211 : chunk1210.count = 512 := rfl

def tree1209_1211 : PackedTree := .join chunk1209 chunk1210

theorem size1209_1211 : tree1209_1211.count = 1024 := countPair chunk1209 chunk1210 512 512 size1209_1210 size1210_1211

def tree1208_1211 : PackedTree := .join chunk1208 tree1209_1211

theorem size1208_1211 : tree1208_1211.count = 1536 := countPair chunk1208 tree1209_1211 512 1024 size1208_1209 size1209_1211

def tree1206_1211 : PackedTree := .join tree1206_1208 tree1208_1211

theorem size1206_1211 : tree1206_1211.count = 2560 := countPair tree1206_1208 tree1208_1211 1024 1536 size1206_1208 size1208_1211

theorem size1211_1212 : chunk1211.count = 512 := rfl

theorem size1212_1213 : chunk1212.count = 512 := rfl

theorem size1213_1214 : chunk1213.count = 512 := rfl

def tree1212_1214 : PackedTree := .join chunk1212 chunk1213

theorem size1212_1214 : tree1212_1214.count = 1024 := countPair chunk1212 chunk1213 512 512 size1212_1213 size1213_1214

def tree1211_1214 : PackedTree := .join chunk1211 tree1212_1214

theorem size1211_1214 : tree1211_1214.count = 1536 := countPair chunk1211 tree1212_1214 512 1024 size1211_1212 size1212_1214

theorem size1214_1215 : chunk1214.count = 512 := rfl

theorem size1215_1216 : chunk1215.count = 512 := rfl

theorem size1216_1217 : chunk1216.count = 512 := rfl

def tree1215_1217 : PackedTree := .join chunk1215 chunk1216

theorem size1215_1217 : tree1215_1217.count = 1024 := countPair chunk1215 chunk1216 512 512 size1215_1216 size1216_1217

def tree1214_1217 : PackedTree := .join chunk1214 tree1215_1217

theorem size1214_1217 : tree1214_1217.count = 1536 := countPair chunk1214 tree1215_1217 512 1024 size1214_1215 size1215_1217

def tree1211_1217 : PackedTree := .join tree1211_1214 tree1214_1217

theorem size1211_1217 : tree1211_1217.count = 3072 := countPair tree1211_1214 tree1214_1217 1536 1536 size1211_1214 size1214_1217

def tree1206_1217 : PackedTree := .join tree1206_1211 tree1211_1217

theorem size1206_1217 : tree1206_1217.count = 5632 := countPair tree1206_1211 tree1211_1217 2560 3072 size1206_1211 size1211_1217

theorem size1217_1218 : chunk1217.count = 512 := rfl

theorem size1218_1219 : chunk1218.count = 512 := rfl

def tree1217_1219 : PackedTree := .join chunk1217 chunk1218

theorem size1217_1219 : tree1217_1219.count = 1024 := countPair chunk1217 chunk1218 512 512 size1217_1218 size1218_1219

theorem size1219_1220 : chunk1219.count = 512 := rfl

theorem size1220_1221 : chunk1220.count = 512 := rfl

theorem size1221_1222 : chunk1221.count = 512 := rfl

def tree1220_1222 : PackedTree := .join chunk1220 chunk1221

theorem size1220_1222 : tree1220_1222.count = 1024 := countPair chunk1220 chunk1221 512 512 size1220_1221 size1221_1222

def tree1219_1222 : PackedTree := .join chunk1219 tree1220_1222

theorem size1219_1222 : tree1219_1222.count = 1536 := countPair chunk1219 tree1220_1222 512 1024 size1219_1220 size1220_1222

def tree1217_1222 : PackedTree := .join tree1217_1219 tree1219_1222

theorem size1217_1222 : tree1217_1222.count = 2560 := countPair tree1217_1219 tree1219_1222 1024 1536 size1217_1219 size1219_1222

theorem size1222_1223 : chunk1222.count = 512 := rfl

theorem size1223_1224 : chunk1223.count = 512 := rfl

theorem size1224_1225 : chunk1224.count = 512 := rfl

def tree1223_1225 : PackedTree := .join chunk1223 chunk1224

theorem size1223_1225 : tree1223_1225.count = 1024 := countPair chunk1223 chunk1224 512 512 size1223_1224 size1224_1225

def tree1222_1225 : PackedTree := .join chunk1222 tree1223_1225

theorem size1222_1225 : tree1222_1225.count = 1536 := countPair chunk1222 tree1223_1225 512 1024 size1222_1223 size1223_1225

theorem size1225_1226 : chunk1225.count = 512 := rfl

theorem size1226_1227 : chunk1226.count = 512 := rfl

theorem size1227_1228 : chunk1227.count = 512 := rfl

def tree1226_1228 : PackedTree := .join chunk1226 chunk1227

theorem size1226_1228 : tree1226_1228.count = 1024 := countPair chunk1226 chunk1227 512 512 size1226_1227 size1227_1228

def tree1225_1228 : PackedTree := .join chunk1225 tree1226_1228

theorem size1225_1228 : tree1225_1228.count = 1536 := countPair chunk1225 tree1226_1228 512 1024 size1225_1226 size1226_1228

def tree1222_1228 : PackedTree := .join tree1222_1225 tree1225_1228

theorem size1222_1228 : tree1222_1228.count = 3072 := countPair tree1222_1225 tree1225_1228 1536 1536 size1222_1225 size1225_1228

def tree1217_1228 : PackedTree := .join tree1217_1222 tree1222_1228

theorem size1217_1228 : tree1217_1228.count = 5632 := countPair tree1217_1222 tree1222_1228 2560 3072 size1217_1222 size1222_1228

def tree1206_1228 : PackedTree := .join tree1206_1217 tree1217_1228

theorem size1206_1228 : tree1206_1228.count = 11264 := countPair tree1206_1217 tree1217_1228 5632 5632 size1206_1217 size1217_1228

def tree1184_1228 : PackedTree := .join tree1184_1206 tree1206_1228

theorem size1184_1228 : tree1184_1228.count = 22528 := countPair tree1184_1206 tree1206_1228 11264 11264 size1184_1206 size1206_1228

def tree1141_1228 : PackedTree := .join tree1141_1184 tree1184_1228

theorem size1141_1228 : tree1141_1228.count = 44544 := countPair tree1141_1184 tree1184_1228 22016 22528 size1141_1184 size1184_1228

def tree1055_1228 : PackedTree := .join tree1055_1141 tree1141_1228

theorem size1055_1228 : tree1055_1228.count = 88576 := countPair tree1055_1141 tree1141_1228 44032 44544 size1055_1141 size1141_1228

theorem size1228_1229 : chunk1228.count = 512 := rfl

theorem size1229_1230 : chunk1229.count = 512 := rfl

def tree1228_1230 : PackedTree := .join chunk1228 chunk1229

theorem size1228_1230 : tree1228_1230.count = 1024 := countPair chunk1228 chunk1229 512 512 size1228_1229 size1229_1230

theorem size1230_1231 : chunk1230.count = 512 := rfl

theorem size1231_1232 : chunk1231.count = 512 := rfl

theorem size1232_1233 : chunk1232.count = 512 := rfl

def tree1231_1233 : PackedTree := .join chunk1231 chunk1232

theorem size1231_1233 : tree1231_1233.count = 1024 := countPair chunk1231 chunk1232 512 512 size1231_1232 size1232_1233

def tree1230_1233 : PackedTree := .join chunk1230 tree1231_1233

theorem size1230_1233 : tree1230_1233.count = 1536 := countPair chunk1230 tree1231_1233 512 1024 size1230_1231 size1231_1233

def tree1228_1233 : PackedTree := .join tree1228_1230 tree1230_1233

theorem size1228_1233 : tree1228_1233.count = 2560 := countPair tree1228_1230 tree1230_1233 1024 1536 size1228_1230 size1230_1233

theorem size1233_1234 : chunk1233.count = 512 := rfl

theorem size1234_1235 : chunk1234.count = 512 := rfl

def tree1233_1235 : PackedTree := .join chunk1233 chunk1234

theorem size1233_1235 : tree1233_1235.count = 1024 := countPair chunk1233 chunk1234 512 512 size1233_1234 size1234_1235

theorem size1235_1236 : chunk1235.count = 512 := rfl

theorem size1236_1237 : chunk1236.count = 512 := rfl

theorem size1237_1238 : chunk1237.count = 512 := rfl

def tree1236_1238 : PackedTree := .join chunk1236 chunk1237

theorem size1236_1238 : tree1236_1238.count = 1024 := countPair chunk1236 chunk1237 512 512 size1236_1237 size1237_1238

def tree1235_1238 : PackedTree := .join chunk1235 tree1236_1238

theorem size1235_1238 : tree1235_1238.count = 1536 := countPair chunk1235 tree1236_1238 512 1024 size1235_1236 size1236_1238

def tree1233_1238 : PackedTree := .join tree1233_1235 tree1235_1238

theorem size1233_1238 : tree1233_1238.count = 2560 := countPair tree1233_1235 tree1235_1238 1024 1536 size1233_1235 size1235_1238

def tree1228_1238 : PackedTree := .join tree1228_1233 tree1233_1238

theorem size1228_1238 : tree1228_1238.count = 5120 := countPair tree1228_1233 tree1233_1238 2560 2560 size1228_1233 size1233_1238

theorem size1238_1239 : chunk1238.count = 512 := rfl

theorem size1239_1240 : chunk1239.count = 512 := rfl

def tree1238_1240 : PackedTree := .join chunk1238 chunk1239

theorem size1238_1240 : tree1238_1240.count = 1024 := countPair chunk1238 chunk1239 512 512 size1238_1239 size1239_1240

theorem size1240_1241 : chunk1240.count = 512 := rfl

theorem size1241_1242 : chunk1241.count = 512 := rfl

theorem size1242_1243 : chunk1242.count = 512 := rfl

def tree1241_1243 : PackedTree := .join chunk1241 chunk1242

theorem size1241_1243 : tree1241_1243.count = 1024 := countPair chunk1241 chunk1242 512 512 size1241_1242 size1242_1243

def tree1240_1243 : PackedTree := .join chunk1240 tree1241_1243

theorem size1240_1243 : tree1240_1243.count = 1536 := countPair chunk1240 tree1241_1243 512 1024 size1240_1241 size1241_1243

def tree1238_1243 : PackedTree := .join tree1238_1240 tree1240_1243

theorem size1238_1243 : tree1238_1243.count = 2560 := countPair tree1238_1240 tree1240_1243 1024 1536 size1238_1240 size1240_1243

theorem size1243_1244 : chunk1243.count = 512 := rfl

theorem size1244_1245 : chunk1244.count = 512 := rfl

theorem size1245_1246 : chunk1245.count = 512 := rfl

def tree1244_1246 : PackedTree := .join chunk1244 chunk1245

theorem size1244_1246 : tree1244_1246.count = 1024 := countPair chunk1244 chunk1245 512 512 size1244_1245 size1245_1246

def tree1243_1246 : PackedTree := .join chunk1243 tree1244_1246

theorem size1243_1246 : tree1243_1246.count = 1536 := countPair chunk1243 tree1244_1246 512 1024 size1243_1244 size1244_1246

theorem size1246_1247 : chunk1246.count = 512 := rfl

theorem size1247_1248 : chunk1247.count = 512 := rfl

theorem size1248_1249 : chunk1248.count = 512 := rfl

def tree1247_1249 : PackedTree := .join chunk1247 chunk1248

theorem size1247_1249 : tree1247_1249.count = 1024 := countPair chunk1247 chunk1248 512 512 size1247_1248 size1248_1249

def tree1246_1249 : PackedTree := .join chunk1246 tree1247_1249

theorem size1246_1249 : tree1246_1249.count = 1536 := countPair chunk1246 tree1247_1249 512 1024 size1246_1247 size1247_1249

def tree1243_1249 : PackedTree := .join tree1243_1246 tree1246_1249

theorem size1243_1249 : tree1243_1249.count = 3072 := countPair tree1243_1246 tree1246_1249 1536 1536 size1243_1246 size1246_1249

def tree1238_1249 : PackedTree := .join tree1238_1243 tree1243_1249

theorem size1238_1249 : tree1238_1249.count = 5632 := countPair tree1238_1243 tree1243_1249 2560 3072 size1238_1243 size1243_1249

def tree1228_1249 : PackedTree := .join tree1228_1238 tree1238_1249

theorem size1228_1249 : tree1228_1249.count = 10752 := countPair tree1228_1238 tree1238_1249 5120 5632 size1228_1238 size1238_1249

theorem size1249_1250 : chunk1249.count = 512 := rfl

theorem size1250_1251 : chunk1250.count = 512 := rfl

def tree1249_1251 : PackedTree := .join chunk1249 chunk1250

theorem size1249_1251 : tree1249_1251.count = 1024 := countPair chunk1249 chunk1250 512 512 size1249_1250 size1250_1251

theorem size1251_1252 : chunk1251.count = 512 := rfl

theorem size1252_1253 : chunk1252.count = 512 := rfl

theorem size1253_1254 : chunk1253.count = 512 := rfl

def tree1252_1254 : PackedTree := .join chunk1252 chunk1253

theorem size1252_1254 : tree1252_1254.count = 1024 := countPair chunk1252 chunk1253 512 512 size1252_1253 size1253_1254

def tree1251_1254 : PackedTree := .join chunk1251 tree1252_1254

theorem size1251_1254 : tree1251_1254.count = 1536 := countPair chunk1251 tree1252_1254 512 1024 size1251_1252 size1252_1254

def tree1249_1254 : PackedTree := .join tree1249_1251 tree1251_1254

theorem size1249_1254 : tree1249_1254.count = 2560 := countPair tree1249_1251 tree1251_1254 1024 1536 size1249_1251 size1251_1254

theorem size1254_1255 : chunk1254.count = 512 := rfl

theorem size1255_1256 : chunk1255.count = 512 := rfl

theorem size1256_1257 : chunk1256.count = 512 := rfl

def tree1255_1257 : PackedTree := .join chunk1255 chunk1256

theorem size1255_1257 : tree1255_1257.count = 1024 := countPair chunk1255 chunk1256 512 512 size1255_1256 size1256_1257

def tree1254_1257 : PackedTree := .join chunk1254 tree1255_1257

theorem size1254_1257 : tree1254_1257.count = 1536 := countPair chunk1254 tree1255_1257 512 1024 size1254_1255 size1255_1257

theorem size1257_1258 : chunk1257.count = 512 := rfl

theorem size1258_1259 : chunk1258.count = 512 := rfl

theorem size1259_1260 : chunk1259.count = 512 := rfl

def tree1258_1260 : PackedTree := .join chunk1258 chunk1259

theorem size1258_1260 : tree1258_1260.count = 1024 := countPair chunk1258 chunk1259 512 512 size1258_1259 size1259_1260

def tree1257_1260 : PackedTree := .join chunk1257 tree1258_1260

theorem size1257_1260 : tree1257_1260.count = 1536 := countPair chunk1257 tree1258_1260 512 1024 size1257_1258 size1258_1260

def tree1254_1260 : PackedTree := .join tree1254_1257 tree1257_1260

theorem size1254_1260 : tree1254_1260.count = 3072 := countPair tree1254_1257 tree1257_1260 1536 1536 size1254_1257 size1257_1260

def tree1249_1260 : PackedTree := .join tree1249_1254 tree1254_1260

theorem size1249_1260 : tree1249_1260.count = 5632 := countPair tree1249_1254 tree1254_1260 2560 3072 size1249_1254 size1254_1260

theorem size1260_1261 : chunk1260.count = 512 := rfl

theorem size1261_1262 : chunk1261.count = 512 := rfl

def tree1260_1262 : PackedTree := .join chunk1260 chunk1261

theorem size1260_1262 : tree1260_1262.count = 1024 := countPair chunk1260 chunk1261 512 512 size1260_1261 size1261_1262

theorem size1262_1263 : chunk1262.count = 512 := rfl

theorem size1263_1264 : chunk1263.count = 512 := rfl

theorem size1264_1265 : chunk1264.count = 512 := rfl

def tree1263_1265 : PackedTree := .join chunk1263 chunk1264

theorem size1263_1265 : tree1263_1265.count = 1024 := countPair chunk1263 chunk1264 512 512 size1263_1264 size1264_1265

def tree1262_1265 : PackedTree := .join chunk1262 tree1263_1265

theorem size1262_1265 : tree1262_1265.count = 1536 := countPair chunk1262 tree1263_1265 512 1024 size1262_1263 size1263_1265

def tree1260_1265 : PackedTree := .join tree1260_1262 tree1262_1265

theorem size1260_1265 : tree1260_1265.count = 2560 := countPair tree1260_1262 tree1262_1265 1024 1536 size1260_1262 size1262_1265

theorem size1265_1266 : chunk1265.count = 512 := rfl

theorem size1266_1267 : chunk1266.count = 512 := rfl

theorem size1267_1268 : chunk1267.count = 512 := rfl

def tree1266_1268 : PackedTree := .join chunk1266 chunk1267

theorem size1266_1268 : tree1266_1268.count = 1024 := countPair chunk1266 chunk1267 512 512 size1266_1267 size1267_1268

def tree1265_1268 : PackedTree := .join chunk1265 tree1266_1268

theorem size1265_1268 : tree1265_1268.count = 1536 := countPair chunk1265 tree1266_1268 512 1024 size1265_1266 size1266_1268

theorem size1268_1269 : chunk1268.count = 512 := rfl

theorem size1269_1270 : chunk1269.count = 512 := rfl

theorem size1270_1271 : chunk1270.count = 512 := rfl

def tree1269_1271 : PackedTree := .join chunk1269 chunk1270

theorem size1269_1271 : tree1269_1271.count = 1024 := countPair chunk1269 chunk1270 512 512 size1269_1270 size1270_1271

def tree1268_1271 : PackedTree := .join chunk1268 tree1269_1271

theorem size1268_1271 : tree1268_1271.count = 1536 := countPair chunk1268 tree1269_1271 512 1024 size1268_1269 size1269_1271

def tree1265_1271 : PackedTree := .join tree1265_1268 tree1268_1271

theorem size1265_1271 : tree1265_1271.count = 3072 := countPair tree1265_1268 tree1268_1271 1536 1536 size1265_1268 size1268_1271

def tree1260_1271 : PackedTree := .join tree1260_1265 tree1265_1271

theorem size1260_1271 : tree1260_1271.count = 5632 := countPair tree1260_1265 tree1265_1271 2560 3072 size1260_1265 size1265_1271

def tree1249_1271 : PackedTree := .join tree1249_1260 tree1260_1271

theorem size1249_1271 : tree1249_1271.count = 11264 := countPair tree1249_1260 tree1260_1271 5632 5632 size1249_1260 size1260_1271

def tree1228_1271 : PackedTree := .join tree1228_1249 tree1249_1271

theorem size1228_1271 : tree1228_1271.count = 22016 := countPair tree1228_1249 tree1249_1271 10752 11264 size1228_1249 size1249_1271

theorem size1271_1272 : chunk1271.count = 512 := rfl

theorem size1272_1273 : chunk1272.count = 512 := rfl

def tree1271_1273 : PackedTree := .join chunk1271 chunk1272

theorem size1271_1273 : tree1271_1273.count = 1024 := countPair chunk1271 chunk1272 512 512 size1271_1272 size1272_1273

theorem size1273_1274 : chunk1273.count = 512 := rfl

theorem size1274_1275 : chunk1274.count = 512 := rfl

theorem size1275_1276 : chunk1275.count = 512 := rfl

def tree1274_1276 : PackedTree := .join chunk1274 chunk1275

theorem size1274_1276 : tree1274_1276.count = 1024 := countPair chunk1274 chunk1275 512 512 size1274_1275 size1275_1276

def tree1273_1276 : PackedTree := .join chunk1273 tree1274_1276

theorem size1273_1276 : tree1273_1276.count = 1536 := countPair chunk1273 tree1274_1276 512 1024 size1273_1274 size1274_1276

def tree1271_1276 : PackedTree := .join tree1271_1273 tree1273_1276

theorem size1271_1276 : tree1271_1276.count = 2560 := countPair tree1271_1273 tree1273_1276 1024 1536 size1271_1273 size1273_1276

theorem size1276_1277 : chunk1276.count = 512 := rfl

theorem size1277_1278 : chunk1277.count = 512 := rfl

theorem size1278_1279 : chunk1278.count = 512 := rfl

def tree1277_1279 : PackedTree := .join chunk1277 chunk1278

theorem size1277_1279 : tree1277_1279.count = 1024 := countPair chunk1277 chunk1278 512 512 size1277_1278 size1278_1279

def tree1276_1279 : PackedTree := .join chunk1276 tree1277_1279

theorem size1276_1279 : tree1276_1279.count = 1536 := countPair chunk1276 tree1277_1279 512 1024 size1276_1277 size1277_1279

theorem size1279_1280 : chunk1279.count = 512 := rfl

theorem size1280_1281 : chunk1280.count = 512 := rfl

theorem size1281_1282 : chunk1281.count = 512 := rfl

def tree1280_1282 : PackedTree := .join chunk1280 chunk1281

theorem size1280_1282 : tree1280_1282.count = 1024 := countPair chunk1280 chunk1281 512 512 size1280_1281 size1281_1282

def tree1279_1282 : PackedTree := .join chunk1279 tree1280_1282

theorem size1279_1282 : tree1279_1282.count = 1536 := countPair chunk1279 tree1280_1282 512 1024 size1279_1280 size1280_1282

def tree1276_1282 : PackedTree := .join tree1276_1279 tree1279_1282

theorem size1276_1282 : tree1276_1282.count = 3072 := countPair tree1276_1279 tree1279_1282 1536 1536 size1276_1279 size1279_1282

def tree1271_1282 : PackedTree := .join tree1271_1276 tree1276_1282

theorem size1271_1282 : tree1271_1282.count = 5632 := countPair tree1271_1276 tree1276_1282 2560 3072 size1271_1276 size1276_1282

theorem size1282_1283 : chunk1282.count = 512 := rfl

theorem size1283_1284 : chunk1283.count = 512 := rfl

def tree1282_1284 : PackedTree := .join chunk1282 chunk1283

theorem size1282_1284 : tree1282_1284.count = 1024 := countPair chunk1282 chunk1283 512 512 size1282_1283 size1283_1284

theorem size1284_1285 : chunk1284.count = 512 := rfl

theorem size1285_1286 : chunk1285.count = 512 := rfl

theorem size1286_1287 : chunk1286.count = 512 := rfl

def tree1285_1287 : PackedTree := .join chunk1285 chunk1286

theorem size1285_1287 : tree1285_1287.count = 1024 := countPair chunk1285 chunk1286 512 512 size1285_1286 size1286_1287

def tree1284_1287 : PackedTree := .join chunk1284 tree1285_1287

theorem size1284_1287 : tree1284_1287.count = 1536 := countPair chunk1284 tree1285_1287 512 1024 size1284_1285 size1285_1287

def tree1282_1287 : PackedTree := .join tree1282_1284 tree1284_1287

theorem size1282_1287 : tree1282_1287.count = 2560 := countPair tree1282_1284 tree1284_1287 1024 1536 size1282_1284 size1284_1287

theorem size1287_1288 : chunk1287.count = 512 := rfl

theorem size1288_1289 : chunk1288.count = 512 := rfl

theorem size1289_1290 : chunk1289.count = 512 := rfl

def tree1288_1290 : PackedTree := .join chunk1288 chunk1289

theorem size1288_1290 : tree1288_1290.count = 1024 := countPair chunk1288 chunk1289 512 512 size1288_1289 size1289_1290

def tree1287_1290 : PackedTree := .join chunk1287 tree1288_1290

theorem size1287_1290 : tree1287_1290.count = 1536 := countPair chunk1287 tree1288_1290 512 1024 size1287_1288 size1288_1290

theorem size1290_1291 : chunk1290.count = 512 := rfl

theorem size1291_1292 : chunk1291.count = 512 := rfl

theorem size1292_1293 : chunk1292.count = 512 := rfl

def tree1291_1293 : PackedTree := .join chunk1291 chunk1292

theorem size1291_1293 : tree1291_1293.count = 1024 := countPair chunk1291 chunk1292 512 512 size1291_1292 size1292_1293

def tree1290_1293 : PackedTree := .join chunk1290 tree1291_1293

theorem size1290_1293 : tree1290_1293.count = 1536 := countPair chunk1290 tree1291_1293 512 1024 size1290_1291 size1291_1293

def tree1287_1293 : PackedTree := .join tree1287_1290 tree1290_1293

theorem size1287_1293 : tree1287_1293.count = 3072 := countPair tree1287_1290 tree1290_1293 1536 1536 size1287_1290 size1290_1293

def tree1282_1293 : PackedTree := .join tree1282_1287 tree1287_1293

theorem size1282_1293 : tree1282_1293.count = 5632 := countPair tree1282_1287 tree1287_1293 2560 3072 size1282_1287 size1287_1293

def tree1271_1293 : PackedTree := .join tree1271_1282 tree1282_1293

theorem size1271_1293 : tree1271_1293.count = 11264 := countPair tree1271_1282 tree1282_1293 5632 5632 size1271_1282 size1282_1293

theorem size1293_1294 : chunk1293.count = 512 := rfl

theorem size1294_1295 : chunk1294.count = 512 := rfl

def tree1293_1295 : PackedTree := .join chunk1293 chunk1294

theorem size1293_1295 : tree1293_1295.count = 1024 := countPair chunk1293 chunk1294 512 512 size1293_1294 size1294_1295

theorem size1295_1296 : chunk1295.count = 512 := rfl

theorem size1296_1297 : chunk1296.count = 512 := rfl

theorem size1297_1298 : chunk1297.count = 512 := rfl

def tree1296_1298 : PackedTree := .join chunk1296 chunk1297

theorem size1296_1298 : tree1296_1298.count = 1024 := countPair chunk1296 chunk1297 512 512 size1296_1297 size1297_1298

def tree1295_1298 : PackedTree := .join chunk1295 tree1296_1298

theorem size1295_1298 : tree1295_1298.count = 1536 := countPair chunk1295 tree1296_1298 512 1024 size1295_1296 size1296_1298

def tree1293_1298 : PackedTree := .join tree1293_1295 tree1295_1298

theorem size1293_1298 : tree1293_1298.count = 2560 := countPair tree1293_1295 tree1295_1298 1024 1536 size1293_1295 size1295_1298

theorem size1298_1299 : chunk1298.count = 512 := rfl

theorem size1299_1300 : chunk1299.count = 512 := rfl

theorem size1300_1301 : chunk1300.count = 512 := rfl

def tree1299_1301 : PackedTree := .join chunk1299 chunk1300

theorem size1299_1301 : tree1299_1301.count = 1024 := countPair chunk1299 chunk1300 512 512 size1299_1300 size1300_1301

def tree1298_1301 : PackedTree := .join chunk1298 tree1299_1301

theorem size1298_1301 : tree1298_1301.count = 1536 := countPair chunk1298 tree1299_1301 512 1024 size1298_1299 size1299_1301

theorem size1301_1302 : chunk1301.count = 512 := rfl

theorem size1302_1303 : chunk1302.count = 512 := rfl

theorem size1303_1304 : chunk1303.count = 512 := rfl

def tree1302_1304 : PackedTree := .join chunk1302 chunk1303

theorem size1302_1304 : tree1302_1304.count = 1024 := countPair chunk1302 chunk1303 512 512 size1302_1303 size1303_1304

def tree1301_1304 : PackedTree := .join chunk1301 tree1302_1304

theorem size1301_1304 : tree1301_1304.count = 1536 := countPair chunk1301 tree1302_1304 512 1024 size1301_1302 size1302_1304

def tree1298_1304 : PackedTree := .join tree1298_1301 tree1301_1304

theorem size1298_1304 : tree1298_1304.count = 3072 := countPair tree1298_1301 tree1301_1304 1536 1536 size1298_1301 size1301_1304

def tree1293_1304 : PackedTree := .join tree1293_1298 tree1298_1304

theorem size1293_1304 : tree1293_1304.count = 5632 := countPair tree1293_1298 tree1298_1304 2560 3072 size1293_1298 size1298_1304

theorem size1304_1305 : chunk1304.count = 512 := rfl

theorem size1305_1306 : chunk1305.count = 512 := rfl

def tree1304_1306 : PackedTree := .join chunk1304 chunk1305

theorem size1304_1306 : tree1304_1306.count = 1024 := countPair chunk1304 chunk1305 512 512 size1304_1305 size1305_1306

theorem size1306_1307 : chunk1306.count = 512 := rfl

theorem size1307_1308 : chunk1307.count = 512 := rfl

theorem size1308_1309 : chunk1308.count = 512 := rfl

def tree1307_1309 : PackedTree := .join chunk1307 chunk1308

theorem size1307_1309 : tree1307_1309.count = 1024 := countPair chunk1307 chunk1308 512 512 size1307_1308 size1308_1309

def tree1306_1309 : PackedTree := .join chunk1306 tree1307_1309

theorem size1306_1309 : tree1306_1309.count = 1536 := countPair chunk1306 tree1307_1309 512 1024 size1306_1307 size1307_1309

def tree1304_1309 : PackedTree := .join tree1304_1306 tree1306_1309

theorem size1304_1309 : tree1304_1309.count = 2560 := countPair tree1304_1306 tree1306_1309 1024 1536 size1304_1306 size1306_1309

theorem size1309_1310 : chunk1309.count = 512 := rfl

theorem size1310_1311 : chunk1310.count = 512 := rfl

theorem size1311_1312 : chunk1311.count = 512 := rfl

def tree1310_1312 : PackedTree := .join chunk1310 chunk1311

theorem size1310_1312 : tree1310_1312.count = 1024 := countPair chunk1310 chunk1311 512 512 size1310_1311 size1311_1312

def tree1309_1312 : PackedTree := .join chunk1309 tree1310_1312

theorem size1309_1312 : tree1309_1312.count = 1536 := countPair chunk1309 tree1310_1312 512 1024 size1309_1310 size1310_1312

theorem size1312_1313 : chunk1312.count = 512 := rfl

theorem size1313_1314 : chunk1313.count = 512 := rfl

theorem size1314_1315 : chunk1314.count = 512 := rfl

def tree1313_1315 : PackedTree := .join chunk1313 chunk1314

theorem size1313_1315 : tree1313_1315.count = 1024 := countPair chunk1313 chunk1314 512 512 size1313_1314 size1314_1315

def tree1312_1315 : PackedTree := .join chunk1312 tree1313_1315

theorem size1312_1315 : tree1312_1315.count = 1536 := countPair chunk1312 tree1313_1315 512 1024 size1312_1313 size1313_1315

def tree1309_1315 : PackedTree := .join tree1309_1312 tree1312_1315

theorem size1309_1315 : tree1309_1315.count = 3072 := countPair tree1309_1312 tree1312_1315 1536 1536 size1309_1312 size1312_1315

def tree1304_1315 : PackedTree := .join tree1304_1309 tree1309_1315

theorem size1304_1315 : tree1304_1315.count = 5632 := countPair tree1304_1309 tree1309_1315 2560 3072 size1304_1309 size1309_1315

def tree1293_1315 : PackedTree := .join tree1293_1304 tree1304_1315

theorem size1293_1315 : tree1293_1315.count = 11264 := countPair tree1293_1304 tree1304_1315 5632 5632 size1293_1304 size1304_1315

def tree1271_1315 : PackedTree := .join tree1271_1293 tree1293_1315

theorem size1271_1315 : tree1271_1315.count = 22528 := countPair tree1271_1293 tree1293_1315 11264 11264 size1271_1293 size1293_1315

def tree1228_1315 : PackedTree := .join tree1228_1271 tree1271_1315

theorem size1228_1315 : tree1228_1315.count = 44544 := countPair tree1228_1271 tree1271_1315 22016 22528 size1228_1271 size1271_1315

theorem size1315_1316 : chunk1315.count = 512 := rfl

theorem size1316_1317 : chunk1316.count = 512 := rfl

def tree1315_1317 : PackedTree := .join chunk1315 chunk1316

theorem size1315_1317 : tree1315_1317.count = 1024 := countPair chunk1315 chunk1316 512 512 size1315_1316 size1316_1317

theorem size1317_1318 : chunk1317.count = 512 := rfl

theorem size1318_1319 : chunk1318.count = 512 := rfl

theorem size1319_1320 : chunk1319.count = 512 := rfl

def tree1318_1320 : PackedTree := .join chunk1318 chunk1319

theorem size1318_1320 : tree1318_1320.count = 1024 := countPair chunk1318 chunk1319 512 512 size1318_1319 size1319_1320

def tree1317_1320 : PackedTree := .join chunk1317 tree1318_1320

theorem size1317_1320 : tree1317_1320.count = 1536 := countPair chunk1317 tree1318_1320 512 1024 size1317_1318 size1318_1320

def tree1315_1320 : PackedTree := .join tree1315_1317 tree1317_1320

theorem size1315_1320 : tree1315_1320.count = 2560 := countPair tree1315_1317 tree1317_1320 1024 1536 size1315_1317 size1317_1320

theorem size1320_1321 : chunk1320.count = 512 := rfl

theorem size1321_1322 : chunk1321.count = 512 := rfl

def tree1320_1322 : PackedTree := .join chunk1320 chunk1321

theorem size1320_1322 : tree1320_1322.count = 1024 := countPair chunk1320 chunk1321 512 512 size1320_1321 size1321_1322

theorem size1322_1323 : chunk1322.count = 512 := rfl

theorem size1323_1324 : chunk1323.count = 512 := rfl

theorem size1324_1325 : chunk1324.count = 512 := rfl

def tree1323_1325 : PackedTree := .join chunk1323 chunk1324

theorem size1323_1325 : tree1323_1325.count = 1024 := countPair chunk1323 chunk1324 512 512 size1323_1324 size1324_1325

def tree1322_1325 : PackedTree := .join chunk1322 tree1323_1325

theorem size1322_1325 : tree1322_1325.count = 1536 := countPair chunk1322 tree1323_1325 512 1024 size1322_1323 size1323_1325

def tree1320_1325 : PackedTree := .join tree1320_1322 tree1322_1325

theorem size1320_1325 : tree1320_1325.count = 2560 := countPair tree1320_1322 tree1322_1325 1024 1536 size1320_1322 size1322_1325

def tree1315_1325 : PackedTree := .join tree1315_1320 tree1320_1325

theorem size1315_1325 : tree1315_1325.count = 5120 := countPair tree1315_1320 tree1320_1325 2560 2560 size1315_1320 size1320_1325

theorem size1325_1326 : chunk1325.count = 512 := rfl

theorem size1326_1327 : chunk1326.count = 512 := rfl

def tree1325_1327 : PackedTree := .join chunk1325 chunk1326

theorem size1325_1327 : tree1325_1327.count = 1024 := countPair chunk1325 chunk1326 512 512 size1325_1326 size1326_1327

theorem size1327_1328 : chunk1327.count = 512 := rfl

theorem size1328_1329 : chunk1328.count = 512 := rfl

theorem size1329_1330 : chunk1329.count = 512 := rfl

def tree1328_1330 : PackedTree := .join chunk1328 chunk1329

theorem size1328_1330 : tree1328_1330.count = 1024 := countPair chunk1328 chunk1329 512 512 size1328_1329 size1329_1330

def tree1327_1330 : PackedTree := .join chunk1327 tree1328_1330

theorem size1327_1330 : tree1327_1330.count = 1536 := countPair chunk1327 tree1328_1330 512 1024 size1327_1328 size1328_1330

def tree1325_1330 : PackedTree := .join tree1325_1327 tree1327_1330

theorem size1325_1330 : tree1325_1330.count = 2560 := countPair tree1325_1327 tree1327_1330 1024 1536 size1325_1327 size1327_1330

theorem size1330_1331 : chunk1330.count = 512 := rfl

theorem size1331_1332 : chunk1331.count = 512 := rfl

theorem size1332_1333 : chunk1332.count = 512 := rfl

def tree1331_1333 : PackedTree := .join chunk1331 chunk1332

theorem size1331_1333 : tree1331_1333.count = 1024 := countPair chunk1331 chunk1332 512 512 size1331_1332 size1332_1333

def tree1330_1333 : PackedTree := .join chunk1330 tree1331_1333

theorem size1330_1333 : tree1330_1333.count = 1536 := countPair chunk1330 tree1331_1333 512 1024 size1330_1331 size1331_1333

theorem size1333_1334 : chunk1333.count = 512 := rfl

theorem size1334_1335 : chunk1334.count = 512 := rfl

theorem size1335_1336 : chunk1335.count = 512 := rfl

def tree1334_1336 : PackedTree := .join chunk1334 chunk1335

theorem size1334_1336 : tree1334_1336.count = 1024 := countPair chunk1334 chunk1335 512 512 size1334_1335 size1335_1336

def tree1333_1336 : PackedTree := .join chunk1333 tree1334_1336

theorem size1333_1336 : tree1333_1336.count = 1536 := countPair chunk1333 tree1334_1336 512 1024 size1333_1334 size1334_1336

def tree1330_1336 : PackedTree := .join tree1330_1333 tree1333_1336

theorem size1330_1336 : tree1330_1336.count = 3072 := countPair tree1330_1333 tree1333_1336 1536 1536 size1330_1333 size1333_1336

def tree1325_1336 : PackedTree := .join tree1325_1330 tree1330_1336

theorem size1325_1336 : tree1325_1336.count = 5632 := countPair tree1325_1330 tree1330_1336 2560 3072 size1325_1330 size1330_1336

def tree1315_1336 : PackedTree := .join tree1315_1325 tree1325_1336

theorem size1315_1336 : tree1315_1336.count = 10752 := countPair tree1315_1325 tree1325_1336 5120 5632 size1315_1325 size1325_1336

theorem size1336_1337 : chunk1336.count = 512 := rfl

theorem size1337_1338 : chunk1337.count = 512 := rfl

def tree1336_1338 : PackedTree := .join chunk1336 chunk1337

theorem size1336_1338 : tree1336_1338.count = 1024 := countPair chunk1336 chunk1337 512 512 size1336_1337 size1337_1338

theorem size1338_1339 : chunk1338.count = 512 := rfl

theorem size1339_1340 : chunk1339.count = 512 := rfl

theorem size1340_1341 : chunk1340.count = 512 := rfl

def tree1339_1341 : PackedTree := .join chunk1339 chunk1340

theorem size1339_1341 : tree1339_1341.count = 1024 := countPair chunk1339 chunk1340 512 512 size1339_1340 size1340_1341

def tree1338_1341 : PackedTree := .join chunk1338 tree1339_1341

theorem size1338_1341 : tree1338_1341.count = 1536 := countPair chunk1338 tree1339_1341 512 1024 size1338_1339 size1339_1341

def tree1336_1341 : PackedTree := .join tree1336_1338 tree1338_1341

theorem size1336_1341 : tree1336_1341.count = 2560 := countPair tree1336_1338 tree1338_1341 1024 1536 size1336_1338 size1338_1341

theorem size1341_1342 : chunk1341.count = 512 := rfl

theorem size1342_1343 : chunk1342.count = 512 := rfl

theorem size1343_1344 : chunk1343.count = 512 := rfl

def tree1342_1344 : PackedTree := .join chunk1342 chunk1343

theorem size1342_1344 : tree1342_1344.count = 1024 := countPair chunk1342 chunk1343 512 512 size1342_1343 size1343_1344

def tree1341_1344 : PackedTree := .join chunk1341 tree1342_1344

theorem size1341_1344 : tree1341_1344.count = 1536 := countPair chunk1341 tree1342_1344 512 1024 size1341_1342 size1342_1344

theorem size1344_1345 : chunk1344.count = 512 := rfl

theorem size1345_1346 : chunk1345.count = 512 := rfl

theorem size1346_1347 : chunk1346.count = 512 := rfl

def tree1345_1347 : PackedTree := .join chunk1345 chunk1346

theorem size1345_1347 : tree1345_1347.count = 1024 := countPair chunk1345 chunk1346 512 512 size1345_1346 size1346_1347

def tree1344_1347 : PackedTree := .join chunk1344 tree1345_1347

theorem size1344_1347 : tree1344_1347.count = 1536 := countPair chunk1344 tree1345_1347 512 1024 size1344_1345 size1345_1347

def tree1341_1347 : PackedTree := .join tree1341_1344 tree1344_1347

theorem size1341_1347 : tree1341_1347.count = 3072 := countPair tree1341_1344 tree1344_1347 1536 1536 size1341_1344 size1344_1347

def tree1336_1347 : PackedTree := .join tree1336_1341 tree1341_1347

theorem size1336_1347 : tree1336_1347.count = 5632 := countPair tree1336_1341 tree1341_1347 2560 3072 size1336_1341 size1341_1347

theorem size1347_1348 : chunk1347.count = 512 := rfl

theorem size1348_1349 : chunk1348.count = 512 := rfl

def tree1347_1349 : PackedTree := .join chunk1347 chunk1348

theorem size1347_1349 : tree1347_1349.count = 1024 := countPair chunk1347 chunk1348 512 512 size1347_1348 size1348_1349

theorem size1349_1350 : chunk1349.count = 512 := rfl

theorem size1350_1351 : chunk1350.count = 512 := rfl

theorem size1351_1352 : chunk1351.count = 512 := rfl

def tree1350_1352 : PackedTree := .join chunk1350 chunk1351

theorem size1350_1352 : tree1350_1352.count = 1024 := countPair chunk1350 chunk1351 512 512 size1350_1351 size1351_1352

def tree1349_1352 : PackedTree := .join chunk1349 tree1350_1352

theorem size1349_1352 : tree1349_1352.count = 1536 := countPair chunk1349 tree1350_1352 512 1024 size1349_1350 size1350_1352

def tree1347_1352 : PackedTree := .join tree1347_1349 tree1349_1352

theorem size1347_1352 : tree1347_1352.count = 2560 := countPair tree1347_1349 tree1349_1352 1024 1536 size1347_1349 size1349_1352

theorem size1352_1353 : chunk1352.count = 512 := rfl

theorem size1353_1354 : chunk1353.count = 512 := rfl

theorem size1354_1355 : chunk1354.count = 512 := rfl

def tree1353_1355 : PackedTree := .join chunk1353 chunk1354

theorem size1353_1355 : tree1353_1355.count = 1024 := countPair chunk1353 chunk1354 512 512 size1353_1354 size1354_1355

def tree1352_1355 : PackedTree := .join chunk1352 tree1353_1355

theorem size1352_1355 : tree1352_1355.count = 1536 := countPair chunk1352 tree1353_1355 512 1024 size1352_1353 size1353_1355

theorem size1355_1356 : chunk1355.count = 512 := rfl

theorem size1356_1357 : chunk1356.count = 512 := rfl

theorem size1357_1358 : chunk1357.count = 512 := rfl

def tree1356_1358 : PackedTree := .join chunk1356 chunk1357

theorem size1356_1358 : tree1356_1358.count = 1024 := countPair chunk1356 chunk1357 512 512 size1356_1357 size1357_1358

def tree1355_1358 : PackedTree := .join chunk1355 tree1356_1358

theorem size1355_1358 : tree1355_1358.count = 1536 := countPair chunk1355 tree1356_1358 512 1024 size1355_1356 size1356_1358

def tree1352_1358 : PackedTree := .join tree1352_1355 tree1355_1358

theorem size1352_1358 : tree1352_1358.count = 3072 := countPair tree1352_1355 tree1355_1358 1536 1536 size1352_1355 size1355_1358

def tree1347_1358 : PackedTree := .join tree1347_1352 tree1352_1358

theorem size1347_1358 : tree1347_1358.count = 5632 := countPair tree1347_1352 tree1352_1358 2560 3072 size1347_1352 size1352_1358

def tree1336_1358 : PackedTree := .join tree1336_1347 tree1347_1358

theorem size1336_1358 : tree1336_1358.count = 11264 := countPair tree1336_1347 tree1347_1358 5632 5632 size1336_1347 size1347_1358

def tree1315_1358 : PackedTree := .join tree1315_1336 tree1336_1358

theorem size1315_1358 : tree1315_1358.count = 22016 := countPair tree1315_1336 tree1336_1358 10752 11264 size1315_1336 size1336_1358

theorem size1358_1359 : chunk1358.count = 512 := rfl

theorem size1359_1360 : chunk1359.count = 512 := rfl

def tree1358_1360 : PackedTree := .join chunk1358 chunk1359

theorem size1358_1360 : tree1358_1360.count = 1024 := countPair chunk1358 chunk1359 512 512 size1358_1359 size1359_1360

theorem size1360_1361 : chunk1360.count = 512 := rfl

theorem size1361_1362 : chunk1361.count = 512 := rfl

theorem size1362_1363 : chunk1362.count = 512 := rfl

def tree1361_1363 : PackedTree := .join chunk1361 chunk1362

theorem size1361_1363 : tree1361_1363.count = 1024 := countPair chunk1361 chunk1362 512 512 size1361_1362 size1362_1363

def tree1360_1363 : PackedTree := .join chunk1360 tree1361_1363

theorem size1360_1363 : tree1360_1363.count = 1536 := countPair chunk1360 tree1361_1363 512 1024 size1360_1361 size1361_1363

def tree1358_1363 : PackedTree := .join tree1358_1360 tree1360_1363

theorem size1358_1363 : tree1358_1363.count = 2560 := countPair tree1358_1360 tree1360_1363 1024 1536 size1358_1360 size1360_1363

theorem size1363_1364 : chunk1363.count = 512 := rfl

theorem size1364_1365 : chunk1364.count = 512 := rfl

theorem size1365_1366 : chunk1365.count = 512 := rfl

def tree1364_1366 : PackedTree := .join chunk1364 chunk1365

theorem size1364_1366 : tree1364_1366.count = 1024 := countPair chunk1364 chunk1365 512 512 size1364_1365 size1365_1366

def tree1363_1366 : PackedTree := .join chunk1363 tree1364_1366

theorem size1363_1366 : tree1363_1366.count = 1536 := countPair chunk1363 tree1364_1366 512 1024 size1363_1364 size1364_1366

theorem size1366_1367 : chunk1366.count = 512 := rfl

theorem size1367_1368 : chunk1367.count = 512 := rfl

theorem size1368_1369 : chunk1368.count = 512 := rfl

def tree1367_1369 : PackedTree := .join chunk1367 chunk1368

theorem size1367_1369 : tree1367_1369.count = 1024 := countPair chunk1367 chunk1368 512 512 size1367_1368 size1368_1369

def tree1366_1369 : PackedTree := .join chunk1366 tree1367_1369

theorem size1366_1369 : tree1366_1369.count = 1536 := countPair chunk1366 tree1367_1369 512 1024 size1366_1367 size1367_1369

def tree1363_1369 : PackedTree := .join tree1363_1366 tree1366_1369

theorem size1363_1369 : tree1363_1369.count = 3072 := countPair tree1363_1366 tree1366_1369 1536 1536 size1363_1366 size1366_1369

def tree1358_1369 : PackedTree := .join tree1358_1363 tree1363_1369

theorem size1358_1369 : tree1358_1369.count = 5632 := countPair tree1358_1363 tree1363_1369 2560 3072 size1358_1363 size1363_1369

theorem size1369_1370 : chunk1369.count = 512 := rfl

theorem size1370_1371 : chunk1370.count = 512 := rfl

def tree1369_1371 : PackedTree := .join chunk1369 chunk1370

theorem size1369_1371 : tree1369_1371.count = 1024 := countPair chunk1369 chunk1370 512 512 size1369_1370 size1370_1371

theorem size1371_1372 : chunk1371.count = 512 := rfl

theorem size1372_1373 : chunk1372.count = 512 := rfl

theorem size1373_1374 : chunk1373.count = 512 := rfl

def tree1372_1374 : PackedTree := .join chunk1372 chunk1373

theorem size1372_1374 : tree1372_1374.count = 1024 := countPair chunk1372 chunk1373 512 512 size1372_1373 size1373_1374

def tree1371_1374 : PackedTree := .join chunk1371 tree1372_1374

theorem size1371_1374 : tree1371_1374.count = 1536 := countPair chunk1371 tree1372_1374 512 1024 size1371_1372 size1372_1374

def tree1369_1374 : PackedTree := .join tree1369_1371 tree1371_1374

theorem size1369_1374 : tree1369_1374.count = 2560 := countPair tree1369_1371 tree1371_1374 1024 1536 size1369_1371 size1371_1374

theorem size1374_1375 : chunk1374.count = 512 := rfl

theorem size1375_1376 : chunk1375.count = 512 := rfl

theorem size1376_1377 : chunk1376.count = 512 := rfl

def tree1375_1377 : PackedTree := .join chunk1375 chunk1376

theorem size1375_1377 : tree1375_1377.count = 1024 := countPair chunk1375 chunk1376 512 512 size1375_1376 size1376_1377

def tree1374_1377 : PackedTree := .join chunk1374 tree1375_1377

theorem size1374_1377 : tree1374_1377.count = 1536 := countPair chunk1374 tree1375_1377 512 1024 size1374_1375 size1375_1377

theorem size1377_1378 : chunk1377.count = 512 := rfl

theorem size1378_1379 : chunk1378.count = 512 := rfl

theorem size1379_1380 : chunk1379.count = 512 := rfl

def tree1378_1380 : PackedTree := .join chunk1378 chunk1379

theorem size1378_1380 : tree1378_1380.count = 1024 := countPair chunk1378 chunk1379 512 512 size1378_1379 size1379_1380

def tree1377_1380 : PackedTree := .join chunk1377 tree1378_1380

theorem size1377_1380 : tree1377_1380.count = 1536 := countPair chunk1377 tree1378_1380 512 1024 size1377_1378 size1378_1380

def tree1374_1380 : PackedTree := .join tree1374_1377 tree1377_1380

theorem size1374_1380 : tree1374_1380.count = 3072 := countPair tree1374_1377 tree1377_1380 1536 1536 size1374_1377 size1377_1380

def tree1369_1380 : PackedTree := .join tree1369_1374 tree1374_1380

theorem size1369_1380 : tree1369_1380.count = 5632 := countPair tree1369_1374 tree1374_1380 2560 3072 size1369_1374 size1374_1380

def tree1358_1380 : PackedTree := .join tree1358_1369 tree1369_1380

theorem size1358_1380 : tree1358_1380.count = 11264 := countPair tree1358_1369 tree1369_1380 5632 5632 size1358_1369 size1369_1380

theorem size1380_1381 : chunk1380.count = 512 := rfl

theorem size1381_1382 : chunk1381.count = 512 := rfl

def tree1380_1382 : PackedTree := .join chunk1380 chunk1381

theorem size1380_1382 : tree1380_1382.count = 1024 := countPair chunk1380 chunk1381 512 512 size1380_1381 size1381_1382

theorem size1382_1383 : chunk1382.count = 512 := rfl

theorem size1383_1384 : chunk1383.count = 512 := rfl

theorem size1384_1385 : chunk1384.count = 512 := rfl

def tree1383_1385 : PackedTree := .join chunk1383 chunk1384

theorem size1383_1385 : tree1383_1385.count = 1024 := countPair chunk1383 chunk1384 512 512 size1383_1384 size1384_1385

def tree1382_1385 : PackedTree := .join chunk1382 tree1383_1385

theorem size1382_1385 : tree1382_1385.count = 1536 := countPair chunk1382 tree1383_1385 512 1024 size1382_1383 size1383_1385

def tree1380_1385 : PackedTree := .join tree1380_1382 tree1382_1385

theorem size1380_1385 : tree1380_1385.count = 2560 := countPair tree1380_1382 tree1382_1385 1024 1536 size1380_1382 size1382_1385

theorem size1385_1386 : chunk1385.count = 512 := rfl

theorem size1386_1387 : chunk1386.count = 512 := rfl

theorem size1387_1388 : chunk1387.count = 512 := rfl

def tree1386_1388 : PackedTree := .join chunk1386 chunk1387

theorem size1386_1388 : tree1386_1388.count = 1024 := countPair chunk1386 chunk1387 512 512 size1386_1387 size1387_1388

def tree1385_1388 : PackedTree := .join chunk1385 tree1386_1388

theorem size1385_1388 : tree1385_1388.count = 1536 := countPair chunk1385 tree1386_1388 512 1024 size1385_1386 size1386_1388

theorem size1388_1389 : chunk1388.count = 512 := rfl

theorem size1389_1390 : chunk1389.count = 512 := rfl

theorem size1390_1391 : chunk1390.count = 512 := rfl

def tree1389_1391 : PackedTree := .join chunk1389 chunk1390

theorem size1389_1391 : tree1389_1391.count = 1024 := countPair chunk1389 chunk1390 512 512 size1389_1390 size1390_1391

def tree1388_1391 : PackedTree := .join chunk1388 tree1389_1391

theorem size1388_1391 : tree1388_1391.count = 1536 := countPair chunk1388 tree1389_1391 512 1024 size1388_1389 size1389_1391

def tree1385_1391 : PackedTree := .join tree1385_1388 tree1388_1391

theorem size1385_1391 : tree1385_1391.count = 3072 := countPair tree1385_1388 tree1388_1391 1536 1536 size1385_1388 size1388_1391

def tree1380_1391 : PackedTree := .join tree1380_1385 tree1385_1391

theorem size1380_1391 : tree1380_1391.count = 5632 := countPair tree1380_1385 tree1385_1391 2560 3072 size1380_1385 size1385_1391

theorem size1391_1392 : chunk1391.count = 512 := rfl

theorem size1392_1393 : chunk1392.count = 512 := rfl

def tree1391_1393 : PackedTree := .join chunk1391 chunk1392

theorem size1391_1393 : tree1391_1393.count = 1024 := countPair chunk1391 chunk1392 512 512 size1391_1392 size1392_1393

theorem size1393_1394 : chunk1393.count = 512 := rfl

theorem size1394_1395 : chunk1394.count = 512 := rfl

theorem size1395_1396 : chunk1395.count = 512 := rfl

def tree1394_1396 : PackedTree := .join chunk1394 chunk1395

theorem size1394_1396 : tree1394_1396.count = 1024 := countPair chunk1394 chunk1395 512 512 size1394_1395 size1395_1396

def tree1393_1396 : PackedTree := .join chunk1393 tree1394_1396

theorem size1393_1396 : tree1393_1396.count = 1536 := countPair chunk1393 tree1394_1396 512 1024 size1393_1394 size1394_1396

def tree1391_1396 : PackedTree := .join tree1391_1393 tree1393_1396

theorem size1391_1396 : tree1391_1396.count = 2560 := countPair tree1391_1393 tree1393_1396 1024 1536 size1391_1393 size1393_1396

theorem size1396_1397 : chunk1396.count = 512 := rfl

theorem size1397_1398 : chunk1397.count = 512 := rfl

theorem size1398_1399 : chunk1398.count = 512 := rfl

def tree1397_1399 : PackedTree := .join chunk1397 chunk1398

theorem size1397_1399 : tree1397_1399.count = 1024 := countPair chunk1397 chunk1398 512 512 size1397_1398 size1398_1399

def tree1396_1399 : PackedTree := .join chunk1396 tree1397_1399

theorem size1396_1399 : tree1396_1399.count = 1536 := countPair chunk1396 tree1397_1399 512 1024 size1396_1397 size1397_1399

theorem size1399_1400 : chunk1399.count = 512 := rfl

theorem size1400_1401 : chunk1400.count = 512 := rfl

theorem size1401_1402 : chunk1401.count = 512 := rfl

def tree1400_1402 : PackedTree := .join chunk1400 chunk1401

theorem size1400_1402 : tree1400_1402.count = 1024 := countPair chunk1400 chunk1401 512 512 size1400_1401 size1401_1402

def tree1399_1402 : PackedTree := .join chunk1399 tree1400_1402

theorem size1399_1402 : tree1399_1402.count = 1536 := countPair chunk1399 tree1400_1402 512 1024 size1399_1400 size1400_1402

def tree1396_1402 : PackedTree := .join tree1396_1399 tree1399_1402

theorem size1396_1402 : tree1396_1402.count = 3072 := countPair tree1396_1399 tree1399_1402 1536 1536 size1396_1399 size1399_1402

def tree1391_1402 : PackedTree := .join tree1391_1396 tree1396_1402

theorem size1391_1402 : tree1391_1402.count = 5632 := countPair tree1391_1396 tree1396_1402 2560 3072 size1391_1396 size1396_1402

def tree1380_1402 : PackedTree := .join tree1380_1391 tree1391_1402

theorem size1380_1402 : tree1380_1402.count = 11264 := countPair tree1380_1391 tree1391_1402 5632 5632 size1380_1391 size1391_1402

def tree1358_1402 : PackedTree := .join tree1358_1380 tree1380_1402

theorem size1358_1402 : tree1358_1402.count = 22528 := countPair tree1358_1380 tree1380_1402 11264 11264 size1358_1380 size1380_1402

def tree1315_1402 : PackedTree := .join tree1315_1358 tree1358_1402

theorem size1315_1402 : tree1315_1402.count = 44544 := countPair tree1315_1358 tree1358_1402 22016 22528 size1315_1358 size1358_1402

def tree1228_1402 : PackedTree := .join tree1228_1315 tree1315_1402

theorem size1228_1402 : tree1228_1402.count = 89088 := countPair tree1228_1315 tree1315_1402 44544 44544 size1228_1315 size1315_1402

def tree1055_1402 : PackedTree := .join tree1055_1228 tree1228_1402

theorem size1055_1402 : tree1055_1402.count = 177664 := countPair tree1055_1228 tree1228_1402 88576 89088 size1055_1228 size1228_1402

def tree0709_1402 : PackedTree := .join tree0709_1055 tree1055_1402

theorem size0709_1402 : tree0709_1402.count = 354816 := countPair tree0709_1055 tree1055_1402 177152 177664 size0709_1055 size1055_1402

def tree0016_1402 : PackedTree := .join tree0016_0709 tree0709_1402

theorem size0016_1402 : tree0016_1402.count = 709632 := countPair tree0016_0709 tree0709_1402 354816 354816 size0016_0709 size0709_1402

theorem size1402_1403 : chunk1402.count = 512 := rfl

theorem size1403_1404 : chunk1403.count = 512 := rfl

def tree1402_1404 : PackedTree := .join chunk1402 chunk1403

theorem size1402_1404 : tree1402_1404.count = 1024 := countPair chunk1402 chunk1403 512 512 size1402_1403 size1403_1404

theorem size1404_1405 : chunk1404.count = 512 := rfl

theorem size1405_1406 : chunk1405.count = 512 := rfl

theorem size1406_1407 : chunk1406.count = 512 := rfl

def tree1405_1407 : PackedTree := .join chunk1405 chunk1406

theorem size1405_1407 : tree1405_1407.count = 1024 := countPair chunk1405 chunk1406 512 512 size1405_1406 size1406_1407

def tree1404_1407 : PackedTree := .join chunk1404 tree1405_1407

theorem size1404_1407 : tree1404_1407.count = 1536 := countPair chunk1404 tree1405_1407 512 1024 size1404_1405 size1405_1407

def tree1402_1407 : PackedTree := .join tree1402_1404 tree1404_1407

theorem size1402_1407 : tree1402_1407.count = 2560 := countPair tree1402_1404 tree1404_1407 1024 1536 size1402_1404 size1404_1407

theorem size1407_1408 : chunk1407.count = 512 := rfl

theorem size1408_1409 : chunk1408.count = 512 := rfl

def tree1407_1409 : PackedTree := .join chunk1407 chunk1408

theorem size1407_1409 : tree1407_1409.count = 1024 := countPair chunk1407 chunk1408 512 512 size1407_1408 size1408_1409

theorem size1409_1410 : chunk1409.count = 512 := rfl

theorem size1410_1411 : chunk1410.count = 512 := rfl

theorem size1411_1412 : chunk1411.count = 512 := rfl

def tree1410_1412 : PackedTree := .join chunk1410 chunk1411

theorem size1410_1412 : tree1410_1412.count = 1024 := countPair chunk1410 chunk1411 512 512 size1410_1411 size1411_1412

def tree1409_1412 : PackedTree := .join chunk1409 tree1410_1412

theorem size1409_1412 : tree1409_1412.count = 1536 := countPair chunk1409 tree1410_1412 512 1024 size1409_1410 size1410_1412

def tree1407_1412 : PackedTree := .join tree1407_1409 tree1409_1412

theorem size1407_1412 : tree1407_1412.count = 2560 := countPair tree1407_1409 tree1409_1412 1024 1536 size1407_1409 size1409_1412

def tree1402_1412 : PackedTree := .join tree1402_1407 tree1407_1412

theorem size1402_1412 : tree1402_1412.count = 5120 := countPair tree1402_1407 tree1407_1412 2560 2560 size1402_1407 size1407_1412

theorem size1412_1413 : chunk1412.count = 512 := rfl

theorem size1413_1414 : chunk1413.count = 512 := rfl

def tree1412_1414 : PackedTree := .join chunk1412 chunk1413

theorem size1412_1414 : tree1412_1414.count = 1024 := countPair chunk1412 chunk1413 512 512 size1412_1413 size1413_1414

theorem size1414_1415 : chunk1414.count = 512 := rfl

theorem size1415_1416 : chunk1415.count = 512 := rfl

theorem size1416_1417 : chunk1416.count = 512 := rfl

def tree1415_1417 : PackedTree := .join chunk1415 chunk1416

theorem size1415_1417 : tree1415_1417.count = 1024 := countPair chunk1415 chunk1416 512 512 size1415_1416 size1416_1417

def tree1414_1417 : PackedTree := .join chunk1414 tree1415_1417

theorem size1414_1417 : tree1414_1417.count = 1536 := countPair chunk1414 tree1415_1417 512 1024 size1414_1415 size1415_1417

def tree1412_1417 : PackedTree := .join tree1412_1414 tree1414_1417

theorem size1412_1417 : tree1412_1417.count = 2560 := countPair tree1412_1414 tree1414_1417 1024 1536 size1412_1414 size1414_1417

theorem size1417_1418 : chunk1417.count = 512 := rfl

theorem size1418_1419 : chunk1418.count = 512 := rfl

theorem size1419_1420 : chunk1419.count = 512 := rfl

def tree1418_1420 : PackedTree := .join chunk1418 chunk1419

theorem size1418_1420 : tree1418_1420.count = 1024 := countPair chunk1418 chunk1419 512 512 size1418_1419 size1419_1420

def tree1417_1420 : PackedTree := .join chunk1417 tree1418_1420

theorem size1417_1420 : tree1417_1420.count = 1536 := countPair chunk1417 tree1418_1420 512 1024 size1417_1418 size1418_1420

theorem size1420_1421 : chunk1420.count = 512 := rfl

theorem size1421_1422 : chunk1421.count = 512 := rfl

theorem size1422_1423 : chunk1422.count = 512 := rfl

def tree1421_1423 : PackedTree := .join chunk1421 chunk1422

theorem size1421_1423 : tree1421_1423.count = 1024 := countPair chunk1421 chunk1422 512 512 size1421_1422 size1422_1423

def tree1420_1423 : PackedTree := .join chunk1420 tree1421_1423

theorem size1420_1423 : tree1420_1423.count = 1536 := countPair chunk1420 tree1421_1423 512 1024 size1420_1421 size1421_1423

def tree1417_1423 : PackedTree := .join tree1417_1420 tree1420_1423

theorem size1417_1423 : tree1417_1423.count = 3072 := countPair tree1417_1420 tree1420_1423 1536 1536 size1417_1420 size1420_1423

def tree1412_1423 : PackedTree := .join tree1412_1417 tree1417_1423

theorem size1412_1423 : tree1412_1423.count = 5632 := countPair tree1412_1417 tree1417_1423 2560 3072 size1412_1417 size1417_1423

def tree1402_1423 : PackedTree := .join tree1402_1412 tree1412_1423

theorem size1402_1423 : tree1402_1423.count = 10752 := countPair tree1402_1412 tree1412_1423 5120 5632 size1402_1412 size1412_1423

theorem size1423_1424 : chunk1423.count = 512 := rfl

theorem size1424_1425 : chunk1424.count = 512 := rfl

def tree1423_1425 : PackedTree := .join chunk1423 chunk1424

theorem size1423_1425 : tree1423_1425.count = 1024 := countPair chunk1423 chunk1424 512 512 size1423_1424 size1424_1425

theorem size1425_1426 : chunk1425.count = 512 := rfl

theorem size1426_1427 : chunk1426.count = 512 := rfl

theorem size1427_1428 : chunk1427.count = 512 := rfl

def tree1426_1428 : PackedTree := .join chunk1426 chunk1427

theorem size1426_1428 : tree1426_1428.count = 1024 := countPair chunk1426 chunk1427 512 512 size1426_1427 size1427_1428

def tree1425_1428 : PackedTree := .join chunk1425 tree1426_1428

theorem size1425_1428 : tree1425_1428.count = 1536 := countPair chunk1425 tree1426_1428 512 1024 size1425_1426 size1426_1428

def tree1423_1428 : PackedTree := .join tree1423_1425 tree1425_1428

theorem size1423_1428 : tree1423_1428.count = 2560 := countPair tree1423_1425 tree1425_1428 1024 1536 size1423_1425 size1425_1428

theorem size1428_1429 : chunk1428.count = 512 := rfl

theorem size1429_1430 : chunk1429.count = 512 := rfl

theorem size1430_1431 : chunk1430.count = 512 := rfl

def tree1429_1431 : PackedTree := .join chunk1429 chunk1430

theorem size1429_1431 : tree1429_1431.count = 1024 := countPair chunk1429 chunk1430 512 512 size1429_1430 size1430_1431

def tree1428_1431 : PackedTree := .join chunk1428 tree1429_1431

theorem size1428_1431 : tree1428_1431.count = 1536 := countPair chunk1428 tree1429_1431 512 1024 size1428_1429 size1429_1431

theorem size1431_1432 : chunk1431.count = 512 := rfl

theorem size1432_1433 : chunk1432.count = 512 := rfl

theorem size1433_1434 : chunk1433.count = 512 := rfl

def tree1432_1434 : PackedTree := .join chunk1432 chunk1433

theorem size1432_1434 : tree1432_1434.count = 1024 := countPair chunk1432 chunk1433 512 512 size1432_1433 size1433_1434

def tree1431_1434 : PackedTree := .join chunk1431 tree1432_1434

theorem size1431_1434 : tree1431_1434.count = 1536 := countPair chunk1431 tree1432_1434 512 1024 size1431_1432 size1432_1434

def tree1428_1434 : PackedTree := .join tree1428_1431 tree1431_1434

theorem size1428_1434 : tree1428_1434.count = 3072 := countPair tree1428_1431 tree1431_1434 1536 1536 size1428_1431 size1431_1434

def tree1423_1434 : PackedTree := .join tree1423_1428 tree1428_1434

theorem size1423_1434 : tree1423_1434.count = 5632 := countPair tree1423_1428 tree1428_1434 2560 3072 size1423_1428 size1428_1434

theorem size1434_1435 : chunk1434.count = 512 := rfl

theorem size1435_1436 : chunk1435.count = 512 := rfl

def tree1434_1436 : PackedTree := .join chunk1434 chunk1435

theorem size1434_1436 : tree1434_1436.count = 1024 := countPair chunk1434 chunk1435 512 512 size1434_1435 size1435_1436

theorem size1436_1437 : chunk1436.count = 512 := rfl

theorem size1437_1438 : chunk1437.count = 512 := rfl

theorem size1438_1439 : chunk1438.count = 512 := rfl

def tree1437_1439 : PackedTree := .join chunk1437 chunk1438

theorem size1437_1439 : tree1437_1439.count = 1024 := countPair chunk1437 chunk1438 512 512 size1437_1438 size1438_1439

def tree1436_1439 : PackedTree := .join chunk1436 tree1437_1439

theorem size1436_1439 : tree1436_1439.count = 1536 := countPair chunk1436 tree1437_1439 512 1024 size1436_1437 size1437_1439

def tree1434_1439 : PackedTree := .join tree1434_1436 tree1436_1439

theorem size1434_1439 : tree1434_1439.count = 2560 := countPair tree1434_1436 tree1436_1439 1024 1536 size1434_1436 size1436_1439

theorem size1439_1440 : chunk1439.count = 512 := rfl

theorem size1440_1441 : chunk1440.count = 512 := rfl

theorem size1441_1442 : chunk1441.count = 512 := rfl

def tree1440_1442 : PackedTree := .join chunk1440 chunk1441

theorem size1440_1442 : tree1440_1442.count = 1024 := countPair chunk1440 chunk1441 512 512 size1440_1441 size1441_1442

def tree1439_1442 : PackedTree := .join chunk1439 tree1440_1442

theorem size1439_1442 : tree1439_1442.count = 1536 := countPair chunk1439 tree1440_1442 512 1024 size1439_1440 size1440_1442

theorem size1442_1443 : chunk1442.count = 512 := rfl

theorem size1443_1444 : chunk1443.count = 512 := rfl

theorem size1444_1445 : chunk1444.count = 512 := rfl

def tree1443_1445 : PackedTree := .join chunk1443 chunk1444

theorem size1443_1445 : tree1443_1445.count = 1024 := countPair chunk1443 chunk1444 512 512 size1443_1444 size1444_1445

def tree1442_1445 : PackedTree := .join chunk1442 tree1443_1445

theorem size1442_1445 : tree1442_1445.count = 1536 := countPair chunk1442 tree1443_1445 512 1024 size1442_1443 size1443_1445

def tree1439_1445 : PackedTree := .join tree1439_1442 tree1442_1445

theorem size1439_1445 : tree1439_1445.count = 3072 := countPair tree1439_1442 tree1442_1445 1536 1536 size1439_1442 size1442_1445

def tree1434_1445 : PackedTree := .join tree1434_1439 tree1439_1445

theorem size1434_1445 : tree1434_1445.count = 5632 := countPair tree1434_1439 tree1439_1445 2560 3072 size1434_1439 size1439_1445

def tree1423_1445 : PackedTree := .join tree1423_1434 tree1434_1445

theorem size1423_1445 : tree1423_1445.count = 11264 := countPair tree1423_1434 tree1434_1445 5632 5632 size1423_1434 size1434_1445

def tree1402_1445 : PackedTree := .join tree1402_1423 tree1423_1445

theorem size1402_1445 : tree1402_1445.count = 22016 := countPair tree1402_1423 tree1423_1445 10752 11264 size1402_1423 size1423_1445

theorem size1445_1446 : chunk1445.count = 512 := rfl

theorem size1446_1447 : chunk1446.count = 512 := rfl

def tree1445_1447 : PackedTree := .join chunk1445 chunk1446

theorem size1445_1447 : tree1445_1447.count = 1024 := countPair chunk1445 chunk1446 512 512 size1445_1446 size1446_1447

theorem size1447_1448 : chunk1447.count = 512 := rfl

theorem size1448_1449 : chunk1448.count = 512 := rfl

theorem size1449_1450 : chunk1449.count = 512 := rfl

def tree1448_1450 : PackedTree := .join chunk1448 chunk1449

theorem size1448_1450 : tree1448_1450.count = 1024 := countPair chunk1448 chunk1449 512 512 size1448_1449 size1449_1450

def tree1447_1450 : PackedTree := .join chunk1447 tree1448_1450

theorem size1447_1450 : tree1447_1450.count = 1536 := countPair chunk1447 tree1448_1450 512 1024 size1447_1448 size1448_1450

def tree1445_1450 : PackedTree := .join tree1445_1447 tree1447_1450

theorem size1445_1450 : tree1445_1450.count = 2560 := countPair tree1445_1447 tree1447_1450 1024 1536 size1445_1447 size1447_1450

theorem size1450_1451 : chunk1450.count = 512 := rfl

theorem size1451_1452 : chunk1451.count = 512 := rfl

def tree1450_1452 : PackedTree := .join chunk1450 chunk1451

theorem size1450_1452 : tree1450_1452.count = 1024 := countPair chunk1450 chunk1451 512 512 size1450_1451 size1451_1452

theorem size1452_1453 : chunk1452.count = 512 := rfl

theorem size1453_1454 : chunk1453.count = 512 := rfl

theorem size1454_1455 : chunk1454.count = 512 := rfl

def tree1453_1455 : PackedTree := .join chunk1453 chunk1454

theorem size1453_1455 : tree1453_1455.count = 1024 := countPair chunk1453 chunk1454 512 512 size1453_1454 size1454_1455

def tree1452_1455 : PackedTree := .join chunk1452 tree1453_1455

theorem size1452_1455 : tree1452_1455.count = 1536 := countPair chunk1452 tree1453_1455 512 1024 size1452_1453 size1453_1455

def tree1450_1455 : PackedTree := .join tree1450_1452 tree1452_1455

theorem size1450_1455 : tree1450_1455.count = 2560 := countPair tree1450_1452 tree1452_1455 1024 1536 size1450_1452 size1452_1455

def tree1445_1455 : PackedTree := .join tree1445_1450 tree1450_1455

theorem size1445_1455 : tree1445_1455.count = 5120 := countPair tree1445_1450 tree1450_1455 2560 2560 size1445_1450 size1450_1455

theorem size1455_1456 : chunk1455.count = 512 := rfl

theorem size1456_1457 : chunk1456.count = 512 := rfl

def tree1455_1457 : PackedTree := .join chunk1455 chunk1456

theorem size1455_1457 : tree1455_1457.count = 1024 := countPair chunk1455 chunk1456 512 512 size1455_1456 size1456_1457

theorem size1457_1458 : chunk1457.count = 512 := rfl

theorem size1458_1459 : chunk1458.count = 512 := rfl

theorem size1459_1460 : chunk1459.count = 512 := rfl

def tree1458_1460 : PackedTree := .join chunk1458 chunk1459

theorem size1458_1460 : tree1458_1460.count = 1024 := countPair chunk1458 chunk1459 512 512 size1458_1459 size1459_1460

def tree1457_1460 : PackedTree := .join chunk1457 tree1458_1460

theorem size1457_1460 : tree1457_1460.count = 1536 := countPair chunk1457 tree1458_1460 512 1024 size1457_1458 size1458_1460

def tree1455_1460 : PackedTree := .join tree1455_1457 tree1457_1460

theorem size1455_1460 : tree1455_1460.count = 2560 := countPair tree1455_1457 tree1457_1460 1024 1536 size1455_1457 size1457_1460

theorem size1460_1461 : chunk1460.count = 512 := rfl

theorem size1461_1462 : chunk1461.count = 512 := rfl

theorem size1462_1463 : chunk1462.count = 512 := rfl

def tree1461_1463 : PackedTree := .join chunk1461 chunk1462

theorem size1461_1463 : tree1461_1463.count = 1024 := countPair chunk1461 chunk1462 512 512 size1461_1462 size1462_1463

def tree1460_1463 : PackedTree := .join chunk1460 tree1461_1463

theorem size1460_1463 : tree1460_1463.count = 1536 := countPair chunk1460 tree1461_1463 512 1024 size1460_1461 size1461_1463

theorem size1463_1464 : chunk1463.count = 512 := rfl

theorem size1464_1465 : chunk1464.count = 512 := rfl

theorem size1465_1466 : chunk1465.count = 512 := rfl

def tree1464_1466 : PackedTree := .join chunk1464 chunk1465

theorem size1464_1466 : tree1464_1466.count = 1024 := countPair chunk1464 chunk1465 512 512 size1464_1465 size1465_1466

def tree1463_1466 : PackedTree := .join chunk1463 tree1464_1466

theorem size1463_1466 : tree1463_1466.count = 1536 := countPair chunk1463 tree1464_1466 512 1024 size1463_1464 size1464_1466

def tree1460_1466 : PackedTree := .join tree1460_1463 tree1463_1466

theorem size1460_1466 : tree1460_1466.count = 3072 := countPair tree1460_1463 tree1463_1466 1536 1536 size1460_1463 size1463_1466

def tree1455_1466 : PackedTree := .join tree1455_1460 tree1460_1466

theorem size1455_1466 : tree1455_1466.count = 5632 := countPair tree1455_1460 tree1460_1466 2560 3072 size1455_1460 size1460_1466

def tree1445_1466 : PackedTree := .join tree1445_1455 tree1455_1466

theorem size1445_1466 : tree1445_1466.count = 10752 := countPair tree1445_1455 tree1455_1466 5120 5632 size1445_1455 size1455_1466

theorem size1466_1467 : chunk1466.count = 512 := rfl

theorem size1467_1468 : chunk1467.count = 512 := rfl

def tree1466_1468 : PackedTree := .join chunk1466 chunk1467

theorem size1466_1468 : tree1466_1468.count = 1024 := countPair chunk1466 chunk1467 512 512 size1466_1467 size1467_1468

theorem size1468_1469 : chunk1468.count = 512 := rfl

theorem size1469_1470 : chunk1469.count = 512 := rfl

theorem size1470_1471 : chunk1470.count = 512 := rfl

def tree1469_1471 : PackedTree := .join chunk1469 chunk1470

theorem size1469_1471 : tree1469_1471.count = 1024 := countPair chunk1469 chunk1470 512 512 size1469_1470 size1470_1471

def tree1468_1471 : PackedTree := .join chunk1468 tree1469_1471

theorem size1468_1471 : tree1468_1471.count = 1536 := countPair chunk1468 tree1469_1471 512 1024 size1468_1469 size1469_1471

def tree1466_1471 : PackedTree := .join tree1466_1468 tree1468_1471

theorem size1466_1471 : tree1466_1471.count = 2560 := countPair tree1466_1468 tree1468_1471 1024 1536 size1466_1468 size1468_1471

theorem size1471_1472 : chunk1471.count = 512 := rfl

theorem size1472_1473 : chunk1472.count = 512 := rfl

theorem size1473_1474 : chunk1473.count = 512 := rfl

def tree1472_1474 : PackedTree := .join chunk1472 chunk1473

theorem size1472_1474 : tree1472_1474.count = 1024 := countPair chunk1472 chunk1473 512 512 size1472_1473 size1473_1474

def tree1471_1474 : PackedTree := .join chunk1471 tree1472_1474

theorem size1471_1474 : tree1471_1474.count = 1536 := countPair chunk1471 tree1472_1474 512 1024 size1471_1472 size1472_1474

theorem size1474_1475 : chunk1474.count = 512 := rfl

theorem size1475_1476 : chunk1475.count = 512 := rfl

theorem size1476_1477 : chunk1476.count = 512 := rfl

def tree1475_1477 : PackedTree := .join chunk1475 chunk1476

theorem size1475_1477 : tree1475_1477.count = 1024 := countPair chunk1475 chunk1476 512 512 size1475_1476 size1476_1477

def tree1474_1477 : PackedTree := .join chunk1474 tree1475_1477

theorem size1474_1477 : tree1474_1477.count = 1536 := countPair chunk1474 tree1475_1477 512 1024 size1474_1475 size1475_1477

def tree1471_1477 : PackedTree := .join tree1471_1474 tree1474_1477

theorem size1471_1477 : tree1471_1477.count = 3072 := countPair tree1471_1474 tree1474_1477 1536 1536 size1471_1474 size1474_1477

def tree1466_1477 : PackedTree := .join tree1466_1471 tree1471_1477

theorem size1466_1477 : tree1466_1477.count = 5632 := countPair tree1466_1471 tree1471_1477 2560 3072 size1466_1471 size1471_1477

theorem size1477_1478 : chunk1477.count = 512 := rfl

theorem size1478_1479 : chunk1478.count = 512 := rfl

def tree1477_1479 : PackedTree := .join chunk1477 chunk1478

theorem size1477_1479 : tree1477_1479.count = 1024 := countPair chunk1477 chunk1478 512 512 size1477_1478 size1478_1479

theorem size1479_1480 : chunk1479.count = 512 := rfl

theorem size1480_1481 : chunk1480.count = 512 := rfl

theorem size1481_1482 : chunk1481.count = 512 := rfl

def tree1480_1482 : PackedTree := .join chunk1480 chunk1481

theorem size1480_1482 : tree1480_1482.count = 1024 := countPair chunk1480 chunk1481 512 512 size1480_1481 size1481_1482

def tree1479_1482 : PackedTree := .join chunk1479 tree1480_1482

theorem size1479_1482 : tree1479_1482.count = 1536 := countPair chunk1479 tree1480_1482 512 1024 size1479_1480 size1480_1482

def tree1477_1482 : PackedTree := .join tree1477_1479 tree1479_1482

theorem size1477_1482 : tree1477_1482.count = 2560 := countPair tree1477_1479 tree1479_1482 1024 1536 size1477_1479 size1479_1482

theorem size1482_1483 : chunk1482.count = 512 := rfl

theorem size1483_1484 : chunk1483.count = 512 := rfl

theorem size1484_1485 : chunk1484.count = 512 := rfl

def tree1483_1485 : PackedTree := .join chunk1483 chunk1484

theorem size1483_1485 : tree1483_1485.count = 1024 := countPair chunk1483 chunk1484 512 512 size1483_1484 size1484_1485

def tree1482_1485 : PackedTree := .join chunk1482 tree1483_1485

theorem size1482_1485 : tree1482_1485.count = 1536 := countPair chunk1482 tree1483_1485 512 1024 size1482_1483 size1483_1485

theorem size1485_1486 : chunk1485.count = 512 := rfl

theorem size1486_1487 : chunk1486.count = 512 := rfl

theorem size1487_1488 : chunk1487.count = 512 := rfl

def tree1486_1488 : PackedTree := .join chunk1486 chunk1487

theorem size1486_1488 : tree1486_1488.count = 1024 := countPair chunk1486 chunk1487 512 512 size1486_1487 size1487_1488

def tree1485_1488 : PackedTree := .join chunk1485 tree1486_1488

theorem size1485_1488 : tree1485_1488.count = 1536 := countPair chunk1485 tree1486_1488 512 1024 size1485_1486 size1486_1488

def tree1482_1488 : PackedTree := .join tree1482_1485 tree1485_1488

theorem size1482_1488 : tree1482_1488.count = 3072 := countPair tree1482_1485 tree1485_1488 1536 1536 size1482_1485 size1485_1488

def tree1477_1488 : PackedTree := .join tree1477_1482 tree1482_1488

theorem size1477_1488 : tree1477_1488.count = 5632 := countPair tree1477_1482 tree1482_1488 2560 3072 size1477_1482 size1482_1488

def tree1466_1488 : PackedTree := .join tree1466_1477 tree1477_1488

theorem size1466_1488 : tree1466_1488.count = 11264 := countPair tree1466_1477 tree1477_1488 5632 5632 size1466_1477 size1477_1488

def tree1445_1488 : PackedTree := .join tree1445_1466 tree1466_1488

theorem size1445_1488 : tree1445_1488.count = 22016 := countPair tree1445_1466 tree1466_1488 10752 11264 size1445_1466 size1466_1488

def tree1402_1488 : PackedTree := .join tree1402_1445 tree1445_1488

theorem size1402_1488 : tree1402_1488.count = 44032 := countPair tree1402_1445 tree1445_1488 22016 22016 size1402_1445 size1445_1488

theorem size1488_1489 : chunk1488.count = 512 := rfl

theorem size1489_1490 : chunk1489.count = 512 := rfl

def tree1488_1490 : PackedTree := .join chunk1488 chunk1489

theorem size1488_1490 : tree1488_1490.count = 1024 := countPair chunk1488 chunk1489 512 512 size1488_1489 size1489_1490

theorem size1490_1491 : chunk1490.count = 512 := rfl

theorem size1491_1492 : chunk1491.count = 512 := rfl

theorem size1492_1493 : chunk1492.count = 512 := rfl

def tree1491_1493 : PackedTree := .join chunk1491 chunk1492

theorem size1491_1493 : tree1491_1493.count = 1024 := countPair chunk1491 chunk1492 512 512 size1491_1492 size1492_1493

def tree1490_1493 : PackedTree := .join chunk1490 tree1491_1493

theorem size1490_1493 : tree1490_1493.count = 1536 := countPair chunk1490 tree1491_1493 512 1024 size1490_1491 size1491_1493

def tree1488_1493 : PackedTree := .join tree1488_1490 tree1490_1493

theorem size1488_1493 : tree1488_1493.count = 2560 := countPair tree1488_1490 tree1490_1493 1024 1536 size1488_1490 size1490_1493

theorem size1493_1494 : chunk1493.count = 512 := rfl

theorem size1494_1495 : chunk1494.count = 512 := rfl

def tree1493_1495 : PackedTree := .join chunk1493 chunk1494

theorem size1493_1495 : tree1493_1495.count = 1024 := countPair chunk1493 chunk1494 512 512 size1493_1494 size1494_1495

theorem size1495_1496 : chunk1495.count = 512 := rfl

theorem size1496_1497 : chunk1496.count = 512 := rfl

theorem size1497_1498 : chunk1497.count = 512 := rfl

def tree1496_1498 : PackedTree := .join chunk1496 chunk1497

theorem size1496_1498 : tree1496_1498.count = 1024 := countPair chunk1496 chunk1497 512 512 size1496_1497 size1497_1498

def tree1495_1498 : PackedTree := .join chunk1495 tree1496_1498

theorem size1495_1498 : tree1495_1498.count = 1536 := countPair chunk1495 tree1496_1498 512 1024 size1495_1496 size1496_1498

def tree1493_1498 : PackedTree := .join tree1493_1495 tree1495_1498

theorem size1493_1498 : tree1493_1498.count = 2560 := countPair tree1493_1495 tree1495_1498 1024 1536 size1493_1495 size1495_1498

def tree1488_1498 : PackedTree := .join tree1488_1493 tree1493_1498

theorem size1488_1498 : tree1488_1498.count = 5120 := countPair tree1488_1493 tree1493_1498 2560 2560 size1488_1493 size1493_1498

theorem size1498_1499 : chunk1498.count = 512 := rfl

theorem size1499_1500 : chunk1499.count = 512 := rfl

def tree1498_1500 : PackedTree := .join chunk1498 chunk1499

theorem size1498_1500 : tree1498_1500.count = 1024 := countPair chunk1498 chunk1499 512 512 size1498_1499 size1499_1500

theorem size1500_1501 : chunk1500.count = 512 := rfl

theorem size1501_1502 : chunk1501.count = 512 := rfl

theorem size1502_1503 : chunk1502.count = 512 := rfl

def tree1501_1503 : PackedTree := .join chunk1501 chunk1502

theorem size1501_1503 : tree1501_1503.count = 1024 := countPair chunk1501 chunk1502 512 512 size1501_1502 size1502_1503

def tree1500_1503 : PackedTree := .join chunk1500 tree1501_1503

theorem size1500_1503 : tree1500_1503.count = 1536 := countPair chunk1500 tree1501_1503 512 1024 size1500_1501 size1501_1503

def tree1498_1503 : PackedTree := .join tree1498_1500 tree1500_1503

theorem size1498_1503 : tree1498_1503.count = 2560 := countPair tree1498_1500 tree1500_1503 1024 1536 size1498_1500 size1500_1503

theorem size1503_1504 : chunk1503.count = 512 := rfl

theorem size1504_1505 : chunk1504.count = 512 := rfl

theorem size1505_1506 : chunk1505.count = 512 := rfl

end ZiminF37.Lower
