import ZiminF36.Lower.Pilot
import ZiminF36.Lower.Group000
import ZiminF36.Lower.Group008
import ZiminF36.Lower.Group016
import ZiminF36.Lower.Group024
import ZiminF36.Lower.Group032
import ZiminF36.Lower.Group040
import ZiminF36.Lower.Group048
import ZiminF36.Lower.Group056
import ZiminF36.Lower.Group064
import ZiminF36.Lower.Group072
import ZiminF36.Lower.Group080
import ZiminF36.Lower.Group088
import ZiminF36.Lower.Group096
import ZiminF36.Lower.Group104
import ZiminF36.Lower.Group112
import ZiminF36.Lower.Group120
import ZiminF36.Lower.Group128
import ZiminF36.Lower.Group136
import ZiminF36.Lower.Group144
import ZiminF36.Lower.Group152
import ZiminF36.Lower.Group160
import ZiminF36.Lower.Group168
import ZiminF36.Lower.Group176
import ZiminF36.Lower.Group184
import ZiminF36.Lower.Group192
import ZiminF36.Lower.Group200
import ZiminF36.Lower.Group208
import ZiminF36.Lower.Group216
import ZiminF36.Lower.Group224
import ZiminF36.Lower.Group232
import ZiminF36.Lower.Group240

namespace ZiminF36.Lower

theorem span002_004 : coveredStarts anchor 1024 1024 (witness.drop 1024) = true :=
  join 1024 512 512 range002 pilot3

theorem span000_004 : coveredStarts anchor 2048 0 (witness.drop 0) = true :=
  join 0 1024 1024 pilotAdjacent span002_004

theorem span004_007 : coveredStarts anchor 1536 2048 (witness.drop 2048) = true :=
  join 2048 1024 512 pilotPair range006

theorem span007_009 : coveredStarts anchor 1024 3584 (witness.drop 3584) = true :=
  join 3584 512 512 range007 range008

theorem span004_009 : coveredStarts anchor 2560 2048 (witness.drop 2048) = true :=
  join 2048 1536 1024 span004_007 span007_009

theorem span000_009 : coveredStarts anchor 4608 0 (witness.drop 0) = true :=
  join 0 2048 2560 span000_004 span004_009

theorem span009_011 : coveredStarts anchor 1024 4608 (witness.drop 4608) = true :=
  join 4608 512 512 range009 range010

theorem span011_013 : coveredStarts anchor 1024 5632 (witness.drop 5632) = true :=
  join 5632 512 512 range011 range012

theorem span009_013 : coveredStarts anchor 2048 4608 (witness.drop 4608) = true :=
  join 4608 1024 1024 span009_011 span011_013

theorem span013_015 : coveredStarts anchor 1024 6656 (witness.drop 6656) = true :=
  join 6656 512 512 range013 range014

theorem span015_017 : coveredStarts anchor 1024 7680 (witness.drop 7680) = true :=
  join 7680 512 512 range015 range016

theorem span013_017 : coveredStarts anchor 2048 6656 (witness.drop 6656) = true :=
  join 6656 1024 1024 span013_015 span015_017

theorem span009_017 : coveredStarts anchor 4096 4608 (witness.drop 4608) = true :=
  join 4608 2048 2048 span009_013 span013_017

theorem span000_017 : coveredStarts anchor 8704 0 (witness.drop 0) = true :=
  join 0 4608 4096 span000_009 span009_017

theorem span018_020 : coveredStarts anchor 1024 9216 (witness.drop 9216) = true :=
  join 9216 512 512 range018 range019

theorem span017_020 : coveredStarts anchor 1536 8704 (witness.drop 8704) = true :=
  join 8704 512 1024 range017 span018_020

theorem span020_022 : coveredStarts anchor 1024 10240 (witness.drop 10240) = true :=
  join 10240 512 512 range020 range021

theorem span022_024 : coveredStarts anchor 1024 11264 (witness.drop 11264) = true :=
  join 11264 512 512 range022 range023

theorem span020_024 : coveredStarts anchor 2048 10240 (witness.drop 10240) = true :=
  join 10240 1024 1024 span020_022 span022_024

theorem span017_024 : coveredStarts anchor 3584 8704 (witness.drop 8704) = true :=
  join 8704 1536 2048 span017_020 span020_024

theorem span024_026 : coveredStarts anchor 1024 12288 (witness.drop 12288) = true :=
  join 12288 512 512 range024 range025

theorem span026_028 : coveredStarts anchor 1024 13312 (witness.drop 13312) = true :=
  join 13312 512 512 range026 range027

theorem span024_028 : coveredStarts anchor 2048 12288 (witness.drop 12288) = true :=
  join 12288 1024 1024 span024_026 span026_028

