import ZiminF37.Lower.Address

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem size0000_0001 : chunk0000.count = 512 := rfl

theorem size0001_0002 : chunk0001.count = 512 := rfl

def tree0000_0002 : PackedTree := .join chunk0000 chunk0001

theorem size0000_0002 : tree0000_0002.count = 1024 := countPair chunk0000 chunk0001 512 512 size0000_0001 size0001_0002

theorem size0002_0003 : chunk0002.count = 512 := rfl

theorem size0003_0004 : chunk0003.count = 512 := rfl

theorem size0004_0005 : chunk0004.count = 512 := rfl

def tree0003_0005 : PackedTree := .join chunk0003 chunk0004

theorem size0003_0005 : tree0003_0005.count = 1024 := countPair chunk0003 chunk0004 512 512 size0003_0004 size0004_0005

theorem size0005_0006 : chunk0005.count = 512 := rfl

theorem size0006_0007 : chunk0006.count = 512 := rfl

theorem size0007_0008 : chunk0007.count = 512 := rfl

def tree0006_0008 : PackedTree := .join chunk0006 chunk0007

theorem size0006_0008 : tree0006_0008.count = 1024 := countPair chunk0006 chunk0007 512 512 size0006_0007 size0007_0008

def tree0005_0008 : PackedTree := .join chunk0005 tree0006_0008

theorem size0005_0008 : tree0005_0008.count = 1536 := countPair chunk0005 tree0006_0008 512 1024 size0005_0006 size0006_0008

def tree0003_0008 : PackedTree := .join tree0003_0005 tree0005_0008

theorem size0003_0008 : tree0003_0008.count = 2560 := countPair tree0003_0005 tree0005_0008 1024 1536 size0003_0005 size0005_0008

theorem size0008_0009 : chunk0008.count = 512 := rfl

theorem size0009_0010 : chunk0009.count = 512 := rfl

theorem size0010_0011 : chunk0010.count = 512 := rfl

def tree0009_0011 : PackedTree := .join chunk0009 chunk0010

theorem size0009_0011 : tree0009_0011.count = 1024 := countPair chunk0009 chunk0010 512 512 size0009_0010 size0010_0011

def tree0008_0011 : PackedTree := .join chunk0008 tree0009_0011

theorem size0008_0011 : tree0008_0011.count = 1536 := countPair chunk0008 tree0009_0011 512 1024 size0008_0009 size0009_0011

theorem size0011_0012 : chunk0011.count = 512 := rfl

theorem size0012_0013 : chunk0012.count = 512 := rfl

theorem size0013_0014 : chunk0013.count = 512 := rfl

def tree0012_0014 : PackedTree := .join chunk0012 chunk0013

theorem size0012_0014 : tree0012_0014.count = 1024 := countPair chunk0012 chunk0013 512 512 size0012_0013 size0013_0014

def tree0011_0014 : PackedTree := .join chunk0011 tree0012_0014

theorem size0011_0014 : tree0011_0014.count = 1536 := countPair chunk0011 tree0012_0014 512 1024 size0011_0012 size0012_0014

def tree0008_0014 : PackedTree := .join tree0008_0011 tree0011_0014

theorem size0008_0014 : tree0008_0014.count = 3072 := countPair tree0008_0011 tree0011_0014 1536 1536 size0008_0011 size0011_0014

def tree0003_0014 : PackedTree := .join tree0003_0008 tree0008_0014

theorem size0003_0014 : tree0003_0014.count = 5632 := countPair tree0003_0008 tree0008_0014 2560 3072 size0003_0008 size0008_0014

theorem size0014_0015 : chunk0014.count = 512 := rfl

def tree0003_0015 : PackedTree := .join tree0003_0014 chunk0014

theorem size0003_0015 : tree0003_0015.count = 6144 := countPair tree0003_0014 chunk0014 5632 512 size0003_0014 size0014_0015

def tree0002_0015 : PackedTree := .join chunk0002 tree0003_0015

theorem size0002_0015 : tree0002_0015.count = 6656 := countPair chunk0002 tree0003_0015 512 6144 size0002_0003 size0003_0015

def tree0000_0015 : PackedTree := .join tree0000_0002 tree0002_0015

theorem size0000_0015 : tree0000_0015.count = 7680 := countPair tree0000_0002 tree0002_0015 1024 6656 size0000_0002 size0002_0015

theorem size0015_0016 : chunk0015.count = 512 := rfl

theorem size0016_0017 : chunk0016.count = 512 := rfl

theorem size0017_0018 : chunk0017.count = 512 := rfl

def tree0016_0018 : PackedTree := .join chunk0016 chunk0017

theorem size0016_0018 : tree0016_0018.count = 1024 := countPair chunk0016 chunk0017 512 512 size0016_0017 size0017_0018

theorem size0018_0019 : chunk0018.count = 512 := rfl

theorem size0019_0020 : chunk0019.count = 512 := rfl

theorem size0020_0021 : chunk0020.count = 512 := rfl

def tree0019_0021 : PackedTree := .join chunk0019 chunk0020

theorem size0019_0021 : tree0019_0021.count = 1024 := countPair chunk0019 chunk0020 512 512 size0019_0020 size0020_0021

def tree0018_0021 : PackedTree := .join chunk0018 tree0019_0021

theorem size0018_0021 : tree0018_0021.count = 1536 := countPair chunk0018 tree0019_0021 512 1024 size0018_0019 size0019_0021

def tree0016_0021 : PackedTree := .join tree0016_0018 tree0018_0021

theorem size0016_0021 : tree0016_0021.count = 2560 := countPair tree0016_0018 tree0018_0021 1024 1536 size0016_0018 size0018_0021

theorem size0021_0022 : chunk0021.count = 512 := rfl

theorem size0022_0023 : chunk0022.count = 512 := rfl

def tree0021_0023 : PackedTree := .join chunk0021 chunk0022

theorem size0021_0023 : tree0021_0023.count = 1024 := countPair chunk0021 chunk0022 512 512 size0021_0022 size0022_0023

theorem size0023_0024 : chunk0023.count = 512 := rfl

theorem size0024_0025 : chunk0024.count = 512 := rfl

theorem size0025_0026 : chunk0025.count = 512 := rfl

def tree0024_0026 : PackedTree := .join chunk0024 chunk0025

theorem size0024_0026 : tree0024_0026.count = 1024 := countPair chunk0024 chunk0025 512 512 size0024_0025 size0025_0026

def tree0023_0026 : PackedTree := .join chunk0023 tree0024_0026

theorem size0023_0026 : tree0023_0026.count = 1536 := countPair chunk0023 tree0024_0026 512 1024 size0023_0024 size0024_0026

def tree0021_0026 : PackedTree := .join tree0021_0023 tree0023_0026

theorem size0021_0026 : tree0021_0026.count = 2560 := countPair tree0021_0023 tree0023_0026 1024 1536 size0021_0023 size0023_0026

def tree0016_0026 : PackedTree := .join tree0016_0021 tree0021_0026

theorem size0016_0026 : tree0016_0026.count = 5120 := countPair tree0016_0021 tree0021_0026 2560 2560 size0016_0021 size0021_0026

theorem size0026_0027 : chunk0026.count = 512 := rfl

theorem size0027_0028 : chunk0027.count = 512 := rfl

def tree0026_0028 : PackedTree := .join chunk0026 chunk0027

theorem size0026_0028 : tree0026_0028.count = 1024 := countPair chunk0026 chunk0027 512 512 size0026_0027 size0027_0028

theorem size0028_0029 : chunk0028.count = 512 := rfl

theorem size0029_0030 : chunk0029.count = 512 := rfl

theorem size0030_0031 : chunk0030.count = 512 := rfl

def tree0029_0031 : PackedTree := .join chunk0029 chunk0030

theorem size0029_0031 : tree0029_0031.count = 1024 := countPair chunk0029 chunk0030 512 512 size0029_0030 size0030_0031

def tree0028_0031 : PackedTree := .join chunk0028 tree0029_0031

theorem size0028_0031 : tree0028_0031.count = 1536 := countPair chunk0028 tree0029_0031 512 1024 size0028_0029 size0029_0031

def tree0026_0031 : PackedTree := .join tree0026_0028 tree0028_0031

theorem size0026_0031 : tree0026_0031.count = 2560 := countPair tree0026_0028 tree0028_0031 1024 1536 size0026_0028 size0028_0031

theorem size0031_0032 : chunk0031.count = 512 := rfl

theorem size0032_0033 : chunk0032.count = 512 := rfl

theorem size0033_0034 : chunk0033.count = 512 := rfl

def tree0032_0034 : PackedTree := .join chunk0032 chunk0033

theorem size0032_0034 : tree0032_0034.count = 1024 := countPair chunk0032 chunk0033 512 512 size0032_0033 size0033_0034

def tree0031_0034 : PackedTree := .join chunk0031 tree0032_0034

theorem size0031_0034 : tree0031_0034.count = 1536 := countPair chunk0031 tree0032_0034 512 1024 size0031_0032 size0032_0034

theorem size0034_0035 : chunk0034.count = 512 := rfl

theorem size0035_0036 : chunk0035.count = 512 := rfl

theorem size0036_0037 : chunk0036.count = 512 := rfl

def tree0035_0037 : PackedTree := .join chunk0035 chunk0036

theorem size0035_0037 : tree0035_0037.count = 1024 := countPair chunk0035 chunk0036 512 512 size0035_0036 size0036_0037

def tree0034_0037 : PackedTree := .join chunk0034 tree0035_0037

theorem size0034_0037 : tree0034_0037.count = 1536 := countPair chunk0034 tree0035_0037 512 1024 size0034_0035 size0035_0037

def tree0031_0037 : PackedTree := .join tree0031_0034 tree0034_0037

theorem size0031_0037 : tree0031_0037.count = 3072 := countPair tree0031_0034 tree0034_0037 1536 1536 size0031_0034 size0034_0037

def tree0026_0037 : PackedTree := .join tree0026_0031 tree0031_0037

theorem size0026_0037 : tree0026_0037.count = 5632 := countPair tree0026_0031 tree0031_0037 2560 3072 size0026_0031 size0031_0037

def tree0016_0037 : PackedTree := .join tree0016_0026 tree0026_0037

theorem size0016_0037 : tree0016_0037.count = 10752 := countPair tree0016_0026 tree0026_0037 5120 5632 size0016_0026 size0026_0037

theorem size0037_0038 : chunk0037.count = 512 := rfl

theorem size0038_0039 : chunk0038.count = 512 := rfl

def tree0037_0039 : PackedTree := .join chunk0037 chunk0038

theorem size0037_0039 : tree0037_0039.count = 1024 := countPair chunk0037 chunk0038 512 512 size0037_0038 size0038_0039

theorem size0039_0040 : chunk0039.count = 512 := rfl

theorem size0040_0041 : chunk0040.count = 512 := rfl

theorem size0041_0042 : chunk0041.count = 512 := rfl

def tree0040_0042 : PackedTree := .join chunk0040 chunk0041

theorem size0040_0042 : tree0040_0042.count = 1024 := countPair chunk0040 chunk0041 512 512 size0040_0041 size0041_0042

def tree0039_0042 : PackedTree := .join chunk0039 tree0040_0042

theorem size0039_0042 : tree0039_0042.count = 1536 := countPair chunk0039 tree0040_0042 512 1024 size0039_0040 size0040_0042

def tree0037_0042 : PackedTree := .join tree0037_0039 tree0039_0042

theorem size0037_0042 : tree0037_0042.count = 2560 := countPair tree0037_0039 tree0039_0042 1024 1536 size0037_0039 size0039_0042

theorem size0042_0043 : chunk0042.count = 512 := rfl

theorem size0043_0044 : chunk0043.count = 512 := rfl

theorem size0044_0045 : chunk0044.count = 512 := rfl

def tree0043_0045 : PackedTree := .join chunk0043 chunk0044

theorem size0043_0045 : tree0043_0045.count = 1024 := countPair chunk0043 chunk0044 512 512 size0043_0044 size0044_0045

def tree0042_0045 : PackedTree := .join chunk0042 tree0043_0045

theorem size0042_0045 : tree0042_0045.count = 1536 := countPair chunk0042 tree0043_0045 512 1024 size0042_0043 size0043_0045

theorem size0045_0046 : chunk0045.count = 512 := rfl

theorem size0046_0047 : chunk0046.count = 512 := rfl

theorem size0047_0048 : chunk0047.count = 512 := rfl

def tree0046_0048 : PackedTree := .join chunk0046 chunk0047

theorem size0046_0048 : tree0046_0048.count = 1024 := countPair chunk0046 chunk0047 512 512 size0046_0047 size0047_0048

def tree0045_0048 : PackedTree := .join chunk0045 tree0046_0048

theorem size0045_0048 : tree0045_0048.count = 1536 := countPair chunk0045 tree0046_0048 512 1024 size0045_0046 size0046_0048

def tree0042_0048 : PackedTree := .join tree0042_0045 tree0045_0048

theorem size0042_0048 : tree0042_0048.count = 3072 := countPair tree0042_0045 tree0045_0048 1536 1536 size0042_0045 size0045_0048

def tree0037_0048 : PackedTree := .join tree0037_0042 tree0042_0048

theorem size0037_0048 : tree0037_0048.count = 5632 := countPair tree0037_0042 tree0042_0048 2560 3072 size0037_0042 size0042_0048

theorem size0048_0049 : chunk0048.count = 512 := rfl

theorem size0049_0050 : chunk0049.count = 512 := rfl

def tree0048_0050 : PackedTree := .join chunk0048 chunk0049

theorem size0048_0050 : tree0048_0050.count = 1024 := countPair chunk0048 chunk0049 512 512 size0048_0049 size0049_0050

theorem size0050_0051 : chunk0050.count = 512 := rfl

theorem size0051_0052 : chunk0051.count = 512 := rfl

theorem size0052_0053 : chunk0052.count = 512 := rfl

def tree0051_0053 : PackedTree := .join chunk0051 chunk0052

theorem size0051_0053 : tree0051_0053.count = 1024 := countPair chunk0051 chunk0052 512 512 size0051_0052 size0052_0053

def tree0050_0053 : PackedTree := .join chunk0050 tree0051_0053

theorem size0050_0053 : tree0050_0053.count = 1536 := countPair chunk0050 tree0051_0053 512 1024 size0050_0051 size0051_0053

def tree0048_0053 : PackedTree := .join tree0048_0050 tree0050_0053

theorem size0048_0053 : tree0048_0053.count = 2560 := countPair tree0048_0050 tree0050_0053 1024 1536 size0048_0050 size0050_0053

theorem size0053_0054 : chunk0053.count = 512 := rfl

theorem size0054_0055 : chunk0054.count = 512 := rfl

theorem size0055_0056 : chunk0055.count = 512 := rfl

def tree0054_0056 : PackedTree := .join chunk0054 chunk0055

theorem size0054_0056 : tree0054_0056.count = 1024 := countPair chunk0054 chunk0055 512 512 size0054_0055 size0055_0056

def tree0053_0056 : PackedTree := .join chunk0053 tree0054_0056

theorem size0053_0056 : tree0053_0056.count = 1536 := countPair chunk0053 tree0054_0056 512 1024 size0053_0054 size0054_0056

theorem size0056_0057 : chunk0056.count = 512 := rfl

theorem size0057_0058 : chunk0057.count = 512 := rfl

theorem size0058_0059 : chunk0058.count = 512 := rfl

def tree0057_0059 : PackedTree := .join chunk0057 chunk0058

theorem size0057_0059 : tree0057_0059.count = 1024 := countPair chunk0057 chunk0058 512 512 size0057_0058 size0058_0059

def tree0056_0059 : PackedTree := .join chunk0056 tree0057_0059

theorem size0056_0059 : tree0056_0059.count = 1536 := countPair chunk0056 tree0057_0059 512 1024 size0056_0057 size0057_0059

def tree0053_0059 : PackedTree := .join tree0053_0056 tree0056_0059

theorem size0053_0059 : tree0053_0059.count = 3072 := countPair tree0053_0056 tree0056_0059 1536 1536 size0053_0056 size0056_0059

def tree0048_0059 : PackedTree := .join tree0048_0053 tree0053_0059

theorem size0048_0059 : tree0048_0059.count = 5632 := countPair tree0048_0053 tree0053_0059 2560 3072 size0048_0053 size0053_0059

def tree0037_0059 : PackedTree := .join tree0037_0048 tree0048_0059

theorem size0037_0059 : tree0037_0059.count = 11264 := countPair tree0037_0048 tree0048_0059 5632 5632 size0037_0048 size0048_0059

def tree0016_0059 : PackedTree := .join tree0016_0037 tree0037_0059

theorem size0016_0059 : tree0016_0059.count = 22016 := countPair tree0016_0037 tree0037_0059 10752 11264 size0016_0037 size0037_0059

theorem size0059_0060 : chunk0059.count = 512 := rfl

theorem size0060_0061 : chunk0060.count = 512 := rfl

def tree0059_0061 : PackedTree := .join chunk0059 chunk0060

theorem size0059_0061 : tree0059_0061.count = 1024 := countPair chunk0059 chunk0060 512 512 size0059_0060 size0060_0061

theorem size0061_0062 : chunk0061.count = 512 := rfl

theorem size0062_0063 : chunk0062.count = 512 := rfl

theorem size0063_0064 : chunk0063.count = 512 := rfl

def tree0062_0064 : PackedTree := .join chunk0062 chunk0063

theorem size0062_0064 : tree0062_0064.count = 1024 := countPair chunk0062 chunk0063 512 512 size0062_0063 size0063_0064

def tree0061_0064 : PackedTree := .join chunk0061 tree0062_0064

theorem size0061_0064 : tree0061_0064.count = 1536 := countPair chunk0061 tree0062_0064 512 1024 size0061_0062 size0062_0064

def tree0059_0064 : PackedTree := .join tree0059_0061 tree0061_0064

theorem size0059_0064 : tree0059_0064.count = 2560 := countPair tree0059_0061 tree0061_0064 1024 1536 size0059_0061 size0061_0064

theorem size0064_0065 : chunk0064.count = 512 := rfl

theorem size0065_0066 : chunk0065.count = 512 := rfl

def tree0064_0066 : PackedTree := .join chunk0064 chunk0065

theorem size0064_0066 : tree0064_0066.count = 1024 := countPair chunk0064 chunk0065 512 512 size0064_0065 size0065_0066

theorem size0066_0067 : chunk0066.count = 512 := rfl

