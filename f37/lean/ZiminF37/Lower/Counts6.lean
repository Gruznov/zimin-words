import ZiminF37.Lower.Counts5

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem size2996_3005 : tree2996_3005.count = 4608 := countPair tree2996_3000 tree3000_3005 2048 2560 size2996_3000 size3000_3005

theorem size3005_3006 : chunk3005.count = 512 := rfl

theorem size3006_3007 : chunk3006.count = 512 := rfl

def tree3005_3007 : PackedTree := .join chunk3005 chunk3006

theorem size3005_3007 : tree3005_3007.count = 1024 := countPair chunk3005 chunk3006 512 512 size3005_3006 size3006_3007

theorem size3007_3008 : chunk3007.count = 512 := rfl

theorem size3008_3009 : chunk3008.count = 512 := rfl

theorem size3009_3010 : chunk3009.count = 512 := rfl

def tree3008_3010 : PackedTree := .join chunk3008 chunk3009

theorem size3008_3010 : tree3008_3010.count = 1024 := countPair chunk3008 chunk3009 512 512 size3008_3009 size3009_3010

def tree3007_3010 : PackedTree := .join chunk3007 tree3008_3010

theorem size3007_3010 : tree3007_3010.count = 1536 := countPair chunk3007 tree3008_3010 512 1024 size3007_3008 size3008_3010

def tree3005_3010 : PackedTree := .join tree3005_3007 tree3007_3010

theorem size3005_3010 : tree3005_3010.count = 2560 := countPair tree3005_3007 tree3007_3010 1024 1536 size3005_3007 size3007_3010

theorem size3010_3011 : chunk3010.count = 512 := rfl

theorem size3011_3012 : chunk3011.count = 512 := rfl

def tree3010_3012 : PackedTree := .join chunk3010 chunk3011

theorem size3010_3012 : tree3010_3012.count = 1024 := countPair chunk3010 chunk3011 512 512 size3010_3011 size3011_3012

theorem size3012_3013 : chunk3012.count = 512 := rfl

theorem size3013_3014 : chunk3013.count = 512 := rfl

theorem size3014_3015 : chunk3014.count = 512 := rfl

def tree3013_3015 : PackedTree := .join chunk3013 chunk3014

theorem size3013_3015 : tree3013_3015.count = 1024 := countPair chunk3013 chunk3014 512 512 size3013_3014 size3014_3015

def tree3012_3015 : PackedTree := .join chunk3012 tree3013_3015

theorem size3012_3015 : tree3012_3015.count = 1536 := countPair chunk3012 tree3013_3015 512 1024 size3012_3013 size3013_3015

def tree3010_3015 : PackedTree := .join tree3010_3012 tree3012_3015

theorem size3010_3015 : tree3010_3015.count = 2560 := countPair tree3010_3012 tree3012_3015 1024 1536 size3010_3012 size3012_3015

def tree3005_3015 : PackedTree := .join tree3005_3010 tree3010_3015

theorem size3005_3015 : tree3005_3015.count = 5120 := countPair tree3005_3010 tree3010_3015 2560 2560 size3005_3010 size3010_3015

def tree2996_3015 : PackedTree := .join tree2996_3005 tree3005_3015

theorem size2996_3015 : tree2996_3015.count = 9728 := countPair tree2996_3005 tree3005_3015 4608 5120 size2996_3005 size3005_3015

def tree2977_3015 : PackedTree := .join tree2977_2996 tree2996_3015

theorem size2977_3015 : tree2977_3015.count = 19456 := countPair tree2977_2996 tree2996_3015 9728 9728 size2977_2996 size2996_3015

def tree2940_3015 : PackedTree := .join tree2940_2977 tree2977_3015

theorem size2940_3015 : tree2940_3015.count = 38400 := countPair tree2940_2977 tree2977_3015 18944 19456 size2940_2977 size2977_3015

theorem size3015_3016 : chunk3015.count = 512 := rfl

theorem size3016_3017 : chunk3016.count = 512 := rfl

def tree3015_3017 : PackedTree := .join chunk3015 chunk3016

theorem size3015_3017 : tree3015_3017.count = 1024 := countPair chunk3015 chunk3016 512 512 size3015_3016 size3016_3017

theorem size3017_3018 : chunk3017.count = 512 := rfl

theorem size3018_3019 : chunk3018.count = 512 := rfl

def tree3017_3019 : PackedTree := .join chunk3017 chunk3018

theorem size3017_3019 : tree3017_3019.count = 1024 := countPair chunk3017 chunk3018 512 512 size3017_3018 size3018_3019

def tree3015_3019 : PackedTree := .join tree3015_3017 tree3017_3019

theorem size3015_3019 : tree3015_3019.count = 2048 := countPair tree3015_3017 tree3017_3019 1024 1024 size3015_3017 size3017_3019

theorem size3019_3020 : chunk3019.count = 512 := rfl

theorem size3020_3021 : chunk3020.count = 512 := rfl

def tree3019_3021 : PackedTree := .join chunk3019 chunk3020

theorem size3019_3021 : tree3019_3021.count = 1024 := countPair chunk3019 chunk3020 512 512 size3019_3020 size3020_3021

theorem size3021_3022 : chunk3021.count = 512 := rfl

theorem size3022_3023 : chunk3022.count = 512 := rfl

theorem size3023_3024 : chunk3023.count = 512 := rfl

def tree3022_3024 : PackedTree := .join chunk3022 chunk3023

theorem size3022_3024 : tree3022_3024.count = 1024 := countPair chunk3022 chunk3023 512 512 size3022_3023 size3023_3024

def tree3021_3024 : PackedTree := .join chunk3021 tree3022_3024

theorem size3021_3024 : tree3021_3024.count = 1536 := countPair chunk3021 tree3022_3024 512 1024 size3021_3022 size3022_3024

def tree3019_3024 : PackedTree := .join tree3019_3021 tree3021_3024

theorem size3019_3024 : tree3019_3024.count = 2560 := countPair tree3019_3021 tree3021_3024 1024 1536 size3019_3021 size3021_3024

def tree3015_3024 : PackedTree := .join tree3015_3019 tree3019_3024

theorem size3015_3024 : tree3015_3024.count = 4608 := countPair tree3015_3019 tree3019_3024 2048 2560 size3015_3019 size3019_3024

theorem size3024_3025 : chunk3024.count = 512 := rfl

theorem size3025_3026 : chunk3025.count = 512 := rfl

def tree3024_3026 : PackedTree := .join chunk3024 chunk3025

theorem size3024_3026 : tree3024_3026.count = 1024 := countPair chunk3024 chunk3025 512 512 size3024_3025 size3025_3026

theorem size3026_3027 : chunk3026.count = 512 := rfl

theorem size3027_3028 : chunk3027.count = 512 := rfl

def tree3026_3028 : PackedTree := .join chunk3026 chunk3027

theorem size3026_3028 : tree3026_3028.count = 1024 := countPair chunk3026 chunk3027 512 512 size3026_3027 size3027_3028

def tree3024_3028 : PackedTree := .join tree3024_3026 tree3026_3028

theorem size3024_3028 : tree3024_3028.count = 2048 := countPair tree3024_3026 tree3026_3028 1024 1024 size3024_3026 size3026_3028

theorem size3028_3029 : chunk3028.count = 512 := rfl

theorem size3029_3030 : chunk3029.count = 512 := rfl

def tree3028_3030 : PackedTree := .join chunk3028 chunk3029

theorem size3028_3030 : tree3028_3030.count = 1024 := countPair chunk3028 chunk3029 512 512 size3028_3029 size3029_3030

theorem size3030_3031 : chunk3030.count = 512 := rfl

theorem size3031_3032 : chunk3031.count = 512 := rfl

theorem size3032_3033 : chunk3032.count = 512 := rfl

def tree3031_3033 : PackedTree := .join chunk3031 chunk3032

theorem size3031_3033 : tree3031_3033.count = 1024 := countPair chunk3031 chunk3032 512 512 size3031_3032 size3032_3033

def tree3030_3033 : PackedTree := .join chunk3030 tree3031_3033

theorem size3030_3033 : tree3030_3033.count = 1536 := countPair chunk3030 tree3031_3033 512 1024 size3030_3031 size3031_3033

def tree3028_3033 : PackedTree := .join tree3028_3030 tree3030_3033

theorem size3028_3033 : tree3028_3033.count = 2560 := countPair tree3028_3030 tree3030_3033 1024 1536 size3028_3030 size3030_3033

def tree3024_3033 : PackedTree := .join tree3024_3028 tree3028_3033

theorem size3024_3033 : tree3024_3033.count = 4608 := countPair tree3024_3028 tree3028_3033 2048 2560 size3024_3028 size3028_3033

def tree3015_3033 : PackedTree := .join tree3015_3024 tree3024_3033

theorem size3015_3033 : tree3015_3033.count = 9216 := countPair tree3015_3024 tree3024_3033 4608 4608 size3015_3024 size3024_3033

theorem size3033_3034 : chunk3033.count = 512 := rfl

theorem size3034_3035 : chunk3034.count = 512 := rfl

def tree3033_3035 : PackedTree := .join chunk3033 chunk3034

theorem size3033_3035 : tree3033_3035.count = 1024 := countPair chunk3033 chunk3034 512 512 size3033_3034 size3034_3035

theorem size3035_3036 : chunk3035.count = 512 := rfl

theorem size3036_3037 : chunk3036.count = 512 := rfl

def tree3035_3037 : PackedTree := .join chunk3035 chunk3036

theorem size3035_3037 : tree3035_3037.count = 1024 := countPair chunk3035 chunk3036 512 512 size3035_3036 size3036_3037

def tree3033_3037 : PackedTree := .join tree3033_3035 tree3035_3037

theorem size3033_3037 : tree3033_3037.count = 2048 := countPair tree3033_3035 tree3035_3037 1024 1024 size3033_3035 size3035_3037

theorem size3037_3038 : chunk3037.count = 512 := rfl

theorem size3038_3039 : chunk3038.count = 512 := rfl

def tree3037_3039 : PackedTree := .join chunk3037 chunk3038

theorem size3037_3039 : tree3037_3039.count = 1024 := countPair chunk3037 chunk3038 512 512 size3037_3038 size3038_3039

theorem size3039_3040 : chunk3039.count = 512 := rfl

theorem size3040_3041 : chunk3040.count = 512 := rfl

theorem size3041_3042 : chunk3041.count = 512 := rfl

def tree3040_3042 : PackedTree := .join chunk3040 chunk3041

theorem size3040_3042 : tree3040_3042.count = 1024 := countPair chunk3040 chunk3041 512 512 size3040_3041 size3041_3042

def tree3039_3042 : PackedTree := .join chunk3039 tree3040_3042

theorem size3039_3042 : tree3039_3042.count = 1536 := countPair chunk3039 tree3040_3042 512 1024 size3039_3040 size3040_3042

def tree3037_3042 : PackedTree := .join tree3037_3039 tree3039_3042

theorem size3037_3042 : tree3037_3042.count = 2560 := countPair tree3037_3039 tree3039_3042 1024 1536 size3037_3039 size3039_3042

def tree3033_3042 : PackedTree := .join tree3033_3037 tree3037_3042

theorem size3033_3042 : tree3033_3042.count = 4608 := countPair tree3033_3037 tree3037_3042 2048 2560 size3033_3037 size3037_3042

theorem size3042_3043 : chunk3042.count = 512 := rfl

theorem size3043_3044 : chunk3043.count = 512 := rfl

def tree3042_3044 : PackedTree := .join chunk3042 chunk3043

theorem size3042_3044 : tree3042_3044.count = 1024 := countPair chunk3042 chunk3043 512 512 size3042_3043 size3043_3044

theorem size3044_3045 : chunk3044.count = 512 := rfl

theorem size3045_3046 : chunk3045.count = 512 := rfl

theorem size3046_3047 : chunk3046.count = 512 := rfl

def tree3045_3047 : PackedTree := .join chunk3045 chunk3046

theorem size3045_3047 : tree3045_3047.count = 1024 := countPair chunk3045 chunk3046 512 512 size3045_3046 size3046_3047

def tree3044_3047 : PackedTree := .join chunk3044 tree3045_3047

theorem size3044_3047 : tree3044_3047.count = 1536 := countPair chunk3044 tree3045_3047 512 1024 size3044_3045 size3045_3047

def tree3042_3047 : PackedTree := .join tree3042_3044 tree3044_3047

theorem size3042_3047 : tree3042_3047.count = 2560 := countPair tree3042_3044 tree3044_3047 1024 1536 size3042_3044 size3044_3047

theorem size3047_3048 : chunk3047.count = 512 := rfl

theorem size3048_3049 : chunk3048.count = 512 := rfl

def tree3047_3049 : PackedTree := .join chunk3047 chunk3048

theorem size3047_3049 : tree3047_3049.count = 1024 := countPair chunk3047 chunk3048 512 512 size3047_3048 size3048_3049

theorem size3049_3050 : chunk3049.count = 512 := rfl

theorem size3050_3051 : chunk3050.count = 512 := rfl

theorem size3051_3052 : chunk3051.count = 512 := rfl

def tree3050_3052 : PackedTree := .join chunk3050 chunk3051

theorem size3050_3052 : tree3050_3052.count = 1024 := countPair chunk3050 chunk3051 512 512 size3050_3051 size3051_3052

def tree3049_3052 : PackedTree := .join chunk3049 tree3050_3052

theorem size3049_3052 : tree3049_3052.count = 1536 := countPair chunk3049 tree3050_3052 512 1024 size3049_3050 size3050_3052

def tree3047_3052 : PackedTree := .join tree3047_3049 tree3049_3052

theorem size3047_3052 : tree3047_3052.count = 2560 := countPair tree3047_3049 tree3049_3052 1024 1536 size3047_3049 size3049_3052

def tree3042_3052 : PackedTree := .join tree3042_3047 tree3047_3052

theorem size3042_3052 : tree3042_3052.count = 5120 := countPair tree3042_3047 tree3047_3052 2560 2560 size3042_3047 size3047_3052

def tree3033_3052 : PackedTree := .join tree3033_3042 tree3042_3052

theorem size3033_3052 : tree3033_3052.count = 9728 := countPair tree3033_3042 tree3042_3052 4608 5120 size3033_3042 size3042_3052

def tree3015_3052 : PackedTree := .join tree3015_3033 tree3033_3052

theorem size3015_3052 : tree3015_3052.count = 18944 := countPair tree3015_3033 tree3033_3052 9216 9728 size3015_3033 size3033_3052