theorem span028_030 : coveredStarts anchor 1024 14336 (witness.drop 14336) = true :=
  join 14336 512 512 range028 range029

theorem span030_032 : coveredStarts anchor 1024 15360 (witness.drop 15360) = true :=
  join 15360 512 512 range030 range031

theorem span028_032 : coveredStarts anchor 2048 14336 (witness.drop 14336) = true :=
  join 14336 1024 1024 span028_030 span030_032

theorem span024_032 : coveredStarts anchor 4096 12288 (witness.drop 12288) = true :=
  join 12288 2048 2048 span024_028 span028_032

theorem span017_032 : coveredStarts anchor 7680 8704 (witness.drop 8704) = true :=
  join 8704 3584 4096 span017_024 span024_032

theorem span000_032 : coveredStarts anchor 16384 0 (witness.drop 0) = true :=
  join 0 8704 7680 span000_017 span017_032

theorem span033_035 : coveredStarts anchor 1024 16896 (witness.drop 16896) = true :=
  join 16896 512 512 range033 range034

theorem span032_035 : coveredStarts anchor 1536 16384 (witness.drop 16384) = true :=
  join 16384 512 1024 range032 span033_035

theorem span035_037 : coveredStarts anchor 1024 17920 (witness.drop 17920) = true :=
  join 17920 512 512 range035 range036

theorem span037_039 : coveredStarts anchor 1024 18944 (witness.drop 18944) = true :=
  join 18944 512 512 range037 range038

theorem span035_039 : coveredStarts anchor 2048 17920 (witness.drop 17920) = true :=
  join 17920 1024 1024 span035_037 span037_039

theorem span032_039 : coveredStarts anchor 3584 16384 (witness.drop 16384) = true :=
  join 16384 1536 2048 span032_035 span035_039

theorem span039_041 : coveredStarts anchor 1024 19968 (witness.drop 19968) = true :=
  join 19968 512 512 range039 range040

theorem span041_043 : coveredStarts anchor 1024 20992 (witness.drop 20992) = true :=
  join 20992 512 512 range041 range042

theorem span039_043 : coveredStarts anchor 2048 19968 (witness.drop 19968) = true :=
  join 19968 1024 1024 span039_041 span041_043

theorem span043_045 : coveredStarts anchor 1024 22016 (witness.drop 22016) = true :=
  join 22016 512 512 range043 range044

theorem span045_047 : coveredStarts anchor 1024 23040 (witness.drop 23040) = true :=
  join 23040 512 512 range045 range046

theorem span043_047 : coveredStarts anchor 2048 22016 (witness.drop 22016) = true :=
  join 22016 1024 1024 span043_045 span045_047

theorem span039_047 : coveredStarts anchor 4096 19968 (witness.drop 19968) = true :=
  join 19968 2048 2048 span039_043 span043_047

theorem span032_047 : coveredStarts anchor 7680 16384 (witness.drop 16384) = true :=
  join 16384 3584 4096 span032_039 span039_047

theorem span048_050 : coveredStarts anchor 1024 24576 (witness.drop 24576) = true :=
  join 24576 512 512 range048 range049

theorem span047_050 : coveredStarts anchor 1536 24064 (witness.drop 24064) = true :=
  join 24064 512 1024 range047 span048_050

theorem span050_052 : coveredStarts anchor 1024 25600 (witness.drop 25600) = true :=
  join 25600 512 512 range050 range051

theorem span052_054 : coveredStarts anchor 1024 26624 (witness.drop 26624) = true :=
  join 26624 512 512 range052 range053

theorem span050_054 : coveredStarts anchor 2048 25600 (witness.drop 25600) = true :=
  join 25600 1024 1024 span050_052 span052_054

theorem span047_054 : coveredStarts anchor 3584 24064 (witness.drop 24064) = true :=
  join 24064 1536 2048 span047_050 span050_054

theorem span054_056 : coveredStarts anchor 1024 27648 (witness.drop 27648) = true :=
  join 27648 512 512 range054 range055

theorem span056_058 : coveredStarts anchor 1024 28672 (witness.drop 28672) = true :=
  join 28672 512 512 range056 range057

theorem span054_058 : coveredStarts anchor 2048 27648 (witness.drop 27648) = true :=
  join 27648 1024 1024 span054_056 span056_058

theorem span058_060 : coveredStarts anchor 1024 29696 (witness.drop 29696) = true :=
  join 29696 512 512 range058 range059

theorem span060_062 : coveredStarts anchor 1024 30720 (witness.drop 30720) = true :=
  join 30720 512 512 range060 range061