theorem size0067_0068 : chunk0067.count = 512 := rfl

theorem size0068_0069 : chunk0068.count = 512 := rfl

def tree0067_0069 : PackedTree := .join chunk0067 chunk0068

theorem size0067_0069 : tree0067_0069.count = 1024 := countPair chunk0067 chunk0068 512 512 size0067_0068 size0068_0069

def tree0066_0069 : PackedTree := .join chunk0066 tree0067_0069

theorem size0066_0069 : tree0066_0069.count = 1536 := countPair chunk0066 tree0067_0069 512 1024 size0066_0067 size0067_0069

def tree0064_0069 : PackedTree := .join tree0064_0066 tree0066_0069

theorem size0064_0069 : tree0064_0069.count = 2560 := countPair tree0064_0066 tree0066_0069 1024 1536 size0064_0066 size0066_0069

def tree0059_0069 : PackedTree := .join tree0059_0064 tree0064_0069

theorem size0059_0069 : tree0059_0069.count = 5120 := countPair tree0059_0064 tree0064_0069 2560 2560 size0059_0064 size0064_0069

theorem size0069_0070 : chunk0069.count = 512 := rfl

theorem size0070_0071 : chunk0070.count = 512 := rfl

def tree0069_0071 : PackedTree := .join chunk0069 chunk0070

theorem size0069_0071 : tree0069_0071.count = 1024 := countPair chunk0069 chunk0070 512 512 size0069_0070 size0070_0071

theorem size0071_0072 : chunk0071.count = 512 := rfl

theorem size0072_0073 : chunk0072.count = 512 := rfl

theorem size0073_0074 : chunk0073.count = 512 := rfl

def tree0072_0074 : PackedTree := .join chunk0072 chunk0073

theorem size0072_0074 : tree0072_0074.count = 1024 := countPair chunk0072 chunk0073 512 512 size0072_0073 size0073_0074

def tree0071_0074 : PackedTree := .join chunk0071 tree0072_0074

theorem size0071_0074 : tree0071_0074.count = 1536 := countPair chunk0071 tree0072_0074 512 1024 size0071_0072 size0072_0074

def tree0069_0074 : PackedTree := .join tree0069_0071 tree0071_0074

theorem size0069_0074 : tree0069_0074.count = 2560 := countPair tree0069_0071 tree0071_0074 1024 1536 size0069_0071 size0071_0074

theorem size0074_0075 : chunk0074.count = 512 := rfl

theorem size0075_0076 : chunk0075.count = 512 := rfl

theorem size0076_0077 : chunk0076.count = 512 := rfl

def tree0075_0077 : PackedTree := .join chunk0075 chunk0076

theorem size0075_0077 : tree0075_0077.count = 1024 := countPair chunk0075 chunk0076 512 512 size0075_0076 size0076_0077

def tree0074_0077 : PackedTree := .join chunk0074 tree0075_0077

theorem size0074_0077 : tree0074_0077.count = 1536 := countPair chunk0074 tree0075_0077 512 1024 size0074_0075 size0075_0077

theorem size0077_0078 : chunk0077.count = 512 := rfl

theorem size0078_0079 : chunk0078.count = 512 := rfl

theorem size0079_0080 : chunk0079.count = 512 := rfl

def tree0078_0080 : PackedTree := .join chunk0078 chunk0079

theorem size0078_0080 : tree0078_0080.count = 1024 := countPair chunk0078 chunk0079 512 512 size0078_0079 size0079_0080

def tree0077_0080 : PackedTree := .join chunk0077 tree0078_0080

theorem size0077_0080 : tree0077_0080.count = 1536 := countPair chunk0077 tree0078_0080 512 1024 size0077_0078 size0078_0080

def tree0074_0080 : PackedTree := .join tree0074_0077 tree0077_0080

theorem size0074_0080 : tree0074_0080.count = 3072 := countPair tree0074_0077 tree0077_0080 1536 1536 size0074_0077 size0077_0080

def tree0069_0080 : PackedTree := .join tree0069_0074 tree0074_0080

theorem size0069_0080 : tree0069_0080.count = 5632 := countPair tree0069_0074 tree0074_0080 2560 3072 size0069_0074 size0074_0080

def tree0059_0080 : PackedTree := .join tree0059_0069 tree0069_0080

theorem size0059_0080 : tree0059_0080.count = 10752 := countPair tree0059_0069 tree0069_0080 5120 5632 size0059_0069 size0069_0080

theorem size0080_0081 : chunk0080.count = 512 := rfl

theorem size0081_0082 : chunk0081.count = 512 := rfl

def tree0080_0082 : PackedTree := .join chunk0080 chunk0081

theorem size0080_0082 : tree0080_0082.count = 1024 := countPair chunk0080 chunk0081 512 512 size0080_0081 size0081_0082

theorem size0082_0083 : chunk0082.count = 512 := rfl

theorem size0083_0084 : chunk0083.count = 512 := rfl

theorem size0084_0085 : chunk0084.count = 512 := rfl

def tree0083_0085 : PackedTree := .join chunk0083 chunk0084

theorem size0083_0085 : tree0083_0085.count = 1024 := countPair chunk0083 chunk0084 512 512 size0083_0084 size0084_0085

def tree0082_0085 : PackedTree := .join chunk0082 tree0083_0085

theorem size0082_0085 : tree0082_0085.count = 1536 := countPair chunk0082 tree0083_0085 512 1024 size0082_0083 size0083_0085

def tree0080_0085 : PackedTree := .join tree0080_0082 tree0082_0085

theorem size0080_0085 : tree0080_0085.count = 2560 := countPair tree0080_0082 tree0082_0085 1024 1536 size0080_0082 size0082_0085

theorem size0085_0086 : chunk0085.count = 512 := rfl

theorem size0086_0087 : chunk0086.count = 512 := rfl

theorem size0087_0088 : chunk0087.count = 512 := rfl

def tree0086_0088 : PackedTree := .join chunk0086 chunk0087

theorem size0086_0088 : tree0086_0088.count = 1024 := countPair chunk0086 chunk0087 512 512 size0086_0087 size0087_0088

def tree0085_0088 : PackedTree := .join chunk0085 tree0086_0088

theorem size0085_0088 : tree0085_0088.count = 1536 := countPair chunk0085 tree0086_0088 512 1024 size0085_0086 size0086_0088

theorem size0088_0089 : chunk0088.count = 512 := rfl

theorem size0089_0090 : chunk0089.count = 512 := rfl

theorem size0090_0091 : chunk0090.count = 512 := rfl

def tree0089_0091 : PackedTree := .join chunk0089 chunk0090

theorem size0089_0091 : tree0089_0091.count = 1024 := countPair chunk0089 chunk0090 512 512 size0089_0090 size0090_0091

def tree0088_0091 : PackedTree := .join chunk0088 tree0089_0091

theorem size0088_0091 : tree0088_0091.count = 1536 := countPair chunk0088 tree0089_0091 512 1024 size0088_0089 size0089_0091

def tree0085_0091 : PackedTree := .join tree0085_0088 tree0088_0091

theorem size0085_0091 : tree0085_0091.count = 3072 := countPair tree0085_0088 tree0088_0091 1536 1536 size0085_0088 size0088_0091

def tree0080_0091 : PackedTree := .join tree0080_0085 tree0085_0091

theorem size0080_0091 : tree0080_0091.count = 5632 := countPair tree0080_0085 tree0085_0091 2560 3072 size0080_0085 size0085_0091

theorem size0091_0092 : chunk0091.count = 512 := rfl

theorem size0092_0093 : chunk0092.count = 512 := rfl

def tree0091_0093 : PackedTree := .join chunk0091 chunk0092

theorem size0091_0093 : tree0091_0093.count = 1024 := countPair chunk0091 chunk0092 512 512 size0091_0092 size0092_0093

theorem size0093_0094 : chunk0093.count = 512 := rfl

theorem size0094_0095 : chunk0094.count = 512 := rfl

theorem size0095_0096 : chunk0095.count = 512 := rfl

def tree0094_0096 : PackedTree := .join chunk0094 chunk0095

theorem size0094_0096 : tree0094_0096.count = 1024 := countPair chunk0094 chunk0095 512 512 size0094_0095 size0095_0096

def tree0093_0096 : PackedTree := .join chunk0093 tree0094_0096

theorem size0093_0096 : tree0093_0096.count = 1536 := countPair chunk0093 tree0094_0096 512 1024 size0093_0094 size0094_0096

def tree0091_0096 : PackedTree := .join tree0091_0093 tree0093_0096

theorem size0091_0096 : tree0091_0096.count = 2560 := countPair tree0091_0093 tree0093_0096 1024 1536 size0091_0093 size0093_0096

theorem size0096_0097 : chunk0096.count = 512 := rfl

theorem size0097_0098 : chunk0097.count = 512 := rfl

theorem size0098_0099 : chunk0098.count = 512 := rfl

def tree0097_0099 : PackedTree := .join chunk0097 chunk0098

theorem size0097_0099 : tree0097_0099.count = 1024 := countPair chunk0097 chunk0098 512 512 size0097_0098 size0098_0099

def tree0096_0099 : PackedTree := .join chunk0096 tree0097_0099

theorem size0096_0099 : tree0096_0099.count = 1536 := countPair chunk0096 tree0097_0099 512 1024 size0096_0097 size0097_0099

theorem size0099_0100 : chunk0099.count = 512 := rfl

theorem size0100_0101 : chunk0100.count = 512 := rfl

theorem size0101_0102 : chunk0101.count = 512 := rfl

def tree0100_0102 : PackedTree := .join chunk0100 chunk0101

theorem size0100_0102 : tree0100_0102.count = 1024 := countPair chunk0100 chunk0101 512 512 size0100_0101 size0101_0102

def tree0099_0102 : PackedTree := .join chunk0099 tree0100_0102

theorem size0099_0102 : tree0099_0102.count = 1536 := countPair chunk0099 tree0100_0102 512 1024 size0099_0100 size0100_0102

def tree0096_0102 : PackedTree := .join tree0096_0099 tree0099_0102

theorem size0096_0102 : tree0096_0102.count = 3072 := countPair tree0096_0099 tree0099_0102 1536 1536 size0096_0099 size0099_0102

def tree0091_0102 : PackedTree := .join tree0091_0096 tree0096_0102

theorem size0091_0102 : tree0091_0102.count = 5632 := countPair tree0091_0096 tree0096_0102 2560 3072 size0091_0096 size0096_0102

def tree0080_0102 : PackedTree := .join tree0080_0091 tree0091_0102

theorem size0080_0102 : tree0080_0102.count = 11264 := countPair tree0080_0091 tree0091_0102 5632 5632 size0080_0091 size0091_0102

def tree0059_0102 : PackedTree := .join tree0059_0080 tree0080_0102

theorem size0059_0102 : tree0059_0102.count = 22016 := countPair tree0059_0080 tree0080_0102 10752 11264 size0059_0080 size0080_0102

def tree0016_0102 : PackedTree := .join tree0016_0059 tree0059_0102

theorem size0016_0102 : tree0016_0102.count = 44032 := countPair tree0016_0059 tree0059_0102 22016 22016 size0016_0059 size0059_0102

theorem size0102_0103 : chunk0102.count = 512 := rfl

theorem size0103_0104 : chunk0103.count = 512 := rfl

def tree0102_0104 : PackedTree := .join chunk0102 chunk0103

theorem size0102_0104 : tree0102_0104.count = 1024 := countPair chunk0102 chunk0103 512 512 size0102_0103 size0103_0104

theorem size0104_0105 : chunk0104.count = 512 := rfl

theorem size0105_0106 : chunk0105.count = 512 := rfl

theorem size0106_0107 : chunk0106.count = 512 := rfl

def tree0105_0107 : PackedTree := .join chunk0105 chunk0106

theorem size0105_0107 : tree0105_0107.count = 1024 := countPair chunk0105 chunk0106 512 512 size0105_0106 size0106_0107

def tree0104_0107 : PackedTree := .join chunk0104 tree0105_0107

theorem size0104_0107 : tree0104_0107.count = 1536 := countPair chunk0104 tree0105_0107 512 1024 size0104_0105 size0105_0107

def tree0102_0107 : PackedTree := .join tree0102_0104 tree0104_0107

theorem size0102_0107 : tree0102_0107.count = 2560 := countPair tree0102_0104 tree0104_0107 1024 1536 size0102_0104 size0104_0107

theorem size0107_0108 : chunk0107.count = 512 := rfl

theorem size0108_0109 : chunk0108.count = 512 := rfl

def tree0107_0109 : PackedTree := .join chunk0107 chunk0108

theorem size0107_0109 : tree0107_0109.count = 1024 := countPair chunk0107 chunk0108 512 512 size0107_0108 size0108_0109

theorem size0109_0110 : chunk0109.count = 512 := rfl

theorem size0110_0111 : chunk0110.count = 512 := rfl

theorem size0111_0112 : chunk0111.count = 512 := rfl

def tree0110_0112 : PackedTree := .join chunk0110 chunk0111

theorem size0110_0112 : tree0110_0112.count = 1024 := countPair chunk0110 chunk0111 512 512 size0110_0111 size0111_0112

def tree0109_0112 : PackedTree := .join chunk0109 tree0110_0112

theorem size0109_0112 : tree0109_0112.count = 1536 := countPair chunk0109 tree0110_0112 512 1024 size0109_0110 size0110_0112

def tree0107_0112 : PackedTree := .join tree0107_0109 tree0109_0112

theorem size0107_0112 : tree0107_0112.count = 2560 := countPair tree0107_0109 tree0109_0112 1024 1536 size0107_0109 size0109_0112

def tree0102_0112 : PackedTree := .join tree0102_0107 tree0107_0112

theorem size0102_0112 : tree0102_0112.count = 5120 := countPair tree0102_0107 tree0107_0112 2560 2560 size0102_0107 size0107_0112

theorem size0112_0113 : chunk0112.count = 512 := rfl

theorem size0113_0114 : chunk0113.count = 512 := rfl

def tree0112_0114 : PackedTree := .join chunk0112 chunk0113

theorem size0112_0114 : tree0112_0114.count = 1024 := countPair chunk0112 chunk0113 512 512 size0112_0113 size0113_0114

theorem size0114_0115 : chunk0114.count = 512 := rfl

theorem size0115_0116 : chunk0115.count = 512 := rfl

theorem size0116_0117 : chunk0116.count = 512 := rfl

def tree0115_0117 : PackedTree := .join chunk0115 chunk0116

theorem size0115_0117 : tree0115_0117.count = 1024 := countPair chunk0115 chunk0116 512 512 size0115_0116 size0116_0117

def tree0114_0117 : PackedTree := .join chunk0114 tree0115_0117

theorem size0114_0117 : tree0114_0117.count = 1536 := countPair chunk0114 tree0115_0117 512 1024 size0114_0115 size0115_0117

def tree0112_0117 : PackedTree := .join tree0112_0114 tree0114_0117

theorem size0112_0117 : tree0112_0117.count = 2560 := countPair tree0112_0114 tree0114_0117 1024 1536 size0112_0114 size0114_0117

theorem size0117_0118 : chunk0117.count = 512 := rfl

theorem size0118_0119 : chunk0118.count = 512 := rfl

theorem size0119_0120 : chunk0119.count = 512 := rfl

def tree0118_0120 : PackedTree := .join chunk0118 chunk0119

theorem size0118_0120 : tree0118_0120.count = 1024 := countPair chunk0118 chunk0119 512 512 size0118_0119 size0119_0120

def tree0117_0120 : PackedTree := .join chunk0117 tree0118_0120

theorem size0117_0120 : tree0117_0120.count = 1536 := countPair chunk0117 tree0118_0120 512 1024 size0117_0118 size0118_0120

theorem size0120_0121 : chunk0120.count = 512 := rfl

theorem size0121_0122 : chunk0121.count = 512 := rfl

theorem size0122_0123 : chunk0122.count = 512 := rfl

def tree0121_0123 : PackedTree := .join chunk0121 chunk0122

theorem size0121_0123 : tree0121_0123.count = 1024 := countPair chunk0121 chunk0122 512 512 size0121_0122 size0122_0123

def tree0120_0123 : PackedTree := .join chunk0120 tree0121_0123

theorem size0120_0123 : tree0120_0123.count = 1536 := countPair chunk0120 tree0121_0123 512 1024 size0120_0121 size0121_0123

def tree0117_0123 : PackedTree := .join tree0117_0120 tree0120_0123

theorem size0117_0123 : tree0117_0123.count = 3072 := countPair tree0117_0120 tree0120_0123 1536 1536 size0117_0120 size0120_0123

def tree0112_0123 : PackedTree := .join tree0112_0117 tree0117_0123

theorem size0112_0123 : tree0112_0123.count = 5632 := countPair tree0112_0117 tree0117_0123 2560 3072 size0112_0117 size0117_0123

def tree0102_0123 : PackedTree := .join tree0102_0112 tree0112_0123

theorem size0102_0123 : tree0102_0123.count = 10752 := countPair tree0102_0112 tree0112_0123 5120 5632 size0102_0112 size0112_0123

theorem size0123_0124 : chunk0123.count = 512 := rfl

theorem size0124_0125 : chunk0124.count = 512 := rfl

def tree0123_0125 : PackedTree := .join chunk0123 chunk0124

theorem size0123_0125 : tree0123_0125.count = 1024 := countPair chunk0123 chunk0124 512 512 size0123_0124 size0124_0125

theorem size0125_0126 : chunk0125.count = 512 := rfl

theorem size0126_0127 : chunk0126.count = 512 := rfl

theorem size0127_0128 : chunk0127.count = 512 := rfl

def tree0126_0128 : PackedTree := .join chunk0126 chunk0127

theorem size0126_0128 : tree0126_0128.count = 1024 := countPair chunk0126 chunk0127 512 512 size0126_0127 size0127_0128

def tree0125_0128 : PackedTree := .join chunk0125 tree0126_0128

theorem size0125_0128 : tree0125_0128.count = 1536 := countPair chunk0125 tree0126_0128 512 1024 size0125_0126 size0126_0128

def tree0123_0128 : PackedTree := .join tree0123_0125 tree0125_0128

theorem size0123_0128 : tree0123_0128.count = 2560 := countPair tree0123_0125 tree0125_0128 1024 1536 size0123_0125 size0125_0128

theorem size0128_0129 : chunk0128.count = 512 := rfl

theorem size0129_0130 : chunk0129.count = 512 := rfl

theorem size0130_0131 : chunk0130.count = 512 := rfl