theorem size3052_3053 : chunk3052.count = 512 := rfl

theorem size3053_3054 : chunk3053.count = 512 := rfl

def tree3052_3054 : PackedTree := .join chunk3052 chunk3053

theorem size3052_3054 : tree3052_3054.count = 1024 := countPair chunk3052 chunk3053 512 512 size3052_3053 size3053_3054

theorem size3054_3055 : chunk3054.count = 512 := rfl

theorem size3055_3056 : chunk3055.count = 512 := rfl

def tree3054_3056 : PackedTree := .join chunk3054 chunk3055

theorem size3054_3056 : tree3054_3056.count = 1024 := countPair chunk3054 chunk3055 512 512 size3054_3055 size3055_3056

def tree3052_3056 : PackedTree := .join tree3052_3054 tree3054_3056

theorem size3052_3056 : tree3052_3056.count = 2048 := countPair tree3052_3054 tree3054_3056 1024 1024 size3052_3054 size3054_3056

theorem size3056_3057 : chunk3056.count = 512 := rfl

theorem size3057_3058 : chunk3057.count = 512 := rfl

def tree3056_3058 : PackedTree := .join chunk3056 chunk3057

theorem size3056_3058 : tree3056_3058.count = 1024 := countPair chunk3056 chunk3057 512 512 size3056_3057 size3057_3058

theorem size3058_3059 : chunk3058.count = 512 := rfl

theorem size3059_3060 : chunk3059.count = 512 := rfl

theorem size3060_3061 : chunk3060.count = 512 := rfl

def tree3059_3061 : PackedTree := .join chunk3059 chunk3060

theorem size3059_3061 : tree3059_3061.count = 1024 := countPair chunk3059 chunk3060 512 512 size3059_3060 size3060_3061

def tree3058_3061 : PackedTree := .join chunk3058 tree3059_3061

theorem size3058_3061 : tree3058_3061.count = 1536 := countPair chunk3058 tree3059_3061 512 1024 size3058_3059 size3059_3061

def tree3056_3061 : PackedTree := .join tree3056_3058 tree3058_3061

theorem size3056_3061 : tree3056_3061.count = 2560 := countPair tree3056_3058 tree3058_3061 1024 1536 size3056_3058 size3058_3061

def tree3052_3061 : PackedTree := .join tree3052_3056 tree3056_3061

theorem size3052_3061 : tree3052_3061.count = 4608 := countPair tree3052_3056 tree3056_3061 2048 2560 size3052_3056 size3056_3061

theorem size3061_3062 : chunk3061.count = 512 := rfl

theorem size3062_3063 : chunk3062.count = 512 := rfl

def tree3061_3063 : PackedTree := .join chunk3061 chunk3062

theorem size3061_3063 : tree3061_3063.count = 1024 := countPair chunk3061 chunk3062 512 512 size3061_3062 size3062_3063

theorem size3063_3064 : chunk3063.count = 512 := rfl

theorem size3064_3065 : chunk3064.count = 512 := rfl

theorem size3065_3066 : chunk3065.count = 512 := rfl

def tree3064_3066 : PackedTree := .join chunk3064 chunk3065

theorem size3064_3066 : tree3064_3066.count = 1024 := countPair chunk3064 chunk3065 512 512 size3064_3065 size3065_3066

def tree3063_3066 : PackedTree := .join chunk3063 tree3064_3066

theorem size3063_3066 : tree3063_3066.count = 1536 := countPair chunk3063 tree3064_3066 512 1024 size3063_3064 size3064_3066

def tree3061_3066 : PackedTree := .join tree3061_3063 tree3063_3066

theorem size3061_3066 : tree3061_3066.count = 2560 := countPair tree3061_3063 tree3063_3066 1024 1536 size3061_3063 size3063_3066

theorem size3066_3067 : chunk3066.count = 512 := rfl

theorem size3067_3068 : chunk3067.count = 512 := rfl

def tree3066_3068 : PackedTree := .join chunk3066 chunk3067

theorem size3066_3068 : tree3066_3068.count = 1024 := countPair chunk3066 chunk3067 512 512 size3066_3067 size3067_3068

theorem size3068_3069 : chunk3068.count = 512 := rfl

theorem size3069_3070 : chunk3069.count = 512 := rfl

theorem size3070_3071 : chunk3070.count = 512 := rfl

def tree3069_3071 : PackedTree := .join chunk3069 chunk3070

theorem size3069_3071 : tree3069_3071.count = 1024 := countPair chunk3069 chunk3070 512 512 size3069_3070 size3070_3071

def tree3068_3071 : PackedTree := .join chunk3068 tree3069_3071

theorem size3068_3071 : tree3068_3071.count = 1536 := countPair chunk3068 tree3069_3071 512 1024 size3068_3069 size3069_3071

def tree3066_3071 : PackedTree := .join tree3066_3068 tree3068_3071

theorem size3066_3071 : tree3066_3071.count = 2560 := countPair tree3066_3068 tree3068_3071 1024 1536 size3066_3068 size3068_3071

def tree3061_3071 : PackedTree := .join tree3061_3066 tree3066_3071

theorem size3061_3071 : tree3061_3071.count = 5120 := countPair tree3061_3066 tree3066_3071 2560 2560 size3061_3066 size3066_3071

def tree3052_3071 : PackedTree := .join tree3052_3061 tree3061_3071

theorem size3052_3071 : tree3052_3071.count = 9728 := countPair tree3052_3061 tree3061_3071 4608 5120 size3052_3061 size3061_3071

theorem size3071_3072 : chunk3071.count = 512 := rfl

theorem size3072_3073 : chunk3072.count = 512 := rfl

def tree3071_3073 : PackedTree := .join chunk3071 chunk3072

theorem size3071_3073 : tree3071_3073.count = 1024 := countPair chunk3071 chunk3072 512 512 size3071_3072 size3072_3073

theorem size3073_3074 : chunk3073.count = 512 := rfl

theorem size3074_3075 : chunk3074.count = 512 := rfl

def tree3073_3075 : PackedTree := .join chunk3073 chunk3074

theorem size3073_3075 : tree3073_3075.count = 1024 := countPair chunk3073 chunk3074 512 512 size3073_3074 size3074_3075

def tree3071_3075 : PackedTree := .join tree3071_3073 tree3073_3075

theorem size3071_3075 : tree3071_3075.count = 2048 := countPair tree3071_3073 tree3073_3075 1024 1024 size3071_3073 size3073_3075

theorem size3075_3076 : chunk3075.count = 512 := rfl

theorem size3076_3077 : chunk3076.count = 512 := rfl

def tree3075_3077 : PackedTree := .join chunk3075 chunk3076

theorem size3075_3077 : tree3075_3077.count = 1024 := countPair chunk3075 chunk3076 512 512 size3075_3076 size3076_3077

theorem size3077_3078 : chunk3077.count = 512 := rfl

theorem size3078_3079 : chunk3078.count = 512 := rfl

theorem size3079_3080 : chunk3079.count = 512 := rfl

def tree3078_3080 : PackedTree := .join chunk3078 chunk3079

theorem size3078_3080 : tree3078_3080.count = 1024 := countPair chunk3078 chunk3079 512 512 size3078_3079 size3079_3080

def tree3077_3080 : PackedTree := .join chunk3077 tree3078_3080

theorem size3077_3080 : tree3077_3080.count = 1536 := countPair chunk3077 tree3078_3080 512 1024 size3077_3078 size3078_3080

def tree3075_3080 : PackedTree := .join tree3075_3077 tree3077_3080

theorem size3075_3080 : tree3075_3080.count = 2560 := countPair tree3075_3077 tree3077_3080 1024 1536 size3075_3077 size3077_3080

def tree3071_3080 : PackedTree := .join tree3071_3075 tree3075_3080

theorem size3071_3080 : tree3071_3080.count = 4608 := countPair tree3071_3075 tree3075_3080 2048 2560 size3071_3075 size3075_3080

theorem size3080_3081 : chunk3080.count = 512 := rfl

theorem size3081_3082 : chunk3081.count = 512 := rfl

def tree3080_3082 : PackedTree := .join chunk3080 chunk3081

theorem size3080_3082 : tree3080_3082.count = 1024 := countPair chunk3080 chunk3081 512 512 size3080_3081 size3081_3082

theorem size3082_3083 : chunk3082.count = 512 := rfl

theorem size3083_3084 : chunk3083.count = 512 := rfl

theorem size3084_3085 : chunk3084.count = 512 := rfl

def tree3083_3085 : PackedTree := .join chunk3083 chunk3084

theorem size3083_3085 : tree3083_3085.count = 1024 := countPair chunk3083 chunk3084 512 512 size3083_3084 size3084_3085

def tree3082_3085 : PackedTree := .join chunk3082 tree3083_3085

theorem size3082_3085 : tree3082_3085.count = 1536 := countPair chunk3082 tree3083_3085 512 1024 size3082_3083 size3083_3085

def tree3080_3085 : PackedTree := .join tree3080_3082 tree3082_3085

theorem size3080_3085 : tree3080_3085.count = 2560 := countPair tree3080_3082 tree3082_3085 1024 1536 size3080_3082 size3082_3085

theorem size3085_3086 : chunk3085.count = 512 := rfl

theorem size3086_3087 : chunk3086.count = 512 := rfl

def tree3085_3087 : PackedTree := .join chunk3085 chunk3086

theorem size3085_3087 : tree3085_3087.count = 1024 := countPair chunk3085 chunk3086 512 512 size3085_3086 size3086_3087

theorem size3087_3088 : chunk3087.count = 512 := rfl

theorem size3088_3089 : chunk3088.count = 512 := rfl

theorem size3089_3090 : chunk3089.count = 512 := rfl

def tree3088_3090 : PackedTree := .join chunk3088 chunk3089

theorem size3088_3090 : tree3088_3090.count = 1024 := countPair chunk3088 chunk3089 512 512 size3088_3089 size3089_3090

def tree3087_3090 : PackedTree := .join chunk3087 tree3088_3090

theorem size3087_3090 : tree3087_3090.count = 1536 := countPair chunk3087 tree3088_3090 512 1024 size3087_3088 size3088_3090

def tree3085_3090 : PackedTree := .join tree3085_3087 tree3087_3090

theorem size3085_3090 : tree3085_3090.count = 2560 := countPair tree3085_3087 tree3087_3090 1024 1536 size3085_3087 size3087_3090

def tree3080_3090 : PackedTree := .join tree3080_3085 tree3085_3090

theorem size3080_3090 : tree3080_3090.count = 5120 := countPair tree3080_3085 tree3085_3090 2560 2560 size3080_3085 size3085_3090

def tree3071_3090 : PackedTree := .join tree3071_3080 tree3080_3090

theorem size3071_3090 : tree3071_3090.count = 9728 := countPair tree3071_3080 tree3080_3090 4608 5120 size3071_3080 size3080_3090

def tree3052_3090 : PackedTree := .join tree3052_3071 tree3071_3090

theorem size3052_3090 : tree3052_3090.count = 19456 := countPair tree3052_3071 tree3071_3090 9728 9728 size3052_3071 size3071_3090

def tree3015_3090 : PackedTree := .join tree3015_3052 tree3052_3090

theorem size3015_3090 : tree3015_3090.count = 38400 := countPair tree3015_3052 tree3052_3090 18944 19456 size3015_3052 size3052_3090

def tree2940_3090 : PackedTree := .join tree2940_3015 tree3015_3090

theorem size2940_3090 : tree2940_3090.count = 76800 := countPair tree2940_3015 tree3015_3090 38400 38400 size2940_3015 size3015_3090

def tree2791_3090 : PackedTree := .join tree2791_2940 tree2940_3090

theorem size2791_3090 : tree2791_3090.count = 153088 := countPair tree2791_2940 tree2940_3090 76288 76800 size2791_2940 size2940_3090

theorem size3090_3091 : chunk3090.count = 512 := rfl

theorem size3091_3092 : chunk3091.count = 512 := rfl

def tree3090_3092 : PackedTree := .join chunk3090 chunk3091

theorem size3090_3092 : tree3090_3092.count = 1024 := countPair chunk3090 chunk3091 512 512 size3090_3091 size3091_3092

theorem size3092_3093 : chunk3092.count = 512 := rfl

theorem size3093_3094 : chunk3093.count = 512 := rfl

def tree3092_3094 : PackedTree := .join chunk3092 chunk3093

theorem size3092_3094 : tree3092_3094.count = 1024 := countPair chunk3092 chunk3093 512 512 size3092_3093 size3093_3094

def tree3090_3094 : PackedTree := .join tree3090_3092 tree3092_3094

theorem size3090_3094 : tree3090_3094.count = 2048 := countPair tree3090_3092 tree3092_3094 1024 1024 size3090_3092 size3092_3094

theorem size3094_3095 : chunk3094.count = 512 := rfl

theorem size3095_3096 : chunk3095.count = 512 := rfl

def tree3094_3096 : PackedTree := .join chunk3094 chunk3095

theorem size3094_3096 : tree3094_3096.count = 1024 := countPair chunk3094 chunk3095 512 512 size3094_3095 size3095_3096

theorem size3096_3097 : chunk3096.count = 512 := rfl

theorem size3097_3098 : chunk3097.count = 512 := rfl

theorem size3098_3099 : chunk3098.count = 512 := rfl

def tree3097_3099 : PackedTree := .join chunk3097 chunk3098

theorem size3097_3099 : tree3097_3099.count = 1024 := countPair chunk3097 chunk3098 512 512 size3097_3098 size3098_3099

def tree3096_3099 : PackedTree := .join chunk3096 tree3097_3099

theorem size3096_3099 : tree3096_3099.count = 1536 := countPair chunk3096 tree3097_3099 512 1024 size3096_3097 size3097_3099

def tree3094_3099 : PackedTree := .join tree3094_3096 tree3096_3099

theorem size3094_3099 : tree3094_3099.count = 2560 := countPair tree3094_3096 tree3096_3099 1024 1536 size3094_3096 size3096_3099

def tree3090_3099 : PackedTree := .join tree3090_3094 tree3094_3099

theorem size3090_3099 : tree3090_3099.count = 4608 := countPair tree3090_3094 tree3094_3099 2048 2560 size3090_3094 size3094_3099

theorem size3099_3100 : chunk3099.count = 512 := rfl

theorem size3100_3101 : chunk3100.count = 512 := rfl

def tree3099_3101 : PackedTree := .join chunk3099 chunk3100

theorem size3099_3101 : tree3099_3101.count = 1024 := countPair chunk3099 chunk3100 512 512 size3099_3100 size3100_3101

