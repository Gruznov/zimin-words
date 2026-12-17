import ZiminF37.Lower.Merge11

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem span3078_3081 : coveredStarts anchor 1536 1575936 (witness.drop 1575936) = true :=
  join 1575936 512 1024 range3078 span3079_3081

theorem span3081_3083 : coveredStarts anchor 1024 1577472 (witness.drop 1577472) = true :=
  join 1577472 512 512 range3081 range3082

theorem span3083_3085 : coveredStarts anchor 1024 1578496 (witness.drop 1578496) = true :=
  join 1578496 512 512 range3083 range3084

theorem span3081_3085 : coveredStarts anchor 2048 1577472 (witness.drop 1577472) = true :=
  join 1577472 1024 1024 span3081_3083 span3083_3085

theorem span3078_3085 : coveredStarts anchor 3584 1575936 (witness.drop 1575936) = true :=
  join 1575936 1536 2048 span3078_3081 span3081_3085

theorem span3072_3085 : coveredStarts anchor 6656 1572864 (witness.drop 1572864) = true :=
  join 1572864 3072 3584 span3072_3078 span3078_3085

theorem span3086_3088 : coveredStarts anchor 1024 1580032 (witness.drop 1580032) = true :=
  join 1580032 512 512 range3086 range3087

theorem span3085_3088 : coveredStarts anchor 1536 1579520 (witness.drop 1579520) = true :=
  join 1579520 512 1024 range3085 span3086_3088

theorem span3089_3091 : coveredStarts anchor 1024 1581568 (witness.drop 1581568) = true :=
  join 1581568 512 512 range3089 range3090

theorem span3088_3091 : coveredStarts anchor 1536 1581056 (witness.drop 1581056) = true :=
  join 1581056 512 1024 range3088 span3089_3091

theorem span3085_3091 : coveredStarts anchor 3072 1579520 (witness.drop 1579520) = true :=
  join 1579520 1536 1536 span3085_3088 span3088_3091

theorem span3092_3094 : coveredStarts anchor 1024 1583104 (witness.drop 1583104) = true :=
  join 1583104 512 512 range3092 range3093

theorem span3091_3094 : coveredStarts anchor 1536 1582592 (witness.drop 1582592) = true :=
  join 1582592 512 1024 range3091 span3092_3094

theorem span3094_3096 : coveredStarts anchor 1024 1584128 (witness.drop 1584128) = true :=
  join 1584128 512 512 range3094 range3095

theorem span3096_3098 : coveredStarts anchor 1024 1585152 (witness.drop 1585152) = true :=
  join 1585152 512 512 range3096 range3097

theorem span3094_3098 : coveredStarts anchor 2048 1584128 (witness.drop 1584128) = true :=
  join 1584128 1024 1024 span3094_3096 span3096_3098

theorem span3091_3098 : coveredStarts anchor 3584 1582592 (witness.drop 1582592) = true :=
  join 1582592 1536 2048 span3091_3094 span3094_3098

theorem span3085_3098 : coveredStarts anchor 6656 1579520 (witness.drop 1579520) = true :=
  join 1579520 3072 3584 span3085_3091 span3091_3098

theorem span3072_3098 : coveredStarts anchor 13312 1572864 (witness.drop 1572864) = true :=
  join 1572864 6656 6656 span3072_3085 span3085_3098

theorem span3099_3101 : coveredStarts anchor 1024 1586688 (witness.drop 1586688) = true :=
  join 1586688 512 512 range3099 range3100

theorem span3098_3101 : coveredStarts anchor 1536 1586176 (witness.drop 1586176) = true :=
  join 1586176 512 1024 range3098 span3099_3101

theorem span3102_3104 : coveredStarts anchor 1024 1588224 (witness.drop 1588224) = true :=
  join 1588224 512 512 range3102 range3103

theorem span3101_3104 : coveredStarts anchor 1536 1587712 (witness.drop 1587712) = true :=
  join 1587712 512 1024 range3101 span3102_3104

theorem span3098_3104 : coveredStarts anchor 3072 1586176 (witness.drop 1586176) = true :=
  join 1586176 1536 1536 span3098_3101 span3101_3104

theorem span3105_3107 : coveredStarts anchor 1024 1589760 (witness.drop 1589760) = true :=
  join 1589760 512 512 range3105 range3106

theorem span3104_3107 : coveredStarts anchor 1536 1589248 (witness.drop 1589248) = true :=
  join 1589248 512 1024 range3104 span3105_3107

theorem span3107_3109 : coveredStarts anchor 1024 1590784 (witness.drop 1590784) = true :=
  join 1590784 512 512 range3107 range3108

theorem span3109_3111 : coveredStarts anchor 1024 1591808 (witness.drop 1591808) = true :=
  join 1591808 512 512 range3109 range3110

theorem span3107_3111 : coveredStarts anchor 2048 1590784 (witness.drop 1590784) = true :=
  join 1590784 1024 1024 span3107_3109 span3109_3111

theorem span3104_3111 : coveredStarts anchor 3584 1589248 (witness.drop 1589248) = true :=
  join 1589248 1536 2048 span3104_3107 span3107_3111

theorem span3098_3111 : coveredStarts anchor 6656 1586176 (witness.drop 1586176) = true :=
  join 1586176 3072 3584 span3098_3104 span3104_3111

theorem span3112_3114 : coveredStarts anchor 1024 1593344 (witness.drop 1593344) = true :=
  join 1593344 512 512 range3112 range3113