def tree0129_0131 : PackedTree := .join chunk0129 chunk0130

theorem size0129_0131 : tree0129_0131.count = 1024 := countPair chunk0129 chunk0130 512 512 size0129_0130 size0130_0131

def tree0128_0131 : PackedTree := .join chunk0128 tree0129_0131

theorem size0128_0131 : tree0128_0131.count = 1536 := countPair chunk0128 tree0129_0131 512 1024 size0128_0129 size0129_0131

theorem size0131_0132 : chunk0131.count = 512 := rfl

theorem size0132_0133 : chunk0132.count = 512 := rfl

theorem size0133_0134 : chunk0133.count = 512 := rfl

def tree0132_0134 : PackedTree := .join chunk0132 chunk0133

theorem size0132_0134 : tree0132_0134.count = 1024 := countPair chunk0132 chunk0133 512 512 size0132_0133 size0133_0134

def tree0131_0134 : PackedTree := .join chunk0131 tree0132_0134

theorem size0131_0134 : tree0131_0134.count = 1536 := countPair chunk0131 tree0132_0134 512 1024 size0131_0132 size0132_0134

def tree0128_0134 : PackedTree := .join tree0128_0131 tree0131_0134

theorem size0128_0134 : tree0128_0134.count = 3072 := countPair tree0128_0131 tree0131_0134 1536 1536 size0128_0131 size0131_0134

def tree0123_0134 : PackedTree := .join tree0123_0128 tree0128_0134

theorem size0123_0134 : tree0123_0134.count = 5632 := countPair tree0123_0128 tree0128_0134 2560 3072 size0123_0128 size0128_0134

theorem size0134_0135 : chunk0134.count = 512 := rfl

theorem size0135_0136 : chunk0135.count = 512 := rfl

def tree0134_0136 : PackedTree := .join chunk0134 chunk0135

theorem size0134_0136 : tree0134_0136.count = 1024 := countPair chunk0134 chunk0135 512 512 size0134_0135 size0135_0136

theorem size0136_0137 : chunk0136.count = 512 := rfl

theorem size0137_0138 : chunk0137.count = 512 := rfl

theorem size0138_0139 : chunk0138.count = 512 := rfl

def tree0137_0139 : PackedTree := .join chunk0137 chunk0138

theorem size0137_0139 : tree0137_0139.count = 1024 := countPair chunk0137 chunk0138 512 512 size0137_0138 size0138_0139

def tree0136_0139 : PackedTree := .join chunk0136 tree0137_0139

theorem size0136_0139 : tree0136_0139.count = 1536 := countPair chunk0136 tree0137_0139 512 1024 size0136_0137 size0137_0139

def tree0134_0139 : PackedTree := .join tree0134_0136 tree0136_0139

theorem size0134_0139 : tree0134_0139.count = 2560 := countPair tree0134_0136 tree0136_0139 1024 1536 size0134_0136 size0136_0139

theorem size0139_0140 : chunk0139.count = 512 := rfl

theorem size0140_0141 : chunk0140.count = 512 := rfl

theorem size0141_0142 : chunk0141.count = 512 := rfl

def tree0140_0142 : PackedTree := .join chunk0140 chunk0141

theorem size0140_0142 : tree0140_0142.count = 1024 := countPair chunk0140 chunk0141 512 512 size0140_0141 size0141_0142

def tree0139_0142 : PackedTree := .join chunk0139 tree0140_0142

theorem size0139_0142 : tree0139_0142.count = 1536 := countPair chunk0139 tree0140_0142 512 1024 size0139_0140 size0140_0142

theorem size0142_0143 : chunk0142.count = 512 := rfl

theorem size0143_0144 : chunk0143.count = 512 := rfl

theorem size0144_0145 : chunk0144.count = 512 := rfl

def tree0143_0145 : PackedTree := .join chunk0143 chunk0144

theorem size0143_0145 : tree0143_0145.count = 1024 := countPair chunk0143 chunk0144 512 512 size0143_0144 size0144_0145

def tree0142_0145 : PackedTree := .join chunk0142 tree0143_0145

theorem size0142_0145 : tree0142_0145.count = 1536 := countPair chunk0142 tree0143_0145 512 1024 size0142_0143 size0143_0145

def tree0139_0145 : PackedTree := .join tree0139_0142 tree0142_0145

theorem size0139_0145 : tree0139_0145.count = 3072 := countPair tree0139_0142 tree0142_0145 1536 1536 size0139_0142 size0142_0145

def tree0134_0145 : PackedTree := .join tree0134_0139 tree0139_0145

theorem size0134_0145 : tree0134_0145.count = 5632 := countPair tree0134_0139 tree0139_0145 2560 3072 size0134_0139 size0139_0145

def tree0123_0145 : PackedTree := .join tree0123_0134 tree0134_0145

theorem size0123_0145 : tree0123_0145.count = 11264 := countPair tree0123_0134 tree0134_0145 5632 5632 size0123_0134 size0134_0145

def tree0102_0145 : PackedTree := .join tree0102_0123 tree0123_0145

theorem size0102_0145 : tree0102_0145.count = 22016 := countPair tree0102_0123 tree0123_0145 10752 11264 size0102_0123 size0123_0145

theorem size0145_0146 : chunk0145.count = 512 := rfl

theorem size0146_0147 : chunk0146.count = 512 := rfl

def tree0145_0147 : PackedTree := .join chunk0145 chunk0146

theorem size0145_0147 : tree0145_0147.count = 1024 := countPair chunk0145 chunk0146 512 512 size0145_0146 size0146_0147

theorem size0147_0148 : chunk0147.count = 512 := rfl

theorem size0148_0149 : chunk0148.count = 512 := rfl

theorem size0149_0150 : chunk0149.count = 512 := rfl

def tree0148_0150 : PackedTree := .join chunk0148 chunk0149

theorem size0148_0150 : tree0148_0150.count = 1024 := countPair chunk0148 chunk0149 512 512 size0148_0149 size0149_0150

def tree0147_0150 : PackedTree := .join chunk0147 tree0148_0150

theorem size0147_0150 : tree0147_0150.count = 1536 := countPair chunk0147 tree0148_0150 512 1024 size0147_0148 size0148_0150

def tree0145_0150 : PackedTree := .join tree0145_0147 tree0147_0150

theorem size0145_0150 : tree0145_0150.count = 2560 := countPair tree0145_0147 tree0147_0150 1024 1536 size0145_0147 size0147_0150

theorem size0150_0151 : chunk0150.count = 512 := rfl

theorem size0151_0152 : chunk0151.count = 512 := rfl

theorem size0152_0153 : chunk0152.count = 512 := rfl

def tree0151_0153 : PackedTree := .join chunk0151 chunk0152

theorem size0151_0153 : tree0151_0153.count = 1024 := countPair chunk0151 chunk0152 512 512 size0151_0152 size0152_0153

def tree0150_0153 : PackedTree := .join chunk0150 tree0151_0153

theorem size0150_0153 : tree0150_0153.count = 1536 := countPair chunk0150 tree0151_0153 512 1024 size0150_0151 size0151_0153

theorem size0153_0154 : chunk0153.count = 512 := rfl

theorem size0154_0155 : chunk0154.count = 512 := rfl

theorem size0155_0156 : chunk0155.count = 512 := rfl

def tree0154_0156 : PackedTree := .join chunk0154 chunk0155

theorem size0154_0156 : tree0154_0156.count = 1024 := countPair chunk0154 chunk0155 512 512 size0154_0155 size0155_0156

def tree0153_0156 : PackedTree := .join chunk0153 tree0154_0156

theorem size0153_0156 : tree0153_0156.count = 1536 := countPair chunk0153 tree0154_0156 512 1024 size0153_0154 size0154_0156

def tree0150_0156 : PackedTree := .join tree0150_0153 tree0153_0156

theorem size0150_0156 : tree0150_0156.count = 3072 := countPair tree0150_0153 tree0153_0156 1536 1536 size0150_0153 size0153_0156

def tree0145_0156 : PackedTree := .join tree0145_0150 tree0150_0156

theorem size0145_0156 : tree0145_0156.count = 5632 := countPair tree0145_0150 tree0150_0156 2560 3072 size0145_0150 size0150_0156

theorem size0156_0157 : chunk0156.count = 512 := rfl

theorem size0157_0158 : chunk0157.count = 512 := rfl

def tree0156_0158 : PackedTree := .join chunk0156 chunk0157

theorem size0156_0158 : tree0156_0158.count = 1024 := countPair chunk0156 chunk0157 512 512 size0156_0157 size0157_0158

theorem size0158_0159 : chunk0158.count = 512 := rfl

theorem size0159_0160 : chunk0159.count = 512 := rfl

theorem size0160_0161 : chunk0160.count = 512 := rfl

def tree0159_0161 : PackedTree := .join chunk0159 chunk0160

theorem size0159_0161 : tree0159_0161.count = 1024 := countPair chunk0159 chunk0160 512 512 size0159_0160 size0160_0161

def tree0158_0161 : PackedTree := .join chunk0158 tree0159_0161

theorem size0158_0161 : tree0158_0161.count = 1536 := countPair chunk0158 tree0159_0161 512 1024 size0158_0159 size0159_0161

def tree0156_0161 : PackedTree := .join tree0156_0158 tree0158_0161

theorem size0156_0161 : tree0156_0161.count = 2560 := countPair tree0156_0158 tree0158_0161 1024 1536 size0156_0158 size0158_0161

theorem size0161_0162 : chunk0161.count = 512 := rfl

theorem size0162_0163 : chunk0162.count = 512 := rfl

theorem size0163_0164 : chunk0163.count = 512 := rfl

def tree0162_0164 : PackedTree := .join chunk0162 chunk0163

theorem size0162_0164 : tree0162_0164.count = 1024 := countPair chunk0162 chunk0163 512 512 size0162_0163 size0163_0164

def tree0161_0164 : PackedTree := .join chunk0161 tree0162_0164

theorem size0161_0164 : tree0161_0164.count = 1536 := countPair chunk0161 tree0162_0164 512 1024 size0161_0162 size0162_0164

theorem size0164_0165 : chunk0164.count = 512 := rfl

theorem size0165_0166 : chunk0165.count = 512 := rfl

theorem size0166_0167 : chunk0166.count = 512 := rfl

def tree0165_0167 : PackedTree := .join chunk0165 chunk0166

theorem size0165_0167 : tree0165_0167.count = 1024 := countPair chunk0165 chunk0166 512 512 size0165_0166 size0166_0167

def tree0164_0167 : PackedTree := .join chunk0164 tree0165_0167

theorem size0164_0167 : tree0164_0167.count = 1536 := countPair chunk0164 tree0165_0167 512 1024 size0164_0165 size0165_0167

def tree0161_0167 : PackedTree := .join tree0161_0164 tree0164_0167

theorem size0161_0167 : tree0161_0167.count = 3072 := countPair tree0161_0164 tree0164_0167 1536 1536 size0161_0164 size0164_0167

def tree0156_0167 : PackedTree := .join tree0156_0161 tree0161_0167

theorem size0156_0167 : tree0156_0167.count = 5632 := countPair tree0156_0161 tree0161_0167 2560 3072 size0156_0161 size0161_0167

def tree0145_0167 : PackedTree := .join tree0145_0156 tree0156_0167

theorem size0145_0167 : tree0145_0167.count = 11264 := countPair tree0145_0156 tree0156_0167 5632 5632 size0145_0156 size0156_0167

theorem size0167_0168 : chunk0167.count = 512 := rfl

theorem size0168_0169 : chunk0168.count = 512 := rfl

def tree0167_0169 : PackedTree := .join chunk0167 chunk0168

theorem size0167_0169 : tree0167_0169.count = 1024 := countPair chunk0167 chunk0168 512 512 size0167_0168 size0168_0169

theorem size0169_0170 : chunk0169.count = 512 := rfl

theorem size0170_0171 : chunk0170.count = 512 := rfl

theorem size0171_0172 : chunk0171.count = 512 := rfl

def tree0170_0172 : PackedTree := .join chunk0170 chunk0171

theorem size0170_0172 : tree0170_0172.count = 1024 := countPair chunk0170 chunk0171 512 512 size0170_0171 size0171_0172

def tree0169_0172 : PackedTree := .join chunk0169 tree0170_0172

theorem size0169_0172 : tree0169_0172.count = 1536 := countPair chunk0169 tree0170_0172 512 1024 size0169_0170 size0170_0172

def tree0167_0172 : PackedTree := .join tree0167_0169 tree0169_0172

theorem size0167_0172 : tree0167_0172.count = 2560 := countPair tree0167_0169 tree0169_0172 1024 1536 size0167_0169 size0169_0172

theorem size0172_0173 : chunk0172.count = 512 := rfl

theorem size0173_0174 : chunk0173.count = 512 := rfl

theorem size0174_0175 : chunk0174.count = 512 := rfl

def tree0173_0175 : PackedTree := .join chunk0173 chunk0174

theorem size0173_0175 : tree0173_0175.count = 1024 := countPair chunk0173 chunk0174 512 512 size0173_0174 size0174_0175

def tree0172_0175 : PackedTree := .join chunk0172 tree0173_0175

theorem size0172_0175 : tree0172_0175.count = 1536 := countPair chunk0172 tree0173_0175 512 1024 size0172_0173 size0173_0175

theorem size0175_0176 : chunk0175.count = 512 := rfl

theorem size0176_0177 : chunk0176.count = 512 := rfl

theorem size0177_0178 : chunk0177.count = 512 := rfl

def tree0176_0178 : PackedTree := .join chunk0176 chunk0177

theorem size0176_0178 : tree0176_0178.count = 1024 := countPair chunk0176 chunk0177 512 512 size0176_0177 size0177_0178

def tree0175_0178 : PackedTree := .join chunk0175 tree0176_0178

theorem size0175_0178 : tree0175_0178.count = 1536 := countPair chunk0175 tree0176_0178 512 1024 size0175_0176 size0176_0178

def tree0172_0178 : PackedTree := .join tree0172_0175 tree0175_0178

theorem size0172_0178 : tree0172_0178.count = 3072 := countPair tree0172_0175 tree0175_0178 1536 1536 size0172_0175 size0175_0178

def tree0167_0178 : PackedTree := .join tree0167_0172 tree0172_0178

theorem size0167_0178 : tree0167_0178.count = 5632 := countPair tree0167_0172 tree0172_0178 2560 3072 size0167_0172 size0172_0178

theorem size0178_0179 : chunk0178.count = 512 := rfl

theorem size0179_0180 : chunk0179.count = 512 := rfl

def tree0178_0180 : PackedTree := .join chunk0178 chunk0179

theorem size0178_0180 : tree0178_0180.count = 1024 := countPair chunk0178 chunk0179 512 512 size0178_0179 size0179_0180

theorem size0180_0181 : chunk0180.count = 512 := rfl

theorem size0181_0182 : chunk0181.count = 512 := rfl

theorem size0182_0183 : chunk0182.count = 512 := rfl

def tree0181_0183 : PackedTree := .join chunk0181 chunk0182

theorem size0181_0183 : tree0181_0183.count = 1024 := countPair chunk0181 chunk0182 512 512 size0181_0182 size0182_0183

def tree0180_0183 : PackedTree := .join chunk0180 tree0181_0183

theorem size0180_0183 : tree0180_0183.count = 1536 := countPair chunk0180 tree0181_0183 512 1024 size0180_0181 size0181_0183

def tree0178_0183 : PackedTree := .join tree0178_0180 tree0180_0183

theorem size0178_0183 : tree0178_0183.count = 2560 := countPair tree0178_0180 tree0180_0183 1024 1536 size0178_0180 size0180_0183

theorem size0183_0184 : chunk0183.count = 512 := rfl

theorem size0184_0185 : chunk0184.count = 512 := rfl

theorem size0185_0186 : chunk0185.count = 512 := rfl

def tree0184_0186 : PackedTree := .join chunk0184 chunk0185

theorem size0184_0186 : tree0184_0186.count = 1024 := countPair chunk0184 chunk0185 512 512 size0184_0185 size0185_0186

def tree0183_0186 : PackedTree := .join chunk0183 tree0184_0186

theorem size0183_0186 : tree0183_0186.count = 1536 := countPair chunk0183 tree0184_0186 512 1024 size0183_0184 size0184_0186

theorem size0186_0187 : chunk0186.count = 512 := rfl

theorem size0187_0188 : chunk0187.count = 512 := rfl

theorem size0188_0189 : chunk0188.count = 512 := rfl

def tree0187_0189 : PackedTree := .join chunk0187 chunk0188

theorem size0187_0189 : tree0187_0189.count = 1024 := countPair chunk0187 chunk0188 512 512 size0187_0188 size0188_0189

def tree0186_0189 : PackedTree := .join chunk0186 tree0187_0189

theorem size0186_0189 : tree0186_0189.count = 1536 := countPair chunk0186 tree0187_0189 512 1024 size0186_0187 size0187_0189

def tree0183_0189 : PackedTree := .join tree0183_0186 tree0186_0189

theorem size0183_0189 : tree0183_0189.count = 3072 := countPair tree0183_0186 tree0186_0189 1536 1536 size0183_0186 size0186_0189

def tree0178_0189 : PackedTree := .join tree0178_0183 tree0183_0189

theorem size0178_0189 : tree0178_0189.count = 5632 := countPair tree0178_0183 tree0183_0189 2560 3072 size0178_0183 size0183_0189

def tree0167_0189 : PackedTree := .join tree0167_0178 tree0178_0189

theorem size0167_0189 : tree0167_0189.count = 11264 := countPair tree0167_0178 tree0178_0189 5632 5632 size0167_0178 size0178_0189

def tree0145_0189 : PackedTree := .join tree0145_0167 tree0167_0189

theorem size0145_0189 : tree0145_0189.count = 22528 := countPair tree0145_0167 tree0167_0189 11264 11264 size0145_0167 size0167_0189

def tree0102_0189 : PackedTree := .join tree0102_0145 tree0145_0189

theorem size0102_0189 : tree0102_0189.count = 44544 := countPair tree0102_0145 tree0145_0189 22016 22528 size0102_0145 size0145_0189

def tree0016_0189 : PackedTree := .join tree0016_0102 tree0102_0189

theorem size0016_0189 : tree0016_0189.count = 88576 := countPair tree0016_0102 tree0102_0189 44032 44544 size0016_0102 size0102_0189

theorem size0189_0190 : chunk0189.count = 512 := rfl

theorem size0190_0191 : chunk0190.count = 512 := rfl