theorem span058_062 : coveredStarts anchor 2048 29696 (witness.drop 29696) = true :=
  join 29696 1024 1024 span058_060 span060_062

theorem span054_062 : coveredStarts anchor 4096 27648 (witness.drop 27648) = true :=
  join 27648 2048 2048 span054_058 span058_062

theorem span047_062 : coveredStarts anchor 7680 24064 (witness.drop 24064) = true :=
  join 24064 3584 4096 span047_054 span054_062

theorem span032_062 : coveredStarts anchor 15360 16384 (witness.drop 16384) = true :=
  join 16384 7680 7680 span032_047 span047_062

theorem span000_062 : coveredStarts anchor 31744 0 (witness.drop 0) = true :=
  join 0 16384 15360 span000_032 span032_062

theorem span063_065 : coveredStarts anchor 1024 32256 (witness.drop 32256) = true :=
  join 32256 512 512 range063 range064

theorem span062_065 : coveredStarts anchor 1536 31744 (witness.drop 31744) = true :=
  join 31744 512 1024 range062 span063_065

theorem span065_067 : coveredStarts anchor 1024 33280 (witness.drop 33280) = true :=
  join 33280 512 512 range065 range066

theorem span067_069 : coveredStarts anchor 1024 34304 (witness.drop 34304) = true :=
  join 34304 512 512 range067 range068

theorem span065_069 : coveredStarts anchor 2048 33280 (witness.drop 33280) = true :=
  join 33280 1024 1024 span065_067 span067_069

theorem span062_069 : coveredStarts anchor 3584 31744 (witness.drop 31744) = true :=
  join 31744 1536 2048 span062_065 span065_069

theorem span069_071 : coveredStarts anchor 1024 35328 (witness.drop 35328) = true :=
  join 35328 512 512 range069 range070

theorem span071_073 : coveredStarts anchor 1024 36352 (witness.drop 36352) = true :=
  join 36352 512 512 range071 range072

theorem span069_073 : coveredStarts anchor 2048 35328 (witness.drop 35328) = true :=
  join 35328 1024 1024 span069_071 span071_073

theorem span073_075 : coveredStarts anchor 1024 37376 (witness.drop 37376) = true :=
  join 37376 512 512 range073 range074

theorem span075_077 : coveredStarts anchor 1024 38400 (witness.drop 38400) = true :=
  join 38400 512 512 range075 range076

theorem span073_077 : coveredStarts anchor 2048 37376 (witness.drop 37376) = true :=
  join 37376 1024 1024 span073_075 span075_077

theorem span069_077 : coveredStarts anchor 4096 35328 (witness.drop 35328) = true :=
  join 35328 2048 2048 span069_073 span073_077

theorem span062_077 : coveredStarts anchor 7680 31744 (witness.drop 31744) = true :=
  join 31744 3584 4096 span062_069 span069_077

theorem span078_080 : coveredStarts anchor 1024 39936 (witness.drop 39936) = true :=
  join 39936 512 512 range078 range079

theorem span077_080 : coveredStarts anchor 1536 39424 (witness.drop 39424) = true :=
  join 39424 512 1024 range077 span078_080

theorem span080_082 : coveredStarts anchor 1024 40960 (witness.drop 40960) = true :=
  join 40960 512 512 range080 range081

theorem span082_084 : coveredStarts anchor 1024 41984 (witness.drop 41984) = true :=
  join 41984 512 512 range082 range083

theorem span080_084 : coveredStarts anchor 2048 40960 (witness.drop 40960) = true :=
  join 40960 1024 1024 span080_082 span082_084

theorem span077_084 : coveredStarts anchor 3584 39424 (witness.drop 39424) = true :=
  join 39424 1536 2048 span077_080 span080_084

theorem span084_086 : coveredStarts anchor 1024 43008 (witness.drop 43008) = true :=
  join 43008 512 512 range084 range085

theorem span086_088 : coveredStarts anchor 1024 44032 (witness.drop 44032) = true :=
  join 44032 512 512 range086 range087

theorem span084_088 : coveredStarts anchor 2048 43008 (witness.drop 43008) = true :=
  join 43008 1024 1024 span084_086 span086_088

theorem span088_090 : coveredStarts anchor 1024 45056 (witness.drop 45056) = true :=
  join 45056 512 512 range088 range089

theorem span090_092 : coveredStarts anchor 1024 46080 (witness.drop 46080) = true :=
  join 46080 512 512 range090 range091

theorem span088_092 : coveredStarts anchor 2048 45056 (witness.drop 45056) = true :=
  join 45056 1024 1024 span088_090 span090_092