theorem span3111_3114 : coveredStarts anchor 1536 1592832 (witness.drop 1592832) = true :=
  join 1592832 512 1024 range3111 span3112_3114

theorem span3114_3116 : coveredStarts anchor 1024 1594368 (witness.drop 1594368) = true :=
  join 1594368 512 512 range3114 range3115

theorem span3116_3118 : coveredStarts anchor 1024 1595392 (witness.drop 1595392) = true :=
  join 1595392 512 512 range3116 range3117

theorem span3114_3118 : coveredStarts anchor 2048 1594368 (witness.drop 1594368) = true :=
  join 1594368 1024 1024 span3114_3116 span3116_3118

theorem span3111_3118 : coveredStarts anchor 3584 1592832 (witness.drop 1592832) = true :=
  join 1592832 1536 2048 span3111_3114 span3114_3118

theorem span3119_3121 : coveredStarts anchor 1024 1596928 (witness.drop 1596928) = true :=
  join 1596928 512 512 range3119 range3120

theorem span3118_3121 : coveredStarts anchor 1536 1596416 (witness.drop 1596416) = true :=
  join 1596416 512 1024 range3118 span3119_3121

theorem span3121_3123 : coveredStarts anchor 1024 1597952 (witness.drop 1597952) = true :=
  join 1597952 512 512 range3121 range3122

theorem span3123_3125 : coveredStarts anchor 1024 1598976 (witness.drop 1598976) = true :=
  join 1598976 512 512 range3123 range3124

theorem span3121_3125 : coveredStarts anchor 2048 1597952 (witness.drop 1597952) = true :=
  join 1597952 1024 1024 span3121_3123 span3123_3125

theorem span3118_3125 : coveredStarts anchor 3584 1596416 (witness.drop 1596416) = true :=
  join 1596416 1536 2048 span3118_3121 span3121_3125

theorem span3111_3125 : coveredStarts anchor 7168 1592832 (witness.drop 1592832) = true :=
  join 1592832 3584 3584 span3111_3118 span3118_3125

theorem span3098_3125 : coveredStarts anchor 13824 1586176 (witness.drop 1586176) = true :=
  join 1586176 6656 7168 span3098_3111 span3111_3125

theorem span3072_3125 : coveredStarts anchor 27136 1572864 (witness.drop 1572864) = true :=
  join 1572864 13312 13824 span3072_3098 span3098_3125

theorem span3126_3128 : coveredStarts anchor 1024 1600512 (witness.drop 1600512) = true :=
  join 1600512 512 512 range3126 range3127

theorem span3125_3128 : coveredStarts anchor 1536 1600000 (witness.drop 1600000) = true :=
  join 1600000 512 1024 range3125 span3126_3128

theorem span3129_3131 : coveredStarts anchor 1024 1602048 (witness.drop 1602048) = true :=
  join 1602048 512 512 range3129 range3130

theorem span3128_3131 : coveredStarts anchor 1536 1601536 (witness.drop 1601536) = true :=
  join 1601536 512 1024 range3128 span3129_3131

theorem span3125_3131 : coveredStarts anchor 3072 1600000 (witness.drop 1600000) = true :=
  join 1600000 1536 1536 span3125_3128 span3128_3131

theorem span3132_3134 : coveredStarts anchor 1024 1603584 (witness.drop 1603584) = true :=
  join 1603584 512 512 range3132 range3133

theorem span3131_3134 : coveredStarts anchor 1536 1603072 (witness.drop 1603072) = true :=
  join 1603072 512 1024 range3131 span3132_3134

theorem span3134_3136 : coveredStarts anchor 1024 1604608 (witness.drop 1604608) = true :=
  join 1604608 512 512 range3134 range3135

theorem span3136_3138 : coveredStarts anchor 1024 1605632 (witness.drop 1605632) = true :=
  join 1605632 512 512 range3136 range3137

theorem span3134_3138 : coveredStarts anchor 2048 1604608 (witness.drop 1604608) = true :=
  join 1604608 1024 1024 span3134_3136 span3136_3138

theorem span3131_3138 : coveredStarts anchor 3584 1603072 (witness.drop 1603072) = true :=
  join 1603072 1536 2048 span3131_3134 span3134_3138

theorem span3125_3138 : coveredStarts anchor 6656 1600000 (witness.drop 1600000) = true :=
  join 1600000 3072 3584 span3125_3131 span3131_3138

theorem span3139_3141 : coveredStarts anchor 1024 1607168 (witness.drop 1607168) = true :=
  join 1607168 512 512 range3139 range3140

theorem span3138_3141 : coveredStarts anchor 1536 1606656 (witness.drop 1606656) = true :=
  join 1606656 512 1024 range3138 span3139_3141

theorem span3142_3144 : coveredStarts anchor 1024 1608704 (witness.drop 1608704) = true :=
  join 1608704 512 512 range3142 range3143

theorem span3141_3144 : coveredStarts anchor 1536 1608192 (witness.drop 1608192) = true :=
  join 1608192 512 1024 range3141 span3142_3144

theorem span3138_3144 : coveredStarts anchor 3072 1606656 (witness.drop 1606656) = true :=
  join 1606656 1536 1536 span3138_3141 span3141_3144

theorem span3145_3147 : coveredStarts anchor 1024 1610240 (witness.drop 1610240) = true :=
  join 1610240 512 512 range3145 range3146