def tree0189_0191 : PackedTree := .join chunk0189 chunk0190

theorem size0189_0191 : tree0189_0191.count = 1024 := countPair chunk0189 chunk0190 512 512 size0189_0190 size0190_0191

theorem size0191_0192 : chunk0191.count = 512 := rfl

theorem size0192_0193 : chunk0192.count = 512 := rfl

theorem size0193_0194 : chunk0193.count = 512 := rfl

def tree0192_0194 : PackedTree := .join chunk0192 chunk0193

theorem size0192_0194 : tree0192_0194.count = 1024 := countPair chunk0192 chunk0193 512 512 size0192_0193 size0193_0194

def tree0191_0194 : PackedTree := .join chunk0191 tree0192_0194

theorem size0191_0194 : tree0191_0194.count = 1536 := countPair chunk0191 tree0192_0194 512 1024 size0191_0192 size0192_0194

def tree0189_0194 : PackedTree := .join tree0189_0191 tree0191_0194

theorem size0189_0194 : tree0189_0194.count = 2560 := countPair tree0189_0191 tree0191_0194 1024 1536 size0189_0191 size0191_0194

theorem size0194_0195 : chunk0194.count = 512 := rfl

theorem size0195_0196 : chunk0195.count = 512 := rfl

def tree0194_0196 : PackedTree := .join chunk0194 chunk0195

theorem size0194_0196 : tree0194_0196.count = 1024 := countPair chunk0194 chunk0195 512 512 size0194_0195 size0195_0196

theorem size0196_0197 : chunk0196.count = 512 := rfl

theorem size0197_0198 : chunk0197.count = 512 := rfl

theorem size0198_0199 : chunk0198.count = 512 := rfl

def tree0197_0199 : PackedTree := .join chunk0197 chunk0198

theorem size0197_0199 : tree0197_0199.count = 1024 := countPair chunk0197 chunk0198 512 512 size0197_0198 size0198_0199

def tree0196_0199 : PackedTree := .join chunk0196 tree0197_0199

theorem size0196_0199 : tree0196_0199.count = 1536 := countPair chunk0196 tree0197_0199 512 1024 size0196_0197 size0197_0199

def tree0194_0199 : PackedTree := .join tree0194_0196 tree0196_0199

theorem size0194_0199 : tree0194_0199.count = 2560 := countPair tree0194_0196 tree0196_0199 1024 1536 size0194_0196 size0196_0199

def tree0189_0199 : PackedTree := .join tree0189_0194 tree0194_0199

theorem size0189_0199 : tree0189_0199.count = 5120 := countPair tree0189_0194 tree0194_0199 2560 2560 size0189_0194 size0194_0199

theorem size0199_0200 : chunk0199.count = 512 := rfl

theorem size0200_0201 : chunk0200.count = 512 := rfl

def tree0199_0201 : PackedTree := .join chunk0199 chunk0200

theorem size0199_0201 : tree0199_0201.count = 1024 := countPair chunk0199 chunk0200 512 512 size0199_0200 size0200_0201

theorem size0201_0202 : chunk0201.count = 512 := rfl

theorem size0202_0203 : chunk0202.count = 512 := rfl

theorem size0203_0204 : chunk0203.count = 512 := rfl

def tree0202_0204 : PackedTree := .join chunk0202 chunk0203

theorem size0202_0204 : tree0202_0204.count = 1024 := countPair chunk0202 chunk0203 512 512 size0202_0203 size0203_0204

def tree0201_0204 : PackedTree := .join chunk0201 tree0202_0204

theorem size0201_0204 : tree0201_0204.count = 1536 := countPair chunk0201 tree0202_0204 512 1024 size0201_0202 size0202_0204

def tree0199_0204 : PackedTree := .join tree0199_0201 tree0201_0204

theorem size0199_0204 : tree0199_0204.count = 2560 := countPair tree0199_0201 tree0201_0204 1024 1536 size0199_0201 size0201_0204

theorem size0204_0205 : chunk0204.count = 512 := rfl

theorem size0205_0206 : chunk0205.count = 512 := rfl

theorem size0206_0207 : chunk0206.count = 512 := rfl

def tree0205_0207 : PackedTree := .join chunk0205 chunk0206

theorem size0205_0207 : tree0205_0207.count = 1024 := countPair chunk0205 chunk0206 512 512 size0205_0206 size0206_0207

def tree0204_0207 : PackedTree := .join chunk0204 tree0205_0207

theorem size0204_0207 : tree0204_0207.count = 1536 := countPair chunk0204 tree0205_0207 512 1024 size0204_0205 size0205_0207

theorem size0207_0208 : chunk0207.count = 512 := rfl

theorem size0208_0209 : chunk0208.count = 512 := rfl

theorem size0209_0210 : chunk0209.count = 512 := rfl

def tree0208_0210 : PackedTree := .join chunk0208 chunk0209

theorem size0208_0210 : tree0208_0210.count = 1024 := countPair chunk0208 chunk0209 512 512 size0208_0209 size0209_0210

def tree0207_0210 : PackedTree := .join chunk0207 tree0208_0210

theorem size0207_0210 : tree0207_0210.count = 1536 := countPair chunk0207 tree0208_0210 512 1024 size0207_0208 size0208_0210

def tree0204_0210 : PackedTree := .join tree0204_0207 tree0207_0210

theorem size0204_0210 : tree0204_0210.count = 3072 := countPair tree0204_0207 tree0207_0210 1536 1536 size0204_0207 size0207_0210

def tree0199_0210 : PackedTree := .join tree0199_0204 tree0204_0210

theorem size0199_0210 : tree0199_0210.count = 5632 := countPair tree0199_0204 tree0204_0210 2560 3072 size0199_0204 size0204_0210

def tree0189_0210 : PackedTree := .join tree0189_0199 tree0199_0210

theorem size0189_0210 : tree0189_0210.count = 10752 := countPair tree0189_0199 tree0199_0210 5120 5632 size0189_0199 size0199_0210

theorem size0210_0211 : chunk0210.count = 512 := rfl

theorem size0211_0212 : chunk0211.count = 512 := rfl

def tree0210_0212 : PackedTree := .join chunk0210 chunk0211

theorem size0210_0212 : tree0210_0212.count = 1024 := countPair chunk0210 chunk0211 512 512 size0210_0211 size0211_0212

theorem size0212_0213 : chunk0212.count = 512 := rfl

theorem size0213_0214 : chunk0213.count = 512 := rfl

theorem size0214_0215 : chunk0214.count = 512 := rfl

def tree0213_0215 : PackedTree := .join chunk0213 chunk0214

theorem size0213_0215 : tree0213_0215.count = 1024 := countPair chunk0213 chunk0214 512 512 size0213_0214 size0214_0215

def tree0212_0215 : PackedTree := .join chunk0212 tree0213_0215

theorem size0212_0215 : tree0212_0215.count = 1536 := countPair chunk0212 tree0213_0215 512 1024 size0212_0213 size0213_0215

def tree0210_0215 : PackedTree := .join tree0210_0212 tree0212_0215

theorem size0210_0215 : tree0210_0215.count = 2560 := countPair tree0210_0212 tree0212_0215 1024 1536 size0210_0212 size0212_0215

theorem size0215_0216 : chunk0215.count = 512 := rfl

theorem size0216_0217 : chunk0216.count = 512 := rfl

theorem size0217_0218 : chunk0217.count = 512 := rfl

def tree0216_0218 : PackedTree := .join chunk0216 chunk0217

theorem size0216_0218 : tree0216_0218.count = 1024 := countPair chunk0216 chunk0217 512 512 size0216_0217 size0217_0218

def tree0215_0218 : PackedTree := .join chunk0215 tree0216_0218

theorem size0215_0218 : tree0215_0218.count = 1536 := countPair chunk0215 tree0216_0218 512 1024 size0215_0216 size0216_0218

theorem size0218_0219 : chunk0218.count = 512 := rfl

theorem size0219_0220 : chunk0219.count = 512 := rfl

theorem size0220_0221 : chunk0220.count = 512 := rfl

def tree0219_0221 : PackedTree := .join chunk0219 chunk0220

theorem size0219_0221 : tree0219_0221.count = 1024 := countPair chunk0219 chunk0220 512 512 size0219_0220 size0220_0221

def tree0218_0221 : PackedTree := .join chunk0218 tree0219_0221

theorem size0218_0221 : tree0218_0221.count = 1536 := countPair chunk0218 tree0219_0221 512 1024 size0218_0219 size0219_0221

def tree0215_0221 : PackedTree := .join tree0215_0218 tree0218_0221

theorem size0215_0221 : tree0215_0221.count = 3072 := countPair tree0215_0218 tree0218_0221 1536 1536 size0215_0218 size0218_0221

def tree0210_0221 : PackedTree := .join tree0210_0215 tree0215_0221

theorem size0210_0221 : tree0210_0221.count = 5632 := countPair tree0210_0215 tree0215_0221 2560 3072 size0210_0215 size0215_0221

theorem size0221_0222 : chunk0221.count = 512 := rfl

theorem size0222_0223 : chunk0222.count = 512 := rfl

def tree0221_0223 : PackedTree := .join chunk0221 chunk0222

theorem size0221_0223 : tree0221_0223.count = 1024 := countPair chunk0221 chunk0222 512 512 size0221_0222 size0222_0223

theorem size0223_0224 : chunk0223.count = 512 := rfl

theorem size0224_0225 : chunk0224.count = 512 := rfl

theorem size0225_0226 : chunk0225.count = 512 := rfl

def tree0224_0226 : PackedTree := .join chunk0224 chunk0225

theorem size0224_0226 : tree0224_0226.count = 1024 := countPair chunk0224 chunk0225 512 512 size0224_0225 size0225_0226

def tree0223_0226 : PackedTree := .join chunk0223 tree0224_0226

theorem size0223_0226 : tree0223_0226.count = 1536 := countPair chunk0223 tree0224_0226 512 1024 size0223_0224 size0224_0226

def tree0221_0226 : PackedTree := .join tree0221_0223 tree0223_0226

theorem size0221_0226 : tree0221_0226.count = 2560 := countPair tree0221_0223 tree0223_0226 1024 1536 size0221_0223 size0223_0226

theorem size0226_0227 : chunk0226.count = 512 := rfl

theorem size0227_0228 : chunk0227.count = 512 := rfl

theorem size0228_0229 : chunk0228.count = 512 := rfl

def tree0227_0229 : PackedTree := .join chunk0227 chunk0228

theorem size0227_0229 : tree0227_0229.count = 1024 := countPair chunk0227 chunk0228 512 512 size0227_0228 size0228_0229

def tree0226_0229 : PackedTree := .join chunk0226 tree0227_0229

theorem size0226_0229 : tree0226_0229.count = 1536 := countPair chunk0226 tree0227_0229 512 1024 size0226_0227 size0227_0229

theorem size0229_0230 : chunk0229.count = 512 := rfl

theorem size0230_0231 : chunk0230.count = 512 := rfl

theorem size0231_0232 : chunk0231.count = 512 := rfl

def tree0230_0232 : PackedTree := .join chunk0230 chunk0231

theorem size0230_0232 : tree0230_0232.count = 1024 := countPair chunk0230 chunk0231 512 512 size0230_0231 size0231_0232

def tree0229_0232 : PackedTree := .join chunk0229 tree0230_0232

theorem size0229_0232 : tree0229_0232.count = 1536 := countPair chunk0229 tree0230_0232 512 1024 size0229_0230 size0230_0232

def tree0226_0232 : PackedTree := .join tree0226_0229 tree0229_0232

theorem size0226_0232 : tree0226_0232.count = 3072 := countPair tree0226_0229 tree0229_0232 1536 1536 size0226_0229 size0229_0232

def tree0221_0232 : PackedTree := .join tree0221_0226 tree0226_0232

theorem size0221_0232 : tree0221_0232.count = 5632 := countPair tree0221_0226 tree0226_0232 2560 3072 size0221_0226 size0226_0232

def tree0210_0232 : PackedTree := .join tree0210_0221 tree0221_0232

theorem size0210_0232 : tree0210_0232.count = 11264 := countPair tree0210_0221 tree0221_0232 5632 5632 size0210_0221 size0221_0232

def tree0189_0232 : PackedTree := .join tree0189_0210 tree0210_0232

theorem size0189_0232 : tree0189_0232.count = 22016 := countPair tree0189_0210 tree0210_0232 10752 11264 size0189_0210 size0210_0232

theorem size0232_0233 : chunk0232.count = 512 := rfl

theorem size0233_0234 : chunk0233.count = 512 := rfl

def tree0232_0234 : PackedTree := .join chunk0232 chunk0233

theorem size0232_0234 : tree0232_0234.count = 1024 := countPair chunk0232 chunk0233 512 512 size0232_0233 size0233_0234

theorem size0234_0235 : chunk0234.count = 512 := rfl

theorem size0235_0236 : chunk0235.count = 512 := rfl

theorem size0236_0237 : chunk0236.count = 512 := rfl

def tree0235_0237 : PackedTree := .join chunk0235 chunk0236

theorem size0235_0237 : tree0235_0237.count = 1024 := countPair chunk0235 chunk0236 512 512 size0235_0236 size0236_0237

def tree0234_0237 : PackedTree := .join chunk0234 tree0235_0237

theorem size0234_0237 : tree0234_0237.count = 1536 := countPair chunk0234 tree0235_0237 512 1024 size0234_0235 size0235_0237

def tree0232_0237 : PackedTree := .join tree0232_0234 tree0234_0237

theorem size0232_0237 : tree0232_0237.count = 2560 := countPair tree0232_0234 tree0234_0237 1024 1536 size0232_0234 size0234_0237

theorem size0237_0238 : chunk0237.count = 512 := rfl

theorem size0238_0239 : chunk0238.count = 512 := rfl

def tree0237_0239 : PackedTree := .join chunk0237 chunk0238

theorem size0237_0239 : tree0237_0239.count = 1024 := countPair chunk0237 chunk0238 512 512 size0237_0238 size0238_0239

theorem size0239_0240 : chunk0239.count = 512 := rfl

theorem size0240_0241 : chunk0240.count = 512 := rfl

theorem size0241_0242 : chunk0241.count = 512 := rfl

def tree0240_0242 : PackedTree := .join chunk0240 chunk0241

theorem size0240_0242 : tree0240_0242.count = 1024 := countPair chunk0240 chunk0241 512 512 size0240_0241 size0241_0242

def tree0239_0242 : PackedTree := .join chunk0239 tree0240_0242

theorem size0239_0242 : tree0239_0242.count = 1536 := countPair chunk0239 tree0240_0242 512 1024 size0239_0240 size0240_0242

def tree0237_0242 : PackedTree := .join tree0237_0239 tree0239_0242

theorem size0237_0242 : tree0237_0242.count = 2560 := countPair tree0237_0239 tree0239_0242 1024 1536 size0237_0239 size0239_0242

def tree0232_0242 : PackedTree := .join tree0232_0237 tree0237_0242

theorem size0232_0242 : tree0232_0242.count = 5120 := countPair tree0232_0237 tree0237_0242 2560 2560 size0232_0237 size0237_0242

theorem size0242_0243 : chunk0242.count = 512 := rfl

theorem size0243_0244 : chunk0243.count = 512 := rfl

def tree0242_0244 : PackedTree := .join chunk0242 chunk0243

theorem size0242_0244 : tree0242_0244.count = 1024 := countPair chunk0242 chunk0243 512 512 size0242_0243 size0243_0244

theorem size0244_0245 : chunk0244.count = 512 := rfl

theorem size0245_0246 : chunk0245.count = 512 := rfl

theorem size0246_0247 : chunk0246.count = 512 := rfl

def tree0245_0247 : PackedTree := .join chunk0245 chunk0246

theorem size0245_0247 : tree0245_0247.count = 1024 := countPair chunk0245 chunk0246 512 512 size0245_0246 size0246_0247

def tree0244_0247 : PackedTree := .join chunk0244 tree0245_0247

theorem size0244_0247 : tree0244_0247.count = 1536 := countPair chunk0244 tree0245_0247 512 1024 size0244_0245 size0245_0247

def tree0242_0247 : PackedTree := .join tree0242_0244 tree0244_0247

theorem size0242_0247 : tree0242_0247.count = 2560 := countPair tree0242_0244 tree0244_0247 1024 1536 size0242_0244 size0244_0247

theorem size0247_0248 : chunk0247.count = 512 := rfl

theorem size0248_0249 : chunk0248.count = 512 := rfl

theorem size0249_0250 : chunk0249.count = 512 := rfl

def tree0248_0250 : PackedTree := .join chunk0248 chunk0249

theorem size0248_0250 : tree0248_0250.count = 1024 := countPair chunk0248 chunk0249 512 512 size0248_0249 size0249_0250

def tree0247_0250 : PackedTree := .join chunk0247 tree0248_0250

theorem size0247_0250 : tree0247_0250.count = 1536 := countPair chunk0247 tree0248_0250 512 1024 size0247_0248 size0248_0250

theorem size0250_0251 : chunk0250.count = 512 := rfl

theorem size0251_0252 : chunk0251.count = 512 := rfl

theorem size0252_0253 : chunk0252.count = 512 := rfl

def tree0251_0253 : PackedTree := .join chunk0251 chunk0252

theorem size0251_0253 : tree0251_0253.count = 1024 := countPair chunk0251 chunk0252 512 512 size0251_0252 size0252_0253

def tree0250_0253 : PackedTree := .join chunk0250 tree0251_0253

theorem size0250_0253 : tree0250_0253.count = 1536 := countPair chunk0250 tree0251_0253 512 1024 size0250_0251 size0251_0253

def tree0247_0253 : PackedTree := .join tree0247_0250 tree0250_0253

theorem size0247_0253 : tree0247_0253.count = 3072 := countPair tree0247_0250 tree0250_0253 1536 1536 size0247_0250 size0250_0253

def tree0242_0253 : PackedTree := .join tree0242_0247 tree0247_0253

theorem size0242_0253 : tree0242_0253.count = 5632 := countPair tree0242_0247 tree0247_0253 2560 3072 size0242_0247 size0247_0253

def tree0232_0253 : PackedTree := .join tree0232_0242 tree0242_0253

theorem size0232_0253 : tree0232_0253.count = 10752 := countPair tree0232_0242 tree0242_0253 5120 5632 size0232_0242 size0242_0253

theorem size0253_0254 : chunk0253.count = 512 := rfl

theorem size0254_0255 : chunk0254.count = 512 := rfl