theorem span084_092 : coveredStarts anchor 4096 43008 (witness.drop 43008) = true :=
  join 43008 2048 2048 span084_088 span088_092

theorem span077_092 : coveredStarts anchor 7680 39424 (witness.drop 39424) = true :=
  join 39424 3584 4096 span077_084 span084_092

theorem span062_092 : coveredStarts anchor 15360 31744 (witness.drop 31744) = true :=
  join 31744 7680 7680 span062_077 span077_092

theorem span093_095 : coveredStarts anchor 1024 47616 (witness.drop 47616) = true :=
  join 47616 512 512 range093 range094

theorem span092_095 : coveredStarts anchor 1536 47104 (witness.drop 47104) = true :=
  join 47104 512 1024 range092 span093_095

theorem span095_097 : coveredStarts anchor 1024 48640 (witness.drop 48640) = true :=
  join 48640 512 512 range095 pilot96

theorem span097_099 : coveredStarts anchor 1024 49664 (witness.drop 49664) = true :=
  join 49664 512 512 range097 range098

theorem span095_099 : coveredStarts anchor 2048 48640 (witness.drop 48640) = true :=
  join 48640 1024 1024 span095_097 span097_099

theorem span092_099 : coveredStarts anchor 3584 47104 (witness.drop 47104) = true :=
  join 47104 1536 2048 span092_095 span095_099

theorem span099_101 : coveredStarts anchor 1024 50688 (witness.drop 50688) = true :=
  join 50688 512 512 range099 range100

theorem span101_103 : coveredStarts anchor 1024 51712 (witness.drop 51712) = true :=
  join 51712 512 512 range101 range102

theorem span099_103 : coveredStarts anchor 2048 50688 (witness.drop 50688) = true :=
  join 50688 1024 1024 span099_101 span101_103

theorem span103_105 : coveredStarts anchor 1024 52736 (witness.drop 52736) = true :=
  join 52736 512 512 range103 range104

theorem span105_107 : coveredStarts anchor 1024 53760 (witness.drop 53760) = true :=
  join 53760 512 512 range105 range106

theorem span103_107 : coveredStarts anchor 2048 52736 (witness.drop 52736) = true :=
  join 52736 1024 1024 span103_105 span105_107

theorem span099_107 : coveredStarts anchor 4096 50688 (witness.drop 50688) = true :=
  join 50688 2048 2048 span099_103 span103_107

theorem span092_107 : coveredStarts anchor 7680 47104 (witness.drop 47104) = true :=
  join 47104 3584 4096 span092_099 span099_107

theorem span107_109 : coveredStarts anchor 1024 54784 (witness.drop 54784) = true :=
  join 54784 512 512 range107 range108

theorem span109_111 : coveredStarts anchor 1024 55808 (witness.drop 55808) = true :=
  join 55808 512 512 range109 range110

theorem span107_111 : coveredStarts anchor 2048 54784 (witness.drop 54784) = true :=
  join 54784 1024 1024 span107_109 span109_111

theorem span111_113 : coveredStarts anchor 1024 56832 (witness.drop 56832) = true :=
  join 56832 512 512 range111 range112

theorem span113_115 : coveredStarts anchor 1024 57856 (witness.drop 57856) = true :=
  join 57856 512 512 range113 range114

theorem span111_115 : coveredStarts anchor 2048 56832 (witness.drop 56832) = true :=
  join 56832 1024 1024 span111_113 span113_115

theorem span107_115 : coveredStarts anchor 4096 54784 (witness.drop 54784) = true :=
  join 54784 2048 2048 span107_111 span111_115

theorem span115_117 : coveredStarts anchor 1024 58880 (witness.drop 58880) = true :=
  join 58880 512 512 range115 range116

theorem span117_119 : coveredStarts anchor 1024 59904 (witness.drop 59904) = true :=
  join 59904 512 512 range117 range118

theorem span115_119 : coveredStarts anchor 2048 58880 (witness.drop 58880) = true :=
  join 58880 1024 1024 span115_117 span117_119

theorem span119_121 : coveredStarts anchor 1024 60928 (witness.drop 60928) = true :=
  join 60928 512 512 range119 range120

theorem span121_123 : coveredStarts anchor 1024 61952 (witness.drop 61952) = true :=
  join 61952 512 512 range121 range122

theorem span119_123 : coveredStarts anchor 2048 60928 (witness.drop 60928) = true :=
  join 60928 1024 1024 span119_121 span121_123

theorem span115_123 : coveredStarts anchor 4096 58880 (witness.drop 58880) = true :=
  join 58880 2048 2048 span115_119 span119_123

theorem span107_123 : coveredStarts anchor 8192 54784 (witness.drop 54784) = true :=
  join 54784 4096 4096 span107_115 span115_123