theorem span3144_3147 : coveredStarts anchor 1536 1609728 (witness.drop 1609728) = true :=
  join 1609728 512 1024 range3144 span3145_3147

theorem span3147_3149 : coveredStarts anchor 1024 1611264 (witness.drop 1611264) = true :=
  join 1611264 512 512 range3147 range3148

theorem span3149_3151 : coveredStarts anchor 1024 1612288 (witness.drop 1612288) = true :=
  join 1612288 512 512 range3149 range3150

theorem span3147_3151 : coveredStarts anchor 2048 1611264 (witness.drop 1611264) = true :=
  join 1611264 1024 1024 span3147_3149 span3149_3151

theorem span3144_3151 : coveredStarts anchor 3584 1609728 (witness.drop 1609728) = true :=
  join 1609728 1536 2048 span3144_3147 span3147_3151

theorem span3138_3151 : coveredStarts anchor 6656 1606656 (witness.drop 1606656) = true :=
  join 1606656 3072 3584 span3138_3144 span3144_3151

theorem span3125_3151 : coveredStarts anchor 13312 1600000 (witness.drop 1600000) = true :=
  join 1600000 6656 6656 span3125_3138 span3138_3151

theorem span3152_3154 : coveredStarts anchor 1024 1613824 (witness.drop 1613824) = true :=
  join 1613824 512 512 range3152 range3153

theorem span3151_3154 : coveredStarts anchor 1536 1613312 (witness.drop 1613312) = true :=
  join 1613312 512 1024 range3151 span3152_3154

theorem span3155_3157 : coveredStarts anchor 1024 1615360 (witness.drop 1615360) = true :=
  join 1615360 512 512 range3155 range3156

theorem span3154_3157 : coveredStarts anchor 1536 1614848 (witness.drop 1614848) = true :=
  join 1614848 512 1024 range3154 span3155_3157

theorem span3151_3157 : coveredStarts anchor 3072 1613312 (witness.drop 1613312) = true :=
  join 1613312 1536 1536 span3151_3154 span3154_3157

theorem span3158_3160 : coveredStarts anchor 1024 1616896 (witness.drop 1616896) = true :=
  join 1616896 512 512 range3158 range3159

theorem span3157_3160 : coveredStarts anchor 1536 1616384 (witness.drop 1616384) = true :=
  join 1616384 512 1024 range3157 span3158_3160

theorem span3160_3162 : coveredStarts anchor 1024 1617920 (witness.drop 1617920) = true :=
  join 1617920 512 512 range3160 range3161

theorem span3162_3164 : coveredStarts anchor 1024 1618944 (witness.drop 1618944) = true :=
  join 1618944 512 512 range3162 range3163

theorem span3160_3164 : coveredStarts anchor 2048 1617920 (witness.drop 1617920) = true :=
  join 1617920 1024 1024 span3160_3162 span3162_3164

theorem span3157_3164 : coveredStarts anchor 3584 1616384 (witness.drop 1616384) = true :=
  join 1616384 1536 2048 span3157_3160 span3160_3164

theorem span3151_3164 : coveredStarts anchor 6656 1613312 (witness.drop 1613312) = true :=
  join 1613312 3072 3584 span3151_3157 span3157_3164

theorem span3165_3167 : coveredStarts anchor 1024 1620480 (witness.drop 1620480) = true :=
  join 1620480 512 512 range3165 range3166

theorem span3164_3167 : coveredStarts anchor 1536 1619968 (witness.drop 1619968) = true :=
  join 1619968 512 1024 range3164 span3165_3167

theorem span3167_3169 : coveredStarts anchor 1024 1621504 (witness.drop 1621504) = true :=
  join 1621504 512 512 range3167 range3168

theorem span3169_3171 : coveredStarts anchor 1024 1622528 (witness.drop 1622528) = true :=
  join 1622528 512 512 range3169 range3170

theorem span3167_3171 : coveredStarts anchor 2048 1621504 (witness.drop 1621504) = true :=
  join 1621504 1024 1024 span3167_3169 span3169_3171

theorem span3164_3171 : coveredStarts anchor 3584 1619968 (witness.drop 1619968) = true :=
  join 1619968 1536 2048 span3164_3167 span3167_3171

theorem span3172_3174 : coveredStarts anchor 1024 1624064 (witness.drop 1624064) = true :=
  join 1624064 512 512 range3172 range3173

theorem span3171_3174 : coveredStarts anchor 1536 1623552 (witness.drop 1623552) = true :=
  join 1623552 512 1024 range3171 span3172_3174

theorem span3174_3176 : coveredStarts anchor 1024 1625088 (witness.drop 1625088) = true :=
  join 1625088 512 512 range3174 range3175

theorem span3176_3178 : coveredStarts anchor 1024 1626112 (witness.drop 1626112) = true :=
  join 1626112 512 512 range3176 range3177

theorem span3174_3178 : coveredStarts anchor 2048 1625088 (witness.drop 1625088) = true :=
  join 1625088 1024 1024 span3174_3176 span3176_3178

theorem span3171_3178 : coveredStarts anchor 3584 1623552 (witness.drop 1623552) = true :=
  join 1623552 1536 2048 span3171_3174 span3174_3178

theorem span3164_3178 : coveredStarts anchor 7168 1619968 (witness.drop 1619968) = true :=
  join 1619968 3584 3584 span3164_3171 span3171_3178