def tree0253_0255 : PackedTree := .join chunk0253 chunk0254

theorem size0253_0255 : tree0253_0255.count = 1024 := countPair chunk0253 chunk0254 512 512 size0253_0254 size0254_0255

theorem size0255_0256 : chunk0255.count = 512 := rfl

theorem size0256_0257 : chunk0256.count = 512 := rfl

theorem size0257_0258 : chunk0257.count = 512 := rfl

def tree0256_0258 : PackedTree := .join chunk0256 chunk0257

theorem size0256_0258 : tree0256_0258.count = 1024 := countPair chunk0256 chunk0257 512 512 size0256_0257 size0257_0258

def tree0255_0258 : PackedTree := .join chunk0255 tree0256_0258

theorem size0255_0258 : tree0255_0258.count = 1536 := countPair chunk0255 tree0256_0258 512 1024 size0255_0256 size0256_0258

def tree0253_0258 : PackedTree := .join tree0253_0255 tree0255_0258

theorem size0253_0258 : tree0253_0258.count = 2560 := countPair tree0253_0255 tree0255_0258 1024 1536 size0253_0255 size0255_0258

theorem size0258_0259 : chunk0258.count = 512 := rfl

theorem size0259_0260 : chunk0259.count = 512 := rfl

theorem size0260_0261 : chunk0260.count = 512 := rfl

def tree0259_0261 : PackedTree := .join chunk0259 chunk0260

theorem size0259_0261 : tree0259_0261.count = 1024 := countPair chunk0259 chunk0260 512 512 size0259_0260 size0260_0261

def tree0258_0261 : PackedTree := .join chunk0258 tree0259_0261

theorem size0258_0261 : tree0258_0261.count = 1536 := countPair chunk0258 tree0259_0261 512 1024 size0258_0259 size0259_0261

theorem size0261_0262 : chunk0261.count = 512 := rfl

theorem size0262_0263 : chunk0262.count = 512 := rfl

theorem size0263_0264 : chunk0263.count = 512 := rfl

def tree0262_0264 : PackedTree := .join chunk0262 chunk0263

theorem size0262_0264 : tree0262_0264.count = 1024 := countPair chunk0262 chunk0263 512 512 size0262_0263 size0263_0264

def tree0261_0264 : PackedTree := .join chunk0261 tree0262_0264

theorem size0261_0264 : tree0261_0264.count = 1536 := countPair chunk0261 tree0262_0264 512 1024 size0261_0262 size0262_0264

def tree0258_0264 : PackedTree := .join tree0258_0261 tree0261_0264

theorem size0258_0264 : tree0258_0264.count = 3072 := countPair tree0258_0261 tree0261_0264 1536 1536 size0258_0261 size0261_0264

def tree0253_0264 : PackedTree := .join tree0253_0258 tree0258_0264

theorem size0253_0264 : tree0253_0264.count = 5632 := countPair tree0253_0258 tree0258_0264 2560 3072 size0253_0258 size0258_0264

theorem size0264_0265 : chunk0264.count = 512 := rfl

theorem size0265_0266 : chunk0265.count = 512 := rfl

def tree0264_0266 : PackedTree := .join chunk0264 chunk0265

theorem size0264_0266 : tree0264_0266.count = 1024 := countPair chunk0264 chunk0265 512 512 size0264_0265 size0265_0266

theorem size0266_0267 : chunk0266.count = 512 := rfl

theorem size0267_0268 : chunk0267.count = 512 := rfl

theorem size0268_0269 : chunk0268.count = 512 := rfl

def tree0267_0269 : PackedTree := .join chunk0267 chunk0268

theorem size0267_0269 : tree0267_0269.count = 1024 := countPair chunk0267 chunk0268 512 512 size0267_0268 size0268_0269

def tree0266_0269 : PackedTree := .join chunk0266 tree0267_0269

theorem size0266_0269 : tree0266_0269.count = 1536 := countPair chunk0266 tree0267_0269 512 1024 size0266_0267 size0267_0269

def tree0264_0269 : PackedTree := .join tree0264_0266 tree0266_0269

theorem size0264_0269 : tree0264_0269.count = 2560 := countPair tree0264_0266 tree0266_0269 1024 1536 size0264_0266 size0266_0269

theorem size0269_0270 : chunk0269.count = 512 := rfl

theorem size0270_0271 : chunk0270.count = 512 := rfl

theorem size0271_0272 : chunk0271.count = 512 := rfl

def tree0270_0272 : PackedTree := .join chunk0270 chunk0271

theorem size0270_0272 : tree0270_0272.count = 1024 := countPair chunk0270 chunk0271 512 512 size0270_0271 size0271_0272

def tree0269_0272 : PackedTree := .join chunk0269 tree0270_0272

theorem size0269_0272 : tree0269_0272.count = 1536 := countPair chunk0269 tree0270_0272 512 1024 size0269_0270 size0270_0272

theorem size0272_0273 : chunk0272.count = 512 := rfl

theorem size0273_0274 : chunk0273.count = 512 := rfl

theorem size0274_0275 : chunk0274.count = 512 := rfl

def tree0273_0275 : PackedTree := .join chunk0273 chunk0274

theorem size0273_0275 : tree0273_0275.count = 1024 := countPair chunk0273 chunk0274 512 512 size0273_0274 size0274_0275

def tree0272_0275 : PackedTree := .join chunk0272 tree0273_0275

theorem size0272_0275 : tree0272_0275.count = 1536 := countPair chunk0272 tree0273_0275 512 1024 size0272_0273 size0273_0275

def tree0269_0275 : PackedTree := .join tree0269_0272 tree0272_0275

theorem size0269_0275 : tree0269_0275.count = 3072 := countPair tree0269_0272 tree0272_0275 1536 1536 size0269_0272 size0272_0275

def tree0264_0275 : PackedTree := .join tree0264_0269 tree0269_0275

theorem size0264_0275 : tree0264_0275.count = 5632 := countPair tree0264_0269 tree0269_0275 2560 3072 size0264_0269 size0269_0275

def tree0253_0275 : PackedTree := .join tree0253_0264 tree0264_0275

theorem size0253_0275 : tree0253_0275.count = 11264 := countPair tree0253_0264 tree0264_0275 5632 5632 size0253_0264 size0264_0275

def tree0232_0275 : PackedTree := .join tree0232_0253 tree0253_0275

theorem size0232_0275 : tree0232_0275.count = 22016 := countPair tree0232_0253 tree0253_0275 10752 11264 size0232_0253 size0253_0275

def tree0189_0275 : PackedTree := .join tree0189_0232 tree0232_0275

theorem size0189_0275 : tree0189_0275.count = 44032 := countPair tree0189_0232 tree0232_0275 22016 22016 size0189_0232 size0232_0275

theorem size0275_0276 : chunk0275.count = 512 := rfl

theorem size0276_0277 : chunk0276.count = 512 := rfl

def tree0275_0277 : PackedTree := .join chunk0275 chunk0276

theorem size0275_0277 : tree0275_0277.count = 1024 := countPair chunk0275 chunk0276 512 512 size0275_0276 size0276_0277

theorem size0277_0278 : chunk0277.count = 512 := rfl

theorem size0278_0279 : chunk0278.count = 512 := rfl

theorem size0279_0280 : chunk0279.count = 512 := rfl

def tree0278_0280 : PackedTree := .join chunk0278 chunk0279

theorem size0278_0280 : tree0278_0280.count = 1024 := countPair chunk0278 chunk0279 512 512 size0278_0279 size0279_0280

def tree0277_0280 : PackedTree := .join chunk0277 tree0278_0280

theorem size0277_0280 : tree0277_0280.count = 1536 := countPair chunk0277 tree0278_0280 512 1024 size0277_0278 size0278_0280

def tree0275_0280 : PackedTree := .join tree0275_0277 tree0277_0280

theorem size0275_0280 : tree0275_0280.count = 2560 := countPair tree0275_0277 tree0277_0280 1024 1536 size0275_0277 size0277_0280

theorem size0280_0281 : chunk0280.count = 512 := rfl

theorem size0281_0282 : chunk0281.count = 512 := rfl

def tree0280_0282 : PackedTree := .join chunk0280 chunk0281

theorem size0280_0282 : tree0280_0282.count = 1024 := countPair chunk0280 chunk0281 512 512 size0280_0281 size0281_0282

theorem size0282_0283 : chunk0282.count = 512 := rfl

theorem size0283_0284 : chunk0283.count = 512 := rfl

theorem size0284_0285 : chunk0284.count = 512 := rfl

def tree0283_0285 : PackedTree := .join chunk0283 chunk0284

theorem size0283_0285 : tree0283_0285.count = 1024 := countPair chunk0283 chunk0284 512 512 size0283_0284 size0284_0285

def tree0282_0285 : PackedTree := .join chunk0282 tree0283_0285

theorem size0282_0285 : tree0282_0285.count = 1536 := countPair chunk0282 tree0283_0285 512 1024 size0282_0283 size0283_0285

def tree0280_0285 : PackedTree := .join tree0280_0282 tree0282_0285

theorem size0280_0285 : tree0280_0285.count = 2560 := countPair tree0280_0282 tree0282_0285 1024 1536 size0280_0282 size0282_0285

def tree0275_0285 : PackedTree := .join tree0275_0280 tree0280_0285

theorem size0275_0285 : tree0275_0285.count = 5120 := countPair tree0275_0280 tree0280_0285 2560 2560 size0275_0280 size0280_0285

theorem size0285_0286 : chunk0285.count = 512 := rfl

theorem size0286_0287 : chunk0286.count = 512 := rfl

def tree0285_0287 : PackedTree := .join chunk0285 chunk0286

theorem size0285_0287 : tree0285_0287.count = 1024 := countPair chunk0285 chunk0286 512 512 size0285_0286 size0286_0287

theorem size0287_0288 : chunk0287.count = 512 := rfl

theorem size0288_0289 : chunk0288.count = 512 := rfl

theorem size0289_0290 : chunk0289.count = 512 := rfl

def tree0288_0290 : PackedTree := .join chunk0288 chunk0289

theorem size0288_0290 : tree0288_0290.count = 1024 := countPair chunk0288 chunk0289 512 512 size0288_0289 size0289_0290

def tree0287_0290 : PackedTree := .join chunk0287 tree0288_0290

theorem size0287_0290 : tree0287_0290.count = 1536 := countPair chunk0287 tree0288_0290 512 1024 size0287_0288 size0288_0290

def tree0285_0290 : PackedTree := .join tree0285_0287 tree0287_0290

theorem size0285_0290 : tree0285_0290.count = 2560 := countPair tree0285_0287 tree0287_0290 1024 1536 size0285_0287 size0287_0290

theorem size0290_0291 : chunk0290.count = 512 := rfl

theorem size0291_0292 : chunk0291.count = 512 := rfl

theorem size0292_0293 : chunk0292.count = 512 := rfl

def tree0291_0293 : PackedTree := .join chunk0291 chunk0292

theorem size0291_0293 : tree0291_0293.count = 1024 := countPair chunk0291 chunk0292 512 512 size0291_0292 size0292_0293

def tree0290_0293 : PackedTree := .join chunk0290 tree0291_0293

theorem size0290_0293 : tree0290_0293.count = 1536 := countPair chunk0290 tree0291_0293 512 1024 size0290_0291 size0291_0293

theorem size0293_0294 : chunk0293.count = 512 := rfl

theorem size0294_0295 : chunk0294.count = 512 := rfl

theorem size0295_0296 : chunk0295.count = 512 := rfl

def tree0294_0296 : PackedTree := .join chunk0294 chunk0295

theorem size0294_0296 : tree0294_0296.count = 1024 := countPair chunk0294 chunk0295 512 512 size0294_0295 size0295_0296

def tree0293_0296 : PackedTree := .join chunk0293 tree0294_0296

theorem size0293_0296 : tree0293_0296.count = 1536 := countPair chunk0293 tree0294_0296 512 1024 size0293_0294 size0294_0296

def tree0290_0296 : PackedTree := .join tree0290_0293 tree0293_0296

theorem size0290_0296 : tree0290_0296.count = 3072 := countPair tree0290_0293 tree0293_0296 1536 1536 size0290_0293 size0293_0296

def tree0285_0296 : PackedTree := .join tree0285_0290 tree0290_0296

theorem size0285_0296 : tree0285_0296.count = 5632 := countPair tree0285_0290 tree0290_0296 2560 3072 size0285_0290 size0290_0296

def tree0275_0296 : PackedTree := .join tree0275_0285 tree0285_0296

theorem size0275_0296 : tree0275_0296.count = 10752 := countPair tree0275_0285 tree0285_0296 5120 5632 size0275_0285 size0285_0296

theorem size0296_0297 : chunk0296.count = 512 := rfl

theorem size0297_0298 : chunk0297.count = 512 := rfl

def tree0296_0298 : PackedTree := .join chunk0296 chunk0297

theorem size0296_0298 : tree0296_0298.count = 1024 := countPair chunk0296 chunk0297 512 512 size0296_0297 size0297_0298

theorem size0298_0299 : chunk0298.count = 512 := rfl

theorem size0299_0300 : chunk0299.count = 512 := rfl

theorem size0300_0301 : chunk0300.count = 512 := rfl

def tree0299_0301 : PackedTree := .join chunk0299 chunk0300

theorem size0299_0301 : tree0299_0301.count = 1024 := countPair chunk0299 chunk0300 512 512 size0299_0300 size0300_0301

def tree0298_0301 : PackedTree := .join chunk0298 tree0299_0301

theorem size0298_0301 : tree0298_0301.count = 1536 := countPair chunk0298 tree0299_0301 512 1024 size0298_0299 size0299_0301

def tree0296_0301 : PackedTree := .join tree0296_0298 tree0298_0301

theorem size0296_0301 : tree0296_0301.count = 2560 := countPair tree0296_0298 tree0298_0301 1024 1536 size0296_0298 size0298_0301

theorem size0301_0302 : chunk0301.count = 512 := rfl

theorem size0302_0303 : chunk0302.count = 512 := rfl

theorem size0303_0304 : chunk0303.count = 512 := rfl

def tree0302_0304 : PackedTree := .join chunk0302 chunk0303

theorem size0302_0304 : tree0302_0304.count = 1024 := countPair chunk0302 chunk0303 512 512 size0302_0303 size0303_0304

def tree0301_0304 : PackedTree := .join chunk0301 tree0302_0304

theorem size0301_0304 : tree0301_0304.count = 1536 := countPair chunk0301 tree0302_0304 512 1024 size0301_0302 size0302_0304

theorem size0304_0305 : chunk0304.count = 512 := rfl

theorem size0305_0306 : chunk0305.count = 512 := rfl

theorem size0306_0307 : chunk0306.count = 512 := rfl

def tree0305_0307 : PackedTree := .join chunk0305 chunk0306

theorem size0305_0307 : tree0305_0307.count = 1024 := countPair chunk0305 chunk0306 512 512 size0305_0306 size0306_0307

def tree0304_0307 : PackedTree := .join chunk0304 tree0305_0307

theorem size0304_0307 : tree0304_0307.count = 1536 := countPair chunk0304 tree0305_0307 512 1024 size0304_0305 size0305_0307

def tree0301_0307 : PackedTree := .join tree0301_0304 tree0304_0307

theorem size0301_0307 : tree0301_0307.count = 3072 := countPair tree0301_0304 tree0304_0307 1536 1536 size0301_0304 size0304_0307

def tree0296_0307 : PackedTree := .join tree0296_0301 tree0301_0307

theorem size0296_0307 : tree0296_0307.count = 5632 := countPair tree0296_0301 tree0301_0307 2560 3072 size0296_0301 size0301_0307

theorem size0307_0308 : chunk0307.count = 512 := rfl

theorem size0308_0309 : chunk0308.count = 512 := rfl

def tree0307_0309 : PackedTree := .join chunk0307 chunk0308

theorem size0307_0309 : tree0307_0309.count = 1024 := countPair chunk0307 chunk0308 512 512 size0307_0308 size0308_0309

theorem size0309_0310 : chunk0309.count = 512 := rfl

theorem size0310_0311 : chunk0310.count = 512 := rfl

theorem size0311_0312 : chunk0311.count = 512 := rfl

def tree0310_0312 : PackedTree := .join chunk0310 chunk0311

theorem size0310_0312 : tree0310_0312.count = 1024 := countPair chunk0310 chunk0311 512 512 size0310_0311 size0311_0312

def tree0309_0312 : PackedTree := .join chunk0309 tree0310_0312

theorem size0309_0312 : tree0309_0312.count = 1536 := countPair chunk0309 tree0310_0312 512 1024 size0309_0310 size0310_0312

def tree0307_0312 : PackedTree := .join tree0307_0309 tree0309_0312

theorem size0307_0312 : tree0307_0312.count = 2560 := countPair tree0307_0309 tree0309_0312 1024 1536 size0307_0309 size0309_0312

theorem size0312_0313 : chunk0312.count = 512 := rfl

theorem size0313_0314 : chunk0313.count = 512 := rfl

theorem size0314_0315 : chunk0314.count = 512 := rfl

def tree0313_0315 : PackedTree := .join chunk0313 chunk0314

theorem size0313_0315 : tree0313_0315.count = 1024 := countPair chunk0313 chunk0314 512 512 size0313_0314 size0314_0315

def tree0312_0315 : PackedTree := .join chunk0312 tree0313_0315

theorem size0312_0315 : tree0312_0315.count = 1536 := countPair chunk0312 tree0313_0315 512 1024 size0312_0313 size0313_0315

theorem size0315_0316 : chunk0315.count = 512 := rfl

theorem size0316_0317 : chunk0316.count = 512 := rfl

theorem size0317_0318 : chunk0317.count = 512 := rfl

def tree0316_0318 : PackedTree := .join chunk0316 chunk0317

theorem size0316_0318 : tree0316_0318.count = 1024 := countPair chunk0316 chunk0317 512 512 size0316_0317 size0317_0318

def tree0315_0318 : PackedTree := .join chunk0315 tree0316_0318

theorem size0315_0318 : tree0315_0318.count = 1536 := countPair chunk0315 tree0316_0318 512 1024 size0315_0316 size0316_0318

def tree0312_0318 : PackedTree := .join tree0312_0315 tree0315_0318

theorem size0312_0318 : tree0312_0318.count = 3072 := countPair tree0312_0315 tree0315_0318 1536 1536 size0312_0315 size0315_0318

def tree0307_0318 : PackedTree := .join tree0307_0312 tree0312_0318