theorem span092_123 : coveredStarts anchor 15872 47104 (witness.drop 47104) = true :=
  join 47104 7680 8192 span092_107 span107_123

theorem span062_123 : coveredStarts anchor 31232 31744 (witness.drop 31744) = true :=
  join 31744 15360 15872 span062_092 span092_123

theorem span000_123 : coveredStarts anchor 62976 0 (witness.drop 0) = true :=
  join 0 31744 31232 span000_062 span062_123

theorem span124_126 : coveredStarts anchor 1024 63488 (witness.drop 63488) = true :=
  join 63488 512 512 range124 range125

theorem span123_126 : coveredStarts anchor 1536 62976 (witness.drop 62976) = true :=
  join 62976 512 1024 range123 span124_126

theorem span126_128 : coveredStarts anchor 1024 64512 (witness.drop 64512) = true :=
  join 64512 512 512 range126 range127

theorem span128_130 : coveredStarts anchor 1024 65536 (witness.drop 65536) = true :=
  join 65536 512 512 range128 range129

theorem span126_130 : coveredStarts anchor 2048 64512 (witness.drop 64512) = true :=
  join 64512 1024 1024 span126_128 span128_130

theorem span123_130 : coveredStarts anchor 3584 62976 (witness.drop 62976) = true :=
  join 62976 1536 2048 span123_126 span126_130

theorem span130_132 : coveredStarts anchor 1024 66560 (witness.drop 66560) = true :=
  join 66560 512 512 range130 range131

theorem span132_134 : coveredStarts anchor 1024 67584 (witness.drop 67584) = true :=
  join 67584 512 512 range132 range133

theorem span130_134 : coveredStarts anchor 2048 66560 (witness.drop 66560) = true :=
  join 66560 1024 1024 span130_132 span132_134

theorem span134_136 : coveredStarts anchor 1024 68608 (witness.drop 68608) = true :=
  join 68608 512 512 range134 range135

theorem span136_138 : coveredStarts anchor 1024 69632 (witness.drop 69632) = true :=
  join 69632 512 512 range136 range137

theorem span134_138 : coveredStarts anchor 2048 68608 (witness.drop 68608) = true :=
  join 68608 1024 1024 span134_136 span136_138

theorem span130_138 : coveredStarts anchor 4096 66560 (witness.drop 66560) = true :=
  join 66560 2048 2048 span130_134 span134_138

theorem span123_138 : coveredStarts anchor 7680 62976 (witness.drop 62976) = true :=
  join 62976 3584 4096 span123_130 span130_138

theorem span139_141 : coveredStarts anchor 1024 71168 (witness.drop 71168) = true :=
  join 71168 512 512 range139 range140

theorem span138_141 : coveredStarts anchor 1536 70656 (witness.drop 70656) = true :=
  join 70656 512 1024 range138 span139_141

theorem span141_143 : coveredStarts anchor 1024 72192 (witness.drop 72192) = true :=
  join 72192 512 512 range141 range142

theorem span143_145 : coveredStarts anchor 1024 73216 (witness.drop 73216) = true :=
  join 73216 512 512 range143 range144

theorem span141_145 : coveredStarts anchor 2048 72192 (witness.drop 72192) = true :=
  join 72192 1024 1024 span141_143 span143_145

theorem span138_145 : coveredStarts anchor 3584 70656 (witness.drop 70656) = true :=
  join 70656 1536 2048 span138_141 span141_145

theorem span145_147 : coveredStarts anchor 1024 74240 (witness.drop 74240) = true :=
  join 74240 512 512 range145 range146

theorem span147_149 : coveredStarts anchor 1024 75264 (witness.drop 75264) = true :=
  join 75264 512 512 range147 range148

theorem span145_149 : coveredStarts anchor 2048 74240 (witness.drop 74240) = true :=
  join 74240 1024 1024 span145_147 span147_149

theorem span149_151 : coveredStarts anchor 1024 76288 (witness.drop 76288) = true :=
  join 76288 512 512 range149 range150

theorem span151_153 : coveredStarts anchor 1024 77312 (witness.drop 77312) = true :=
  join 77312 512 512 range151 range152

theorem span149_153 : coveredStarts anchor 2048 76288 (witness.drop 76288) = true :=
  join 76288 1024 1024 span149_151 span151_153

theorem span145_153 : coveredStarts anchor 4096 74240 (witness.drop 74240) = true :=
  join 74240 2048 2048 span145_149 span149_153

theorem span138_153 : coveredStarts anchor 7680 70656 (witness.drop 70656) = true :=
  join 70656 3584 4096 span138_145 span145_153