theorem span3151_3178 : coveredStarts anchor 13824 1613312 (witness.drop 1613312) = true :=
  join 1613312 6656 7168 span3151_3164 span3164_3178

theorem span3125_3178 : coveredStarts anchor 27136 1600000 (witness.drop 1600000) = true :=
  join 1600000 13312 13824 span3125_3151 span3151_3178

theorem span3072_3178 : coveredStarts anchor 54272 1572864 (witness.drop 1572864) = true :=
  join 1572864 27136 27136 span3072_3125 span3125_3178

theorem span2966_3178 : coveredStarts anchor 108544 1518592 (witness.drop 1518592) = true :=
  join 1518592 54272 54272 span2966_3072 span3072_3178

theorem span3179_3181 : coveredStarts anchor 1024 1627648 (witness.drop 1627648) = true :=
  join 1627648 512 512 range3179 range3180

theorem span3178_3181 : coveredStarts anchor 1536 1627136 (witness.drop 1627136) = true :=
  join 1627136 512 1024 range3178 span3179_3181

theorem span3182_3184 : coveredStarts anchor 1024 1629184 (witness.drop 1629184) = true :=
  join 1629184 512 512 range3182 range3183

theorem span3181_3184 : coveredStarts anchor 1536 1628672 (witness.drop 1628672) = true :=
  join 1628672 512 1024 range3181 span3182_3184

theorem span3178_3184 : coveredStarts anchor 3072 1627136 (witness.drop 1627136) = true :=
  join 1627136 1536 1536 span3178_3181 span3181_3184

theorem span3185_3187 : coveredStarts anchor 1024 1630720 (witness.drop 1630720) = true :=
  join 1630720 512 512 range3185 range3186

theorem span3184_3187 : coveredStarts anchor 1536 1630208 (witness.drop 1630208) = true :=
  join 1630208 512 1024 range3184 span3185_3187

theorem span3187_3189 : coveredStarts anchor 1024 1631744 (witness.drop 1631744) = true :=
  join 1631744 512 512 range3187 range3188

theorem span3189_3191 : coveredStarts anchor 1024 1632768 (witness.drop 1632768) = true :=
  join 1632768 512 512 range3189 range3190

theorem span3187_3191 : coveredStarts anchor 2048 1631744 (witness.drop 1631744) = true :=
  join 1631744 1024 1024 span3187_3189 span3189_3191

theorem span3184_3191 : coveredStarts anchor 3584 1630208 (witness.drop 1630208) = true :=
  join 1630208 1536 2048 span3184_3187 span3187_3191

theorem span3178_3191 : coveredStarts anchor 6656 1627136 (witness.drop 1627136) = true :=
  join 1627136 3072 3584 span3178_3184 span3184_3191

theorem span3192_3194 : coveredStarts anchor 1024 1634304 (witness.drop 1634304) = true :=
  join 1634304 512 512 range3192 range3193

theorem span3191_3194 : coveredStarts anchor 1536 1633792 (witness.drop 1633792) = true :=
  join 1633792 512 1024 range3191 span3192_3194

theorem span3195_3197 : coveredStarts anchor 1024 1635840 (witness.drop 1635840) = true :=
  join 1635840 512 512 range3195 range3196

theorem span3194_3197 : coveredStarts anchor 1536 1635328 (witness.drop 1635328) = true :=
  join 1635328 512 1024 range3194 span3195_3197

theorem span3191_3197 : coveredStarts anchor 3072 1633792 (witness.drop 1633792) = true :=
  join 1633792 1536 1536 span3191_3194 span3194_3197

theorem span3198_3200 : coveredStarts anchor 1024 1637376 (witness.drop 1637376) = true :=
  join 1637376 512 512 range3198 range3199

theorem span3197_3200 : coveredStarts anchor 1536 1636864 (witness.drop 1636864) = true :=
  join 1636864 512 1024 range3197 span3198_3200

theorem span3200_3202 : coveredStarts anchor 1024 1638400 (witness.drop 1638400) = true :=
  join 1638400 512 512 range3200 range3201

theorem span3202_3204 : coveredStarts anchor 1024 1639424 (witness.drop 1639424) = true :=
  join 1639424 512 512 range3202 range3203

theorem span3200_3204 : coveredStarts anchor 2048 1638400 (witness.drop 1638400) = true :=
  join 1638400 1024 1024 span3200_3202 span3202_3204

theorem span3197_3204 : coveredStarts anchor 3584 1636864 (witness.drop 1636864) = true :=
  join 1636864 1536 2048 span3197_3200 span3200_3204

theorem span3191_3204 : coveredStarts anchor 6656 1633792 (witness.drop 1633792) = true :=
  join 1633792 3072 3584 span3191_3197 span3197_3204

theorem span3178_3204 : coveredStarts anchor 13312 1627136 (witness.drop 1627136) = true :=
  join 1627136 6656 6656 span3178_3191 span3191_3204

theorem span3205_3207 : coveredStarts anchor 1024 1640960 (witness.drop 1640960) = true :=
  join 1640960 512 512 range3205 range3206

theorem span3204_3207 : coveredStarts anchor 1536 1640448 (witness.drop 1640448) = true :=
  join 1640448 512 1024 range3204 span3205_3207

theorem span3208_3210 : coveredStarts anchor 1024 1642496 (witness.drop 1642496) = true :=
  join 1642496 512 512 range3208 range3209