theorem size0307_0318 : tree0307_0318.count = 5632 := countPair tree0307_0312 tree0312_0318 2560 3072 size0307_0312 size0312_0318

def tree0296_0318 : PackedTree := .join tree0296_0307 tree0307_0318

theorem size0296_0318 : tree0296_0318.count = 11264 := countPair tree0296_0307 tree0307_0318 5632 5632 size0296_0307 size0307_0318

def tree0275_0318 : PackedTree := .join tree0275_0296 tree0296_0318

theorem size0275_0318 : tree0275_0318.count = 22016 := countPair tree0275_0296 tree0296_0318 10752 11264 size0275_0296 size0296_0318

theorem size0318_0319 : chunk0318.count = 512 := rfl

theorem size0319_0320 : chunk0319.count = 512 := rfl

def tree0318_0320 : PackedTree := .join chunk0318 chunk0319

theorem size0318_0320 : tree0318_0320.count = 1024 := countPair chunk0318 chunk0319 512 512 size0318_0319 size0319_0320

theorem size0320_0321 : chunk0320.count = 512 := rfl

theorem size0321_0322 : chunk0321.count = 512 := rfl

theorem size0322_0323 : chunk0322.count = 512 := rfl

def tree0321_0323 : PackedTree := .join chunk0321 chunk0322

theorem size0321_0323 : tree0321_0323.count = 1024 := countPair chunk0321 chunk0322 512 512 size0321_0322 size0322_0323

def tree0320_0323 : PackedTree := .join chunk0320 tree0321_0323

theorem size0320_0323 : tree0320_0323.count = 1536 := countPair chunk0320 tree0321_0323 512 1024 size0320_0321 size0321_0323

def tree0318_0323 : PackedTree := .join tree0318_0320 tree0320_0323

theorem size0318_0323 : tree0318_0323.count = 2560 := countPair tree0318_0320 tree0320_0323 1024 1536 size0318_0320 size0320_0323

theorem size0323_0324 : chunk0323.count = 512 := rfl

theorem size0324_0325 : chunk0324.count = 512 := rfl

theorem size0325_0326 : chunk0325.count = 512 := rfl

def tree0324_0326 : PackedTree := .join chunk0324 chunk0325

theorem size0324_0326 : tree0324_0326.count = 1024 := countPair chunk0324 chunk0325 512 512 size0324_0325 size0325_0326

def tree0323_0326 : PackedTree := .join chunk0323 tree0324_0326

theorem size0323_0326 : tree0323_0326.count = 1536 := countPair chunk0323 tree0324_0326 512 1024 size0323_0324 size0324_0326

theorem size0326_0327 : chunk0326.count = 512 := rfl

theorem size0327_0328 : chunk0327.count = 512 := rfl

theorem size0328_0329 : chunk0328.count = 512 := rfl

def tree0327_0329 : PackedTree := .join chunk0327 chunk0328

theorem size0327_0329 : tree0327_0329.count = 1024 := countPair chunk0327 chunk0328 512 512 size0327_0328 size0328_0329

def tree0326_0329 : PackedTree := .join chunk0326 tree0327_0329

theorem size0326_0329 : tree0326_0329.count = 1536 := countPair chunk0326 tree0327_0329 512 1024 size0326_0327 size0327_0329

def tree0323_0329 : PackedTree := .join tree0323_0326 tree0326_0329

theorem size0323_0329 : tree0323_0329.count = 3072 := countPair tree0323_0326 tree0326_0329 1536 1536 size0323_0326 size0326_0329

def tree0318_0329 : PackedTree := .join tree0318_0323 tree0323_0329

theorem size0318_0329 : tree0318_0329.count = 5632 := countPair tree0318_0323 tree0323_0329 2560 3072 size0318_0323 size0323_0329

theorem size0329_0330 : chunk0329.count = 512 := rfl

theorem size0330_0331 : chunk0330.count = 512 := rfl

def tree0329_0331 : PackedTree := .join chunk0329 chunk0330

theorem size0329_0331 : tree0329_0331.count = 1024 := countPair chunk0329 chunk0330 512 512 size0329_0330 size0330_0331

theorem size0331_0332 : chunk0331.count = 512 := rfl

theorem size0332_0333 : chunk0332.count = 512 := rfl

theorem size0333_0334 : chunk0333.count = 512 := rfl

def tree0332_0334 : PackedTree := .join chunk0332 chunk0333

theorem size0332_0334 : tree0332_0334.count = 1024 := countPair chunk0332 chunk0333 512 512 size0332_0333 size0333_0334

def tree0331_0334 : PackedTree := .join chunk0331 tree0332_0334

theorem size0331_0334 : tree0331_0334.count = 1536 := countPair chunk0331 tree0332_0334 512 1024 size0331_0332 size0332_0334

def tree0329_0334 : PackedTree := .join tree0329_0331 tree0331_0334

theorem size0329_0334 : tree0329_0334.count = 2560 := countPair tree0329_0331 tree0331_0334 1024 1536 size0329_0331 size0331_0334

theorem size0334_0335 : chunk0334.count = 512 := rfl

theorem size0335_0336 : chunk0335.count = 512 := rfl

theorem size0336_0337 : chunk0336.count = 512 := rfl

def tree0335_0337 : PackedTree := .join chunk0335 chunk0336

theorem size0335_0337 : tree0335_0337.count = 1024 := countPair chunk0335 chunk0336 512 512 size0335_0336 size0336_0337

def tree0334_0337 : PackedTree := .join chunk0334 tree0335_0337

theorem size0334_0337 : tree0334_0337.count = 1536 := countPair chunk0334 tree0335_0337 512 1024 size0334_0335 size0335_0337

theorem size0337_0338 : chunk0337.count = 512 := rfl

theorem size0338_0339 : chunk0338.count = 512 := rfl

theorem size0339_0340 : chunk0339.count = 512 := rfl

def tree0338_0340 : PackedTree := .join chunk0338 chunk0339

theorem size0338_0340 : tree0338_0340.count = 1024 := countPair chunk0338 chunk0339 512 512 size0338_0339 size0339_0340

def tree0337_0340 : PackedTree := .join chunk0337 tree0338_0340

theorem size0337_0340 : tree0337_0340.count = 1536 := countPair chunk0337 tree0338_0340 512 1024 size0337_0338 size0338_0340

def tree0334_0340 : PackedTree := .join tree0334_0337 tree0337_0340

theorem size0334_0340 : tree0334_0340.count = 3072 := countPair tree0334_0337 tree0337_0340 1536 1536 size0334_0337 size0337_0340

def tree0329_0340 : PackedTree := .join tree0329_0334 tree0334_0340

theorem size0329_0340 : tree0329_0340.count = 5632 := countPair tree0329_0334 tree0334_0340 2560 3072 size0329_0334 size0334_0340

def tree0318_0340 : PackedTree := .join tree0318_0329 tree0329_0340

theorem size0318_0340 : tree0318_0340.count = 11264 := countPair tree0318_0329 tree0329_0340 5632 5632 size0318_0329 size0329_0340

theorem size0340_0341 : chunk0340.count = 512 := rfl

theorem size0341_0342 : chunk0341.count = 512 := rfl

def tree0340_0342 : PackedTree := .join chunk0340 chunk0341

theorem size0340_0342 : tree0340_0342.count = 1024 := countPair chunk0340 chunk0341 512 512 size0340_0341 size0341_0342

theorem size0342_0343 : chunk0342.count = 512 := rfl

theorem size0343_0344 : chunk0343.count = 512 := rfl

theorem size0344_0345 : chunk0344.count = 512 := rfl

def tree0343_0345 : PackedTree := .join chunk0343 chunk0344

theorem size0343_0345 : tree0343_0345.count = 1024 := countPair chunk0343 chunk0344 512 512 size0343_0344 size0344_0345

def tree0342_0345 : PackedTree := .join chunk0342 tree0343_0345

theorem size0342_0345 : tree0342_0345.count = 1536 := countPair chunk0342 tree0343_0345 512 1024 size0342_0343 size0343_0345

def tree0340_0345 : PackedTree := .join tree0340_0342 tree0342_0345

theorem size0340_0345 : tree0340_0345.count = 2560 := countPair tree0340_0342 tree0342_0345 1024 1536 size0340_0342 size0342_0345

theorem size0345_0346 : chunk0345.count = 512 := rfl

theorem size0346_0347 : chunk0346.count = 512 := rfl

theorem size0347_0348 : chunk0347.count = 512 := rfl

def tree0346_0348 : PackedTree := .join chunk0346 chunk0347

theorem size0346_0348 : tree0346_0348.count = 1024 := countPair chunk0346 chunk0347 512 512 size0346_0347 size0347_0348

def tree0345_0348 : PackedTree := .join chunk0345 tree0346_0348

theorem size0345_0348 : tree0345_0348.count = 1536 := countPair chunk0345 tree0346_0348 512 1024 size0345_0346 size0346_0348

theorem size0348_0349 : chunk0348.count = 512 := rfl

theorem size0349_0350 : chunk0349.count = 512 := rfl

theorem size0350_0351 : chunk0350.count = 512 := rfl

def tree0349_0351 : PackedTree := .join chunk0349 chunk0350

theorem size0349_0351 : tree0349_0351.count = 1024 := countPair chunk0349 chunk0350 512 512 size0349_0350 size0350_0351

def tree0348_0351 : PackedTree := .join chunk0348 tree0349_0351

theorem size0348_0351 : tree0348_0351.count = 1536 := countPair chunk0348 tree0349_0351 512 1024 size0348_0349 size0349_0351

def tree0345_0351 : PackedTree := .join tree0345_0348 tree0348_0351

theorem size0345_0351 : tree0345_0351.count = 3072 := countPair tree0345_0348 tree0348_0351 1536 1536 size0345_0348 size0348_0351

def tree0340_0351 : PackedTree := .join tree0340_0345 tree0345_0351

theorem size0340_0351 : tree0340_0351.count = 5632 := countPair tree0340_0345 tree0345_0351 2560 3072 size0340_0345 size0345_0351

theorem size0351_0352 : chunk0351.count = 512 := rfl

theorem size0352_0353 : chunk0352.count = 512 := rfl

def tree0351_0353 : PackedTree := .join chunk0351 chunk0352

theorem size0351_0353 : tree0351_0353.count = 1024 := countPair chunk0351 chunk0352 512 512 size0351_0352 size0352_0353

theorem size0353_0354 : chunk0353.count = 512 := rfl

theorem size0354_0355 : chunk0354.count = 512 := rfl

theorem size0355_0356 : chunk0355.count = 512 := rfl

def tree0354_0356 : PackedTree := .join chunk0354 chunk0355

theorem size0354_0356 : tree0354_0356.count = 1024 := countPair chunk0354 chunk0355 512 512 size0354_0355 size0355_0356

def tree0353_0356 : PackedTree := .join chunk0353 tree0354_0356

theorem size0353_0356 : tree0353_0356.count = 1536 := countPair chunk0353 tree0354_0356 512 1024 size0353_0354 size0354_0356

def tree0351_0356 : PackedTree := .join tree0351_0353 tree0353_0356

theorem size0351_0356 : tree0351_0356.count = 2560 := countPair tree0351_0353 tree0353_0356 1024 1536 size0351_0353 size0353_0356

theorem size0356_0357 : chunk0356.count = 512 := rfl

theorem size0357_0358 : chunk0357.count = 512 := rfl

theorem size0358_0359 : chunk0358.count = 512 := rfl

def tree0357_0359 : PackedTree := .join chunk0357 chunk0358

theorem size0357_0359 : tree0357_0359.count = 1024 := countPair chunk0357 chunk0358 512 512 size0357_0358 size0358_0359

def tree0356_0359 : PackedTree := .join chunk0356 tree0357_0359

theorem size0356_0359 : tree0356_0359.count = 1536 := countPair chunk0356 tree0357_0359 512 1024 size0356_0357 size0357_0359

theorem size0359_0360 : chunk0359.count = 512 := rfl

theorem size0360_0361 : chunk0360.count = 512 := rfl

theorem size0361_0362 : chunk0361.count = 512 := rfl

def tree0360_0362 : PackedTree := .join chunk0360 chunk0361

theorem size0360_0362 : tree0360_0362.count = 1024 := countPair chunk0360 chunk0361 512 512 size0360_0361 size0361_0362

def tree0359_0362 : PackedTree := .join chunk0359 tree0360_0362

theorem size0359_0362 : tree0359_0362.count = 1536 := countPair chunk0359 tree0360_0362 512 1024 size0359_0360 size0360_0362

def tree0356_0362 : PackedTree := .join tree0356_0359 tree0359_0362

theorem size0356_0362 : tree0356_0362.count = 3072 := countPair tree0356_0359 tree0359_0362 1536 1536 size0356_0359 size0359_0362

def tree0351_0362 : PackedTree := .join tree0351_0356 tree0356_0362

theorem size0351_0362 : tree0351_0362.count = 5632 := countPair tree0351_0356 tree0356_0362 2560 3072 size0351_0356 size0356_0362

def tree0340_0362 : PackedTree := .join tree0340_0351 tree0351_0362

theorem size0340_0362 : tree0340_0362.count = 11264 := countPair tree0340_0351 tree0351_0362 5632 5632 size0340_0351 size0351_0362

def tree0318_0362 : PackedTree := .join tree0318_0340 tree0340_0362

theorem size0318_0362 : tree0318_0362.count = 22528 := countPair tree0318_0340 tree0340_0362 11264 11264 size0318_0340 size0340_0362

def tree0275_0362 : PackedTree := .join tree0275_0318 tree0318_0362

theorem size0275_0362 : tree0275_0362.count = 44544 := countPair tree0275_0318 tree0318_0362 22016 22528 size0275_0318 size0318_0362

def tree0189_0362 : PackedTree := .join tree0189_0275 tree0275_0362

theorem size0189_0362 : tree0189_0362.count = 88576 := countPair tree0189_0275 tree0275_0362 44032 44544 size0189_0275 size0275_0362

def tree0016_0362 : PackedTree := .join tree0016_0189 tree0189_0362

theorem size0016_0362 : tree0016_0362.count = 177152 := countPair tree0016_0189 tree0189_0362 88576 88576 size0016_0189 size0189_0362

theorem size0362_0363 : chunk0362.count = 512 := rfl

theorem size0363_0364 : chunk0363.count = 512 := rfl

def tree0362_0364 : PackedTree := .join chunk0362 chunk0363

theorem size0362_0364 : tree0362_0364.count = 1024 := countPair chunk0362 chunk0363 512 512 size0362_0363 size0363_0364

theorem size0364_0365 : chunk0364.count = 512 := rfl

theorem size0365_0366 : chunk0365.count = 512 := rfl

theorem size0366_0367 : chunk0366.count = 512 := rfl

def tree0365_0367 : PackedTree := .join chunk0365 chunk0366

theorem size0365_0367 : tree0365_0367.count = 1024 := countPair chunk0365 chunk0366 512 512 size0365_0366 size0366_0367

def tree0364_0367 : PackedTree := .join chunk0364 tree0365_0367

theorem size0364_0367 : tree0364_0367.count = 1536 := countPair chunk0364 tree0365_0367 512 1024 size0364_0365 size0365_0367

def tree0362_0367 : PackedTree := .join tree0362_0364 tree0364_0367

theorem size0362_0367 : tree0362_0367.count = 2560 := countPair tree0362_0364 tree0364_0367 1024 1536 size0362_0364 size0364_0367

theorem size0367_0368 : chunk0367.count = 512 := rfl

theorem size0368_0369 : chunk0368.count = 512 := rfl

def tree0367_0369 : PackedTree := .join chunk0367 chunk0368

theorem size0367_0369 : tree0367_0369.count = 1024 := countPair chunk0367 chunk0368 512 512 size0367_0368 size0368_0369

theorem size0369_0370 : chunk0369.count = 512 := rfl

theorem size0370_0371 : chunk0370.count = 512 := rfl

theorem size0371_0372 : chunk0371.count = 512 := rfl

def tree0370_0372 : PackedTree := .join chunk0370 chunk0371

theorem size0370_0372 : tree0370_0372.count = 1024 := countPair chunk0370 chunk0371 512 512 size0370_0371 size0371_0372

def tree0369_0372 : PackedTree := .join chunk0369 tree0370_0372

theorem size0369_0372 : tree0369_0372.count = 1536 := countPair chunk0369 tree0370_0372 512 1024 size0369_0370 size0370_0372

def tree0367_0372 : PackedTree := .join tree0367_0369 tree0369_0372

theorem size0367_0372 : tree0367_0372.count = 2560 := countPair tree0367_0369 tree0369_0372 1024 1536 size0367_0369 size0369_0372

def tree0362_0372 : PackedTree := .join tree0362_0367 tree0367_0372

theorem size0362_0372 : tree0362_0372.count = 5120 := countPair tree0362_0367 tree0367_0372 2560 2560 size0362_0367 size0367_0372

theorem size0372_0373 : chunk0372.count = 512 := rfl

theorem size0373_0374 : chunk0373.count = 512 := rfl

def tree0372_0374 : PackedTree := .join chunk0372 chunk0373

theorem size0372_0374 : tree0372_0374.count = 1024 := countPair chunk0372 chunk0373 512 512 size0372_0373 size0373_0374

theorem size0374_0375 : chunk0374.count = 512 := rfl

theorem size0375_0376 : chunk0375.count = 512 := rfl

theorem size0376_0377 : chunk0376.count = 512 := rfl

def tree0375_0377 : PackedTree := .join chunk0375 chunk0376

theorem size0375_0377 : tree0375_0377.count = 1024 := countPair chunk0375 chunk0376 512 512 size0375_0376 size0376_0377

def tree0374_0377 : PackedTree := .join chunk0374 tree0375_0377

theorem size0374_0377 : tree0374_0377.count = 1536 := countPair chunk0374 tree0375_0377 512 1024 size0374_0375 size0375_0377

def tree0372_0377 : PackedTree := .join tree0372_0374 tree0374_0377

theorem size0372_0377 : tree0372_0377.count = 2560 := countPair tree0372_0374 tree0374_0377 1024 1536 size0372_0374 size0374_0377

theorem size0377_0378 : chunk0377.count = 512 := rfl

theorem size0378_0379 : chunk0378.count = 512 := rfl

theorem size0379_0380 : chunk0379.count = 512 := rfl

def tree0378_0380 : PackedTree := .join chunk0378 chunk0379

theorem size0378_0380 : tree0378_0380.count = 1024 := countPair chunk0378 chunk0379 512 512 size0378_0379 size0379_0380