theorem size3101_3102 : chunk3101.count = 512 := rfl

theorem size3102_3103 : chunk3102.count = 512 := rfl

def tree3101_3103 : PackedTree := .join chunk3101 chunk3102

theorem size3101_3103 : tree3101_3103.count = 1024 := countPair chunk3101 chunk3102 512 512 size3101_3102 size3102_3103

def tree3099_3103 : PackedTree := .join tree3099_3101 tree3101_3103

theorem size3099_3103 : tree3099_3103.count = 2048 := countPair tree3099_3101 tree3101_3103 1024 1024 size3099_3101 size3101_3103

theorem size3103_3104 : chunk3103.count = 512 := rfl

theorem size3104_3105 : chunk3104.count = 512 := rfl

def tree3103_3105 : PackedTree := .join chunk3103 chunk3104

theorem size3103_3105 : tree3103_3105.count = 1024 := countPair chunk3103 chunk3104 512 512 size3103_3104 size3104_3105

theorem size3105_3106 : chunk3105.count = 512 := rfl

theorem size3106_3107 : chunk3106.count = 512 := rfl

theorem size3107_3108 : chunk3107.count = 512 := rfl

def tree3106_3108 : PackedTree := .join chunk3106 chunk3107

theorem size3106_3108 : tree3106_3108.count = 1024 := countPair chunk3106 chunk3107 512 512 size3106_3107 size3107_3108

def tree3105_3108 : PackedTree := .join chunk3105 tree3106_3108

theorem size3105_3108 : tree3105_3108.count = 1536 := countPair chunk3105 tree3106_3108 512 1024 size3105_3106 size3106_3108

def tree3103_3108 : PackedTree := .join tree3103_3105 tree3105_3108

theorem size3103_3108 : tree3103_3108.count = 2560 := countPair tree3103_3105 tree3105_3108 1024 1536 size3103_3105 size3105_3108

def tree3099_3108 : PackedTree := .join tree3099_3103 tree3103_3108

theorem size3099_3108 : tree3099_3108.count = 4608 := countPair tree3099_3103 tree3103_3108 2048 2560 size3099_3103 size3103_3108

def tree3090_3108 : PackedTree := .join tree3090_3099 tree3099_3108

theorem size3090_3108 : tree3090_3108.count = 9216 := countPair tree3090_3099 tree3099_3108 4608 4608 size3090_3099 size3099_3108

theorem size3108_3109 : chunk3108.count = 512 := rfl

theorem size3109_3110 : chunk3109.count = 512 := rfl

def tree3108_3110 : PackedTree := .join chunk3108 chunk3109

theorem size3108_3110 : tree3108_3110.count = 1024 := countPair chunk3108 chunk3109 512 512 size3108_3109 size3109_3110

theorem size3110_3111 : chunk3110.count = 512 := rfl

theorem size3111_3112 : chunk3111.count = 512 := rfl

def tree3110_3112 : PackedTree := .join chunk3110 chunk3111

theorem size3110_3112 : tree3110_3112.count = 1024 := countPair chunk3110 chunk3111 512 512 size3110_3111 size3111_3112

def tree3108_3112 : PackedTree := .join tree3108_3110 tree3110_3112

theorem size3108_3112 : tree3108_3112.count = 2048 := countPair tree3108_3110 tree3110_3112 1024 1024 size3108_3110 size3110_3112

theorem size3112_3113 : chunk3112.count = 512 := rfl

theorem size3113_3114 : chunk3113.count = 512 := rfl

def tree3112_3114 : PackedTree := .join chunk3112 chunk3113

theorem size3112_3114 : tree3112_3114.count = 1024 := countPair chunk3112 chunk3113 512 512 size3112_3113 size3113_3114

theorem size3114_3115 : chunk3114.count = 512 := rfl

theorem size3115_3116 : chunk3115.count = 512 := rfl

theorem size3116_3117 : chunk3116.count = 512 := rfl

def tree3115_3117 : PackedTree := .join chunk3115 chunk3116

theorem size3115_3117 : tree3115_3117.count = 1024 := countPair chunk3115 chunk3116 512 512 size3115_3116 size3116_3117

def tree3114_3117 : PackedTree := .join chunk3114 tree3115_3117

theorem size3114_3117 : tree3114_3117.count = 1536 := countPair chunk3114 tree3115_3117 512 1024 size3114_3115 size3115_3117

def tree3112_3117 : PackedTree := .join tree3112_3114 tree3114_3117

theorem size3112_3117 : tree3112_3117.count = 2560 := countPair tree3112_3114 tree3114_3117 1024 1536 size3112_3114 size3114_3117

def tree3108_3117 : PackedTree := .join tree3108_3112 tree3112_3117

theorem size3108_3117 : tree3108_3117.count = 4608 := countPair tree3108_3112 tree3112_3117 2048 2560 size3108_3112 size3112_3117

theorem size3117_3118 : chunk3117.count = 512 := rfl

theorem size3118_3119 : chunk3118.count = 512 := rfl

def tree3117_3119 : PackedTree := .join chunk3117 chunk3118

theorem size3117_3119 : tree3117_3119.count = 1024 := countPair chunk3117 chunk3118 512 512 size3117_3118 size3118_3119

theorem size3119_3120 : chunk3119.count = 512 := rfl

theorem size3120_3121 : chunk3120.count = 512 := rfl

theorem size3121_3122 : chunk3121.count = 512 := rfl

def tree3120_3122 : PackedTree := .join chunk3120 chunk3121

theorem size3120_3122 : tree3120_3122.count = 1024 := countPair chunk3120 chunk3121 512 512 size3120_3121 size3121_3122

def tree3119_3122 : PackedTree := .join chunk3119 tree3120_3122

theorem size3119_3122 : tree3119_3122.count = 1536 := countPair chunk3119 tree3120_3122 512 1024 size3119_3120 size3120_3122

def tree3117_3122 : PackedTree := .join tree3117_3119 tree3119_3122

theorem size3117_3122 : tree3117_3122.count = 2560 := countPair tree3117_3119 tree3119_3122 1024 1536 size3117_3119 size3119_3122

theorem size3122_3123 : chunk3122.count = 512 := rfl

theorem size3123_3124 : chunk3123.count = 512 := rfl

def tree3122_3124 : PackedTree := .join chunk3122 chunk3123

theorem size3122_3124 : tree3122_3124.count = 1024 := countPair chunk3122 chunk3123 512 512 size3122_3123 size3123_3124

theorem size3124_3125 : chunk3124.count = 512 := rfl

theorem size3125_3126 : chunk3125.count = 512 := rfl

theorem size3126_3127 : chunk3126.count = 512 := rfl

def tree3125_3127 : PackedTree := .join chunk3125 chunk3126

theorem size3125_3127 : tree3125_3127.count = 1024 := countPair chunk3125 chunk3126 512 512 size3125_3126 size3126_3127

def tree3124_3127 : PackedTree := .join chunk3124 tree3125_3127

theorem size3124_3127 : tree3124_3127.count = 1536 := countPair chunk3124 tree3125_3127 512 1024 size3124_3125 size3125_3127

def tree3122_3127 : PackedTree := .join tree3122_3124 tree3124_3127

theorem size3122_3127 : tree3122_3127.count = 2560 := countPair tree3122_3124 tree3124_3127 1024 1536 size3122_3124 size3124_3127

def tree3117_3127 : PackedTree := .join tree3117_3122 tree3122_3127

theorem size3117_3127 : tree3117_3127.count = 5120 := countPair tree3117_3122 tree3122_3127 2560 2560 size3117_3122 size3122_3127

def tree3108_3127 : PackedTree := .join tree3108_3117 tree3117_3127

theorem size3108_3127 : tree3108_3127.count = 9728 := countPair tree3108_3117 tree3117_3127 4608 5120 size3108_3117 size3117_3127

def tree3090_3127 : PackedTree := .join tree3090_3108 tree3108_3127

theorem size3090_3127 : tree3090_3127.count = 18944 := countPair tree3090_3108 tree3108_3127 9216 9728 size3090_3108 size3108_3127

theorem size3127_3128 : chunk3127.count = 512 := rfl

theorem size3128_3129 : chunk3128.count = 512 := rfl

def tree3127_3129 : PackedTree := .join chunk3127 chunk3128

theorem size3127_3129 : tree3127_3129.count = 1024 := countPair chunk3127 chunk3128 512 512 size3127_3128 size3128_3129

theorem size3129_3130 : chunk3129.count = 512 := rfl

theorem size3130_3131 : chunk3130.count = 512 := rfl

def tree3129_3131 : PackedTree := .join chunk3129 chunk3130

theorem size3129_3131 : tree3129_3131.count = 1024 := countPair chunk3129 chunk3130 512 512 size3129_3130 size3130_3131

def tree3127_3131 : PackedTree := .join tree3127_3129 tree3129_3131

theorem size3127_3131 : tree3127_3131.count = 2048 := countPair tree3127_3129 tree3129_3131 1024 1024 size3127_3129 size3129_3131

theorem size3131_3132 : chunk3131.count = 512 := rfl

theorem size3132_3133 : chunk3132.count = 512 := rfl

def tree3131_3133 : PackedTree := .join chunk3131 chunk3132

theorem size3131_3133 : tree3131_3133.count = 1024 := countPair chunk3131 chunk3132 512 512 size3131_3132 size3132_3133

theorem size3133_3134 : chunk3133.count = 512 := rfl

theorem size3134_3135 : chunk3134.count = 512 := rfl

theorem size3135_3136 : chunk3135.count = 512 := rfl

def tree3134_3136 : PackedTree := .join chunk3134 chunk3135

theorem size3134_3136 : tree3134_3136.count = 1024 := countPair chunk3134 chunk3135 512 512 size3134_3135 size3135_3136

def tree3133_3136 : PackedTree := .join chunk3133 tree3134_3136

theorem size3133_3136 : tree3133_3136.count = 1536 := countPair chunk3133 tree3134_3136 512 1024 size3133_3134 size3134_3136

def tree3131_3136 : PackedTree := .join tree3131_3133 tree3133_3136

theorem size3131_3136 : tree3131_3136.count = 2560 := countPair tree3131_3133 tree3133_3136 1024 1536 size3131_3133 size3133_3136

def tree3127_3136 : PackedTree := .join tree3127_3131 tree3131_3136

theorem size3127_3136 : tree3127_3136.count = 4608 := countPair tree3127_3131 tree3131_3136 2048 2560 size3127_3131 size3131_3136

theorem size3136_3137 : chunk3136.count = 512 := rfl

theorem size3137_3138 : chunk3137.count = 512 := rfl

def tree3136_3138 : PackedTree := .join chunk3136 chunk3137

theorem size3136_3138 : tree3136_3138.count = 1024 := countPair chunk3136 chunk3137 512 512 size3136_3137 size3137_3138

theorem size3138_3139 : chunk3138.count = 512 := rfl

theorem size3139_3140 : chunk3139.count = 512 := rfl

def tree3138_3140 : PackedTree := .join chunk3138 chunk3139

theorem size3138_3140 : tree3138_3140.count = 1024 := countPair chunk3138 chunk3139 512 512 size3138_3139 size3139_3140

def tree3136_3140 : PackedTree := .join tree3136_3138 tree3138_3140

theorem size3136_3140 : tree3136_3140.count = 2048 := countPair tree3136_3138 tree3138_3140 1024 1024 size3136_3138 size3138_3140

theorem size3140_3141 : chunk3140.count = 512 := rfl

theorem size3141_3142 : chunk3141.count = 512 := rfl

def tree3140_3142 : PackedTree := .join chunk3140 chunk3141

theorem size3140_3142 : tree3140_3142.count = 1024 := countPair chunk3140 chunk3141 512 512 size3140_3141 size3141_3142

theorem size3142_3143 : chunk3142.count = 512 := rfl

theorem size3143_3144 : chunk3143.count = 512 := rfl

theorem size3144_3145 : chunk3144.count = 512 := rfl

def tree3143_3145 : PackedTree := .join chunk3143 chunk3144

theorem size3143_3145 : tree3143_3145.count = 1024 := countPair chunk3143 chunk3144 512 512 size3143_3144 size3144_3145

def tree3142_3145 : PackedTree := .join chunk3142 tree3143_3145

theorem size3142_3145 : tree3142_3145.count = 1536 := countPair chunk3142 tree3143_3145 512 1024 size3142_3143 size3143_3145

def tree3140_3145 : PackedTree := .join tree3140_3142 tree3142_3145

theorem size3140_3145 : tree3140_3145.count = 2560 := countPair tree3140_3142 tree3142_3145 1024 1536 size3140_3142 size3142_3145

def tree3136_3145 : PackedTree := .join tree3136_3140 tree3140_3145

theorem size3136_3145 : tree3136_3145.count = 4608 := countPair tree3136_3140 tree3140_3145 2048 2560 size3136_3140 size3140_3145

def tree3127_3145 : PackedTree := .join tree3127_3136 tree3136_3145

theorem size3127_3145 : tree3127_3145.count = 9216 := countPair tree3127_3136 tree3136_3145 4608 4608 size3127_3136 size3136_3145

theorem size3145_3146 : chunk3145.count = 512 := rfl

theorem size3146_3147 : chunk3146.count = 512 := rfl

def tree3145_3147 : PackedTree := .join chunk3145 chunk3146

theorem size3145_3147 : tree3145_3147.count = 1024 := countPair chunk3145 chunk3146 512 512 size3145_3146 size3146_3147

theorem size3147_3148 : chunk3147.count = 512 := rfl

theorem size3148_3149 : chunk3148.count = 512 := rfl

def tree3147_3149 : PackedTree := .join chunk3147 chunk3148

theorem size3147_3149 : tree3147_3149.count = 1024 := countPair chunk3147 chunk3148 512 512 size3147_3148 size3148_3149

def tree3145_3149 : PackedTree := .join tree3145_3147 tree3147_3149

theorem size3145_3149 : tree3145_3149.count = 2048 := countPair tree3145_3147 tree3147_3149 1024 1024 size3145_3147 size3147_3149

theorem size3149_3150 : chunk3149.count = 512 := rfl

theorem size3150_3151 : chunk3150.count = 512 := rfl

def tree3149_3151 : PackedTree := .join chunk3149 chunk3150

theorem size3149_3151 : tree3149_3151.count = 1024 := countPair chunk3149 chunk3150 512 512 size3149_3150 size3150_3151

theorem size3151_3152 : chunk3151.count = 512 := rfl

theorem size3152_3153 : chunk3152.count = 512 := rfl