theorem span123_153 : coveredStarts anchor 15360 62976 (witness.drop 62976) = true :=
  join 62976 7680 7680 span123_138 span138_153

theorem span154_156 : coveredStarts anchor 1024 78848 (witness.drop 78848) = true :=
  join 78848 512 512 range154 range155

theorem span153_156 : coveredStarts anchor 1536 78336 (witness.drop 78336) = true :=
  join 78336 512 1024 range153 span154_156

theorem span156_158 : coveredStarts anchor 1024 79872 (witness.drop 79872) = true :=
  join 79872 512 512 range156 range157

theorem span158_160 : coveredStarts anchor 1024 80896 (witness.drop 80896) = true :=
  join 80896 512 512 range158 range159

theorem span156_160 : coveredStarts anchor 2048 79872 (witness.drop 79872) = true :=
  join 79872 1024 1024 span156_158 span158_160

theorem span153_160 : coveredStarts anchor 3584 78336 (witness.drop 78336) = true :=
  join 78336 1536 2048 span153_156 span156_160

theorem span160_162 : coveredStarts anchor 1024 81920 (witness.drop 81920) = true :=
  join 81920 512 512 range160 range161

theorem span162_164 : coveredStarts anchor 1024 82944 (witness.drop 82944) = true :=
  join 82944 512 512 range162 range163

theorem span160_164 : coveredStarts anchor 2048 81920 (witness.drop 81920) = true :=
  join 81920 1024 1024 span160_162 span162_164

theorem span164_166 : coveredStarts anchor 1024 83968 (witness.drop 83968) = true :=
  join 83968 512 512 range164 range165

theorem span166_168 : coveredStarts anchor 1024 84992 (witness.drop 84992) = true :=
  join 84992 512 512 range166 range167

theorem span164_168 : coveredStarts anchor 2048 83968 (witness.drop 83968) = true :=
  join 83968 1024 1024 span164_166 span166_168

theorem span160_168 : coveredStarts anchor 4096 81920 (witness.drop 81920) = true :=
  join 81920 2048 2048 span160_164 span164_168

theorem span153_168 : coveredStarts anchor 7680 78336 (witness.drop 78336) = true :=
  join 78336 3584 4096 span153_160 span160_168

theorem span168_170 : coveredStarts anchor 1024 86016 (witness.drop 86016) = true :=
  join 86016 512 512 range168 range169

theorem span170_172 : coveredStarts anchor 1024 87040 (witness.drop 87040) = true :=
  join 87040 512 512 range170 range171

theorem span168_172 : coveredStarts anchor 2048 86016 (witness.drop 86016) = true :=
  join 86016 1024 1024 span168_170 span170_172

theorem span172_174 : coveredStarts anchor 1024 88064 (witness.drop 88064) = true :=
  join 88064 512 512 range172 range173

theorem span174_176 : coveredStarts anchor 1024 89088 (witness.drop 89088) = true :=
  join 89088 512 512 range174 range175

theorem span172_176 : coveredStarts anchor 2048 88064 (witness.drop 88064) = true :=
  join 88064 1024 1024 span172_174 span174_176

theorem span168_176 : coveredStarts anchor 4096 86016 (witness.drop 86016) = true :=
  join 86016 2048 2048 span168_172 span172_176

theorem span176_178 : coveredStarts anchor 1024 90112 (witness.drop 90112) = true :=
  join 90112 512 512 range176 range177

theorem span178_180 : coveredStarts anchor 1024 91136 (witness.drop 91136) = true :=
  join 91136 512 512 range178 range179

theorem span176_180 : coveredStarts anchor 2048 90112 (witness.drop 90112) = true :=
  join 90112 1024 1024 span176_178 span178_180

theorem span180_182 : coveredStarts anchor 1024 92160 (witness.drop 92160) = true :=
  join 92160 512 512 range180 range181

theorem span182_184 : coveredStarts anchor 1024 93184 (witness.drop 93184) = true :=
  join 93184 512 512 range182 range183

theorem span180_184 : coveredStarts anchor 2048 92160 (witness.drop 92160) = true :=
  join 92160 1024 1024 span180_182 span182_184

theorem span176_184 : coveredStarts anchor 4096 90112 (witness.drop 90112) = true :=
  join 90112 2048 2048 span176_180 span180_184

theorem span168_184 : coveredStarts anchor 8192 86016 (witness.drop 86016) = true :=
  join 86016 4096 4096 span168_176 span176_184

theorem span153_184 : coveredStarts anchor 15872 78336 (witness.drop 78336) = true :=
  join 78336 7680 8192 span153_168 span168_184

theorem span123_184 : coveredStarts anchor 31232 62976 (witness.drop 62976) = true :=
  join 62976 15360 15872 span123_153 span153_184