def tree0377_0380 : PackedTree := .join chunk0377 tree0378_0380

theorem size0377_0380 : tree0377_0380.count = 1536 := countPair chunk0377 tree0378_0380 512 1024 size0377_0378 size0378_0380

theorem size0380_0381 : chunk0380.count = 512 := rfl

theorem size0381_0382 : chunk0381.count = 512 := rfl

theorem size0382_0383 : chunk0382.count = 512 := rfl

def tree0381_0383 : PackedTree := .join chunk0381 chunk0382

theorem size0381_0383 : tree0381_0383.count = 1024 := countPair chunk0381 chunk0382 512 512 size0381_0382 size0382_0383

def tree0380_0383 : PackedTree := .join chunk0380 tree0381_0383

theorem size0380_0383 : tree0380_0383.count = 1536 := countPair chunk0380 tree0381_0383 512 1024 size0380_0381 size0381_0383

def tree0377_0383 : PackedTree := .join tree0377_0380 tree0380_0383

theorem size0377_0383 : tree0377_0383.count = 3072 := countPair tree0377_0380 tree0380_0383 1536 1536 size0377_0380 size0380_0383

def tree0372_0383 : PackedTree := .join tree0372_0377 tree0377_0383

theorem size0372_0383 : tree0372_0383.count = 5632 := countPair tree0372_0377 tree0377_0383 2560 3072 size0372_0377 size0377_0383

def tree0362_0383 : PackedTree := .join tree0362_0372 tree0372_0383

theorem size0362_0383 : tree0362_0383.count = 10752 := countPair tree0362_0372 tree0372_0383 5120 5632 size0362_0372 size0372_0383

theorem size0383_0384 : chunk0383.count = 512 := rfl

theorem size0384_0385 : chunk0384.count = 512 := rfl

def tree0383_0385 : PackedTree := .join chunk0383 chunk0384

theorem size0383_0385 : tree0383_0385.count = 1024 := countPair chunk0383 chunk0384 512 512 size0383_0384 size0384_0385

theorem size0385_0386 : chunk0385.count = 512 := rfl

theorem size0386_0387 : chunk0386.count = 512 := rfl

theorem size0387_0388 : chunk0387.count = 512 := rfl

def tree0386_0388 : PackedTree := .join chunk0386 chunk0387

theorem size0386_0388 : tree0386_0388.count = 1024 := countPair chunk0386 chunk0387 512 512 size0386_0387 size0387_0388

def tree0385_0388 : PackedTree := .join chunk0385 tree0386_0388

theorem size0385_0388 : tree0385_0388.count = 1536 := countPair chunk0385 tree0386_0388 512 1024 size0385_0386 size0386_0388

def tree0383_0388 : PackedTree := .join tree0383_0385 tree0385_0388

theorem size0383_0388 : tree0383_0388.count = 2560 := countPair tree0383_0385 tree0385_0388 1024 1536 size0383_0385 size0385_0388

theorem size0388_0389 : chunk0388.count = 512 := rfl

theorem size0389_0390 : chunk0389.count = 512 := rfl

theorem size0390_0391 : chunk0390.count = 512 := rfl

def tree0389_0391 : PackedTree := .join chunk0389 chunk0390

theorem size0389_0391 : tree0389_0391.count = 1024 := countPair chunk0389 chunk0390 512 512 size0389_0390 size0390_0391

def tree0388_0391 : PackedTree := .join chunk0388 tree0389_0391

theorem size0388_0391 : tree0388_0391.count = 1536 := countPair chunk0388 tree0389_0391 512 1024 size0388_0389 size0389_0391

theorem size0391_0392 : chunk0391.count = 512 := rfl

theorem size0392_0393 : chunk0392.count = 512 := rfl

theorem size0393_0394 : chunk0393.count = 512 := rfl

def tree0392_0394 : PackedTree := .join chunk0392 chunk0393

theorem size0392_0394 : tree0392_0394.count = 1024 := countPair chunk0392 chunk0393 512 512 size0392_0393 size0393_0394

def tree0391_0394 : PackedTree := .join chunk0391 tree0392_0394

theorem size0391_0394 : tree0391_0394.count = 1536 := countPair chunk0391 tree0392_0394 512 1024 size0391_0392 size0392_0394

def tree0388_0394 : PackedTree := .join tree0388_0391 tree0391_0394

theorem size0388_0394 : tree0388_0394.count = 3072 := countPair tree0388_0391 tree0391_0394 1536 1536 size0388_0391 size0391_0394

def tree0383_0394 : PackedTree := .join tree0383_0388 tree0388_0394

theorem size0383_0394 : tree0383_0394.count = 5632 := countPair tree0383_0388 tree0388_0394 2560 3072 size0383_0388 size0388_0394

theorem size0394_0395 : chunk0394.count = 512 := rfl

theorem size0395_0396 : chunk0395.count = 512 := rfl

def tree0394_0396 : PackedTree := .join chunk0394 chunk0395

theorem size0394_0396 : tree0394_0396.count = 1024 := countPair chunk0394 chunk0395 512 512 size0394_0395 size0395_0396

theorem size0396_0397 : chunk0396.count = 512 := rfl

theorem size0397_0398 : chunk0397.count = 512 := rfl

theorem size0398_0399 : chunk0398.count = 512 := rfl

def tree0397_0399 : PackedTree := .join chunk0397 chunk0398

theorem size0397_0399 : tree0397_0399.count = 1024 := countPair chunk0397 chunk0398 512 512 size0397_0398 size0398_0399

def tree0396_0399 : PackedTree := .join chunk0396 tree0397_0399

theorem size0396_0399 : tree0396_0399.count = 1536 := countPair chunk0396 tree0397_0399 512 1024 size0396_0397 size0397_0399

def tree0394_0399 : PackedTree := .join tree0394_0396 tree0396_0399

theorem size0394_0399 : tree0394_0399.count = 2560 := countPair tree0394_0396 tree0396_0399 1024 1536 size0394_0396 size0396_0399

theorem size0399_0400 : chunk0399.count = 512 := rfl

theorem size0400_0401 : chunk0400.count = 512 := rfl

theorem size0401_0402 : chunk0401.count = 512 := rfl

def tree0400_0402 : PackedTree := .join chunk0400 chunk0401

theorem size0400_0402 : tree0400_0402.count = 1024 := countPair chunk0400 chunk0401 512 512 size0400_0401 size0401_0402

def tree0399_0402 : PackedTree := .join chunk0399 tree0400_0402

theorem size0399_0402 : tree0399_0402.count = 1536 := countPair chunk0399 tree0400_0402 512 1024 size0399_0400 size0400_0402

theorem size0402_0403 : chunk0402.count = 512 := rfl

theorem size0403_0404 : chunk0403.count = 512 := rfl

theorem size0404_0405 : chunk0404.count = 512 := rfl

def tree0403_0405 : PackedTree := .join chunk0403 chunk0404

theorem size0403_0405 : tree0403_0405.count = 1024 := countPair chunk0403 chunk0404 512 512 size0403_0404 size0404_0405

def tree0402_0405 : PackedTree := .join chunk0402 tree0403_0405

theorem size0402_0405 : tree0402_0405.count = 1536 := countPair chunk0402 tree0403_0405 512 1024 size0402_0403 size0403_0405

def tree0399_0405 : PackedTree := .join tree0399_0402 tree0402_0405

theorem size0399_0405 : tree0399_0405.count = 3072 := countPair tree0399_0402 tree0402_0405 1536 1536 size0399_0402 size0402_0405

def tree0394_0405 : PackedTree := .join tree0394_0399 tree0399_0405

theorem size0394_0405 : tree0394_0405.count = 5632 := countPair tree0394_0399 tree0399_0405 2560 3072 size0394_0399 size0399_0405

def tree0383_0405 : PackedTree := .join tree0383_0394 tree0394_0405

theorem size0383_0405 : tree0383_0405.count = 11264 := countPair tree0383_0394 tree0394_0405 5632 5632 size0383_0394 size0394_0405

def tree0362_0405 : PackedTree := .join tree0362_0383 tree0383_0405

theorem size0362_0405 : tree0362_0405.count = 22016 := countPair tree0362_0383 tree0383_0405 10752 11264 size0362_0383 size0383_0405

theorem size0405_0406 : chunk0405.count = 512 := rfl

theorem size0406_0407 : chunk0406.count = 512 := rfl

def tree0405_0407 : PackedTree := .join chunk0405 chunk0406

theorem size0405_0407 : tree0405_0407.count = 1024 := countPair chunk0405 chunk0406 512 512 size0405_0406 size0406_0407

theorem size0407_0408 : chunk0407.count = 512 := rfl

theorem size0408_0409 : chunk0408.count = 512 := rfl

theorem size0409_0410 : chunk0409.count = 512 := rfl

def tree0408_0410 : PackedTree := .join chunk0408 chunk0409

theorem size0408_0410 : tree0408_0410.count = 1024 := countPair chunk0408 chunk0409 512 512 size0408_0409 size0409_0410

def tree0407_0410 : PackedTree := .join chunk0407 tree0408_0410

theorem size0407_0410 : tree0407_0410.count = 1536 := countPair chunk0407 tree0408_0410 512 1024 size0407_0408 size0408_0410

def tree0405_0410 : PackedTree := .join tree0405_0407 tree0407_0410

theorem size0405_0410 : tree0405_0410.count = 2560 := countPair tree0405_0407 tree0407_0410 1024 1536 size0405_0407 size0407_0410

theorem size0410_0411 : chunk0410.count = 512 := rfl

theorem size0411_0412 : chunk0411.count = 512 := rfl

def tree0410_0412 : PackedTree := .join chunk0410 chunk0411

theorem size0410_0412 : tree0410_0412.count = 1024 := countPair chunk0410 chunk0411 512 512 size0410_0411 size0411_0412

theorem size0412_0413 : chunk0412.count = 512 := rfl

theorem size0413_0414 : chunk0413.count = 512 := rfl

theorem size0414_0415 : chunk0414.count = 512 := rfl

def tree0413_0415 : PackedTree := .join chunk0413 chunk0414

theorem size0413_0415 : tree0413_0415.count = 1024 := countPair chunk0413 chunk0414 512 512 size0413_0414 size0414_0415

def tree0412_0415 : PackedTree := .join chunk0412 tree0413_0415

theorem size0412_0415 : tree0412_0415.count = 1536 := countPair chunk0412 tree0413_0415 512 1024 size0412_0413 size0413_0415

def tree0410_0415 : PackedTree := .join tree0410_0412 tree0412_0415

theorem size0410_0415 : tree0410_0415.count = 2560 := countPair tree0410_0412 tree0412_0415 1024 1536 size0410_0412 size0412_0415

def tree0405_0415 : PackedTree := .join tree0405_0410 tree0410_0415

theorem size0405_0415 : tree0405_0415.count = 5120 := countPair tree0405_0410 tree0410_0415 2560 2560 size0405_0410 size0410_0415

theorem size0415_0416 : chunk0415.count = 512 := rfl

theorem size0416_0417 : chunk0416.count = 512 := rfl

def tree0415_0417 : PackedTree := .join chunk0415 chunk0416

theorem size0415_0417 : tree0415_0417.count = 1024 := countPair chunk0415 chunk0416 512 512 size0415_0416 size0416_0417

theorem size0417_0418 : chunk0417.count = 512 := rfl

theorem size0418_0419 : chunk0418.count = 512 := rfl

theorem size0419_0420 : chunk0419.count = 512 := rfl

def tree0418_0420 : PackedTree := .join chunk0418 chunk0419

theorem size0418_0420 : tree0418_0420.count = 1024 := countPair chunk0418 chunk0419 512 512 size0418_0419 size0419_0420

def tree0417_0420 : PackedTree := .join chunk0417 tree0418_0420

theorem size0417_0420 : tree0417_0420.count = 1536 := countPair chunk0417 tree0418_0420 512 1024 size0417_0418 size0418_0420

def tree0415_0420 : PackedTree := .join tree0415_0417 tree0417_0420

theorem size0415_0420 : tree0415_0420.count = 2560 := countPair tree0415_0417 tree0417_0420 1024 1536 size0415_0417 size0417_0420

theorem size0420_0421 : chunk0420.count = 512 := rfl

theorem size0421_0422 : chunk0421.count = 512 := rfl

theorem size0422_0423 : chunk0422.count = 512 := rfl

def tree0421_0423 : PackedTree := .join chunk0421 chunk0422

theorem size0421_0423 : tree0421_0423.count = 1024 := countPair chunk0421 chunk0422 512 512 size0421_0422 size0422_0423

def tree0420_0423 : PackedTree := .join chunk0420 tree0421_0423

theorem size0420_0423 : tree0420_0423.count = 1536 := countPair chunk0420 tree0421_0423 512 1024 size0420_0421 size0421_0423

theorem size0423_0424 : chunk0423.count = 512 := rfl

theorem size0424_0425 : chunk0424.count = 512 := rfl

theorem size0425_0426 : chunk0425.count = 512 := rfl

def tree0424_0426 : PackedTree := .join chunk0424 chunk0425

theorem size0424_0426 : tree0424_0426.count = 1024 := countPair chunk0424 chunk0425 512 512 size0424_0425 size0425_0426

def tree0423_0426 : PackedTree := .join chunk0423 tree0424_0426

theorem size0423_0426 : tree0423_0426.count = 1536 := countPair chunk0423 tree0424_0426 512 1024 size0423_0424 size0424_0426

def tree0420_0426 : PackedTree := .join tree0420_0423 tree0423_0426

theorem size0420_0426 : tree0420_0426.count = 3072 := countPair tree0420_0423 tree0423_0426 1536 1536 size0420_0423 size0423_0426

def tree0415_0426 : PackedTree := .join tree0415_0420 tree0420_0426

theorem size0415_0426 : tree0415_0426.count = 5632 := countPair tree0415_0420 tree0420_0426 2560 3072 size0415_0420 size0420_0426

def tree0405_0426 : PackedTree := .join tree0405_0415 tree0415_0426

theorem size0405_0426 : tree0405_0426.count = 10752 := countPair tree0405_0415 tree0415_0426 5120 5632 size0405_0415 size0415_0426

theorem size0426_0427 : chunk0426.count = 512 := rfl

theorem size0427_0428 : chunk0427.count = 512 := rfl

def tree0426_0428 : PackedTree := .join chunk0426 chunk0427

theorem size0426_0428 : tree0426_0428.count = 1024 := countPair chunk0426 chunk0427 512 512 size0426_0427 size0427_0428

theorem size0428_0429 : chunk0428.count = 512 := rfl

theorem size0429_0430 : chunk0429.count = 512 := rfl

theorem size0430_0431 : chunk0430.count = 512 := rfl

def tree0429_0431 : PackedTree := .join chunk0429 chunk0430

theorem size0429_0431 : tree0429_0431.count = 1024 := countPair chunk0429 chunk0430 512 512 size0429_0430 size0430_0431

def tree0428_0431 : PackedTree := .join chunk0428 tree0429_0431

theorem size0428_0431 : tree0428_0431.count = 1536 := countPair chunk0428 tree0429_0431 512 1024 size0428_0429 size0429_0431

def tree0426_0431 : PackedTree := .join tree0426_0428 tree0428_0431

theorem size0426_0431 : tree0426_0431.count = 2560 := countPair tree0426_0428 tree0428_0431 1024 1536 size0426_0428 size0428_0431

theorem size0431_0432 : chunk0431.count = 512 := rfl

theorem size0432_0433 : chunk0432.count = 512 := rfl

theorem size0433_0434 : chunk0433.count = 512 := rfl

def tree0432_0434 : PackedTree := .join chunk0432 chunk0433

theorem size0432_0434 : tree0432_0434.count = 1024 := countPair chunk0432 chunk0433 512 512 size0432_0433 size0433_0434

def tree0431_0434 : PackedTree := .join chunk0431 tree0432_0434

theorem size0431_0434 : tree0431_0434.count = 1536 := countPair chunk0431 tree0432_0434 512 1024 size0431_0432 size0432_0434

theorem size0434_0435 : chunk0434.count = 512 := rfl

theorem size0435_0436 : chunk0435.count = 512 := rfl

theorem size0436_0437 : chunk0436.count = 512 := rfl

def tree0435_0437 : PackedTree := .join chunk0435 chunk0436

theorem size0435_0437 : tree0435_0437.count = 1024 := countPair chunk0435 chunk0436 512 512 size0435_0436 size0436_0437

def tree0434_0437 : PackedTree := .join chunk0434 tree0435_0437

theorem size0434_0437 : tree0434_0437.count = 1536 := countPair chunk0434 tree0435_0437 512 1024 size0434_0435 size0435_0437

def tree0431_0437 : PackedTree := .join tree0431_0434 tree0434_0437

theorem size0431_0437 : tree0431_0437.count = 3072 := countPair tree0431_0434 tree0434_0437 1536 1536 size0431_0434 size0434_0437

def tree0426_0437 : PackedTree := .join tree0426_0431 tree0431_0437

theorem size0426_0437 : tree0426_0437.count = 5632 := countPair tree0426_0431 tree0431_0437 2560 3072 size0426_0431 size0431_0437

theorem size0437_0438 : chunk0437.count = 512 := rfl

theorem size0438_0439 : chunk0438.count = 512 := rfl

def tree0437_0439 : PackedTree := .join chunk0437 chunk0438

theorem size0437_0439 : tree0437_0439.count = 1024 := countPair chunk0437 chunk0438 512 512 size0437_0438 size0438_0439

theorem size0439_0440 : chunk0439.count = 512 := rfl

theorem size0440_0441 : chunk0440.count = 512 := rfl

theorem size0441_0442 : chunk0441.count = 512 := rfl

def tree0440_0442 : PackedTree := .join chunk0440 chunk0441

theorem size0440_0442 : tree0440_0442.count = 1024 := countPair chunk0440 chunk0441 512 512 size0440_0441 size0441_0442

def tree0439_0442 : PackedTree := .join chunk0439 tree0440_0442

theorem size0439_0442 : tree0439_0442.count = 1536 := countPair chunk0439 tree0440_0442 512 1024 size0439_0440 size0440_0442

def tree0437_0442 : PackedTree := .join tree0437_0439 tree0439_0442

theorem size0437_0442 : tree0437_0442.count = 2560 := countPair tree0437_0439 tree0439_0442 1024 1536 size0437_0439 size0439_0442

theorem size0442_0443 : chunk0442.count = 512 := rfl