theorem size3153_3154 : chunk3153.count = 512 := rfl

def tree3152_3154 : PackedTree := .join chunk3152 chunk3153

theorem size3152_3154 : tree3152_3154.count = 1024 := countPair chunk3152 chunk3153 512 512 size3152_3153 size3153_3154

def tree3151_3154 : PackedTree := .join chunk3151 tree3152_3154

theorem size3151_3154 : tree3151_3154.count = 1536 := countPair chunk3151 tree3152_3154 512 1024 size3151_3152 size3152_3154

def tree3149_3154 : PackedTree := .join tree3149_3151 tree3151_3154

theorem size3149_3154 : tree3149_3154.count = 2560 := countPair tree3149_3151 tree3151_3154 1024 1536 size3149_3151 size3151_3154

def tree3145_3154 : PackedTree := .join tree3145_3149 tree3149_3154

theorem size3145_3154 : tree3145_3154.count = 4608 := countPair tree3145_3149 tree3149_3154 2048 2560 size3145_3149 size3149_3154

theorem size3154_3155 : chunk3154.count = 512 := rfl

theorem size3155_3156 : chunk3155.count = 512 := rfl

def tree3154_3156 : PackedTree := .join chunk3154 chunk3155

theorem size3154_3156 : tree3154_3156.count = 1024 := countPair chunk3154 chunk3155 512 512 size3154_3155 size3155_3156

theorem size3156_3157 : chunk3156.count = 512 := rfl

theorem size3157_3158 : chunk3157.count = 512 := rfl

theorem size3158_3159 : chunk3158.count = 512 := rfl

def tree3157_3159 : PackedTree := .join chunk3157 chunk3158

theorem size3157_3159 : tree3157_3159.count = 1024 := countPair chunk3157 chunk3158 512 512 size3157_3158 size3158_3159

def tree3156_3159 : PackedTree := .join chunk3156 tree3157_3159

theorem size3156_3159 : tree3156_3159.count = 1536 := countPair chunk3156 tree3157_3159 512 1024 size3156_3157 size3157_3159

def tree3154_3159 : PackedTree := .join tree3154_3156 tree3156_3159

theorem size3154_3159 : tree3154_3159.count = 2560 := countPair tree3154_3156 tree3156_3159 1024 1536 size3154_3156 size3156_3159

theorem size3159_3160 : chunk3159.count = 512 := rfl

theorem size3160_3161 : chunk3160.count = 512 := rfl

def tree3159_3161 : PackedTree := .join chunk3159 chunk3160

theorem size3159_3161 : tree3159_3161.count = 1024 := countPair chunk3159 chunk3160 512 512 size3159_3160 size3160_3161

theorem size3161_3162 : chunk3161.count = 512 := rfl

theorem size3162_3163 : chunk3162.count = 512 := rfl

theorem size3163_3164 : chunk3163.count = 512 := rfl

def tree3162_3164 : PackedTree := .join chunk3162 chunk3163

theorem size3162_3164 : tree3162_3164.count = 1024 := countPair chunk3162 chunk3163 512 512 size3162_3163 size3163_3164

def tree3161_3164 : PackedTree := .join chunk3161 tree3162_3164

theorem size3161_3164 : tree3161_3164.count = 1536 := countPair chunk3161 tree3162_3164 512 1024 size3161_3162 size3162_3164

def tree3159_3164 : PackedTree := .join tree3159_3161 tree3161_3164

theorem size3159_3164 : tree3159_3164.count = 2560 := countPair tree3159_3161 tree3161_3164 1024 1536 size3159_3161 size3161_3164

def tree3154_3164 : PackedTree := .join tree3154_3159 tree3159_3164

theorem size3154_3164 : tree3154_3164.count = 5120 := countPair tree3154_3159 tree3159_3164 2560 2560 size3154_3159 size3159_3164

def tree3145_3164 : PackedTree := .join tree3145_3154 tree3154_3164

theorem size3145_3164 : tree3145_3164.count = 9728 := countPair tree3145_3154 tree3154_3164 4608 5120 size3145_3154 size3154_3164

def tree3127_3164 : PackedTree := .join tree3127_3145 tree3145_3164

theorem size3127_3164 : tree3127_3164.count = 18944 := countPair tree3127_3145 tree3145_3164 9216 9728 size3127_3145 size3145_3164

def tree3090_3164 : PackedTree := .join tree3090_3127 tree3127_3164

theorem size3090_3164 : tree3090_3164.count = 37888 := countPair tree3090_3127 tree3127_3164 18944 18944 size3090_3127 size3127_3164

theorem size3164_3165 : chunk3164.count = 512 := rfl

theorem size3165_3166 : chunk3165.count = 512 := rfl

def tree3164_3166 : PackedTree := .join chunk3164 chunk3165

theorem size3164_3166 : tree3164_3166.count = 1024 := countPair chunk3164 chunk3165 512 512 size3164_3165 size3165_3166

theorem size3166_3167 : chunk3166.count = 512 := rfl

theorem size3167_3168 : chunk3167.count = 512 := rfl

def tree3166_3168 : PackedTree := .join chunk3166 chunk3167

theorem size3166_3168 : tree3166_3168.count = 1024 := countPair chunk3166 chunk3167 512 512 size3166_3167 size3167_3168

def tree3164_3168 : PackedTree := .join tree3164_3166 tree3166_3168

theorem size3164_3168 : tree3164_3168.count = 2048 := countPair tree3164_3166 tree3166_3168 1024 1024 size3164_3166 size3166_3168

theorem size3168_3169 : chunk3168.count = 512 := rfl

theorem size3169_3170 : chunk3169.count = 512 := rfl

def tree3168_3170 : PackedTree := .join chunk3168 chunk3169

theorem size3168_3170 : tree3168_3170.count = 1024 := countPair chunk3168 chunk3169 512 512 size3168_3169 size3169_3170

theorem size3170_3171 : chunk3170.count = 512 := rfl

theorem size3171_3172 : chunk3171.count = 512 := rfl

theorem size3172_3173 : chunk3172.count = 512 := rfl

def tree3171_3173 : PackedTree := .join chunk3171 chunk3172

theorem size3171_3173 : tree3171_3173.count = 1024 := countPair chunk3171 chunk3172 512 512 size3171_3172 size3172_3173

def tree3170_3173 : PackedTree := .join chunk3170 tree3171_3173

theorem size3170_3173 : tree3170_3173.count = 1536 := countPair chunk3170 tree3171_3173 512 1024 size3170_3171 size3171_3173

def tree3168_3173 : PackedTree := .join tree3168_3170 tree3170_3173

theorem size3168_3173 : tree3168_3173.count = 2560 := countPair tree3168_3170 tree3170_3173 1024 1536 size3168_3170 size3170_3173

def tree3164_3173 : PackedTree := .join tree3164_3168 tree3168_3173

theorem size3164_3173 : tree3164_3173.count = 4608 := countPair tree3164_3168 tree3168_3173 2048 2560 size3164_3168 size3168_3173

theorem size3173_3174 : chunk3173.count = 512 := rfl

theorem size3174_3175 : chunk3174.count = 512 := rfl

def tree3173_3175 : PackedTree := .join chunk3173 chunk3174

theorem size3173_3175 : tree3173_3175.count = 1024 := countPair chunk3173 chunk3174 512 512 size3173_3174 size3174_3175

theorem size3175_3176 : chunk3175.count = 512 := rfl

theorem size3176_3177 : chunk3176.count = 512 := rfl

def tree3175_3177 : PackedTree := .join chunk3175 chunk3176

theorem size3175_3177 : tree3175_3177.count = 1024 := countPair chunk3175 chunk3176 512 512 size3175_3176 size3176_3177

def tree3173_3177 : PackedTree := .join tree3173_3175 tree3175_3177

theorem size3173_3177 : tree3173_3177.count = 2048 := countPair tree3173_3175 tree3175_3177 1024 1024 size3173_3175 size3175_3177

theorem size3177_3178 : chunk3177.count = 512 := rfl

theorem size3178_3179 : chunk3178.count = 512 := rfl

def tree3177_3179 : PackedTree := .join chunk3177 chunk3178

theorem size3177_3179 : tree3177_3179.count = 1024 := countPair chunk3177 chunk3178 512 512 size3177_3178 size3178_3179

theorem size3179_3180 : chunk3179.count = 512 := rfl

theorem size3180_3181 : chunk3180.count = 512 := rfl

theorem size3181_3182 : chunk3181.count = 512 := rfl

def tree3180_3182 : PackedTree := .join chunk3180 chunk3181

theorem size3180_3182 : tree3180_3182.count = 1024 := countPair chunk3180 chunk3181 512 512 size3180_3181 size3181_3182

def tree3179_3182 : PackedTree := .join chunk3179 tree3180_3182

theorem size3179_3182 : tree3179_3182.count = 1536 := countPair chunk3179 tree3180_3182 512 1024 size3179_3180 size3180_3182

def tree3177_3182 : PackedTree := .join tree3177_3179 tree3179_3182

theorem size3177_3182 : tree3177_3182.count = 2560 := countPair tree3177_3179 tree3179_3182 1024 1536 size3177_3179 size3179_3182

def tree3173_3182 : PackedTree := .join tree3173_3177 tree3177_3182

theorem size3173_3182 : tree3173_3182.count = 4608 := countPair tree3173_3177 tree3177_3182 2048 2560 size3173_3177 size3177_3182

def tree3164_3182 : PackedTree := .join tree3164_3173 tree3173_3182

theorem size3164_3182 : tree3164_3182.count = 9216 := countPair tree3164_3173 tree3173_3182 4608 4608 size3164_3173 size3173_3182

theorem size3182_3183 : chunk3182.count = 512 := rfl

theorem size3183_3184 : chunk3183.count = 512 := rfl

def tree3182_3184 : PackedTree := .join chunk3182 chunk3183

theorem size3182_3184 : tree3182_3184.count = 1024 := countPair chunk3182 chunk3183 512 512 size3182_3183 size3183_3184

theorem size3184_3185 : chunk3184.count = 512 := rfl

theorem size3185_3186 : chunk3185.count = 512 := rfl

def tree3184_3186 : PackedTree := .join chunk3184 chunk3185

theorem size3184_3186 : tree3184_3186.count = 1024 := countPair chunk3184 chunk3185 512 512 size3184_3185 size3185_3186

def tree3182_3186 : PackedTree := .join tree3182_3184 tree3184_3186

theorem size3182_3186 : tree3182_3186.count = 2048 := countPair tree3182_3184 tree3184_3186 1024 1024 size3182_3184 size3184_3186

theorem size3186_3187 : chunk3186.count = 512 := rfl

theorem size3187_3188 : chunk3187.count = 512 := rfl

def tree3186_3188 : PackedTree := .join chunk3186 chunk3187

theorem size3186_3188 : tree3186_3188.count = 1024 := countPair chunk3186 chunk3187 512 512 size3186_3187 size3187_3188

theorem size3188_3189 : chunk3188.count = 512 := rfl

theorem size3189_3190 : chunk3189.count = 512 := rfl

theorem size3190_3191 : chunk3190.count = 512 := rfl

def tree3189_3191 : PackedTree := .join chunk3189 chunk3190

theorem size3189_3191 : tree3189_3191.count = 1024 := countPair chunk3189 chunk3190 512 512 size3189_3190 size3190_3191

def tree3188_3191 : PackedTree := .join chunk3188 tree3189_3191

theorem size3188_3191 : tree3188_3191.count = 1536 := countPair chunk3188 tree3189_3191 512 1024 size3188_3189 size3189_3191

def tree3186_3191 : PackedTree := .join tree3186_3188 tree3188_3191

theorem size3186_3191 : tree3186_3191.count = 2560 := countPair tree3186_3188 tree3188_3191 1024 1536 size3186_3188 size3188_3191

def tree3182_3191 : PackedTree := .join tree3182_3186 tree3186_3191

theorem size3182_3191 : tree3182_3191.count = 4608 := countPair tree3182_3186 tree3186_3191 2048 2560 size3182_3186 size3186_3191

theorem size3191_3192 : chunk3191.count = 512 := rfl

theorem size3192_3193 : chunk3192.count = 512 := rfl

def tree3191_3193 : PackedTree := .join chunk3191 chunk3192

theorem size3191_3193 : tree3191_3193.count = 1024 := countPair chunk3191 chunk3192 512 512 size3191_3192 size3192_3193

theorem size3193_3194 : chunk3193.count = 512 := rfl

theorem size3194_3195 : chunk3194.count = 512 := rfl

theorem size3195_3196 : chunk3195.count = 512 := rfl

def tree3194_3196 : PackedTree := .join chunk3194 chunk3195

theorem size3194_3196 : tree3194_3196.count = 1024 := countPair chunk3194 chunk3195 512 512 size3194_3195 size3195_3196

def tree3193_3196 : PackedTree := .join chunk3193 tree3194_3196

theorem size3193_3196 : tree3193_3196.count = 1536 := countPair chunk3193 tree3194_3196 512 1024 size3193_3194 size3194_3196

def tree3191_3196 : PackedTree := .join tree3191_3193 tree3193_3196

theorem size3191_3196 : tree3191_3196.count = 2560 := countPair tree3191_3193 tree3193_3196 1024 1536 size3191_3193 size3193_3196

theorem size3196_3197 : chunk3196.count = 512 := rfl

theorem size3197_3198 : chunk3197.count = 512 := rfl

def tree3196_3198 : PackedTree := .join chunk3196 chunk3197

theorem size3196_3198 : tree3196_3198.count = 1024 := countPair chunk3196 chunk3197 512 512 size3196_3197 size3197_3198

theorem size3198_3199 : chunk3198.count = 512 := rfl

theorem size3199_3200 : chunk3199.count = 512 := rfl

theorem size3200_3201 : chunk3200.count = 512 := rfl

def tree3199_3201 : PackedTree := .join chunk3199 chunk3200

theorem size3199_3201 : tree3199_3201.count = 1024 := countPair chunk3199 chunk3200 512 512 size3199_3200 size3200_3201

def tree3198_3201 : PackedTree := .join chunk3198 tree3199_3201

theorem size3198_3201 : tree3198_3201.count = 1536 := countPair chunk3198 tree3199_3201 512 1024 size3198_3199 size3199_3201

def tree3196_3201 : PackedTree := .join tree3196_3198 tree3198_3201

theorem size3196_3201 : tree3196_3201.count = 2560 := countPair tree3196_3198 tree3198_3201 1024 1536 size3196_3198 size3198_3201