theorem span3207_3210 : coveredStarts anchor 1536 1641984 (witness.drop 1641984) = true :=
  join 1641984 512 1024 range3207 span3208_3210

theorem span3204_3210 : coveredStarts anchor 3072 1640448 (witness.drop 1640448) = true :=
  join 1640448 1536 1536 span3204_3207 span3207_3210

theorem span3211_3213 : coveredStarts anchor 1024 1644032 (witness.drop 1644032) = true :=
  join 1644032 512 512 range3211 range3212

theorem span3210_3213 : coveredStarts anchor 1536 1643520 (witness.drop 1643520) = true :=
  join 1643520 512 1024 range3210 span3211_3213

theorem span3213_3215 : coveredStarts anchor 1024 1645056 (witness.drop 1645056) = true :=
  join 1645056 512 512 range3213 range3214

theorem span3215_3217 : coveredStarts anchor 1024 1646080 (witness.drop 1646080) = true :=
  join 1646080 512 512 range3215 range3216

theorem span3213_3217 : coveredStarts anchor 2048 1645056 (witness.drop 1645056) = true :=
  join 1645056 1024 1024 span3213_3215 span3215_3217

theorem span3210_3217 : coveredStarts anchor 3584 1643520 (witness.drop 1643520) = true :=
  join 1643520 1536 2048 span3210_3213 span3213_3217

theorem span3204_3217 : coveredStarts anchor 6656 1640448 (witness.drop 1640448) = true :=
  join 1640448 3072 3584 span3204_3210 span3210_3217

theorem span3218_3220 : coveredStarts anchor 1024 1647616 (witness.drop 1647616) = true :=
  join 1647616 512 512 range3218 range3219

theorem span3217_3220 : coveredStarts anchor 1536 1647104 (witness.drop 1647104) = true :=
  join 1647104 512 1024 range3217 span3218_3220

theorem span3220_3222 : coveredStarts anchor 1024 1648640 (witness.drop 1648640) = true :=
  join 1648640 512 512 range3220 range3221

theorem span3222_3224 : coveredStarts anchor 1024 1649664 (witness.drop 1649664) = true :=
  join 1649664 512 512 range3222 range3223

theorem span3220_3224 : coveredStarts anchor 2048 1648640 (witness.drop 1648640) = true :=
  join 1648640 1024 1024 span3220_3222 span3222_3224

theorem span3217_3224 : coveredStarts anchor 3584 1647104 (witness.drop 1647104) = true :=
  join 1647104 1536 2048 span3217_3220 span3220_3224

theorem span3225_3227 : coveredStarts anchor 1024 1651200 (witness.drop 1651200) = true :=
  join 1651200 512 512 range3225 range3226

theorem span3224_3227 : coveredStarts anchor 1536 1650688 (witness.drop 1650688) = true :=
  join 1650688 512 1024 range3224 span3225_3227

theorem span3227_3229 : coveredStarts anchor 1024 1652224 (witness.drop 1652224) = true :=
  join 1652224 512 512 range3227 range3228

theorem span3229_3231 : coveredStarts anchor 1024 1653248 (witness.drop 1653248) = true :=
  join 1653248 512 512 range3229 range3230

theorem span3227_3231 : coveredStarts anchor 2048 1652224 (witness.drop 1652224) = true :=
  join 1652224 1024 1024 span3227_3229 span3229_3231

theorem span3224_3231 : coveredStarts anchor 3584 1650688 (witness.drop 1650688) = true :=
  join 1650688 1536 2048 span3224_3227 span3227_3231

theorem span3217_3231 : coveredStarts anchor 7168 1647104 (witness.drop 1647104) = true :=
  join 1647104 3584 3584 span3217_3224 span3224_3231

theorem span3204_3231 : coveredStarts anchor 13824 1640448 (witness.drop 1640448) = true :=
  join 1640448 6656 7168 span3204_3217 span3217_3231

theorem span3178_3231 : coveredStarts anchor 27136 1627136 (witness.drop 1627136) = true :=
  join 1627136 13312 13824 span3178_3204 span3204_3231

theorem span3232_3234 : coveredStarts anchor 1024 1654784 (witness.drop 1654784) = true :=
  join 1654784 512 512 range3232 range3233

theorem span3231_3234 : coveredStarts anchor 1536 1654272 (witness.drop 1654272) = true :=
  join 1654272 512 1024 range3231 span3232_3234

theorem span3235_3237 : coveredStarts anchor 1024 1656320 (witness.drop 1656320) = true :=
  join 1656320 512 512 range3235 range3236

theorem span3234_3237 : coveredStarts anchor 1536 1655808 (witness.drop 1655808) = true :=
  join 1655808 512 1024 range3234 span3235_3237

theorem span3231_3237 : coveredStarts anchor 3072 1654272 (witness.drop 1654272) = true :=
  join 1654272 1536 1536 span3231_3234 span3234_3237

theorem span3238_3240 : coveredStarts anchor 1024 1657856 (witness.drop 1657856) = true :=
  join 1657856 512 512 range3238 range3239

theorem span3237_3240 : coveredStarts anchor 1536 1657344 (witness.drop 1657344) = true :=
  join 1657344 512 1024 range3237 span3238_3240

theorem span3240_3242 : coveredStarts anchor 1024 1658880 (witness.drop 1658880) = true :=
  join 1658880 512 512 range3240 range3241