theorem span185_187 : coveredStarts anchor 1024 94720 (witness.drop 94720) = true :=
  join 94720 512 512 range185 range186

theorem span184_187 : coveredStarts anchor 1536 94208 (witness.drop 94208) = true :=
  join 94208 512 1024 range184 span185_187

theorem span187_189 : coveredStarts anchor 1024 95744 (witness.drop 95744) = true :=
  join 95744 512 512 range187 range188

theorem span189_191 : coveredStarts anchor 1024 96768 (witness.drop 96768) = true :=
  join 96768 512 512 range189 range190

theorem span187_191 : coveredStarts anchor 2048 95744 (witness.drop 95744) = true :=
  join 95744 1024 1024 span187_189 span189_191

theorem span184_191 : coveredStarts anchor 3584 94208 (witness.drop 94208) = true :=
  join 94208 1536 2048 span184_187 span187_191

theorem span191_193 : coveredStarts anchor 1024 97792 (witness.drop 97792) = true :=
  join 97792 512 512 range191 range192

theorem span193_195 : coveredStarts anchor 1024 98816 (witness.drop 98816) = true :=
  join 98816 512 512 range193 range194

theorem span191_195 : coveredStarts anchor 2048 97792 (witness.drop 97792) = true :=
  join 97792 1024 1024 span191_193 span193_195

theorem span195_197 : coveredStarts anchor 1024 99840 (witness.drop 99840) = true :=
  join 99840 512 512 range195 range196

theorem span197_199 : coveredStarts anchor 1024 100864 (witness.drop 100864) = true :=
  join 100864 512 512 range197 range198

theorem span195_199 : coveredStarts anchor 2048 99840 (witness.drop 99840) = true :=
  join 99840 1024 1024 span195_197 span197_199

theorem span191_199 : coveredStarts anchor 4096 97792 (witness.drop 97792) = true :=
  join 97792 2048 2048 span191_195 span195_199

theorem span184_199 : coveredStarts anchor 7680 94208 (witness.drop 94208) = true :=
  join 94208 3584 4096 span184_191 span191_199

theorem span200_202 : coveredStarts anchor 1024 102400 (witness.drop 102400) = true :=
  join 102400 512 512 pilotFar range201

theorem span199_202 : coveredStarts anchor 1536 101888 (witness.drop 101888) = true :=
  join 101888 512 1024 range199 span200_202

theorem span202_204 : coveredStarts anchor 1024 103424 (witness.drop 103424) = true :=
  join 103424 512 512 range202 range203

theorem span204_206 : coveredStarts anchor 1024 104448 (witness.drop 104448) = true :=
  join 104448 512 512 range204 range205

theorem span202_206 : coveredStarts anchor 2048 103424 (witness.drop 103424) = true :=
  join 103424 1024 1024 span202_204 span204_206

theorem span199_206 : coveredStarts anchor 3584 101888 (witness.drop 101888) = true :=
  join 101888 1536 2048 span199_202 span202_206

theorem span206_208 : coveredStarts anchor 1024 105472 (witness.drop 105472) = true :=
  join 105472 512 512 range206 range207

theorem span208_210 : coveredStarts anchor 1024 106496 (witness.drop 106496) = true :=
  join 106496 512 512 range208 range209

theorem span206_210 : coveredStarts anchor 2048 105472 (witness.drop 105472) = true :=
  join 105472 1024 1024 span206_208 span208_210

theorem span210_212 : coveredStarts anchor 1024 107520 (witness.drop 107520) = true :=
  join 107520 512 512 range210 range211

theorem span212_214 : coveredStarts anchor 1024 108544 (witness.drop 108544) = true :=
  join 108544 512 512 range212 range213

theorem span210_214 : coveredStarts anchor 2048 107520 (witness.drop 107520) = true :=
  join 107520 1024 1024 span210_212 span212_214

theorem span206_214 : coveredStarts anchor 4096 105472 (witness.drop 105472) = true :=
  join 105472 2048 2048 span206_210 span210_214

theorem span199_214 : coveredStarts anchor 7680 101888 (witness.drop 101888) = true :=
  join 101888 3584 4096 span199_206 span206_214

theorem span184_214 : coveredStarts anchor 15360 94208 (witness.drop 94208) = true :=
  join 94208 7680 7680 span184_199 span199_214

theorem span215_217 : coveredStarts anchor 1024 110080 (witness.drop 110080) = true :=
  join 110080 512 512 range215 range216

theorem span214_217 : coveredStarts anchor 1536 109568 (witness.drop 109568) = true :=
  join 109568 512 1024 range214 span215_217