def tree3191_3201 : PackedTree := .join tree3191_3196 tree3196_3201

theorem size3191_3201 : tree3191_3201.count = 5120 := countPair tree3191_3196 tree3196_3201 2560 2560 size3191_3196 size3196_3201

def tree3182_3201 : PackedTree := .join tree3182_3191 tree3191_3201

theorem size3182_3201 : tree3182_3201.count = 9728 := countPair tree3182_3191 tree3191_3201 4608 5120 size3182_3191 size3191_3201

def tree3164_3201 : PackedTree := .join tree3164_3182 tree3182_3201

theorem size3164_3201 : tree3164_3201.count = 18944 := countPair tree3164_3182 tree3182_3201 9216 9728 size3164_3182 size3182_3201

theorem size3201_3202 : chunk3201.count = 512 := rfl

theorem size3202_3203 : chunk3202.count = 512 := rfl

def tree3201_3203 : PackedTree := .join chunk3201 chunk3202

theorem size3201_3203 : tree3201_3203.count = 1024 := countPair chunk3201 chunk3202 512 512 size3201_3202 size3202_3203

theorem size3203_3204 : chunk3203.count = 512 := rfl

theorem size3204_3205 : chunk3204.count = 512 := rfl

def tree3203_3205 : PackedTree := .join chunk3203 chunk3204

theorem size3203_3205 : tree3203_3205.count = 1024 := countPair chunk3203 chunk3204 512 512 size3203_3204 size3204_3205

def tree3201_3205 : PackedTree := .join tree3201_3203 tree3203_3205

theorem size3201_3205 : tree3201_3205.count = 2048 := countPair tree3201_3203 tree3203_3205 1024 1024 size3201_3203 size3203_3205

theorem size3205_3206 : chunk3205.count = 512 := rfl

theorem size3206_3207 : chunk3206.count = 512 := rfl

def tree3205_3207 : PackedTree := .join chunk3205 chunk3206

theorem size3205_3207 : tree3205_3207.count = 1024 := countPair chunk3205 chunk3206 512 512 size3205_3206 size3206_3207

theorem size3207_3208 : chunk3207.count = 512 := rfl

theorem size3208_3209 : chunk3208.count = 512 := rfl

theorem size3209_3210 : chunk3209.count = 512 := rfl

def tree3208_3210 : PackedTree := .join chunk3208 chunk3209

theorem size3208_3210 : tree3208_3210.count = 1024 := countPair chunk3208 chunk3209 512 512 size3208_3209 size3209_3210

def tree3207_3210 : PackedTree := .join chunk3207 tree3208_3210

theorem size3207_3210 : tree3207_3210.count = 1536 := countPair chunk3207 tree3208_3210 512 1024 size3207_3208 size3208_3210

def tree3205_3210 : PackedTree := .join tree3205_3207 tree3207_3210

theorem size3205_3210 : tree3205_3210.count = 2560 := countPair tree3205_3207 tree3207_3210 1024 1536 size3205_3207 size3207_3210

def tree3201_3210 : PackedTree := .join tree3201_3205 tree3205_3210

theorem size3201_3210 : tree3201_3210.count = 4608 := countPair tree3201_3205 tree3205_3210 2048 2560 size3201_3205 size3205_3210

theorem size3210_3211 : chunk3210.count = 512 := rfl

theorem size3211_3212 : chunk3211.count = 512 := rfl

def tree3210_3212 : PackedTree := .join chunk3210 chunk3211

theorem size3210_3212 : tree3210_3212.count = 1024 := countPair chunk3210 chunk3211 512 512 size3210_3211 size3211_3212

theorem size3212_3213 : chunk3212.count = 512 := rfl

theorem size3213_3214 : chunk3213.count = 512 := rfl

theorem size3214_3215 : chunk3214.count = 512 := rfl

def tree3213_3215 : PackedTree := .join chunk3213 chunk3214

theorem size3213_3215 : tree3213_3215.count = 1024 := countPair chunk3213 chunk3214 512 512 size3213_3214 size3214_3215

def tree3212_3215 : PackedTree := .join chunk3212 tree3213_3215

theorem size3212_3215 : tree3212_3215.count = 1536 := countPair chunk3212 tree3213_3215 512 1024 size3212_3213 size3213_3215

def tree3210_3215 : PackedTree := .join tree3210_3212 tree3212_3215

theorem size3210_3215 : tree3210_3215.count = 2560 := countPair tree3210_3212 tree3212_3215 1024 1536 size3210_3212 size3212_3215

theorem size3215_3216 : chunk3215.count = 512 := rfl

theorem size3216_3217 : chunk3216.count = 512 := rfl

def tree3215_3217 : PackedTree := .join chunk3215 chunk3216

theorem size3215_3217 : tree3215_3217.count = 1024 := countPair chunk3215 chunk3216 512 512 size3215_3216 size3216_3217

theorem size3217_3218 : chunk3217.count = 512 := rfl

theorem size3218_3219 : chunk3218.count = 512 := rfl

theorem size3219_3220 : chunk3219.count = 512 := rfl

def tree3218_3220 : PackedTree := .join chunk3218 chunk3219

theorem size3218_3220 : tree3218_3220.count = 1024 := countPair chunk3218 chunk3219 512 512 size3218_3219 size3219_3220

def tree3217_3220 : PackedTree := .join chunk3217 tree3218_3220

theorem size3217_3220 : tree3217_3220.count = 1536 := countPair chunk3217 tree3218_3220 512 1024 size3217_3218 size3218_3220

def tree3215_3220 : PackedTree := .join tree3215_3217 tree3217_3220

theorem size3215_3220 : tree3215_3220.count = 2560 := countPair tree3215_3217 tree3217_3220 1024 1536 size3215_3217 size3217_3220

def tree3210_3220 : PackedTree := .join tree3210_3215 tree3215_3220

theorem size3210_3220 : tree3210_3220.count = 5120 := countPair tree3210_3215 tree3215_3220 2560 2560 size3210_3215 size3215_3220

def tree3201_3220 : PackedTree := .join tree3201_3210 tree3210_3220

theorem size3201_3220 : tree3201_3220.count = 9728 := countPair tree3201_3210 tree3210_3220 4608 5120 size3201_3210 size3210_3220

theorem size3220_3221 : chunk3220.count = 512 := rfl

theorem size3221_3222 : chunk3221.count = 512 := rfl

def tree3220_3222 : PackedTree := .join chunk3220 chunk3221

theorem size3220_3222 : tree3220_3222.count = 1024 := countPair chunk3220 chunk3221 512 512 size3220_3221 size3221_3222

theorem size3222_3223 : chunk3222.count = 512 := rfl

theorem size3223_3224 : chunk3223.count = 512 := rfl

def tree3222_3224 : PackedTree := .join chunk3222 chunk3223

theorem size3222_3224 : tree3222_3224.count = 1024 := countPair chunk3222 chunk3223 512 512 size3222_3223 size3223_3224

def tree3220_3224 : PackedTree := .join tree3220_3222 tree3222_3224

theorem size3220_3224 : tree3220_3224.count = 2048 := countPair tree3220_3222 tree3222_3224 1024 1024 size3220_3222 size3222_3224

theorem size3224_3225 : chunk3224.count = 512 := rfl

theorem size3225_3226 : chunk3225.count = 512 := rfl

def tree3224_3226 : PackedTree := .join chunk3224 chunk3225

theorem size3224_3226 : tree3224_3226.count = 1024 := countPair chunk3224 chunk3225 512 512 size3224_3225 size3225_3226

theorem size3226_3227 : chunk3226.count = 512 := rfl

theorem size3227_3228 : chunk3227.count = 512 := rfl

theorem size3228_3229 : chunk3228.count = 512 := rfl

def tree3227_3229 : PackedTree := .join chunk3227 chunk3228

theorem size3227_3229 : tree3227_3229.count = 1024 := countPair chunk3227 chunk3228 512 512 size3227_3228 size3228_3229

def tree3226_3229 : PackedTree := .join chunk3226 tree3227_3229

theorem size3226_3229 : tree3226_3229.count = 1536 := countPair chunk3226 tree3227_3229 512 1024 size3226_3227 size3227_3229

def tree3224_3229 : PackedTree := .join tree3224_3226 tree3226_3229

theorem size3224_3229 : tree3224_3229.count = 2560 := countPair tree3224_3226 tree3226_3229 1024 1536 size3224_3226 size3226_3229

def tree3220_3229 : PackedTree := .join tree3220_3224 tree3224_3229

theorem size3220_3229 : tree3220_3229.count = 4608 := countPair tree3220_3224 tree3224_3229 2048 2560 size3220_3224 size3224_3229

theorem size3229_3230 : chunk3229.count = 512 := rfl

theorem size3230_3231 : chunk3230.count = 512 := rfl

def tree3229_3231 : PackedTree := .join chunk3229 chunk3230

theorem size3229_3231 : tree3229_3231.count = 1024 := countPair chunk3229 chunk3230 512 512 size3229_3230 size3230_3231

theorem size3231_3232 : chunk3231.count = 512 := rfl

theorem size3232_3233 : chunk3232.count = 512 := rfl

theorem size3233_3234 : chunk3233.count = 512 := rfl

def tree3232_3234 : PackedTree := .join chunk3232 chunk3233

theorem size3232_3234 : tree3232_3234.count = 1024 := countPair chunk3232 chunk3233 512 512 size3232_3233 size3233_3234

def tree3231_3234 : PackedTree := .join chunk3231 tree3232_3234

theorem size3231_3234 : tree3231_3234.count = 1536 := countPair chunk3231 tree3232_3234 512 1024 size3231_3232 size3232_3234

def tree3229_3234 : PackedTree := .join tree3229_3231 tree3231_3234

theorem size3229_3234 : tree3229_3234.count = 2560 := countPair tree3229_3231 tree3231_3234 1024 1536 size3229_3231 size3231_3234

theorem size3234_3235 : chunk3234.count = 512 := rfl

theorem size3235_3236 : chunk3235.count = 512 := rfl

def tree3234_3236 : PackedTree := .join chunk3234 chunk3235

theorem size3234_3236 : tree3234_3236.count = 1024 := countPair chunk3234 chunk3235 512 512 size3234_3235 size3235_3236

theorem size3236_3237 : chunk3236.count = 512 := rfl

theorem size3237_3238 : chunk3237.count = 512 := rfl

theorem size3238_3239 : chunk3238.count = 512 := rfl

def tree3237_3239 : PackedTree := .join chunk3237 chunk3238

theorem size3237_3239 : tree3237_3239.count = 1024 := countPair chunk3237 chunk3238 512 512 size3237_3238 size3238_3239

def tree3236_3239 : PackedTree := .join chunk3236 tree3237_3239

theorem size3236_3239 : tree3236_3239.count = 1536 := countPair chunk3236 tree3237_3239 512 1024 size3236_3237 size3237_3239

def tree3234_3239 : PackedTree := .join tree3234_3236 tree3236_3239

theorem size3234_3239 : tree3234_3239.count = 2560 := countPair tree3234_3236 tree3236_3239 1024 1536 size3234_3236 size3236_3239

def tree3229_3239 : PackedTree := .join tree3229_3234 tree3234_3239

theorem size3229_3239 : tree3229_3239.count = 5120 := countPair tree3229_3234 tree3234_3239 2560 2560 size3229_3234 size3234_3239

def tree3220_3239 : PackedTree := .join tree3220_3229 tree3229_3239

theorem size3220_3239 : tree3220_3239.count = 9728 := countPair tree3220_3229 tree3229_3239 4608 5120 size3220_3229 size3229_3239

def tree3201_3239 : PackedTree := .join tree3201_3220 tree3220_3239

theorem size3201_3239 : tree3201_3239.count = 19456 := countPair tree3201_3220 tree3220_3239 9728 9728 size3201_3220 size3220_3239

def tree3164_3239 : PackedTree := .join tree3164_3201 tree3201_3239

theorem size3164_3239 : tree3164_3239.count = 38400 := countPair tree3164_3201 tree3201_3239 18944 19456 size3164_3201 size3201_3239

def tree3090_3239 : PackedTree := .join tree3090_3164 tree3164_3239

theorem size3090_3239 : tree3090_3239.count = 76288 := countPair tree3090_3164 tree3164_3239 37888 38400 size3090_3164 size3164_3239

theorem size3239_3240 : chunk3239.count = 512 := rfl

theorem size3240_3241 : chunk3240.count = 512 := rfl

def tree3239_3241 : PackedTree := .join chunk3239 chunk3240

theorem size3239_3241 : tree3239_3241.count = 1024 := countPair chunk3239 chunk3240 512 512 size3239_3240 size3240_3241

theorem size3241_3242 : chunk3241.count = 512 := rfl

theorem size3242_3243 : chunk3242.count = 512 := rfl

def tree3241_3243 : PackedTree := .join chunk3241 chunk3242

theorem size3241_3243 : tree3241_3243.count = 1024 := countPair chunk3241 chunk3242 512 512 size3241_3242 size3242_3243

def tree3239_3243 : PackedTree := .join tree3239_3241 tree3241_3243

theorem size3239_3243 : tree3239_3243.count = 2048 := countPair tree3239_3241 tree3241_3243 1024 1024 size3239_3241 size3241_3243

theorem size3243_3244 : chunk3243.count = 512 := rfl

theorem size3244_3245 : chunk3244.count = 512 := rfl

def tree3243_3245 : PackedTree := .join chunk3243 chunk3244

theorem size3243_3245 : tree3243_3245.count = 1024 := countPair chunk3243 chunk3244 512 512 size3243_3244 size3244_3245

theorem size3245_3246 : chunk3245.count = 512 := rfl

theorem size3246_3247 : chunk3246.count = 512 := rfl

theorem size3247_3248 : chunk3247.count = 512 := rfl

def tree3246_3248 : PackedTree := .join chunk3246 chunk3247

theorem size3246_3248 : tree3246_3248.count = 1024 := countPair chunk3246 chunk3247 512 512 size3246_3247 size3247_3248

def tree3245_3248 : PackedTree := .join chunk3245 tree3246_3248

theorem size3245_3248 : tree3245_3248.count = 1536 := countPair chunk3245 tree3246_3248 512 1024 size3245_3246 size3246_3248

def tree3243_3248 : PackedTree := .join tree3243_3245 tree3245_3248

theorem size3243_3248 : tree3243_3248.count = 2560 := countPair tree3243_3245 tree3245_3248 1024 1536 size3243_3245 size3245_3248

def tree3239_3248 : PackedTree := .join tree3239_3243 tree3243_3248