theorem size0443_0444 : chunk0443.count = 512 := rfl

theorem size0444_0445 : chunk0444.count = 512 := rfl

def tree0443_0445 : PackedTree := .join chunk0443 chunk0444

theorem size0443_0445 : tree0443_0445.count = 1024 := countPair chunk0443 chunk0444 512 512 size0443_0444 size0444_0445

def tree0442_0445 : PackedTree := .join chunk0442 tree0443_0445

theorem size0442_0445 : tree0442_0445.count = 1536 := countPair chunk0442 tree0443_0445 512 1024 size0442_0443 size0443_0445

theorem size0445_0446 : chunk0445.count = 512 := rfl

theorem size0446_0447 : chunk0446.count = 512 := rfl

theorem size0447_0448 : chunk0447.count = 512 := rfl

def tree0446_0448 : PackedTree := .join chunk0446 chunk0447

theorem size0446_0448 : tree0446_0448.count = 1024 := countPair chunk0446 chunk0447 512 512 size0446_0447 size0447_0448

def tree0445_0448 : PackedTree := .join chunk0445 tree0446_0448

theorem size0445_0448 : tree0445_0448.count = 1536 := countPair chunk0445 tree0446_0448 512 1024 size0445_0446 size0446_0448

def tree0442_0448 : PackedTree := .join tree0442_0445 tree0445_0448

theorem size0442_0448 : tree0442_0448.count = 3072 := countPair tree0442_0445 tree0445_0448 1536 1536 size0442_0445 size0445_0448

def tree0437_0448 : PackedTree := .join tree0437_0442 tree0442_0448

theorem size0437_0448 : tree0437_0448.count = 5632 := countPair tree0437_0442 tree0442_0448 2560 3072 size0437_0442 size0442_0448

def tree0426_0448 : PackedTree := .join tree0426_0437 tree0437_0448

theorem size0426_0448 : tree0426_0448.count = 11264 := countPair tree0426_0437 tree0437_0448 5632 5632 size0426_0437 size0437_0448

def tree0405_0448 : PackedTree := .join tree0405_0426 tree0426_0448

theorem size0405_0448 : tree0405_0448.count = 22016 := countPair tree0405_0426 tree0426_0448 10752 11264 size0405_0426 size0426_0448

def tree0362_0448 : PackedTree := .join tree0362_0405 tree0405_0448

theorem size0362_0448 : tree0362_0448.count = 44032 := countPair tree0362_0405 tree0405_0448 22016 22016 size0362_0405 size0405_0448

theorem size0448_0449 : chunk0448.count = 512 := rfl

theorem size0449_0450 : chunk0449.count = 512 := rfl

def tree0448_0450 : PackedTree := .join chunk0448 chunk0449

theorem size0448_0450 : tree0448_0450.count = 1024 := countPair chunk0448 chunk0449 512 512 size0448_0449 size0449_0450

theorem size0450_0451 : chunk0450.count = 512 := rfl

theorem size0451_0452 : chunk0451.count = 512 := rfl

theorem size0452_0453 : chunk0452.count = 512 := rfl

def tree0451_0453 : PackedTree := .join chunk0451 chunk0452

theorem size0451_0453 : tree0451_0453.count = 1024 := countPair chunk0451 chunk0452 512 512 size0451_0452 size0452_0453

def tree0450_0453 : PackedTree := .join chunk0450 tree0451_0453

theorem size0450_0453 : tree0450_0453.count = 1536 := countPair chunk0450 tree0451_0453 512 1024 size0450_0451 size0451_0453

def tree0448_0453 : PackedTree := .join tree0448_0450 tree0450_0453

theorem size0448_0453 : tree0448_0453.count = 2560 := countPair tree0448_0450 tree0450_0453 1024 1536 size0448_0450 size0450_0453

theorem size0453_0454 : chunk0453.count = 512 := rfl

theorem size0454_0455 : chunk0454.count = 512 := rfl

def tree0453_0455 : PackedTree := .join chunk0453 chunk0454

theorem size0453_0455 : tree0453_0455.count = 1024 := countPair chunk0453 chunk0454 512 512 size0453_0454 size0454_0455

theorem size0455_0456 : chunk0455.count = 512 := rfl

theorem size0456_0457 : chunk0456.count = 512 := rfl

theorem size0457_0458 : chunk0457.count = 512 := rfl

def tree0456_0458 : PackedTree := .join chunk0456 chunk0457

theorem size0456_0458 : tree0456_0458.count = 1024 := countPair chunk0456 chunk0457 512 512 size0456_0457 size0457_0458

def tree0455_0458 : PackedTree := .join chunk0455 tree0456_0458

theorem size0455_0458 : tree0455_0458.count = 1536 := countPair chunk0455 tree0456_0458 512 1024 size0455_0456 size0456_0458

def tree0453_0458 : PackedTree := .join tree0453_0455 tree0455_0458

theorem size0453_0458 : tree0453_0458.count = 2560 := countPair tree0453_0455 tree0455_0458 1024 1536 size0453_0455 size0455_0458

def tree0448_0458 : PackedTree := .join tree0448_0453 tree0453_0458

theorem size0448_0458 : tree0448_0458.count = 5120 := countPair tree0448_0453 tree0453_0458 2560 2560 size0448_0453 size0453_0458

theorem size0458_0459 : chunk0458.count = 512 := rfl

theorem size0459_0460 : chunk0459.count = 512 := rfl

def tree0458_0460 : PackedTree := .join chunk0458 chunk0459

theorem size0458_0460 : tree0458_0460.count = 1024 := countPair chunk0458 chunk0459 512 512 size0458_0459 size0459_0460

theorem size0460_0461 : chunk0460.count = 512 := rfl

theorem size0461_0462 : chunk0461.count = 512 := rfl

theorem size0462_0463 : chunk0462.count = 512 := rfl

def tree0461_0463 : PackedTree := .join chunk0461 chunk0462

theorem size0461_0463 : tree0461_0463.count = 1024 := countPair chunk0461 chunk0462 512 512 size0461_0462 size0462_0463

def tree0460_0463 : PackedTree := .join chunk0460 tree0461_0463

theorem size0460_0463 : tree0460_0463.count = 1536 := countPair chunk0460 tree0461_0463 512 1024 size0460_0461 size0461_0463

def tree0458_0463 : PackedTree := .join tree0458_0460 tree0460_0463

theorem size0458_0463 : tree0458_0463.count = 2560 := countPair tree0458_0460 tree0460_0463 1024 1536 size0458_0460 size0460_0463

theorem size0463_0464 : chunk0463.count = 512 := rfl

theorem size0464_0465 : chunk0464.count = 512 := rfl

theorem size0465_0466 : chunk0465.count = 512 := rfl

def tree0464_0466 : PackedTree := .join chunk0464 chunk0465

theorem size0464_0466 : tree0464_0466.count = 1024 := countPair chunk0464 chunk0465 512 512 size0464_0465 size0465_0466

def tree0463_0466 : PackedTree := .join chunk0463 tree0464_0466

theorem size0463_0466 : tree0463_0466.count = 1536 := countPair chunk0463 tree0464_0466 512 1024 size0463_0464 size0464_0466

theorem size0466_0467 : chunk0466.count = 512 := rfl

theorem size0467_0468 : chunk0467.count = 512 := rfl

theorem size0468_0469 : chunk0468.count = 512 := rfl

def tree0467_0469 : PackedTree := .join chunk0467 chunk0468

theorem size0467_0469 : tree0467_0469.count = 1024 := countPair chunk0467 chunk0468 512 512 size0467_0468 size0468_0469

def tree0466_0469 : PackedTree := .join chunk0466 tree0467_0469

theorem size0466_0469 : tree0466_0469.count = 1536 := countPair chunk0466 tree0467_0469 512 1024 size0466_0467 size0467_0469

def tree0463_0469 : PackedTree := .join tree0463_0466 tree0466_0469

theorem size0463_0469 : tree0463_0469.count = 3072 := countPair tree0463_0466 tree0466_0469 1536 1536 size0463_0466 size0466_0469

def tree0458_0469 : PackedTree := .join tree0458_0463 tree0463_0469

theorem size0458_0469 : tree0458_0469.count = 5632 := countPair tree0458_0463 tree0463_0469 2560 3072 size0458_0463 size0463_0469

def tree0448_0469 : PackedTree := .join tree0448_0458 tree0458_0469

theorem size0448_0469 : tree0448_0469.count = 10752 := countPair tree0448_0458 tree0458_0469 5120 5632 size0448_0458 size0458_0469

theorem size0469_0470 : chunk0469.count = 512 := rfl

theorem size0470_0471 : chunk0470.count = 512 := rfl

def tree0469_0471 : PackedTree := .join chunk0469 chunk0470

theorem size0469_0471 : tree0469_0471.count = 1024 := countPair chunk0469 chunk0470 512 512 size0469_0470 size0470_0471

theorem size0471_0472 : chunk0471.count = 512 := rfl

theorem size0472_0473 : chunk0472.count = 512 := rfl

theorem size0473_0474 : chunk0473.count = 512 := rfl

def tree0472_0474 : PackedTree := .join chunk0472 chunk0473

theorem size0472_0474 : tree0472_0474.count = 1024 := countPair chunk0472 chunk0473 512 512 size0472_0473 size0473_0474

def tree0471_0474 : PackedTree := .join chunk0471 tree0472_0474

theorem size0471_0474 : tree0471_0474.count = 1536 := countPair chunk0471 tree0472_0474 512 1024 size0471_0472 size0472_0474

def tree0469_0474 : PackedTree := .join tree0469_0471 tree0471_0474

theorem size0469_0474 : tree0469_0474.count = 2560 := countPair tree0469_0471 tree0471_0474 1024 1536 size0469_0471 size0471_0474

theorem size0474_0475 : chunk0474.count = 512 := rfl

theorem size0475_0476 : chunk0475.count = 512 := rfl

theorem size0476_0477 : chunk0476.count = 512 := rfl

def tree0475_0477 : PackedTree := .join chunk0475 chunk0476

theorem size0475_0477 : tree0475_0477.count = 1024 := countPair chunk0475 chunk0476 512 512 size0475_0476 size0476_0477

def tree0474_0477 : PackedTree := .join chunk0474 tree0475_0477

theorem size0474_0477 : tree0474_0477.count = 1536 := countPair chunk0474 tree0475_0477 512 1024 size0474_0475 size0475_0477

theorem size0477_0478 : chunk0477.count = 512 := rfl

theorem size0478_0479 : chunk0478.count = 512 := rfl

theorem size0479_0480 : chunk0479.count = 512 := rfl

def tree0478_0480 : PackedTree := .join chunk0478 chunk0479

theorem size0478_0480 : tree0478_0480.count = 1024 := countPair chunk0478 chunk0479 512 512 size0478_0479 size0479_0480

def tree0477_0480 : PackedTree := .join chunk0477 tree0478_0480

theorem size0477_0480 : tree0477_0480.count = 1536 := countPair chunk0477 tree0478_0480 512 1024 size0477_0478 size0478_0480

def tree0474_0480 : PackedTree := .join tree0474_0477 tree0477_0480

theorem size0474_0480 : tree0474_0480.count = 3072 := countPair tree0474_0477 tree0477_0480 1536 1536 size0474_0477 size0477_0480

def tree0469_0480 : PackedTree := .join tree0469_0474 tree0474_0480

theorem size0469_0480 : tree0469_0480.count = 5632 := countPair tree0469_0474 tree0474_0480 2560 3072 size0469_0474 size0474_0480

theorem size0480_0481 : chunk0480.count = 512 := rfl

theorem size0481_0482 : chunk0481.count = 512 := rfl

def tree0480_0482 : PackedTree := .join chunk0480 chunk0481

theorem size0480_0482 : tree0480_0482.count = 1024 := countPair chunk0480 chunk0481 512 512 size0480_0481 size0481_0482

theorem size0482_0483 : chunk0482.count = 512 := rfl

theorem size0483_0484 : chunk0483.count = 512 := rfl

theorem size0484_0485 : chunk0484.count = 512 := rfl

def tree0483_0485 : PackedTree := .join chunk0483 chunk0484

theorem size0483_0485 : tree0483_0485.count = 1024 := countPair chunk0483 chunk0484 512 512 size0483_0484 size0484_0485

def tree0482_0485 : PackedTree := .join chunk0482 tree0483_0485

theorem size0482_0485 : tree0482_0485.count = 1536 := countPair chunk0482 tree0483_0485 512 1024 size0482_0483 size0483_0485

def tree0480_0485 : PackedTree := .join tree0480_0482 tree0482_0485

theorem size0480_0485 : tree0480_0485.count = 2560 := countPair tree0480_0482 tree0482_0485 1024 1536 size0480_0482 size0482_0485

theorem size0485_0486 : chunk0485.count = 512 := rfl

theorem size0486_0487 : chunk0486.count = 512 := rfl

theorem size0487_0488 : chunk0487.count = 512 := rfl

def tree0486_0488 : PackedTree := .join chunk0486 chunk0487

theorem size0486_0488 : tree0486_0488.count = 1024 := countPair chunk0486 chunk0487 512 512 size0486_0487 size0487_0488

def tree0485_0488 : PackedTree := .join chunk0485 tree0486_0488

theorem size0485_0488 : tree0485_0488.count = 1536 := countPair chunk0485 tree0486_0488 512 1024 size0485_0486 size0486_0488

theorem size0488_0489 : chunk0488.count = 512 := rfl

theorem size0489_0490 : chunk0489.count = 512 := rfl

theorem size0490_0491 : chunk0490.count = 512 := rfl

def tree0489_0491 : PackedTree := .join chunk0489 chunk0490

theorem size0489_0491 : tree0489_0491.count = 1024 := countPair chunk0489 chunk0490 512 512 size0489_0490 size0490_0491

def tree0488_0491 : PackedTree := .join chunk0488 tree0489_0491

theorem size0488_0491 : tree0488_0491.count = 1536 := countPair chunk0488 tree0489_0491 512 1024 size0488_0489 size0489_0491

def tree0485_0491 : PackedTree := .join tree0485_0488 tree0488_0491

theorem size0485_0491 : tree0485_0491.count = 3072 := countPair tree0485_0488 tree0488_0491 1536 1536 size0485_0488 size0488_0491

def tree0480_0491 : PackedTree := .join tree0480_0485 tree0485_0491

theorem size0480_0491 : tree0480_0491.count = 5632 := countPair tree0480_0485 tree0485_0491 2560 3072 size0480_0485 size0485_0491

def tree0469_0491 : PackedTree := .join tree0469_0480 tree0480_0491

theorem size0469_0491 : tree0469_0491.count = 11264 := countPair tree0469_0480 tree0480_0491 5632 5632 size0469_0480 size0480_0491

def tree0448_0491 : PackedTree := .join tree0448_0469 tree0469_0491

theorem size0448_0491 : tree0448_0491.count = 22016 := countPair tree0448_0469 tree0469_0491 10752 11264 size0448_0469 size0469_0491

theorem size0491_0492 : chunk0491.count = 512 := rfl

theorem size0492_0493 : chunk0492.count = 512 := rfl

def tree0491_0493 : PackedTree := .join chunk0491 chunk0492

theorem size0491_0493 : tree0491_0493.count = 1024 := countPair chunk0491 chunk0492 512 512 size0491_0492 size0492_0493

theorem size0493_0494 : chunk0493.count = 512 := rfl

theorem size0494_0495 : chunk0494.count = 512 := rfl

theorem size0495_0496 : chunk0495.count = 512 := rfl

def tree0494_0496 : PackedTree := .join chunk0494 chunk0495

theorem size0494_0496 : tree0494_0496.count = 1024 := countPair chunk0494 chunk0495 512 512 size0494_0495 size0495_0496

def tree0493_0496 : PackedTree := .join chunk0493 tree0494_0496

theorem size0493_0496 : tree0493_0496.count = 1536 := countPair chunk0493 tree0494_0496 512 1024 size0493_0494 size0494_0496

def tree0491_0496 : PackedTree := .join tree0491_0493 tree0493_0496

theorem size0491_0496 : tree0491_0496.count = 2560 := countPair tree0491_0493 tree0493_0496 1024 1536 size0491_0493 size0493_0496

theorem size0496_0497 : chunk0496.count = 512 := rfl

theorem size0497_0498 : chunk0497.count = 512 := rfl

theorem size0498_0499 : chunk0498.count = 512 := rfl

def tree0497_0499 : PackedTree := .join chunk0497 chunk0498

theorem size0497_0499 : tree0497_0499.count = 1024 := countPair chunk0497 chunk0498 512 512 size0497_0498 size0498_0499

def tree0496_0499 : PackedTree := .join chunk0496 tree0497_0499

theorem size0496_0499 : tree0496_0499.count = 1536 := countPair chunk0496 tree0497_0499 512 1024 size0496_0497 size0497_0499

theorem size0499_0500 : chunk0499.count = 512 := rfl

theorem size0500_0501 : chunk0500.count = 512 := rfl

theorem size0501_0502 : chunk0501.count = 512 := rfl

def tree0500_0502 : PackedTree := .join chunk0500 chunk0501

theorem size0500_0502 : tree0500_0502.count = 1024 := countPair chunk0500 chunk0501 512 512 size0500_0501 size0501_0502

def tree0499_0502 : PackedTree := .join chunk0499 tree0500_0502

theorem size0499_0502 : tree0499_0502.count = 1536 := countPair chunk0499 tree0500_0502 512 1024 size0499_0500 size0500_0502

def tree0496_0502 : PackedTree := .join tree0496_0499 tree0499_0502

theorem size0496_0502 : tree0496_0502.count = 3072 := countPair tree0496_0499 tree0499_0502 1536 1536 size0496_0499 size0499_0502

def tree0491_0502 : PackedTree := .join tree0491_0496 tree0496_0502

theorem size0491_0502 : tree0491_0502.count = 5632 := countPair tree0491_0496 tree0496_0502 2560 3072 size0491_0496 size0496_0502

theorem size0502_0503 : chunk0502.count = 512 := rfl

theorem size0503_0504 : chunk0503.count = 512 := rfl

def tree0502_0504 : PackedTree := .join chunk0502 chunk0503

theorem size0502_0504 : tree0502_0504.count = 1024 := countPair chunk0502 chunk0503 512 512 size0502_0503 size0503_0504

theorem size0504_0505 : chunk0504.count = 512 := rfl

theorem size0505_0506 : chunk0505.count = 512 := rfl

end ZiminF37.Lower