theorem span3242_3244 : coveredStarts anchor 1024 1659904 (witness.drop 1659904) = true :=
  join 1659904 512 512 range3242 range3243

theorem span3240_3244 : coveredStarts anchor 2048 1658880 (witness.drop 1658880) = true :=
  join 1658880 1024 1024 span3240_3242 span3242_3244

theorem span3237_3244 : coveredStarts anchor 3584 1657344 (witness.drop 1657344) = true :=
  join 1657344 1536 2048 span3237_3240 span3240_3244

theorem span3231_3244 : coveredStarts anchor 6656 1654272 (witness.drop 1654272) = true :=
  join 1654272 3072 3584 span3231_3237 span3237_3244

theorem span3245_3247 : coveredStarts anchor 1024 1661440 (witness.drop 1661440) = true :=
  join 1661440 512 512 range3245 range3246

theorem span3244_3247 : coveredStarts anchor 1536 1660928 (witness.drop 1660928) = true :=
  join 1660928 512 1024 range3244 span3245_3247

theorem span3248_3250 : coveredStarts anchor 1024 1662976 (witness.drop 1662976) = true :=
  join 1662976 512 512 range3248 range3249

theorem span3247_3250 : coveredStarts anchor 1536 1662464 (witness.drop 1662464) = true :=
  join 1662464 512 1024 range3247 span3248_3250

theorem span3244_3250 : coveredStarts anchor 3072 1660928 (witness.drop 1660928) = true :=
  join 1660928 1536 1536 span3244_3247 span3247_3250

theorem span3251_3253 : coveredStarts anchor 1024 1664512 (witness.drop 1664512) = true :=
  join 1664512 512 512 range3251 range3252

theorem span3250_3253 : coveredStarts anchor 1536 1664000 (witness.drop 1664000) = true :=
  join 1664000 512 1024 range3250 span3251_3253

theorem span3253_3255 : coveredStarts anchor 1024 1665536 (witness.drop 1665536) = true :=
  join 1665536 512 512 range3253 range3254

theorem span3255_3257 : coveredStarts anchor 1024 1666560 (witness.drop 1666560) = true :=
  join 1666560 512 512 range3255 range3256

theorem span3253_3257 : coveredStarts anchor 2048 1665536 (witness.drop 1665536) = true :=
  join 1665536 1024 1024 span3253_3255 span3255_3257

theorem span3250_3257 : coveredStarts anchor 3584 1664000 (witness.drop 1664000) = true :=
  join 1664000 1536 2048 span3250_3253 span3253_3257

theorem span3244_3257 : coveredStarts anchor 6656 1660928 (witness.drop 1660928) = true :=
  join 1660928 3072 3584 span3244_3250 span3250_3257

theorem span3231_3257 : coveredStarts anchor 13312 1654272 (witness.drop 1654272) = true :=
  join 1654272 6656 6656 span3231_3244 span3244_3257

theorem span3258_3260 : coveredStarts anchor 1024 1668096 (witness.drop 1668096) = true :=
  join 1668096 512 512 range3258 range3259

theorem span3257_3260 : coveredStarts anchor 1536 1667584 (witness.drop 1667584) = true :=
  join 1667584 512 1024 range3257 span3258_3260

theorem span3261_3263 : coveredStarts anchor 1024 1669632 (witness.drop 1669632) = true :=
  join 1669632 512 512 range3261 range3262

theorem span3260_3263 : coveredStarts anchor 1536 1669120 (witness.drop 1669120) = true :=
  join 1669120 512 1024 range3260 span3261_3263

theorem span3257_3263 : coveredStarts anchor 3072 1667584 (witness.drop 1667584) = true :=
  join 1667584 1536 1536 span3257_3260 span3260_3263

theorem span3264_3266 : coveredStarts anchor 1024 1671168 (witness.drop 1671168) = true :=
  join 1671168 512 512 range3264 range3265

theorem span3263_3266 : coveredStarts anchor 1536 1670656 (witness.drop 1670656) = true :=
  join 1670656 512 1024 range3263 span3264_3266

theorem span3266_3268 : coveredStarts anchor 1024 1672192 (witness.drop 1672192) = true :=
  join 1672192 512 512 range3266 range3267

theorem span3268_3270 : coveredStarts anchor 1024 1673216 (witness.drop 1673216) = true :=
  join 1673216 512 512 range3268 range3269

theorem span3266_3270 : coveredStarts anchor 2048 1672192 (witness.drop 1672192) = true :=
  join 1672192 1024 1024 span3266_3268 span3268_3270

theorem span3263_3270 : coveredStarts anchor 3584 1670656 (witness.drop 1670656) = true :=
  join 1670656 1536 2048 span3263_3266 span3266_3270

theorem span3257_3270 : coveredStarts anchor 6656 1667584 (witness.drop 1667584) = true :=
  join 1667584 3072 3584 span3257_3263 span3263_3270

theorem span3271_3273 : coveredStarts anchor 1024 1674752 (witness.drop 1674752) = true :=
  join 1674752 512 512 range3271 range3272

theorem span3270_3273 : coveredStarts anchor 1536 1674240 (witness.drop 1674240) = true :=
  join 1674240 512 1024 range3270 span3271_3273

theorem span3273_3275 : coveredStarts anchor 1024 1675776 (witness.drop 1675776) = true :=
  join 1675776 512 512 range3273 range3274