theorem size3239_3248 : tree3239_3248.count = 4608 := countPair tree3239_3243 tree3243_3248 2048 2560 size3239_3243 size3243_3248

theorem size3248_3249 : chunk3248.count = 512 := rfl

theorem size3249_3250 : chunk3249.count = 512 := rfl

def tree3248_3250 : PackedTree := .join chunk3248 chunk3249

theorem size3248_3250 : tree3248_3250.count = 1024 := countPair chunk3248 chunk3249 512 512 size3248_3249 size3249_3250

theorem size3250_3251 : chunk3250.count = 512 := rfl

theorem size3251_3252 : chunk3251.count = 512 := rfl

def tree3250_3252 : PackedTree := .join chunk3250 chunk3251

theorem size3250_3252 : tree3250_3252.count = 1024 := countPair chunk3250 chunk3251 512 512 size3250_3251 size3251_3252

def tree3248_3252 : PackedTree := .join tree3248_3250 tree3250_3252

theorem size3248_3252 : tree3248_3252.count = 2048 := countPair tree3248_3250 tree3250_3252 1024 1024 size3248_3250 size3250_3252

theorem size3252_3253 : chunk3252.count = 512 := rfl

theorem size3253_3254 : chunk3253.count = 512 := rfl

def tree3252_3254 : PackedTree := .join chunk3252 chunk3253

theorem size3252_3254 : tree3252_3254.count = 1024 := countPair chunk3252 chunk3253 512 512 size3252_3253 size3253_3254

theorem size3254_3255 : chunk3254.count = 512 := rfl

theorem size3255_3256 : chunk3255.count = 512 := rfl

theorem size3256_3257 : chunk3256.count = 512 := rfl

def tree3255_3257 : PackedTree := .join chunk3255 chunk3256

theorem size3255_3257 : tree3255_3257.count = 1024 := countPair chunk3255 chunk3256 512 512 size3255_3256 size3256_3257

def tree3254_3257 : PackedTree := .join chunk3254 tree3255_3257

theorem size3254_3257 : tree3254_3257.count = 1536 := countPair chunk3254 tree3255_3257 512 1024 size3254_3255 size3255_3257

def tree3252_3257 : PackedTree := .join tree3252_3254 tree3254_3257

theorem size3252_3257 : tree3252_3257.count = 2560 := countPair tree3252_3254 tree3254_3257 1024 1536 size3252_3254 size3254_3257

def tree3248_3257 : PackedTree := .join tree3248_3252 tree3252_3257

theorem size3248_3257 : tree3248_3257.count = 4608 := countPair tree3248_3252 tree3252_3257 2048 2560 size3248_3252 size3252_3257

def tree3239_3257 : PackedTree := .join tree3239_3248 tree3248_3257

theorem size3239_3257 : tree3239_3257.count = 9216 := countPair tree3239_3248 tree3248_3257 4608 4608 size3239_3248 size3248_3257

theorem size3257_3258 : chunk3257.count = 512 := rfl

theorem size3258_3259 : chunk3258.count = 512 := rfl

def tree3257_3259 : PackedTree := .join chunk3257 chunk3258

theorem size3257_3259 : tree3257_3259.count = 1024 := countPair chunk3257 chunk3258 512 512 size3257_3258 size3258_3259

theorem size3259_3260 : chunk3259.count = 512 := rfl

theorem size3260_3261 : chunk3260.count = 512 := rfl

def tree3259_3261 : PackedTree := .join chunk3259 chunk3260

theorem size3259_3261 : tree3259_3261.count = 1024 := countPair chunk3259 chunk3260 512 512 size3259_3260 size3260_3261

def tree3257_3261 : PackedTree := .join tree3257_3259 tree3259_3261

theorem size3257_3261 : tree3257_3261.count = 2048 := countPair tree3257_3259 tree3259_3261 1024 1024 size3257_3259 size3259_3261

theorem size3261_3262 : chunk3261.count = 512 := rfl

theorem size3262_3263 : chunk3262.count = 512 := rfl

def tree3261_3263 : PackedTree := .join chunk3261 chunk3262

theorem size3261_3263 : tree3261_3263.count = 1024 := countPair chunk3261 chunk3262 512 512 size3261_3262 size3262_3263

theorem size3263_3264 : chunk3263.count = 512 := rfl

theorem size3264_3265 : chunk3264.count = 512 := rfl

theorem size3265_3266 : chunk3265.count = 512 := rfl

def tree3264_3266 : PackedTree := .join chunk3264 chunk3265

theorem size3264_3266 : tree3264_3266.count = 1024 := countPair chunk3264 chunk3265 512 512 size3264_3265 size3265_3266

def tree3263_3266 : PackedTree := .join chunk3263 tree3264_3266

theorem size3263_3266 : tree3263_3266.count = 1536 := countPair chunk3263 tree3264_3266 512 1024 size3263_3264 size3264_3266

def tree3261_3266 : PackedTree := .join tree3261_3263 tree3263_3266

theorem size3261_3266 : tree3261_3266.count = 2560 := countPair tree3261_3263 tree3263_3266 1024 1536 size3261_3263 size3263_3266

def tree3257_3266 : PackedTree := .join tree3257_3261 tree3261_3266

theorem size3257_3266 : tree3257_3266.count = 4608 := countPair tree3257_3261 tree3261_3266 2048 2560 size3257_3261 size3261_3266

theorem size3266_3267 : chunk3266.count = 512 := rfl

theorem size3267_3268 : chunk3267.count = 512 := rfl

def tree3266_3268 : PackedTree := .join chunk3266 chunk3267

theorem size3266_3268 : tree3266_3268.count = 1024 := countPair chunk3266 chunk3267 512 512 size3266_3267 size3267_3268

theorem size3268_3269 : chunk3268.count = 512 := rfl

theorem size3269_3270 : chunk3269.count = 512 := rfl

theorem size3270_3271 : chunk3270.count = 512 := rfl

def tree3269_3271 : PackedTree := .join chunk3269 chunk3270

theorem size3269_3271 : tree3269_3271.count = 1024 := countPair chunk3269 chunk3270 512 512 size3269_3270 size3270_3271

def tree3268_3271 : PackedTree := .join chunk3268 tree3269_3271

theorem size3268_3271 : tree3268_3271.count = 1536 := countPair chunk3268 tree3269_3271 512 1024 size3268_3269 size3269_3271

def tree3266_3271 : PackedTree := .join tree3266_3268 tree3268_3271

theorem size3266_3271 : tree3266_3271.count = 2560 := countPair tree3266_3268 tree3268_3271 1024 1536 size3266_3268 size3268_3271

theorem size3271_3272 : chunk3271.count = 512 := rfl

theorem size3272_3273 : chunk3272.count = 512 := rfl

def tree3271_3273 : PackedTree := .join chunk3271 chunk3272

theorem size3271_3273 : tree3271_3273.count = 1024 := countPair chunk3271 chunk3272 512 512 size3271_3272 size3272_3273

theorem size3273_3274 : chunk3273.count = 512 := rfl

theorem size3274_3275 : chunk3274.count = 512 := rfl

theorem size3275_3276 : chunk3275.count = 512 := rfl

def tree3274_3276 : PackedTree := .join chunk3274 chunk3275

theorem size3274_3276 : tree3274_3276.count = 1024 := countPair chunk3274 chunk3275 512 512 size3274_3275 size3275_3276

def tree3273_3276 : PackedTree := .join chunk3273 tree3274_3276

theorem size3273_3276 : tree3273_3276.count = 1536 := countPair chunk3273 tree3274_3276 512 1024 size3273_3274 size3274_3276

def tree3271_3276 : PackedTree := .join tree3271_3273 tree3273_3276

theorem size3271_3276 : tree3271_3276.count = 2560 := countPair tree3271_3273 tree3273_3276 1024 1536 size3271_3273 size3273_3276

def tree3266_3276 : PackedTree := .join tree3266_3271 tree3271_3276

theorem size3266_3276 : tree3266_3276.count = 5120 := countPair tree3266_3271 tree3271_3276 2560 2560 size3266_3271 size3271_3276

def tree3257_3276 : PackedTree := .join tree3257_3266 tree3266_3276

theorem size3257_3276 : tree3257_3276.count = 9728 := countPair tree3257_3266 tree3266_3276 4608 5120 size3257_3266 size3266_3276

def tree3239_3276 : PackedTree := .join tree3239_3257 tree3257_3276

theorem size3239_3276 : tree3239_3276.count = 18944 := countPair tree3239_3257 tree3257_3276 9216 9728 size3239_3257 size3257_3276

theorem size3276_3277 : chunk3276.count = 512 := rfl

theorem size3277_3278 : chunk3277.count = 512 := rfl

def tree3276_3278 : PackedTree := .join chunk3276 chunk3277

theorem size3276_3278 : tree3276_3278.count = 1024 := countPair chunk3276 chunk3277 512 512 size3276_3277 size3277_3278

theorem size3278_3279 : chunk3278.count = 512 := rfl

theorem size3279_3280 : chunk3279.count = 512 := rfl

def tree3278_3280 : PackedTree := .join chunk3278 chunk3279

theorem size3278_3280 : tree3278_3280.count = 1024 := countPair chunk3278 chunk3279 512 512 size3278_3279 size3279_3280

def tree3276_3280 : PackedTree := .join tree3276_3278 tree3278_3280

theorem size3276_3280 : tree3276_3280.count = 2048 := countPair tree3276_3278 tree3278_3280 1024 1024 size3276_3278 size3278_3280

theorem size3280_3281 : chunk3280.count = 512 := rfl

theorem size3281_3282 : chunk3281.count = 512 := rfl

def tree3280_3282 : PackedTree := .join chunk3280 chunk3281

theorem size3280_3282 : tree3280_3282.count = 1024 := countPair chunk3280 chunk3281 512 512 size3280_3281 size3281_3282

theorem size3282_3283 : chunk3282.count = 512 := rfl

theorem size3283_3284 : chunk3283.count = 512 := rfl

theorem size3284_3285 : chunk3284.count = 512 := rfl

def tree3283_3285 : PackedTree := .join chunk3283 chunk3284

theorem size3283_3285 : tree3283_3285.count = 1024 := countPair chunk3283 chunk3284 512 512 size3283_3284 size3284_3285

def tree3282_3285 : PackedTree := .join chunk3282 tree3283_3285

theorem size3282_3285 : tree3282_3285.count = 1536 := countPair chunk3282 tree3283_3285 512 1024 size3282_3283 size3283_3285

def tree3280_3285 : PackedTree := .join tree3280_3282 tree3282_3285

theorem size3280_3285 : tree3280_3285.count = 2560 := countPair tree3280_3282 tree3282_3285 1024 1536 size3280_3282 size3282_3285

def tree3276_3285 : PackedTree := .join tree3276_3280 tree3280_3285

theorem size3276_3285 : tree3276_3285.count = 4608 := countPair tree3276_3280 tree3280_3285 2048 2560 size3276_3280 size3280_3285

theorem size3285_3286 : chunk3285.count = 512 := rfl

theorem size3286_3287 : chunk3286.count = 512 := rfl

def tree3285_3287 : PackedTree := .join chunk3285 chunk3286

theorem size3285_3287 : tree3285_3287.count = 1024 := countPair chunk3285 chunk3286 512 512 size3285_3286 size3286_3287

theorem size3287_3288 : chunk3287.count = 512 := rfl

theorem size3288_3289 : chunk3288.count = 512 := rfl

theorem size3289_3290 : chunk3289.count = 512 := rfl

def tree3288_3290 : PackedTree := .join chunk3288 chunk3289

theorem size3288_3290 : tree3288_3290.count = 1024 := countPair chunk3288 chunk3289 512 512 size3288_3289 size3289_3290

def tree3287_3290 : PackedTree := .join chunk3287 tree3288_3290

theorem size3287_3290 : tree3287_3290.count = 1536 := countPair chunk3287 tree3288_3290 512 1024 size3287_3288 size3288_3290

def tree3285_3290 : PackedTree := .join tree3285_3287 tree3287_3290

theorem size3285_3290 : tree3285_3290.count = 2560 := countPair tree3285_3287 tree3287_3290 1024 1536 size3285_3287 size3287_3290

theorem size3290_3291 : chunk3290.count = 512 := rfl

theorem size3291_3292 : chunk3291.count = 512 := rfl

def tree3290_3292 : PackedTree := .join chunk3290 chunk3291

theorem size3290_3292 : tree3290_3292.count = 1024 := countPair chunk3290 chunk3291 512 512 size3290_3291 size3291_3292

theorem size3292_3293 : chunk3292.count = 512 := rfl

theorem size3293_3294 : chunk3293.count = 512 := rfl

theorem size3294_3295 : chunk3294.count = 512 := rfl

def tree3293_3295 : PackedTree := .join chunk3293 chunk3294

theorem size3293_3295 : tree3293_3295.count = 1024 := countPair chunk3293 chunk3294 512 512 size3293_3294 size3294_3295

def tree3292_3295 : PackedTree := .join chunk3292 tree3293_3295

theorem size3292_3295 : tree3292_3295.count = 1536 := countPair chunk3292 tree3293_3295 512 1024 size3292_3293 size3293_3295

def tree3290_3295 : PackedTree := .join tree3290_3292 tree3292_3295

theorem size3290_3295 : tree3290_3295.count = 2560 := countPair tree3290_3292 tree3292_3295 1024 1536 size3290_3292 size3292_3295

def tree3285_3295 : PackedTree := .join tree3285_3290 tree3290_3295

theorem size3285_3295 : tree3285_3295.count = 5120 := countPair tree3285_3290 tree3290_3295 2560 2560 size3285_3290 size3290_3295

def tree3276_3295 : PackedTree := .join tree3276_3285 tree3285_3295

theorem size3276_3295 : tree3276_3295.count = 9728 := countPair tree3276_3285 tree3285_3295 4608 5120 size3276_3285 size3285_3295

theorem size3295_3296 : chunk3295.count = 512 := rfl

theorem size3296_3297 : chunk3296.count = 512 := rfl

def tree3295_3297 : PackedTree := .join chunk3295 chunk3296

theorem size3295_3297 : tree3295_3297.count = 1024 := countPair chunk3295 chunk3296 512 512 size3295_3296 size3296_3297

theorem size3297_3298 : chunk3297.count = 512 := rfl

theorem size3298_3299 : chunk3298.count = 512 := rfl

def tree3297_3299 : PackedTree := .join chunk3297 chunk3298

theorem size3297_3299 : tree3297_3299.count = 1024 := countPair chunk3297 chunk3298 512 512 size3297_3298 size3298_3299