theorem span217_219 : coveredStarts anchor 1024 111104 (witness.drop 111104) = true :=
  join 111104 512 512 range217 range218

theorem span219_221 : coveredStarts anchor 1024 112128 (witness.drop 112128) = true :=
  join 112128 512 512 range219 range220

theorem span217_221 : coveredStarts anchor 2048 111104 (witness.drop 111104) = true :=
  join 111104 1024 1024 span217_219 span219_221

theorem span214_221 : coveredStarts anchor 3584 109568 (witness.drop 109568) = true :=
  join 109568 1536 2048 span214_217 span217_221

theorem span221_223 : coveredStarts anchor 1024 113152 (witness.drop 113152) = true :=
  join 113152 512 512 range221 range222

theorem span223_225 : coveredStarts anchor 1024 114176 (witness.drop 114176) = true :=
  join 114176 512 512 range223 range224

theorem span221_225 : coveredStarts anchor 2048 113152 (witness.drop 113152) = true :=
  join 113152 1024 1024 span221_223 span223_225

theorem span225_227 : coveredStarts anchor 1024 115200 (witness.drop 115200) = true :=
  join 115200 512 512 range225 range226

theorem span227_229 : coveredStarts anchor 1024 116224 (witness.drop 116224) = true :=
  join 116224 512 512 range227 range228

theorem span225_229 : coveredStarts anchor 2048 115200 (witness.drop 115200) = true :=
  join 115200 1024 1024 span225_227 span227_229

theorem span221_229 : coveredStarts anchor 4096 113152 (witness.drop 113152) = true :=
  join 113152 2048 2048 span221_225 span225_229

theorem span214_229 : coveredStarts anchor 7680 109568 (witness.drop 109568) = true :=
  join 109568 3584 4096 span214_221 span221_229

theorem span229_231 : coveredStarts anchor 1024 117248 (witness.drop 117248) = true :=
  join 117248 512 512 range229 range230

theorem span231_233 : coveredStarts anchor 1024 118272 (witness.drop 118272) = true :=
  join 118272 512 512 range231 range232

theorem span229_233 : coveredStarts anchor 2048 117248 (witness.drop 117248) = true :=
  join 117248 1024 1024 span229_231 span231_233

theorem span233_235 : coveredStarts anchor 1024 119296 (witness.drop 119296) = true :=
  join 119296 512 512 range233 range234

theorem span235_237 : coveredStarts anchor 1024 120320 (witness.drop 120320) = true :=
  join 120320 512 512 range235 range236

theorem span233_237 : coveredStarts anchor 2048 119296 (witness.drop 119296) = true :=
  join 119296 1024 1024 span233_235 span235_237

theorem span229_237 : coveredStarts anchor 4096 117248 (witness.drop 117248) = true :=
  join 117248 2048 2048 span229_233 span233_237

theorem span237_239 : coveredStarts anchor 1024 121344 (witness.drop 121344) = true :=
  join 121344 512 512 range237 range238

theorem span239_241 : coveredStarts anchor 1024 122368 (witness.drop 122368) = true :=
  join 122368 512 512 range239 range240

theorem span237_241 : coveredStarts anchor 2048 121344 (witness.drop 121344) = true :=
  join 121344 1024 1024 span237_239 span239_241

theorem span241_243 : coveredStarts anchor 1024 123392 (witness.drop 123392) = true :=
  join 123392 512 512 range241 range242

theorem span243_245 : coveredStarts anchor 858 124416 (witness.drop 124416) = true :=
  join 124416 512 346 range243 pilot244

theorem span241_245 : coveredStarts anchor 1882 123392 (witness.drop 123392) = true :=
  join 123392 1024 858 span241_243 span243_245

theorem span237_245 : coveredStarts anchor 3930 121344 (witness.drop 121344) = true :=
  join 121344 2048 1882 span237_241 span241_245

theorem span229_245 : coveredStarts anchor 8026 117248 (witness.drop 117248) = true :=
  join 117248 4096 3930 span229_237 span237_245

theorem span214_245 : coveredStarts anchor 15706 109568 (witness.drop 109568) = true :=
  join 109568 7680 8026 span214_229 span229_245

theorem span184_245 : coveredStarts anchor 31066 94208 (witness.drop 94208) = true :=
  join 94208 15360 15706 span184_214 span214_245

theorem span123_245 : coveredStarts anchor 62298 62976 (witness.drop 62976) = true :=
  join 62976 31232 31066 span123_184 span184_245

theorem span000_245 : coveredStarts anchor 125274 0 (witness.drop 0) = true :=
  join 0 62976 62298 span000_123 span123_245

end ZiminF36.Lower