theorem span3275_3277 : coveredStarts anchor 1024 1676800 (witness.drop 1676800) = true :=
  join 1676800 512 512 range3275 range3276

theorem span3273_3277 : coveredStarts anchor 2048 1675776 (witness.drop 1675776) = true :=
  join 1675776 1024 1024 span3273_3275 span3275_3277

theorem span3270_3277 : coveredStarts anchor 3584 1674240 (witness.drop 1674240) = true :=
  join 1674240 1536 2048 span3270_3273 span3273_3277

theorem span3278_3280 : coveredStarts anchor 1024 1678336 (witness.drop 1678336) = true :=
  join 1678336 512 512 range3278 range3279

theorem span3277_3280 : coveredStarts anchor 1536 1677824 (witness.drop 1677824) = true :=
  join 1677824 512 1024 range3277 span3278_3280

theorem span3280_3282 : coveredStarts anchor 1024 1679360 (witness.drop 1679360) = true :=
  join 1679360 512 512 range3280 range3281

theorem span3282_3284 : coveredStarts anchor 1024 1680384 (witness.drop 1680384) = true :=
  join 1680384 512 512 range3282 range3283

theorem span3280_3284 : coveredStarts anchor 2048 1679360 (witness.drop 1679360) = true :=
  join 1679360 1024 1024 span3280_3282 span3282_3284

theorem span3277_3284 : coveredStarts anchor 3584 1677824 (witness.drop 1677824) = true :=
  join 1677824 1536 2048 span3277_3280 span3280_3284

theorem span3270_3284 : coveredStarts anchor 7168 1674240 (witness.drop 1674240) = true :=
  join 1674240 3584 3584 span3270_3277 span3277_3284

theorem span3257_3284 : coveredStarts anchor 13824 1667584 (witness.drop 1667584) = true :=
  join 1667584 6656 7168 span3257_3270 span3270_3284

theorem span3231_3284 : coveredStarts anchor 27136 1654272 (witness.drop 1654272) = true :=
  join 1654272 13312 13824 span3231_3257 span3257_3284

theorem span3178_3284 : coveredStarts anchor 54272 1627136 (witness.drop 1627136) = true :=
  join 1627136 27136 27136 span3178_3231 span3231_3284

theorem span3285_3287 : coveredStarts anchor 1024 1681920 (witness.drop 1681920) = true :=
  join 1681920 512 512 range3285 range3286

theorem span3284_3287 : coveredStarts anchor 1536 1681408 (witness.drop 1681408) = true :=
  join 1681408 512 1024 range3284 span3285_3287

theorem span3288_3290 : coveredStarts anchor 1024 1683456 (witness.drop 1683456) = true :=
  join 1683456 512 512 range3288 range3289

theorem span3287_3290 : coveredStarts anchor 1536 1682944 (witness.drop 1682944) = true :=
  join 1682944 512 1024 range3287 span3288_3290

theorem span3284_3290 : coveredStarts anchor 3072 1681408 (witness.drop 1681408) = true :=
  join 1681408 1536 1536 span3284_3287 span3287_3290

theorem span3291_3293 : coveredStarts anchor 1024 1684992 (witness.drop 1684992) = true :=
  join 1684992 512 512 range3291 range3292

theorem span3290_3293 : coveredStarts anchor 1536 1684480 (witness.drop 1684480) = true :=
  join 1684480 512 1024 range3290 span3291_3293

theorem span3293_3295 : coveredStarts anchor 1024 1686016 (witness.drop 1686016) = true :=
  join 1686016 512 512 range3293 range3294

theorem span3295_3297 : coveredStarts anchor 1024 1687040 (witness.drop 1687040) = true :=
  join 1687040 512 512 range3295 range3296

theorem span3293_3297 : coveredStarts anchor 2048 1686016 (witness.drop 1686016) = true :=
  join 1686016 1024 1024 span3293_3295 span3295_3297

theorem span3290_3297 : coveredStarts anchor 3584 1684480 (witness.drop 1684480) = true :=
  join 1684480 1536 2048 span3290_3293 span3293_3297

theorem span3284_3297 : coveredStarts anchor 6656 1681408 (witness.drop 1681408) = true :=
  join 1681408 3072 3584 span3284_3290 span3290_3297

theorem span3298_3300 : coveredStarts anchor 1024 1688576 (witness.drop 1688576) = true :=
  join 1688576 512 512 range3298 range3299

theorem span3297_3300 : coveredStarts anchor 1536 1688064 (witness.drop 1688064) = true :=
  join 1688064 512 1024 range3297 span3298_3300

theorem span3301_3303 : coveredStarts anchor 1024 1690112 (witness.drop 1690112) = true :=
  join 1690112 512 512 range3301 range3302

theorem span3300_3303 : coveredStarts anchor 1536 1689600 (witness.drop 1689600) = true :=
  join 1689600 512 1024 range3300 span3301_3303

theorem span3297_3303 : coveredStarts anchor 3072 1688064 (witness.drop 1688064) = true :=
  join 1688064 1536 1536 span3297_3300 span3300_3303

theorem span3304_3306 : coveredStarts anchor 1024 1691648 (witness.drop 1691648) = true :=
  join 1691648 512 512 range3304 range3305

theorem span3303_3306 : coveredStarts anchor 1536 1691136 (witness.drop 1691136) = true :=
  join 1691136 512 1024 range3303 span3304_3306