def tree3295_3299 : PackedTree := .join tree3295_3297 tree3297_3299

theorem size3295_3299 : tree3295_3299.count = 2048 := countPair tree3295_3297 tree3297_3299 1024 1024 size3295_3297 size3297_3299

theorem size3299_3300 : chunk3299.count = 512 := rfl

theorem size3300_3301 : chunk3300.count = 512 := rfl

def tree3299_3301 : PackedTree := .join chunk3299 chunk3300

theorem size3299_3301 : tree3299_3301.count = 1024 := countPair chunk3299 chunk3300 512 512 size3299_3300 size3300_3301

theorem size3301_3302 : chunk3301.count = 512 := rfl

theorem size3302_3303 : chunk3302.count = 512 := rfl

theorem size3303_3304 : chunk3303.count = 512 := rfl

def tree3302_3304 : PackedTree := .join chunk3302 chunk3303

theorem size3302_3304 : tree3302_3304.count = 1024 := countPair chunk3302 chunk3303 512 512 size3302_3303 size3303_3304

def tree3301_3304 : PackedTree := .join chunk3301 tree3302_3304

theorem size3301_3304 : tree3301_3304.count = 1536 := countPair chunk3301 tree3302_3304 512 1024 size3301_3302 size3302_3304

def tree3299_3304 : PackedTree := .join tree3299_3301 tree3301_3304

theorem size3299_3304 : tree3299_3304.count = 2560 := countPair tree3299_3301 tree3301_3304 1024 1536 size3299_3301 size3301_3304

def tree3295_3304 : PackedTree := .join tree3295_3299 tree3299_3304

theorem size3295_3304 : tree3295_3304.count = 4608 := countPair tree3295_3299 tree3299_3304 2048 2560 size3295_3299 size3299_3304

theorem size3304_3305 : chunk3304.count = 512 := rfl

theorem size3305_3306 : chunk3305.count = 512 := rfl

def tree3304_3306 : PackedTree := .join chunk3304 chunk3305

theorem size3304_3306 : tree3304_3306.count = 1024 := countPair chunk3304 chunk3305 512 512 size3304_3305 size3305_3306

theorem size3306_3307 : chunk3306.count = 512 := rfl

theorem size3307_3308 : chunk3307.count = 512 := rfl

theorem size3308_3309 : chunk3308.count = 512 := rfl

def tree3307_3309 : PackedTree := .join chunk3307 chunk3308

theorem size3307_3309 : tree3307_3309.count = 1024 := countPair chunk3307 chunk3308 512 512 size3307_3308 size3308_3309

def tree3306_3309 : PackedTree := .join chunk3306 tree3307_3309

theorem size3306_3309 : tree3306_3309.count = 1536 := countPair chunk3306 tree3307_3309 512 1024 size3306_3307 size3307_3309

def tree3304_3309 : PackedTree := .join tree3304_3306 tree3306_3309

theorem size3304_3309 : tree3304_3309.count = 2560 := countPair tree3304_3306 tree3306_3309 1024 1536 size3304_3306 size3306_3309

theorem size3309_3310 : chunk3309.count = 512 := rfl

theorem size3310_3311 : chunk3310.count = 512 := rfl

def tree3309_3311 : PackedTree := .join chunk3309 chunk3310

theorem size3309_3311 : tree3309_3311.count = 1024 := countPair chunk3309 chunk3310 512 512 size3309_3310 size3310_3311

theorem size3311_3312 : chunk3311.count = 512 := rfl

theorem size3312_3313 : chunk3312.count = 512 := rfl

theorem size3313_3314 : chunk3313.count = 512 := rfl

def tree3312_3314 : PackedTree := .join chunk3312 chunk3313

theorem size3312_3314 : tree3312_3314.count = 1024 := countPair chunk3312 chunk3313 512 512 size3312_3313 size3313_3314

def tree3311_3314 : PackedTree := .join chunk3311 tree3312_3314

theorem size3311_3314 : tree3311_3314.count = 1536 := countPair chunk3311 tree3312_3314 512 1024 size3311_3312 size3312_3314

def tree3309_3314 : PackedTree := .join tree3309_3311 tree3311_3314

theorem size3309_3314 : tree3309_3314.count = 2560 := countPair tree3309_3311 tree3311_3314 1024 1536 size3309_3311 size3311_3314

def tree3304_3314 : PackedTree := .join tree3304_3309 tree3309_3314

theorem size3304_3314 : tree3304_3314.count = 5120 := countPair tree3304_3309 tree3309_3314 2560 2560 size3304_3309 size3309_3314

def tree3295_3314 : PackedTree := .join tree3295_3304 tree3304_3314

theorem size3295_3314 : tree3295_3314.count = 9728 := countPair tree3295_3304 tree3304_3314 4608 5120 size3295_3304 size3304_3314

def tree3276_3314 : PackedTree := .join tree3276_3295 tree3295_3314

theorem size3276_3314 : tree3276_3314.count = 19456 := countPair tree3276_3295 tree3295_3314 9728 9728 size3276_3295 size3295_3314

def tree3239_3314 : PackedTree := .join tree3239_3276 tree3276_3314

theorem size3239_3314 : tree3239_3314.count = 38400 := countPair tree3239_3276 tree3276_3314 18944 19456 size3239_3276 size3276_3314

theorem size3314_3315 : chunk3314.count = 512 := rfl

theorem size3315_3316 : chunk3315.count = 512 := rfl

def tree3314_3316 : PackedTree := .join chunk3314 chunk3315

theorem size3314_3316 : tree3314_3316.count = 1024 := countPair chunk3314 chunk3315 512 512 size3314_3315 size3315_3316

theorem size3316_3317 : chunk3316.count = 512 := rfl

theorem size3317_3318 : chunk3317.count = 512 := rfl

def tree3316_3318 : PackedTree := .join chunk3316 chunk3317

theorem size3316_3318 : tree3316_3318.count = 1024 := countPair chunk3316 chunk3317 512 512 size3316_3317 size3317_3318

def tree3314_3318 : PackedTree := .join tree3314_3316 tree3316_3318

theorem size3314_3318 : tree3314_3318.count = 2048 := countPair tree3314_3316 tree3316_3318 1024 1024 size3314_3316 size3316_3318

theorem size3318_3319 : chunk3318.count = 512 := rfl

theorem size3319_3320 : chunk3319.count = 512 := rfl

def tree3318_3320 : PackedTree := .join chunk3318 chunk3319

theorem size3318_3320 : tree3318_3320.count = 1024 := countPair chunk3318 chunk3319 512 512 size3318_3319 size3319_3320

theorem size3320_3321 : chunk3320.count = 512 := rfl

theorem size3321_3322 : chunk3321.count = 512 := rfl

theorem size3322_3323 : chunk3322.count = 512 := rfl

def tree3321_3323 : PackedTree := .join chunk3321 chunk3322

theorem size3321_3323 : tree3321_3323.count = 1024 := countPair chunk3321 chunk3322 512 512 size3321_3322 size3322_3323

def tree3320_3323 : PackedTree := .join chunk3320 tree3321_3323

theorem size3320_3323 : tree3320_3323.count = 1536 := countPair chunk3320 tree3321_3323 512 1024 size3320_3321 size3321_3323

def tree3318_3323 : PackedTree := .join tree3318_3320 tree3320_3323

theorem size3318_3323 : tree3318_3323.count = 2560 := countPair tree3318_3320 tree3320_3323 1024 1536 size3318_3320 size3320_3323

def tree3314_3323 : PackedTree := .join tree3314_3318 tree3318_3323

theorem size3314_3323 : tree3314_3323.count = 4608 := countPair tree3314_3318 tree3318_3323 2048 2560 size3314_3318 size3318_3323

theorem size3323_3324 : chunk3323.count = 512 := rfl

theorem size3324_3325 : chunk3324.count = 512 := rfl

def tree3323_3325 : PackedTree := .join chunk3323 chunk3324

theorem size3323_3325 : tree3323_3325.count = 1024 := countPair chunk3323 chunk3324 512 512 size3323_3324 size3324_3325

theorem size3325_3326 : chunk3325.count = 512 := rfl

theorem size3326_3327 : chunk3326.count = 512 := rfl

def tree3325_3327 : PackedTree := .join chunk3325 chunk3326

theorem size3325_3327 : tree3325_3327.count = 1024 := countPair chunk3325 chunk3326 512 512 size3325_3326 size3326_3327

def tree3323_3327 : PackedTree := .join tree3323_3325 tree3325_3327

theorem size3323_3327 : tree3323_3327.count = 2048 := countPair tree3323_3325 tree3325_3327 1024 1024 size3323_3325 size3325_3327

theorem size3327_3328 : chunk3327.count = 512 := rfl

theorem size3328_3329 : chunk3328.count = 512 := rfl

def tree3327_3329 : PackedTree := .join chunk3327 chunk3328

theorem size3327_3329 : tree3327_3329.count = 1024 := countPair chunk3327 chunk3328 512 512 size3327_3328 size3328_3329

theorem size3329_3330 : chunk3329.count = 512 := rfl

theorem size3330_3331 : chunk3330.count = 512 := rfl

theorem size3331_3332 : chunk3331.count = 512 := rfl

def tree3330_3332 : PackedTree := .join chunk3330 chunk3331

theorem size3330_3332 : tree3330_3332.count = 1024 := countPair chunk3330 chunk3331 512 512 size3330_3331 size3331_3332

def tree3329_3332 : PackedTree := .join chunk3329 tree3330_3332

theorem size3329_3332 : tree3329_3332.count = 1536 := countPair chunk3329 tree3330_3332 512 1024 size3329_3330 size3330_3332

def tree3327_3332 : PackedTree := .join tree3327_3329 tree3329_3332

theorem size3327_3332 : tree3327_3332.count = 2560 := countPair tree3327_3329 tree3329_3332 1024 1536 size3327_3329 size3329_3332

def tree3323_3332 : PackedTree := .join tree3323_3327 tree3327_3332

theorem size3323_3332 : tree3323_3332.count = 4608 := countPair tree3323_3327 tree3327_3332 2048 2560 size3323_3327 size3327_3332

def tree3314_3332 : PackedTree := .join tree3314_3323 tree3323_3332

theorem size3314_3332 : tree3314_3332.count = 9216 := countPair tree3314_3323 tree3323_3332 4608 4608 size3314_3323 size3323_3332

theorem size3332_3333 : chunk3332.count = 512 := rfl

theorem size3333_3334 : chunk3333.count = 512 := rfl

def tree3332_3334 : PackedTree := .join chunk3332 chunk3333

theorem size3332_3334 : tree3332_3334.count = 1024 := countPair chunk3332 chunk3333 512 512 size3332_3333 size3333_3334

theorem size3334_3335 : chunk3334.count = 512 := rfl

theorem size3335_3336 : chunk3335.count = 512 := rfl

def tree3334_3336 : PackedTree := .join chunk3334 chunk3335

theorem size3334_3336 : tree3334_3336.count = 1024 := countPair chunk3334 chunk3335 512 512 size3334_3335 size3335_3336

def tree3332_3336 : PackedTree := .join tree3332_3334 tree3334_3336

theorem size3332_3336 : tree3332_3336.count = 2048 := countPair tree3332_3334 tree3334_3336 1024 1024 size3332_3334 size3334_3336

theorem size3336_3337 : chunk3336.count = 512 := rfl

theorem size3337_3338 : chunk3337.count = 512 := rfl

def tree3336_3338 : PackedTree := .join chunk3336 chunk3337

theorem size3336_3338 : tree3336_3338.count = 1024 := countPair chunk3336 chunk3337 512 512 size3336_3337 size3337_3338

theorem size3338_3339 : chunk3338.count = 512 := rfl

theorem size3339_3340 : chunk3339.count = 512 := rfl

theorem size3340_3341 : chunk3340.count = 512 := rfl

def tree3339_3341 : PackedTree := .join chunk3339 chunk3340

theorem size3339_3341 : tree3339_3341.count = 1024 := countPair chunk3339 chunk3340 512 512 size3339_3340 size3340_3341

def tree3338_3341 : PackedTree := .join chunk3338 tree3339_3341

theorem size3338_3341 : tree3338_3341.count = 1536 := countPair chunk3338 tree3339_3341 512 1024 size3338_3339 size3339_3341

def tree3336_3341 : PackedTree := .join tree3336_3338 tree3338_3341

theorem size3336_3341 : tree3336_3341.count = 2560 := countPair tree3336_3338 tree3338_3341 1024 1536 size3336_3338 size3338_3341

def tree3332_3341 : PackedTree := .join tree3332_3336 tree3336_3341

theorem size3332_3341 : tree3332_3341.count = 4608 := countPair tree3332_3336 tree3336_3341 2048 2560 size3332_3336 size3336_3341

theorem size3341_3342 : chunk3341.count = 512 := rfl

theorem size3342_3343 : chunk3342.count = 512 := rfl

def tree3341_3343 : PackedTree := .join chunk3341 chunk3342

theorem size3341_3343 : tree3341_3343.count = 1024 := countPair chunk3341 chunk3342 512 512 size3341_3342 size3342_3343

theorem size3343_3344 : chunk3343.count = 512 := rfl

theorem size3344_3345 : chunk3344.count = 512 := rfl

theorem size3345_3346 : chunk3345.count = 512 := rfl

def tree3344_3346 : PackedTree := .join chunk3344 chunk3345

theorem size3344_3346 : tree3344_3346.count = 1024 := countPair chunk3344 chunk3345 512 512 size3344_3345 size3345_3346

def tree3343_3346 : PackedTree := .join chunk3343 tree3344_3346

theorem size3343_3346 : tree3343_3346.count = 1536 := countPair chunk3343 tree3344_3346 512 1024 size3343_3344 size3344_3346

def tree3341_3346 : PackedTree := .join tree3341_3343 tree3343_3346

theorem size3341_3346 : tree3341_3346.count = 2560 := countPair tree3341_3343 tree3343_3346 1024 1536 size3341_3343 size3343_3346

theorem size3346_3347 : chunk3346.count = 512 := rfl

theorem size3347_3348 : chunk3347.count = 512 := rfl

def tree3346_3348 : PackedTree := .join chunk3346 chunk3347

theorem size3346_3348 : tree3346_3348.count = 1024 := countPair chunk3346 chunk3347 512 512 size3346_3347 size3347_3348

theorem size3348_3349 : chunk3348.count = 512 := rfl

theorem size3349_3350 : chunk3349.count = 512 := rfl

theorem size3350_3351 : chunk3350.count = 512 := rfl

def tree3349_3351 : PackedTree := .join chunk3349 chunk3350

theorem size3349_3351 : tree3349_3351.count = 1024 := countPair chunk3349 chunk3350 512 512 size3349_3350 size3350_3351

def tree3348_3351 : PackedTree := .join chunk3348 tree3349_3351

theorem size3348_3351 : tree3348_3351.count = 1536 := countPair chunk3348 tree3349_3351 512 1024 size3348_3349 size3349_3351

def tree3346_3351 : PackedTree := .join tree3346_3348 tree3348_3351

theorem size3346_3351 : tree3346_3351.count = 2560 := countPair tree3346_3348 tree3348_3351 1024 1536 size3346_3348 size3348_3351

def tree3341_3351 : PackedTree := .join tree3341_3346 tree3346_3351

theorem size3341_3351 : tree3341_3351.count = 5120 := countPair tree3341_3346 tree3346_3351 2560 2560 size3341_3346 size3346_3351

def tree3332_3351 : PackedTree := .join tree3332_3341 tree3341_3351

theorem size3332_3351 : tree3332_3351.count = 9728 := countPair tree3332_3341 tree3341_3351 4608 5120 size3332_3341 size3341_3351

def tree3314_3351 : PackedTree := .join tree3314_3332 tree3332_3351

theorem size3314_3351 : tree3314_3351.count = 18944 := countPair tree3314_3332 tree3332_3351 9216 9728 size3314_3332 size3332_3351

theorem size3351_3352 : chunk3351.count = 512 := rfl

theorem size3352_3353 : chunk3352.count = 512 := rfl

def tree3351_3353 : PackedTree := .join chunk3351 chunk3352

theorem size3351_3353 : tree3351_3353.count = 1024 := countPair chunk3351 chunk3352 512 512 size3351_3352 size3352_3353

theorem size3353_3354 : chunk3353.count = 512 := rfl

theorem size3354_3355 : chunk3354.count = 512 := rfl

def tree3353_3355 : PackedTree := .join chunk3353 chunk3354

theorem size3353_3355 : tree3353_3355.count = 1024 := countPair chunk3353 chunk3354 512 512 size3353_3354 size3354_3355

def tree3351_3355 : PackedTree := .join tree3351_3353 tree3353_3355

theorem size3351_3355 : tree3351_3355.count = 2048 := countPair tree3351_3353 tree3353_3355 1024 1024 size3351_3353 size3353_3355

theorem size3355_3356 : chunk3355.count = 512 := rfl

theorem size3356_3357 : chunk3356.count = 512 := rfl

def tree3355_3357 : PackedTree := .join chunk3355 chunk3356

theorem size3355_3357 : tree3355_3357.count = 1024 := countPair chunk3355 chunk3356 512 512 size3355_3356 size3356_3357

theorem size3357_3358 : chunk3357.count = 512 := rfl

theorem size3358_3359 : chunk3358.count = 512 := rfl

theorem size3359_3360 : chunk3359.count = 512 := rfl

def tree3358_3360 : PackedTree := .join chunk3358 chunk3359

theorem size3358_3360 : tree3358_3360.count = 1024 := countPair chunk3358 chunk3359 512 512 size3358_3359 size3359_3360

def tree3357_3360 : PackedTree := .join chunk3357 tree3358_3360

theorem size3357_3360 : tree3357_3360.count = 1536 := countPair chunk3357 tree3358_3360 512 1024 size3357_3358 size3358_3360

def tree3355_3360 : PackedTree := .join tree3355_3357 tree3357_3360

theorem size3355_3360 : tree3355_3360.count = 2560 := countPair tree3355_3357 tree3357_3360 1024 1536 size3355_3357 size3357_3360

def tree3351_3360 : PackedTree := .join tree3351_3355 tree3355_3360

theorem size3351_3360 : tree3351_3360.count = 4608 := countPair tree3351_3355 tree3355_3360 2048 2560 size3351_3355 size3355_3360

theorem size3360_3361 : chunk3360.count = 512 := rfl

theorem size3361_3362 : chunk3361.count = 512 := rfl

def tree3360_3362 : PackedTree := .join chunk3360 chunk3361

theorem size3360_3362 : tree3360_3362.count = 1024 := countPair chunk3360 chunk3361 512 512 size3360_3361 size3361_3362

theorem size3362_3363 : chunk3362.count = 512 := rfl

theorem size3363_3364 : chunk3363.count = 512 := rfl

theorem size3364_3365 : chunk3364.count = 512 := rfl

def tree3363_3365 : PackedTree := .join chunk3363 chunk3364

theorem size3363_3365 : tree3363_3365.count = 1024 := countPair chunk3363 chunk3364 512 512 size3363_3364 size3364_3365

def tree3362_3365 : PackedTree := .join chunk3362 tree3363_3365

theorem size3362_3365 : tree3362_3365.count = 1536 := countPair chunk3362 tree3363_3365 512 1024 size3362_3363 size3363_3365

def tree3360_3365 : PackedTree := .join tree3360_3362 tree3362_3365

theorem size3360_3365 : tree3360_3365.count = 2560 := countPair tree3360_3362 tree3362_3365 1024 1536 size3360_3362 size3362_3365

theorem size3365_3366 : chunk3365.count = 512 := rfl

theorem size3366_3367 : chunk3366.count = 512 := rfl

def tree3365_3367 : PackedTree := .join chunk3365 chunk3366

theorem size3365_3367 : tree3365_3367.count = 1024 := countPair chunk3365 chunk3366 512 512 size3365_3366 size3366_3367

theorem size3367_3368 : chunk3367.count = 512 := rfl

theorem size3368_3369 : chunk3368.count = 512 := rfl

theorem size3369_3370 : chunk3369.count = 512 := rfl

def tree3368_3370 : PackedTree := .join chunk3368 chunk3369

theorem size3368_3370 : tree3368_3370.count = 1024 := countPair chunk3368 chunk3369 512 512 size3368_3369 size3369_3370

def tree3367_3370 : PackedTree := .join chunk3367 tree3368_3370

theorem size3367_3370 : tree3367_3370.count = 1536 := countPair chunk3367 tree3368_3370 512 1024 size3367_3368 size3368_3370

def tree3365_3370 : PackedTree := .join tree3365_3367 tree3367_3370

theorem size3365_3370 : tree3365_3370.count = 2560 := countPair tree3365_3367 tree3367_3370 1024 1536 size3365_3367 size3367_3370

def tree3360_3370 : PackedTree := .join tree3360_3365 tree3365_3370

theorem size3360_3370 : tree3360_3370.count = 5120 := countPair tree3360_3365 tree3365_3370 2560 2560 size3360_3365 size3365_3370

def tree3351_3370 : PackedTree := .join tree3351_3360 tree3360_3370

theorem size3351_3370 : tree3351_3370.count = 9728 := countPair tree3351_3360 tree3360_3370 4608 5120 size3351_3360 size3360_3370

theorem size3370_3371 : chunk3370.count = 512 := rfl

theorem size3371_3372 : chunk3371.count = 512 := rfl

def tree3370_3372 : PackedTree := .join chunk3370 chunk3371

theorem size3370_3372 : tree3370_3372.count = 1024 := countPair chunk3370 chunk3371 512 512 size3370_3371 size3371_3372

theorem size3372_3373 : chunk3372.count = 512 := rfl

theorem size3373_3374 : chunk3373.count = 512 := rfl

def tree3372_3374 : PackedTree := .join chunk3372 chunk3373

theorem size3372_3374 : tree3372_3374.count = 1024 := countPair chunk3372 chunk3373 512 512 size3372_3373 size3373_3374

def tree3370_3374 : PackedTree := .join tree3370_3372 tree3372_3374

theorem size3370_3374 : tree3370_3374.count = 2048 := countPair tree3370_3372 tree3372_3374 1024 1024 size3370_3372 size3372_3374

theorem size3374_3375 : chunk3374.count = 512 := rfl

theorem size3375_3376 : chunk3375.count = 512 := rfl

def tree3374_3376 : PackedTree := .join chunk3374 chunk3375

theorem size3374_3376 : tree3374_3376.count = 1024 := countPair chunk3374 chunk3375 512 512 size3374_3375 size3375_3376

theorem size3376_3377 : chunk3376.count = 512 := rfl

theorem size3377_3378 : chunk3377.count = 512 := rfl

theorem size3378_3379 : chunk3378.count = 512 := rfl

def tree3377_3379 : PackedTree := .join chunk3377 chunk3378

theorem size3377_3379 : tree3377_3379.count = 1024 := countPair chunk3377 chunk3378 512 512 size3377_3378 size3378_3379

def tree3376_3379 : PackedTree := .join chunk3376 tree3377_3379

theorem size3376_3379 : tree3376_3379.count = 1536 := countPair chunk3376 tree3377_3379 512 1024 size3376_3377 size3377_3379

def tree3374_3379 : PackedTree := .join tree3374_3376 tree3376_3379

theorem size3374_3379 : tree3374_3379.count = 2560 := countPair tree3374_3376 tree3376_3379 1024 1536 size3374_3376 size3376_3379

def tree3370_3379 : PackedTree := .join tree3370_3374 tree3374_3379

theorem size3370_3379 : tree3370_3379.count = 4608 := countPair tree3370_3374 tree3374_3379 2048 2560 size3370_3374 size3374_3379

theorem size3379_3380 : chunk3379.count = 512 := rfl

theorem size3380_3381 : chunk3380.count = 512 := rfl

def tree3379_3381 : PackedTree := .join chunk3379 chunk3380

theorem size3379_3381 : tree3379_3381.count = 1024 := countPair chunk3379 chunk3380 512 512 size3379_3380 size3380_3381

theorem size3381_3382 : chunk3381.count = 512 := rfl

theorem size3382_3383 : chunk3382.count = 512 := rfl

theorem size3383_3384 : chunk3383.count = 512 := rfl

def tree3382_3384 : PackedTree := .join chunk3382 chunk3383

theorem size3382_3384 : tree3382_3384.count = 1024 := countPair chunk3382 chunk3383 512 512 size3382_3383 size3383_3384

def tree3381_3384 : PackedTree := .join chunk3381 tree3382_3384

theorem size3381_3384 : tree3381_3384.count = 1536 := countPair chunk3381 tree3382_3384 512 1024 size3381_3382 size3382_3384

def tree3379_3384 : PackedTree := .join tree3379_3381 tree3381_3384

theorem size3379_3384 : tree3379_3384.count = 2560 := countPair tree3379_3381 tree3381_3384 1024 1536 size3379_3381 size3381_3384

theorem size3384_3385 : chunk3384.count = 512 := rfl

theorem size3385_3386 : chunk3385.count = 512 := rfl

def tree3384_3386 : PackedTree := .join chunk3384 chunk3385

theorem size3384_3386 : tree3384_3386.count = 1024 := countPair chunk3384 chunk3385 512 512 size3384_3385 size3385_3386

theorem size3386_3387 : chunk3386.count = 512 := rfl

theorem size3387_3388 : chunk3387.count = 512 := rfl

theorem size3388_3389 : chunk3388.count = 512 := rfl

def tree3387_3389 : PackedTree := .join chunk3387 chunk3388

theorem size3387_3389 : tree3387_3389.count = 1024 := countPair chunk3387 chunk3388 512 512 size3387_3388 size3388_3389

def tree3386_3389 : PackedTree := .join chunk3386 tree3387_3389

theorem size3386_3389 : tree3386_3389.count = 1536 := countPair chunk3386 tree3387_3389 512 1024 size3386_3387 size3387_3389

def tree3384_3389 : PackedTree := .join tree3384_3386 tree3386_3389

theorem size3384_3389 : tree3384_3389.count = 2560 := countPair tree3384_3386 tree3386_3389 1024 1536 size3384_3386 size3386_3389

def tree3379_3389 : PackedTree := .join tree3379_3384 tree3384_3389

theorem size3379_3389 : tree3379_3389.count = 5120 := countPair tree3379_3384 tree3384_3389 2560 2560 size3379_3384 size3384_3389

def tree3370_3389 : PackedTree := .join tree3370_3379 tree3379_3389

theorem size3370_3389 : tree3370_3389.count = 9728 := countPair tree3370_3379 tree3379_3389 4608 5120 size3370_3379 size3379_3389

def tree3351_3389 : PackedTree := .join tree3351_3370 tree3370_3389

theorem size3351_3389 : tree3351_3389.count = 19456 := countPair tree3351_3370 tree3370_3389 9728 9728 size3351_3370 size3370_3389

def tree3314_3389 : PackedTree := .join tree3314_3351 tree3351_3389

theorem size3314_3389 : tree3314_3389.count = 38400 := countPair tree3314_3351 tree3351_3389 18944 19456 size3314_3351 size3351_3389

def tree3239_3389 : PackedTree := .join tree3239_3314 tree3314_3389

theorem size3239_3389 : tree3239_3389.count = 76800 := countPair tree3239_3314 tree3314_3389 38400 38400 size3239_3314 size3314_3389

def tree3090_3389 : PackedTree := .join tree3090_3239 tree3239_3389

theorem size3090_3389 : tree3090_3389.count = 153088 := countPair tree3090_3239 tree3239_3389 76288 76800 size3090_3239 size3239_3389

def tree2791_3389 : PackedTree := .join tree2791_3090 tree3090_3389

theorem size2791_3389 : tree2791_3389.count = 306176 := countPair tree2791_3090 tree3090_3389 153088 153088 size2791_3090 size3090_3389

theorem size3389_3390 : chunk3389.count = 524 := rfl

def tree2791_3390 : PackedTree := .join tree2791_3389 chunk3389

theorem size2791_3390 : tree2791_3390.count = 306700 := countPair tree2791_3389 chunk3389 306176 524 size2791_3389 size3389_3390

def tree2790_3390 : PackedTree := .join chunk2790 tree2791_3390

theorem size2790_3390 : tree2790_3390.count = 307212 := countPair chunk2790 tree2791_3390 512 306700 size2790_2791 size2791_3390

def tree0015_3390 : PackedTree := .join tree0015_2790 tree2790_3390

theorem size0015_3390 : tree0015_3390.count = 1728012 := countPair tree0015_2790 tree2790_3390 1420800 307212 size0015_2790 size2790_3390

def tree0000_3390 : PackedTree := .join tree0000_0015 tree0015_3390

theorem size0000_3390 : tree0000_3390.count = 1735692 := countPair tree0000_0015 tree0015_3390 7680 1728012 size0000_0015 size0015_3390

end ZiminF37.Lower