theorem span3306_3308 : coveredStarts anchor 1024 1692672 (witness.drop 1692672) = true :=
  join 1692672 512 512 range3306 range3307

theorem span3308_3310 : coveredStarts anchor 1024 1693696 (witness.drop 1693696) = true :=
  join 1693696 512 512 range3308 range3309

theorem span3306_3310 : coveredStarts anchor 2048 1692672 (witness.drop 1692672) = true :=
  join 1692672 1024 1024 span3306_3308 span3308_3310

theorem span3303_3310 : coveredStarts anchor 3584 1691136 (witness.drop 1691136) = true :=
  join 1691136 1536 2048 span3303_3306 span3306_3310

theorem span3297_3310 : coveredStarts anchor 6656 1688064 (witness.drop 1688064) = true :=
  join 1688064 3072 3584 span3297_3303 span3303_3310

theorem span3284_3310 : coveredStarts anchor 13312 1681408 (witness.drop 1681408) = true :=
  join 1681408 6656 6656 span3284_3297 span3297_3310

theorem span3311_3313 : coveredStarts anchor 1024 1695232 (witness.drop 1695232) = true :=
  join 1695232 512 512 range3311 range3312

theorem span3310_3313 : coveredStarts anchor 1536 1694720 (witness.drop 1694720) = true :=
  join 1694720 512 1024 range3310 span3311_3313

theorem span3314_3316 : coveredStarts anchor 1024 1696768 (witness.drop 1696768) = true :=
  join 1696768 512 512 range3314 range3315

theorem span3313_3316 : coveredStarts anchor 1536 1696256 (witness.drop 1696256) = true :=
  join 1696256 512 1024 range3313 span3314_3316

theorem span3310_3316 : coveredStarts anchor 3072 1694720 (witness.drop 1694720) = true :=
  join 1694720 1536 1536 span3310_3313 span3313_3316

theorem span3317_3319 : coveredStarts anchor 1024 1698304 (witness.drop 1698304) = true :=
  join 1698304 512 512 range3317 range3318

theorem span3316_3319 : coveredStarts anchor 1536 1697792 (witness.drop 1697792) = true :=
  join 1697792 512 1024 range3316 span3317_3319

theorem span3319_3321 : coveredStarts anchor 1024 1699328 (witness.drop 1699328) = true :=
  join 1699328 512 512 range3319 range3320

theorem span3321_3323 : coveredStarts anchor 1024 1700352 (witness.drop 1700352) = true :=
  join 1700352 512 512 range3321 range3322

theorem span3319_3323 : coveredStarts anchor 2048 1699328 (witness.drop 1699328) = true :=
  join 1699328 1024 1024 span3319_3321 span3321_3323

theorem span3316_3323 : coveredStarts anchor 3584 1697792 (witness.drop 1697792) = true :=
  join 1697792 1536 2048 span3316_3319 span3319_3323

theorem span3310_3323 : coveredStarts anchor 6656 1694720 (witness.drop 1694720) = true :=
  join 1694720 3072 3584 span3310_3316 span3316_3323

theorem span3324_3326 : coveredStarts anchor 1024 1701888 (witness.drop 1701888) = true :=
  join 1701888 512 512 range3324 range3325

theorem span3323_3326 : coveredStarts anchor 1536 1701376 (witness.drop 1701376) = true :=
  join 1701376 512 1024 range3323 span3324_3326

theorem span3326_3328 : coveredStarts anchor 1024 1702912 (witness.drop 1702912) = true :=
  join 1702912 512 512 range3326 range3327

theorem span3328_3330 : coveredStarts anchor 1024 1703936 (witness.drop 1703936) = true :=
  join 1703936 512 512 range3328 range3329

theorem span3326_3330 : coveredStarts anchor 2048 1702912 (witness.drop 1702912) = true :=
  join 1702912 1024 1024 span3326_3328 span3328_3330

theorem span3323_3330 : coveredStarts anchor 3584 1701376 (witness.drop 1701376) = true :=
  join 1701376 1536 2048 span3323_3326 span3326_3330

theorem span3331_3333 : coveredStarts anchor 1024 1705472 (witness.drop 1705472) = true :=
  join 1705472 512 512 range3331 range3332

theorem span3330_3333 : coveredStarts anchor 1536 1704960 (witness.drop 1704960) = true :=
  join 1704960 512 1024 range3330 span3331_3333

theorem span3333_3335 : coveredStarts anchor 1024 1706496 (witness.drop 1706496) = true :=
  join 1706496 512 512 range3333 range3334

theorem span3335_3337 : coveredStarts anchor 1024 1707520 (witness.drop 1707520) = true :=
  join 1707520 512 512 range3335 range3336

theorem span3333_3337 : coveredStarts anchor 2048 1706496 (witness.drop 1706496) = true :=
  join 1706496 1024 1024 span3333_3335 span3335_3337

theorem span3330_3337 : coveredStarts anchor 3584 1704960 (witness.drop 1704960) = true :=
  join 1704960 1536 2048 span3330_3333 span3333_3337

theorem span3323_3337 : coveredStarts anchor 7168 1701376 (witness.drop 1701376) = true :=
  join 1701376 3584 3584 span3323_3330 span3330_3337

theorem span3310_3337 : coveredStarts anchor 13824 1694720 (witness.drop 1694720) = true :=
  join 1694720 6656 7168 span3310_3323 span3323_3337

end ZiminF37.Lower
