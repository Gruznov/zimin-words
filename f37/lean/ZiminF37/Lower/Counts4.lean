import ZiminF37.Lower.Counts3

namespace ZiminF37.Lower

set_option maxRecDepth 8192

def tree2005_2008 : PackedTree := .join chunk2005 tree2006_2008

theorem size2005_2008 : tree2005_2008.count = 1536 := countPair chunk2005 tree2006_2008 512 1024 size2005_2006 size2006_2008

def tree2002_2008 : PackedTree := .join tree2002_2005 tree2005_2008

theorem size2002_2008 : tree2002_2008.count = 3072 := countPair tree2002_2005 tree2005_2008 1536 1536 size2002_2005 size2005_2008

def tree1997_2008 : PackedTree := .join tree1997_2002 tree2002_2008

theorem size1997_2008 : tree1997_2008.count = 5632 := countPair tree1997_2002 tree2002_2008 2560 3072 size1997_2002 size2002_2008

def tree1986_2008 : PackedTree := .join tree1986_1997 tree1997_2008

theorem size1986_2008 : tree1986_2008.count = 11264 := countPair tree1986_1997 tree1997_2008 5632 5632 size1986_1997 size1997_2008

def tree1964_2008 : PackedTree := .join tree1964_1986 tree1986_2008

theorem size1964_2008 : tree1964_2008.count = 22528 := countPair tree1964_1986 tree1986_2008 11264 11264 size1964_1986 size1986_2008

def tree1921_2008 : PackedTree := .join tree1921_1964 tree1964_2008

theorem size1921_2008 : tree1921_2008.count = 44544 := countPair tree1921_1964 tree1964_2008 22016 22528 size1921_1964 size1964_2008

theorem size2008_2009 : chunk2008.count = 512 := rfl

theorem size2009_2010 : chunk2009.count = 512 := rfl

def tree2008_2010 : PackedTree := .join chunk2008 chunk2009

theorem size2008_2010 : tree2008_2010.count = 1024 := countPair chunk2008 chunk2009 512 512 size2008_2009 size2009_2010

theorem size2010_2011 : chunk2010.count = 512 := rfl

theorem size2011_2012 : chunk2011.count = 512 := rfl

theorem size2012_2013 : chunk2012.count = 512 := rfl

def tree2011_2013 : PackedTree := .join chunk2011 chunk2012

theorem size2011_2013 : tree2011_2013.count = 1024 := countPair chunk2011 chunk2012 512 512 size2011_2012 size2012_2013

def tree2010_2013 : PackedTree := .join chunk2010 tree2011_2013

theorem size2010_2013 : tree2010_2013.count = 1536 := countPair chunk2010 tree2011_2013 512 1024 size2010_2011 size2011_2013

def tree2008_2013 : PackedTree := .join tree2008_2010 tree2010_2013

theorem size2008_2013 : tree2008_2013.count = 2560 := countPair tree2008_2010 tree2010_2013 1024 1536 size2008_2010 size2010_2013

theorem size2013_2014 : chunk2013.count = 512 := rfl

theorem size2014_2015 : chunk2014.count = 512 := rfl

def tree2013_2015 : PackedTree := .join chunk2013 chunk2014

theorem size2013_2015 : tree2013_2015.count = 1024 := countPair chunk2013 chunk2014 512 512 size2013_2014 size2014_2015

theorem size2015_2016 : chunk2015.count = 512 := rfl

theorem size2016_2017 : chunk2016.count = 512 := rfl

theorem size2017_2018 : chunk2017.count = 512 := rfl

def tree2016_2018 : PackedTree := .join chunk2016 chunk2017

theorem size2016_2018 : tree2016_2018.count = 1024 := countPair chunk2016 chunk2017 512 512 size2016_2017 size2017_2018

def tree2015_2018 : PackedTree := .join chunk2015 tree2016_2018

theorem size2015_2018 : tree2015_2018.count = 1536 := countPair chunk2015 tree2016_2018 512 1024 size2015_2016 size2016_2018

def tree2013_2018 : PackedTree := .join tree2013_2015 tree2015_2018

theorem size2013_2018 : tree2013_2018.count = 2560 := countPair tree2013_2015 tree2015_2018 1024 1536 size2013_2015 size2015_2018

def tree2008_2018 : PackedTree := .join tree2008_2013 tree2013_2018

theorem size2008_2018 : tree2008_2018.count = 5120 := countPair tree2008_2013 tree2013_2018 2560 2560 size2008_2013 size2013_2018

theorem size2018_2019 : chunk2018.count = 512 := rfl

theorem size2019_2020 : chunk2019.count = 512 := rfl

def tree2018_2020 : PackedTree := .join chunk2018 chunk2019

theorem size2018_2020 : tree2018_2020.count = 1024 := countPair chunk2018 chunk2019 512 512 size2018_2019 size2019_2020

theorem size2020_2021 : chunk2020.count = 512 := rfl

theorem size2021_2022 : chunk2021.count = 512 := rfl

theorem size2022_2023 : chunk2022.count = 512 := rfl

def tree2021_2023 : PackedTree := .join chunk2021 chunk2022

theorem size2021_2023 : tree2021_2023.count = 1024 := countPair chunk2021 chunk2022 512 512 size2021_2022 size2022_2023

def tree2020_2023 : PackedTree := .join chunk2020 tree2021_2023

theorem size2020_2023 : tree2020_2023.count = 1536 := countPair chunk2020 tree2021_2023 512 1024 size2020_2021 size2021_2023

def tree2018_2023 : PackedTree := .join tree2018_2020 tree2020_2023

theorem size2018_2023 : tree2018_2023.count = 2560 := countPair tree2018_2020 tree2020_2023 1024 1536 size2018_2020 size2020_2023

theorem size2023_2024 : chunk2023.count = 512 := rfl

theorem size2024_2025 : chunk2024.count = 512 := rfl

theorem size2025_2026 : chunk2025.count = 512 := rfl

def tree2024_2026 : PackedTree := .join chunk2024 chunk2025

theorem size2024_2026 : tree2024_2026.count = 1024 := countPair chunk2024 chunk2025 512 512 size2024_2025 size2025_2026

def tree2023_2026 : PackedTree := .join chunk2023 tree2024_2026

theorem size2023_2026 : tree2023_2026.count = 1536 := countPair chunk2023 tree2024_2026 512 1024 size2023_2024 size2024_2026

theorem size2026_2027 : chunk2026.count = 512 := rfl

theorem size2027_2028 : chunk2027.count = 512 := rfl

theorem size2028_2029 : chunk2028.count = 512 := rfl

def tree2027_2029 : PackedTree := .join chunk2027 chunk2028

theorem size2027_2029 : tree2027_2029.count = 1024 := countPair chunk2027 chunk2028 512 512 size2027_2028 size2028_2029

def tree2026_2029 : PackedTree := .join chunk2026 tree2027_2029

theorem size2026_2029 : tree2026_2029.count = 1536 := countPair chunk2026 tree2027_2029 512 1024 size2026_2027 size2027_2029

def tree2023_2029 : PackedTree := .join tree2023_2026 tree2026_2029

theorem size2023_2029 : tree2023_2029.count = 3072 := countPair tree2023_2026 tree2026_2029 1536 1536 size2023_2026 size2026_2029

def tree2018_2029 : PackedTree := .join tree2018_2023 tree2023_2029

theorem size2018_2029 : tree2018_2029.count = 5632 := countPair tree2018_2023 tree2023_2029 2560 3072 size2018_2023 size2023_2029

def tree2008_2029 : PackedTree := .join tree2008_2018 tree2018_2029

theorem size2008_2029 : tree2008_2029.count = 10752 := countPair tree2008_2018 tree2018_2029 5120 5632 size2008_2018 size2018_2029

theorem size2029_2030 : chunk2029.count = 512 := rfl

theorem size2030_2031 : chunk2030.count = 512 := rfl

def tree2029_2031 : PackedTree := .join chunk2029 chunk2030

theorem size2029_2031 : tree2029_2031.count = 1024 := countPair chunk2029 chunk2030 512 512 size2029_2030 size2030_2031

theorem size2031_2032 : chunk2031.count = 512 := rfl

theorem size2032_2033 : chunk2032.count = 512 := rfl

theorem size2033_2034 : chunk2033.count = 512 := rfl

def tree2032_2034 : PackedTree := .join chunk2032 chunk2033

theorem size2032_2034 : tree2032_2034.count = 1024 := countPair chunk2032 chunk2033 512 512 size2032_2033 size2033_2034

def tree2031_2034 : PackedTree := .join chunk2031 tree2032_2034

theorem size2031_2034 : tree2031_2034.count = 1536 := countPair chunk2031 tree2032_2034 512 1024 size2031_2032 size2032_2034

def tree2029_2034 : PackedTree := .join tree2029_2031 tree2031_2034

theorem size2029_2034 : tree2029_2034.count = 2560 := countPair tree2029_2031 tree2031_2034 1024 1536 size2029_2031 size2031_2034

theorem size2034_2035 : chunk2034.count = 512 := rfl

theorem size2035_2036 : chunk2035.count = 512 := rfl

theorem size2036_2037 : chunk2036.count = 512 := rfl

def tree2035_2037 : PackedTree := .join chunk2035 chunk2036

theorem size2035_2037 : tree2035_2037.count = 1024 := countPair chunk2035 chunk2036 512 512 size2035_2036 size2036_2037

def tree2034_2037 : PackedTree := .join chunk2034 tree2035_2037

theorem size2034_2037 : tree2034_2037.count = 1536 := countPair chunk2034 tree2035_2037 512 1024 size2034_2035 size2035_2037

theorem size2037_2038 : chunk2037.count = 512 := rfl

theorem size2038_2039 : chunk2038.count = 512 := rfl

theorem size2039_2040 : chunk2039.count = 512 := rfl

def tree2038_2040 : PackedTree := .join chunk2038 chunk2039

theorem size2038_2040 : tree2038_2040.count = 1024 := countPair chunk2038 chunk2039 512 512 size2038_2039 size2039_2040

def tree2037_2040 : PackedTree := .join chunk2037 tree2038_2040

theorem size2037_2040 : tree2037_2040.count = 1536 := countPair chunk2037 tree2038_2040 512 1024 size2037_2038 size2038_2040

def tree2034_2040 : PackedTree := .join tree2034_2037 tree2037_2040

theorem size2034_2040 : tree2034_2040.count = 3072 := countPair tree2034_2037 tree2037_2040 1536 1536 size2034_2037 size2037_2040

def tree2029_2040 : PackedTree := .join tree2029_2034 tree2034_2040

theorem size2029_2040 : tree2029_2040.count = 5632 := countPair tree2029_2034 tree2034_2040 2560 3072 size2029_2034 size2034_2040

theorem size2040_2041 : chunk2040.count = 512 := rfl

theorem size2041_2042 : chunk2041.count = 512 := rfl

def tree2040_2042 : PackedTree := .join chunk2040 chunk2041

theorem size2040_2042 : tree2040_2042.count = 1024 := countPair chunk2040 chunk2041 512 512 size2040_2041 size2041_2042

theorem size2042_2043 : chunk2042.count = 512 := rfl

theorem size2043_2044 : chunk2043.count = 512 := rfl

theorem size2044_2045 : chunk2044.count = 512 := rfl

def tree2043_2045 : PackedTree := .join chunk2043 chunk2044

theorem size2043_2045 : tree2043_2045.count = 1024 := countPair chunk2043 chunk2044 512 512 size2043_2044 size2044_2045

def tree2042_2045 : PackedTree := .join chunk2042 tree2043_2045

theorem size2042_2045 : tree2042_2045.count = 1536 := countPair chunk2042 tree2043_2045 512 1024 size2042_2043 size2043_2045

def tree2040_2045 : PackedTree := .join tree2040_2042 tree2042_2045

theorem size2040_2045 : tree2040_2045.count = 2560 := countPair tree2040_2042 tree2042_2045 1024 1536 size2040_2042 size2042_2045

theorem size2045_2046 : chunk2045.count = 512 := rfl

theorem size2046_2047 : chunk2046.count = 512 := rfl

theorem size2047_2048 : chunk2047.count = 512 := rfl

def tree2046_2048 : PackedTree := .join chunk2046 chunk2047

theorem size2046_2048 : tree2046_2048.count = 1024 := countPair chunk2046 chunk2047 512 512 size2046_2047 size2047_2048

def tree2045_2048 : PackedTree := .join chunk2045 tree2046_2048

theorem size2045_2048 : tree2045_2048.count = 1536 := countPair chunk2045 tree2046_2048 512 1024 size2045_2046 size2046_2048

theorem size2048_2049 : chunk2048.count = 512 := rfl

theorem size2049_2050 : chunk2049.count = 512 := rfl

theorem size2050_2051 : chunk2050.count = 512 := rfl

def tree2049_2051 : PackedTree := .join chunk2049 chunk2050

theorem size2049_2051 : tree2049_2051.count = 1024 := countPair chunk2049 chunk2050 512 512 size2049_2050 size2050_2051

def tree2048_2051 : PackedTree := .join chunk2048 tree2049_2051

theorem size2048_2051 : tree2048_2051.count = 1536 := countPair chunk2048 tree2049_2051 512 1024 size2048_2049 size2049_2051

def tree2045_2051 : PackedTree := .join tree2045_2048 tree2048_2051

theorem size2045_2051 : tree2045_2051.count = 3072 := countPair tree2045_2048 tree2048_2051 1536 1536 size2045_2048 size2048_2051

def tree2040_2051 : PackedTree := .join tree2040_2045 tree2045_2051

theorem size2040_2051 : tree2040_2051.count = 5632 := countPair tree2040_2045 tree2045_2051 2560 3072 size2040_2045 size2045_2051

def tree2029_2051 : PackedTree := .join tree2029_2040 tree2040_2051

theorem size2029_2051 : tree2029_2051.count = 11264 := countPair tree2029_2040 tree2040_2051 5632 5632 size2029_2040 size2040_2051

def tree2008_2051 : PackedTree := .join tree2008_2029 tree2029_2051

theorem size2008_2051 : tree2008_2051.count = 22016 := countPair tree2008_2029 tree2029_2051 10752 11264 size2008_2029 size2029_2051

theorem size2051_2052 : chunk2051.count = 512 := rfl

theorem size2052_2053 : chunk2052.count = 512 := rfl

def tree2051_2053 : PackedTree := .join chunk2051 chunk2052

theorem size2051_2053 : tree2051_2053.count = 1024 := countPair chunk2051 chunk2052 512 512 size2051_2052 size2052_2053

theorem size2053_2054 : chunk2053.count = 512 := rfl

theorem size2054_2055 : chunk2054.count = 512 := rfl

theorem size2055_2056 : chunk2055.count = 512 := rfl

def tree2054_2056 : PackedTree := .join chunk2054 chunk2055

theorem size2054_2056 : tree2054_2056.count = 1024 := countPair chunk2054 chunk2055 512 512 size2054_2055 size2055_2056

def tree2053_2056 : PackedTree := .join chunk2053 tree2054_2056

theorem size2053_2056 : tree2053_2056.count = 1536 := countPair chunk2053 tree2054_2056 512 1024 size2053_2054 size2054_2056

def tree2051_2056 : PackedTree := .join tree2051_2053 tree2053_2056

theorem size2051_2056 : tree2051_2056.count = 2560 := countPair tree2051_2053 tree2053_2056 1024 1536 size2051_2053 size2053_2056

theorem size2056_2057 : chunk2056.count = 512 := rfl

theorem size2057_2058 : chunk2057.count = 512 := rfl

theorem size2058_2059 : chunk2058.count = 512 := rfl

def tree2057_2059 : PackedTree := .join chunk2057 chunk2058

theorem size2057_2059 : tree2057_2059.count = 1024 := countPair chunk2057 chunk2058 512 512 size2057_2058 size2058_2059

def tree2056_2059 : PackedTree := .join chunk2056 tree2057_2059

theorem size2056_2059 : tree2056_2059.count = 1536 := countPair chunk2056 tree2057_2059 512 1024 size2056_2057 size2057_2059

theorem size2059_2060 : chunk2059.count = 512 := rfl

theorem size2060_2061 : chunk2060.count = 512 := rfl

theorem size2061_2062 : chunk2061.count = 512 := rfl

def tree2060_2062 : PackedTree := .join chunk2060 chunk2061

theorem size2060_2062 : tree2060_2062.count = 1024 := countPair chunk2060 chunk2061 512 512 size2060_2061 size2061_2062

def tree2059_2062 : PackedTree := .join chunk2059 tree2060_2062

theorem size2059_2062 : tree2059_2062.count = 1536 := countPair chunk2059 tree2060_2062 512 1024 size2059_2060 size2060_2062

def tree2056_2062 : PackedTree := .join tree2056_2059 tree2059_2062

theorem size2056_2062 : tree2056_2062.count = 3072 := countPair tree2056_2059 tree2059_2062 1536 1536 size2056_2059 size2059_2062

def tree2051_2062 : PackedTree := .join tree2051_2056 tree2056_2062

theorem size2051_2062 : tree2051_2062.count = 5632 := countPair tree2051_2056 tree2056_2062 2560 3072 size2051_2056 size2056_2062

theorem size2062_2063 : chunk2062.count = 512 := rfl

theorem size2063_2064 : chunk2063.count = 512 := rfl

def tree2062_2064 : PackedTree := .join chunk2062 chunk2063

theorem size2062_2064 : tree2062_2064.count = 1024 := countPair chunk2062 chunk2063 512 512 size2062_2063 size2063_2064

theorem size2064_2065 : chunk2064.count = 512 := rfl

theorem size2065_2066 : chunk2065.count = 512 := rfl

theorem size2066_2067 : chunk2066.count = 512 := rfl

def tree2065_2067 : PackedTree := .join chunk2065 chunk2066

theorem size2065_2067 : tree2065_2067.count = 1024 := countPair chunk2065 chunk2066 512 512 size2065_2066 size2066_2067

def tree2064_2067 : PackedTree := .join chunk2064 tree2065_2067

theorem size2064_2067 : tree2064_2067.count = 1536 := countPair chunk2064 tree2065_2067 512 1024 size2064_2065 size2065_2067

def tree2062_2067 : PackedTree := .join tree2062_2064 tree2064_2067

theorem size2062_2067 : tree2062_2067.count = 2560 := countPair tree2062_2064 tree2064_2067 1024 1536 size2062_2064 size2064_2067

theorem size2067_2068 : chunk2067.count = 512 := rfl

theorem size2068_2069 : chunk2068.count = 512 := rfl

theorem size2069_2070 : chunk2069.count = 512 := rfl

def tree2068_2070 : PackedTree := .join chunk2068 chunk2069

theorem size2068_2070 : tree2068_2070.count = 1024 := countPair chunk2068 chunk2069 512 512 size2068_2069 size2069_2070

def tree2067_2070 : PackedTree := .join chunk2067 tree2068_2070

theorem size2067_2070 : tree2067_2070.count = 1536 := countPair chunk2067 tree2068_2070 512 1024 size2067_2068 size2068_2070

theorem size2070_2071 : chunk2070.count = 512 := rfl

theorem size2071_2072 : chunk2071.count = 512 := rfl

theorem size2072_2073 : chunk2072.count = 512 := rfl

def tree2071_2073 : PackedTree := .join chunk2071 chunk2072

theorem size2071_2073 : tree2071_2073.count = 1024 := countPair chunk2071 chunk2072 512 512 size2071_2072 size2072_2073

def tree2070_2073 : PackedTree := .join chunk2070 tree2071_2073

theorem size2070_2073 : tree2070_2073.count = 1536 := countPair chunk2070 tree2071_2073 512 1024 size2070_2071 size2071_2073

def tree2067_2073 : PackedTree := .join tree2067_2070 tree2070_2073

theorem size2067_2073 : tree2067_2073.count = 3072 := countPair tree2067_2070 tree2070_2073 1536 1536 size2067_2070 size2070_2073

def tree2062_2073 : PackedTree := .join tree2062_2067 tree2067_2073

theorem size2062_2073 : tree2062_2073.count = 5632 := countPair tree2062_2067 tree2067_2073 2560 3072 size2062_2067 size2067_2073

def tree2051_2073 : PackedTree := .join tree2051_2062 tree2062_2073

theorem size2051_2073 : tree2051_2073.count = 11264 := countPair tree2051_2062 tree2062_2073 5632 5632 size2051_2062 size2062_2073

theorem size2073_2074 : chunk2073.count = 512 := rfl

theorem size2074_2075 : chunk2074.count = 512 := rfl

def tree2073_2075 : PackedTree := .join chunk2073 chunk2074

theorem size2073_2075 : tree2073_2075.count = 1024 := countPair chunk2073 chunk2074 512 512 size2073_2074 size2074_2075

theorem size2075_2076 : chunk2075.count = 512 := rfl

theorem size2076_2077 : chunk2076.count = 512 := rfl

theorem size2077_2078 : chunk2077.count = 512 := rfl

def tree2076_2078 : PackedTree := .join chunk2076 chunk2077

theorem size2076_2078 : tree2076_2078.count = 1024 := countPair chunk2076 chunk2077 512 512 size2076_2077 size2077_2078

def tree2075_2078 : PackedTree := .join chunk2075 tree2076_2078

theorem size2075_2078 : tree2075_2078.count = 1536 := countPair chunk2075 tree2076_2078 512 1024 size2075_2076 size2076_2078

def tree2073_2078 : PackedTree := .join tree2073_2075 tree2075_2078

theorem size2073_2078 : tree2073_2078.count = 2560 := countPair tree2073_2075 tree2075_2078 1024 1536 size2073_2075 size2075_2078

theorem size2078_2079 : chunk2078.count = 512 := rfl

theorem size2079_2080 : chunk2079.count = 512 := rfl

theorem size2080_2081 : chunk2080.count = 512 := rfl

def tree2079_2081 : PackedTree := .join chunk2079 chunk2080

theorem size2079_2081 : tree2079_2081.count = 1024 := countPair chunk2079 chunk2080 512 512 size2079_2080 size2080_2081

def tree2078_2081 : PackedTree := .join chunk2078 tree2079_2081

theorem size2078_2081 : tree2078_2081.count = 1536 := countPair chunk2078 tree2079_2081 512 1024 size2078_2079 size2079_2081

theorem size2081_2082 : chunk2081.count = 512 := rfl

theorem size2082_2083 : chunk2082.count = 512 := rfl

theorem size2083_2084 : chunk2083.count = 512 := rfl

def tree2082_2084 : PackedTree := .join chunk2082 chunk2083

theorem size2082_2084 : tree2082_2084.count = 1024 := countPair chunk2082 chunk2083 512 512 size2082_2083 size2083_2084

def tree2081_2084 : PackedTree := .join chunk2081 tree2082_2084

theorem size2081_2084 : tree2081_2084.count = 1536 := countPair chunk2081 tree2082_2084 512 1024 size2081_2082 size2082_2084

def tree2078_2084 : PackedTree := .join tree2078_2081 tree2081_2084

theorem size2078_2084 : tree2078_2084.count = 3072 := countPair tree2078_2081 tree2081_2084 1536 1536 size2078_2081 size2081_2084

def tree2073_2084 : PackedTree := .join tree2073_2078 tree2078_2084

theorem size2073_2084 : tree2073_2084.count = 5632 := countPair tree2073_2078 tree2078_2084 2560 3072 size2073_2078 size2078_2084

theorem size2084_2085 : chunk2084.count = 512 := rfl

theorem size2085_2086 : chunk2085.count = 512 := rfl

def tree2084_2086 : PackedTree := .join chunk2084 chunk2085

theorem size2084_2086 : tree2084_2086.count = 1024 := countPair chunk2084 chunk2085 512 512 size2084_2085 size2085_2086

theorem size2086_2087 : chunk2086.count = 512 := rfl

theorem size2087_2088 : chunk2087.count = 512 := rfl

theorem size2088_2089 : chunk2088.count = 512 := rfl

def tree2087_2089 : PackedTree := .join chunk2087 chunk2088

theorem size2087_2089 : tree2087_2089.count = 1024 := countPair chunk2087 chunk2088 512 512 size2087_2088 size2088_2089

def tree2086_2089 : PackedTree := .join chunk2086 tree2087_2089

theorem size2086_2089 : tree2086_2089.count = 1536 := countPair chunk2086 tree2087_2089 512 1024 size2086_2087 size2087_2089

def tree2084_2089 : PackedTree := .join tree2084_2086 tree2086_2089

theorem size2084_2089 : tree2084_2089.count = 2560 := countPair tree2084_2086 tree2086_2089 1024 1536 size2084_2086 size2086_2089

theorem size2089_2090 : chunk2089.count = 512 := rfl

theorem size2090_2091 : chunk2090.count = 512 := rfl

theorem size2091_2092 : chunk2091.count = 512 := rfl

def tree2090_2092 : PackedTree := .join chunk2090 chunk2091

theorem size2090_2092 : tree2090_2092.count = 1024 := countPair chunk2090 chunk2091 512 512 size2090_2091 size2091_2092

def tree2089_2092 : PackedTree := .join chunk2089 tree2090_2092

theorem size2089_2092 : tree2089_2092.count = 1536 := countPair chunk2089 tree2090_2092 512 1024 size2089_2090 size2090_2092

theorem size2092_2093 : chunk2092.count = 512 := rfl

theorem size2093_2094 : chunk2093.count = 512 := rfl

theorem size2094_2095 : chunk2094.count = 512 := rfl

def tree2093_2095 : PackedTree := .join chunk2093 chunk2094

theorem size2093_2095 : tree2093_2095.count = 1024 := countPair chunk2093 chunk2094 512 512 size2093_2094 size2094_2095

def tree2092_2095 : PackedTree := .join chunk2092 tree2093_2095

theorem size2092_2095 : tree2092_2095.count = 1536 := countPair chunk2092 tree2093_2095 512 1024 size2092_2093 size2093_2095

def tree2089_2095 : PackedTree := .join tree2089_2092 tree2092_2095

theorem size2089_2095 : tree2089_2095.count = 3072 := countPair tree2089_2092 tree2092_2095 1536 1536 size2089_2092 size2092_2095

def tree2084_2095 : PackedTree := .join tree2084_2089 tree2089_2095

theorem size2084_2095 : tree2084_2095.count = 5632 := countPair tree2084_2089 tree2089_2095 2560 3072 size2084_2089 size2089_2095

def tree2073_2095 : PackedTree := .join tree2073_2084 tree2084_2095

theorem size2073_2095 : tree2073_2095.count = 11264 := countPair tree2073_2084 tree2084_2095 5632 5632 size2073_2084 size2084_2095

def tree2051_2095 : PackedTree := .join tree2051_2073 tree2073_2095

theorem size2051_2095 : tree2051_2095.count = 22528 := countPair tree2051_2073 tree2073_2095 11264 11264 size2051_2073 size2073_2095

def tree2008_2095 : PackedTree := .join tree2008_2051 tree2051_2095

theorem size2008_2095 : tree2008_2095.count = 44544 := countPair tree2008_2051 tree2051_2095 22016 22528 size2008_2051 size2051_2095

def tree1921_2095 : PackedTree := .join tree1921_2008 tree2008_2095

theorem size1921_2095 : tree1921_2095.count = 89088 := countPair tree1921_2008 tree2008_2095 44544 44544 size1921_2008 size2008_2095

def tree1748_2095 : PackedTree := .join tree1748_1921 tree1921_2095

theorem size1748_2095 : tree1748_2095.count = 177664 := countPair tree1748_1921 tree1921_2095 88576 89088 size1748_1921 size1921_2095

def tree1402_2095 : PackedTree := .join tree1402_1748 tree1748_2095

theorem size1402_2095 : tree1402_2095.count = 354816 := countPair tree1402_1748 tree1748_2095 177152 177664 size1402_1748 size1748_2095

theorem size2095_2096 : chunk2095.count = 512 := rfl

theorem size2096_2097 : chunk2096.count = 512 := rfl

def tree2095_2097 : PackedTree := .join chunk2095 chunk2096

theorem size2095_2097 : tree2095_2097.count = 1024 := countPair chunk2095 chunk2096 512 512 size2095_2096 size2096_2097

theorem size2097_2098 : chunk2097.count = 512 := rfl

theorem size2098_2099 : chunk2098.count = 512 := rfl

theorem size2099_2100 : chunk2099.count = 512 := rfl

def tree2098_2100 : PackedTree := .join chunk2098 chunk2099

theorem size2098_2100 : tree2098_2100.count = 1024 := countPair chunk2098 chunk2099 512 512 size2098_2099 size2099_2100

def tree2097_2100 : PackedTree := .join chunk2097 tree2098_2100

theorem size2097_2100 : tree2097_2100.count = 1536 := countPair chunk2097 tree2098_2100 512 1024 size2097_2098 size2098_2100

def tree2095_2100 : PackedTree := .join tree2095_2097 tree2097_2100

theorem size2095_2100 : tree2095_2100.count = 2560 := countPair tree2095_2097 tree2097_2100 1024 1536 size2095_2097 size2097_2100

theorem size2100_2101 : chunk2100.count = 512 := rfl

theorem size2101_2102 : chunk2101.count = 512 := rfl

def tree2100_2102 : PackedTree := .join chunk2100 chunk2101

theorem size2100_2102 : tree2100_2102.count = 1024 := countPair chunk2100 chunk2101 512 512 size2100_2101 size2101_2102

theorem size2102_2103 : chunk2102.count = 512 := rfl

theorem size2103_2104 : chunk2103.count = 512 := rfl

theorem size2104_2105 : chunk2104.count = 512 := rfl

def tree2103_2105 : PackedTree := .join chunk2103 chunk2104

theorem size2103_2105 : tree2103_2105.count = 1024 := countPair chunk2103 chunk2104 512 512 size2103_2104 size2104_2105

def tree2102_2105 : PackedTree := .join chunk2102 tree2103_2105

theorem size2102_2105 : tree2102_2105.count = 1536 := countPair chunk2102 tree2103_2105 512 1024 size2102_2103 size2103_2105

def tree2100_2105 : PackedTree := .join tree2100_2102 tree2102_2105

theorem size2100_2105 : tree2100_2105.count = 2560 := countPair tree2100_2102 tree2102_2105 1024 1536 size2100_2102 size2102_2105

def tree2095_2105 : PackedTree := .join tree2095_2100 tree2100_2105

theorem size2095_2105 : tree2095_2105.count = 5120 := countPair tree2095_2100 tree2100_2105 2560 2560 size2095_2100 size2100_2105

theorem size2105_2106 : chunk2105.count = 512 := rfl

theorem size2106_2107 : chunk2106.count = 512 := rfl

def tree2105_2107 : PackedTree := .join chunk2105 chunk2106

theorem size2105_2107 : tree2105_2107.count = 1024 := countPair chunk2105 chunk2106 512 512 size2105_2106 size2106_2107

theorem size2107_2108 : chunk2107.count = 512 := rfl

theorem size2108_2109 : chunk2108.count = 512 := rfl

theorem size2109_2110 : chunk2109.count = 512 := rfl

def tree2108_2110 : PackedTree := .join chunk2108 chunk2109

theorem size2108_2110 : tree2108_2110.count = 1024 := countPair chunk2108 chunk2109 512 512 size2108_2109 size2109_2110

def tree2107_2110 : PackedTree := .join chunk2107 tree2108_2110

theorem size2107_2110 : tree2107_2110.count = 1536 := countPair chunk2107 tree2108_2110 512 1024 size2107_2108 size2108_2110

def tree2105_2110 : PackedTree := .join tree2105_2107 tree2107_2110

theorem size2105_2110 : tree2105_2110.count = 2560 := countPair tree2105_2107 tree2107_2110 1024 1536 size2105_2107 size2107_2110

theorem size2110_2111 : chunk2110.count = 512 := rfl

theorem size2111_2112 : chunk2111.count = 512 := rfl

theorem size2112_2113 : chunk2112.count = 512 := rfl

def tree2111_2113 : PackedTree := .join chunk2111 chunk2112

theorem size2111_2113 : tree2111_2113.count = 1024 := countPair chunk2111 chunk2112 512 512 size2111_2112 size2112_2113

def tree2110_2113 : PackedTree := .join chunk2110 tree2111_2113

theorem size2110_2113 : tree2110_2113.count = 1536 := countPair chunk2110 tree2111_2113 512 1024 size2110_2111 size2111_2113

theorem size2113_2114 : chunk2113.count = 512 := rfl

theorem size2114_2115 : chunk2114.count = 512 := rfl

theorem size2115_2116 : chunk2115.count = 512 := rfl

def tree2114_2116 : PackedTree := .join chunk2114 chunk2115

theorem size2114_2116 : tree2114_2116.count = 1024 := countPair chunk2114 chunk2115 512 512 size2114_2115 size2115_2116

def tree2113_2116 : PackedTree := .join chunk2113 tree2114_2116

theorem size2113_2116 : tree2113_2116.count = 1536 := countPair chunk2113 tree2114_2116 512 1024 size2113_2114 size2114_2116

def tree2110_2116 : PackedTree := .join tree2110_2113 tree2113_2116

theorem size2110_2116 : tree2110_2116.count = 3072 := countPair tree2110_2113 tree2113_2116 1536 1536 size2110_2113 size2113_2116

def tree2105_2116 : PackedTree := .join tree2105_2110 tree2110_2116

theorem size2105_2116 : tree2105_2116.count = 5632 := countPair tree2105_2110 tree2110_2116 2560 3072 size2105_2110 size2110_2116

def tree2095_2116 : PackedTree := .join tree2095_2105 tree2105_2116

theorem size2095_2116 : tree2095_2116.count = 10752 := countPair tree2095_2105 tree2105_2116 5120 5632 size2095_2105 size2105_2116

theorem size2116_2117 : chunk2116.count = 512 := rfl

theorem size2117_2118 : chunk2117.count = 512 := rfl

def tree2116_2118 : PackedTree := .join chunk2116 chunk2117

theorem size2116_2118 : tree2116_2118.count = 1024 := countPair chunk2116 chunk2117 512 512 size2116_2117 size2117_2118

theorem size2118_2119 : chunk2118.count = 512 := rfl

theorem size2119_2120 : chunk2119.count = 512 := rfl

theorem size2120_2121 : chunk2120.count = 512 := rfl

def tree2119_2121 : PackedTree := .join chunk2119 chunk2120

theorem size2119_2121 : tree2119_2121.count = 1024 := countPair chunk2119 chunk2120 512 512 size2119_2120 size2120_2121

def tree2118_2121 : PackedTree := .join chunk2118 tree2119_2121

theorem size2118_2121 : tree2118_2121.count = 1536 := countPair chunk2118 tree2119_2121 512 1024 size2118_2119 size2119_2121

def tree2116_2121 : PackedTree := .join tree2116_2118 tree2118_2121

theorem size2116_2121 : tree2116_2121.count = 2560 := countPair tree2116_2118 tree2118_2121 1024 1536 size2116_2118 size2118_2121

theorem size2121_2122 : chunk2121.count = 512 := rfl

theorem size2122_2123 : chunk2122.count = 512 := rfl

theorem size2123_2124 : chunk2123.count = 512 := rfl

def tree2122_2124 : PackedTree := .join chunk2122 chunk2123

theorem size2122_2124 : tree2122_2124.count = 1024 := countPair chunk2122 chunk2123 512 512 size2122_2123 size2123_2124

def tree2121_2124 : PackedTree := .join chunk2121 tree2122_2124

theorem size2121_2124 : tree2121_2124.count = 1536 := countPair chunk2121 tree2122_2124 512 1024 size2121_2122 size2122_2124

theorem size2124_2125 : chunk2124.count = 512 := rfl

theorem size2125_2126 : chunk2125.count = 512 := rfl

theorem size2126_2127 : chunk2126.count = 512 := rfl

def tree2125_2127 : PackedTree := .join chunk2125 chunk2126

theorem size2125_2127 : tree2125_2127.count = 1024 := countPair chunk2125 chunk2126 512 512 size2125_2126 size2126_2127

def tree2124_2127 : PackedTree := .join chunk2124 tree2125_2127

theorem size2124_2127 : tree2124_2127.count = 1536 := countPair chunk2124 tree2125_2127 512 1024 size2124_2125 size2125_2127

def tree2121_2127 : PackedTree := .join tree2121_2124 tree2124_2127

theorem size2121_2127 : tree2121_2127.count = 3072 := countPair tree2121_2124 tree2124_2127 1536 1536 size2121_2124 size2124_2127

def tree2116_2127 : PackedTree := .join tree2116_2121 tree2121_2127

theorem size2116_2127 : tree2116_2127.count = 5632 := countPair tree2116_2121 tree2121_2127 2560 3072 size2116_2121 size2121_2127

theorem size2127_2128 : chunk2127.count = 512 := rfl

theorem size2128_2129 : chunk2128.count = 512 := rfl

def tree2127_2129 : PackedTree := .join chunk2127 chunk2128

theorem size2127_2129 : tree2127_2129.count = 1024 := countPair chunk2127 chunk2128 512 512 size2127_2128 size2128_2129

theorem size2129_2130 : chunk2129.count = 512 := rfl

theorem size2130_2131 : chunk2130.count = 512 := rfl

theorem size2131_2132 : chunk2131.count = 512 := rfl

def tree2130_2132 : PackedTree := .join chunk2130 chunk2131

theorem size2130_2132 : tree2130_2132.count = 1024 := countPair chunk2130 chunk2131 512 512 size2130_2131 size2131_2132

def tree2129_2132 : PackedTree := .join chunk2129 tree2130_2132

theorem size2129_2132 : tree2129_2132.count = 1536 := countPair chunk2129 tree2130_2132 512 1024 size2129_2130 size2130_2132

def tree2127_2132 : PackedTree := .join tree2127_2129 tree2129_2132

theorem size2127_2132 : tree2127_2132.count = 2560 := countPair tree2127_2129 tree2129_2132 1024 1536 size2127_2129 size2129_2132

theorem size2132_2133 : chunk2132.count = 512 := rfl

theorem size2133_2134 : chunk2133.count = 512 := rfl

theorem size2134_2135 : chunk2134.count = 512 := rfl

def tree2133_2135 : PackedTree := .join chunk2133 chunk2134

theorem size2133_2135 : tree2133_2135.count = 1024 := countPair chunk2133 chunk2134 512 512 size2133_2134 size2134_2135

def tree2132_2135 : PackedTree := .join chunk2132 tree2133_2135

theorem size2132_2135 : tree2132_2135.count = 1536 := countPair chunk2132 tree2133_2135 512 1024 size2132_2133 size2133_2135

theorem size2135_2136 : chunk2135.count = 512 := rfl

theorem size2136_2137 : chunk2136.count = 512 := rfl

theorem size2137_2138 : chunk2137.count = 512 := rfl

def tree2136_2138 : PackedTree := .join chunk2136 chunk2137

theorem size2136_2138 : tree2136_2138.count = 1024 := countPair chunk2136 chunk2137 512 512 size2136_2137 size2137_2138

def tree2135_2138 : PackedTree := .join chunk2135 tree2136_2138

theorem size2135_2138 : tree2135_2138.count = 1536 := countPair chunk2135 tree2136_2138 512 1024 size2135_2136 size2136_2138

def tree2132_2138 : PackedTree := .join tree2132_2135 tree2135_2138

theorem size2132_2138 : tree2132_2138.count = 3072 := countPair tree2132_2135 tree2135_2138 1536 1536 size2132_2135 size2135_2138

def tree2127_2138 : PackedTree := .join tree2127_2132 tree2132_2138

theorem size2127_2138 : tree2127_2138.count = 5632 := countPair tree2127_2132 tree2132_2138 2560 3072 size2127_2132 size2132_2138

def tree2116_2138 : PackedTree := .join tree2116_2127 tree2127_2138

theorem size2116_2138 : tree2116_2138.count = 11264 := countPair tree2116_2127 tree2127_2138 5632 5632 size2116_2127 size2127_2138

def tree2095_2138 : PackedTree := .join tree2095_2116 tree2116_2138

theorem size2095_2138 : tree2095_2138.count = 22016 := countPair tree2095_2116 tree2116_2138 10752 11264 size2095_2116 size2116_2138

theorem size2138_2139 : chunk2138.count = 512 := rfl

theorem size2139_2140 : chunk2139.count = 512 := rfl

def tree2138_2140 : PackedTree := .join chunk2138 chunk2139

theorem size2138_2140 : tree2138_2140.count = 1024 := countPair chunk2138 chunk2139 512 512 size2138_2139 size2139_2140

theorem size2140_2141 : chunk2140.count = 512 := rfl

theorem size2141_2142 : chunk2141.count = 512 := rfl

theorem size2142_2143 : chunk2142.count = 512 := rfl

def tree2141_2143 : PackedTree := .join chunk2141 chunk2142

theorem size2141_2143 : tree2141_2143.count = 1024 := countPair chunk2141 chunk2142 512 512 size2141_2142 size2142_2143

def tree2140_2143 : PackedTree := .join chunk2140 tree2141_2143

theorem size2140_2143 : tree2140_2143.count = 1536 := countPair chunk2140 tree2141_2143 512 1024 size2140_2141 size2141_2143

def tree2138_2143 : PackedTree := .join tree2138_2140 tree2140_2143

theorem size2138_2143 : tree2138_2143.count = 2560 := countPair tree2138_2140 tree2140_2143 1024 1536 size2138_2140 size2140_2143

theorem size2143_2144 : chunk2143.count = 512 := rfl

theorem size2144_2145 : chunk2144.count = 512 := rfl

def tree2143_2145 : PackedTree := .join chunk2143 chunk2144

theorem size2143_2145 : tree2143_2145.count = 1024 := countPair chunk2143 chunk2144 512 512 size2143_2144 size2144_2145

theorem size2145_2146 : chunk2145.count = 512 := rfl

theorem size2146_2147 : chunk2146.count = 512 := rfl

theorem size2147_2148 : chunk2147.count = 512 := rfl

def tree2146_2148 : PackedTree := .join chunk2146 chunk2147

theorem size2146_2148 : tree2146_2148.count = 1024 := countPair chunk2146 chunk2147 512 512 size2146_2147 size2147_2148

def tree2145_2148 : PackedTree := .join chunk2145 tree2146_2148

theorem size2145_2148 : tree2145_2148.count = 1536 := countPair chunk2145 tree2146_2148 512 1024 size2145_2146 size2146_2148

def tree2143_2148 : PackedTree := .join tree2143_2145 tree2145_2148

theorem size2143_2148 : tree2143_2148.count = 2560 := countPair tree2143_2145 tree2145_2148 1024 1536 size2143_2145 size2145_2148

def tree2138_2148 : PackedTree := .join tree2138_2143 tree2143_2148

theorem size2138_2148 : tree2138_2148.count = 5120 := countPair tree2138_2143 tree2143_2148 2560 2560 size2138_2143 size2143_2148

theorem size2148_2149 : chunk2148.count = 512 := rfl

theorem size2149_2150 : chunk2149.count = 512 := rfl

def tree2148_2150 : PackedTree := .join chunk2148 chunk2149

theorem size2148_2150 : tree2148_2150.count = 1024 := countPair chunk2148 chunk2149 512 512 size2148_2149 size2149_2150

theorem size2150_2151 : chunk2150.count = 512 := rfl

theorem size2151_2152 : chunk2151.count = 512 := rfl

theorem size2152_2153 : chunk2152.count = 512 := rfl

def tree2151_2153 : PackedTree := .join chunk2151 chunk2152

theorem size2151_2153 : tree2151_2153.count = 1024 := countPair chunk2151 chunk2152 512 512 size2151_2152 size2152_2153

def tree2150_2153 : PackedTree := .join chunk2150 tree2151_2153

theorem size2150_2153 : tree2150_2153.count = 1536 := countPair chunk2150 tree2151_2153 512 1024 size2150_2151 size2151_2153

def tree2148_2153 : PackedTree := .join tree2148_2150 tree2150_2153

theorem size2148_2153 : tree2148_2153.count = 2560 := countPair tree2148_2150 tree2150_2153 1024 1536 size2148_2150 size2150_2153

theorem size2153_2154 : chunk2153.count = 512 := rfl

theorem size2154_2155 : chunk2154.count = 512 := rfl

theorem size2155_2156 : chunk2155.count = 512 := rfl

def tree2154_2156 : PackedTree := .join chunk2154 chunk2155

theorem size2154_2156 : tree2154_2156.count = 1024 := countPair chunk2154 chunk2155 512 512 size2154_2155 size2155_2156

def tree2153_2156 : PackedTree := .join chunk2153 tree2154_2156

theorem size2153_2156 : tree2153_2156.count = 1536 := countPair chunk2153 tree2154_2156 512 1024 size2153_2154 size2154_2156

theorem size2156_2157 : chunk2156.count = 512 := rfl

theorem size2157_2158 : chunk2157.count = 512 := rfl

theorem size2158_2159 : chunk2158.count = 512 := rfl

def tree2157_2159 : PackedTree := .join chunk2157 chunk2158

theorem size2157_2159 : tree2157_2159.count = 1024 := countPair chunk2157 chunk2158 512 512 size2157_2158 size2158_2159

def tree2156_2159 : PackedTree := .join chunk2156 tree2157_2159

theorem size2156_2159 : tree2156_2159.count = 1536 := countPair chunk2156 tree2157_2159 512 1024 size2156_2157 size2157_2159

def tree2153_2159 : PackedTree := .join tree2153_2156 tree2156_2159

theorem size2153_2159 : tree2153_2159.count = 3072 := countPair tree2153_2156 tree2156_2159 1536 1536 size2153_2156 size2156_2159

def tree2148_2159 : PackedTree := .join tree2148_2153 tree2153_2159

theorem size2148_2159 : tree2148_2159.count = 5632 := countPair tree2148_2153 tree2153_2159 2560 3072 size2148_2153 size2153_2159

def tree2138_2159 : PackedTree := .join tree2138_2148 tree2148_2159

theorem size2138_2159 : tree2138_2159.count = 10752 := countPair tree2138_2148 tree2148_2159 5120 5632 size2138_2148 size2148_2159

theorem size2159_2160 : chunk2159.count = 512 := rfl

theorem size2160_2161 : chunk2160.count = 512 := rfl

def tree2159_2161 : PackedTree := .join chunk2159 chunk2160

theorem size2159_2161 : tree2159_2161.count = 1024 := countPair chunk2159 chunk2160 512 512 size2159_2160 size2160_2161

theorem size2161_2162 : chunk2161.count = 512 := rfl

theorem size2162_2163 : chunk2162.count = 512 := rfl

theorem size2163_2164 : chunk2163.count = 512 := rfl

def tree2162_2164 : PackedTree := .join chunk2162 chunk2163

theorem size2162_2164 : tree2162_2164.count = 1024 := countPair chunk2162 chunk2163 512 512 size2162_2163 size2163_2164

def tree2161_2164 : PackedTree := .join chunk2161 tree2162_2164

theorem size2161_2164 : tree2161_2164.count = 1536 := countPair chunk2161 tree2162_2164 512 1024 size2161_2162 size2162_2164

def tree2159_2164 : PackedTree := .join tree2159_2161 tree2161_2164

theorem size2159_2164 : tree2159_2164.count = 2560 := countPair tree2159_2161 tree2161_2164 1024 1536 size2159_2161 size2161_2164

theorem size2164_2165 : chunk2164.count = 512 := rfl

theorem size2165_2166 : chunk2165.count = 512 := rfl

theorem size2166_2167 : chunk2166.count = 512 := rfl

def tree2165_2167 : PackedTree := .join chunk2165 chunk2166

theorem size2165_2167 : tree2165_2167.count = 1024 := countPair chunk2165 chunk2166 512 512 size2165_2166 size2166_2167

def tree2164_2167 : PackedTree := .join chunk2164 tree2165_2167

theorem size2164_2167 : tree2164_2167.count = 1536 := countPair chunk2164 tree2165_2167 512 1024 size2164_2165 size2165_2167

theorem size2167_2168 : chunk2167.count = 512 := rfl

theorem size2168_2169 : chunk2168.count = 512 := rfl

theorem size2169_2170 : chunk2169.count = 512 := rfl

def tree2168_2170 : PackedTree := .join chunk2168 chunk2169

theorem size2168_2170 : tree2168_2170.count = 1024 := countPair chunk2168 chunk2169 512 512 size2168_2169 size2169_2170

def tree2167_2170 : PackedTree := .join chunk2167 tree2168_2170

theorem size2167_2170 : tree2167_2170.count = 1536 := countPair chunk2167 tree2168_2170 512 1024 size2167_2168 size2168_2170

def tree2164_2170 : PackedTree := .join tree2164_2167 tree2167_2170

theorem size2164_2170 : tree2164_2170.count = 3072 := countPair tree2164_2167 tree2167_2170 1536 1536 size2164_2167 size2167_2170

def tree2159_2170 : PackedTree := .join tree2159_2164 tree2164_2170

theorem size2159_2170 : tree2159_2170.count = 5632 := countPair tree2159_2164 tree2164_2170 2560 3072 size2159_2164 size2164_2170

theorem size2170_2171 : chunk2170.count = 512 := rfl

theorem size2171_2172 : chunk2171.count = 512 := rfl

def tree2170_2172 : PackedTree := .join chunk2170 chunk2171

theorem size2170_2172 : tree2170_2172.count = 1024 := countPair chunk2170 chunk2171 512 512 size2170_2171 size2171_2172

theorem size2172_2173 : chunk2172.count = 512 := rfl

theorem size2173_2174 : chunk2173.count = 512 := rfl

theorem size2174_2175 : chunk2174.count = 512 := rfl

def tree2173_2175 : PackedTree := .join chunk2173 chunk2174

theorem size2173_2175 : tree2173_2175.count = 1024 := countPair chunk2173 chunk2174 512 512 size2173_2174 size2174_2175

def tree2172_2175 : PackedTree := .join chunk2172 tree2173_2175

theorem size2172_2175 : tree2172_2175.count = 1536 := countPair chunk2172 tree2173_2175 512 1024 size2172_2173 size2173_2175

def tree2170_2175 : PackedTree := .join tree2170_2172 tree2172_2175

theorem size2170_2175 : tree2170_2175.count = 2560 := countPair tree2170_2172 tree2172_2175 1024 1536 size2170_2172 size2172_2175

theorem size2175_2176 : chunk2175.count = 512 := rfl

theorem size2176_2177 : chunk2176.count = 512 := rfl

theorem size2177_2178 : chunk2177.count = 512 := rfl

def tree2176_2178 : PackedTree := .join chunk2176 chunk2177

theorem size2176_2178 : tree2176_2178.count = 1024 := countPair chunk2176 chunk2177 512 512 size2176_2177 size2177_2178

def tree2175_2178 : PackedTree := .join chunk2175 tree2176_2178

theorem size2175_2178 : tree2175_2178.count = 1536 := countPair chunk2175 tree2176_2178 512 1024 size2175_2176 size2176_2178

theorem size2178_2179 : chunk2178.count = 512 := rfl

theorem size2179_2180 : chunk2179.count = 512 := rfl

theorem size2180_2181 : chunk2180.count = 512 := rfl

def tree2179_2181 : PackedTree := .join chunk2179 chunk2180

theorem size2179_2181 : tree2179_2181.count = 1024 := countPair chunk2179 chunk2180 512 512 size2179_2180 size2180_2181

def tree2178_2181 : PackedTree := .join chunk2178 tree2179_2181

theorem size2178_2181 : tree2178_2181.count = 1536 := countPair chunk2178 tree2179_2181 512 1024 size2178_2179 size2179_2181

def tree2175_2181 : PackedTree := .join tree2175_2178 tree2178_2181

theorem size2175_2181 : tree2175_2181.count = 3072 := countPair tree2175_2178 tree2178_2181 1536 1536 size2175_2178 size2178_2181

def tree2170_2181 : PackedTree := .join tree2170_2175 tree2175_2181

theorem size2170_2181 : tree2170_2181.count = 5632 := countPair tree2170_2175 tree2175_2181 2560 3072 size2170_2175 size2175_2181

def tree2159_2181 : PackedTree := .join tree2159_2170 tree2170_2181

theorem size2159_2181 : tree2159_2181.count = 11264 := countPair tree2159_2170 tree2170_2181 5632 5632 size2159_2170 size2170_2181

def tree2138_2181 : PackedTree := .join tree2138_2159 tree2159_2181

theorem size2138_2181 : tree2138_2181.count = 22016 := countPair tree2138_2159 tree2159_2181 10752 11264 size2138_2159 size2159_2181

def tree2095_2181 : PackedTree := .join tree2095_2138 tree2138_2181

theorem size2095_2181 : tree2095_2181.count = 44032 := countPair tree2095_2138 tree2138_2181 22016 22016 size2095_2138 size2138_2181

theorem size2181_2182 : chunk2181.count = 512 := rfl

theorem size2182_2183 : chunk2182.count = 512 := rfl

def tree2181_2183 : PackedTree := .join chunk2181 chunk2182

theorem size2181_2183 : tree2181_2183.count = 1024 := countPair chunk2181 chunk2182 512 512 size2181_2182 size2182_2183

theorem size2183_2184 : chunk2183.count = 512 := rfl

theorem size2184_2185 : chunk2184.count = 512 := rfl

theorem size2185_2186 : chunk2185.count = 512 := rfl

def tree2184_2186 : PackedTree := .join chunk2184 chunk2185

theorem size2184_2186 : tree2184_2186.count = 1024 := countPair chunk2184 chunk2185 512 512 size2184_2185 size2185_2186

def tree2183_2186 : PackedTree := .join chunk2183 tree2184_2186

theorem size2183_2186 : tree2183_2186.count = 1536 := countPair chunk2183 tree2184_2186 512 1024 size2183_2184 size2184_2186

def tree2181_2186 : PackedTree := .join tree2181_2183 tree2183_2186

theorem size2181_2186 : tree2181_2186.count = 2560 := countPair tree2181_2183 tree2183_2186 1024 1536 size2181_2183 size2183_2186

theorem size2186_2187 : chunk2186.count = 512 := rfl

theorem size2187_2188 : chunk2187.count = 512 := rfl

def tree2186_2188 : PackedTree := .join chunk2186 chunk2187

theorem size2186_2188 : tree2186_2188.count = 1024 := countPair chunk2186 chunk2187 512 512 size2186_2187 size2187_2188

theorem size2188_2189 : chunk2188.count = 512 := rfl

theorem size2189_2190 : chunk2189.count = 512 := rfl

theorem size2190_2191 : chunk2190.count = 512 := rfl

def tree2189_2191 : PackedTree := .join chunk2189 chunk2190

theorem size2189_2191 : tree2189_2191.count = 1024 := countPair chunk2189 chunk2190 512 512 size2189_2190 size2190_2191

def tree2188_2191 : PackedTree := .join chunk2188 tree2189_2191

theorem size2188_2191 : tree2188_2191.count = 1536 := countPair chunk2188 tree2189_2191 512 1024 size2188_2189 size2189_2191

def tree2186_2191 : PackedTree := .join tree2186_2188 tree2188_2191

theorem size2186_2191 : tree2186_2191.count = 2560 := countPair tree2186_2188 tree2188_2191 1024 1536 size2186_2188 size2188_2191

def tree2181_2191 : PackedTree := .join tree2181_2186 tree2186_2191

theorem size2181_2191 : tree2181_2191.count = 5120 := countPair tree2181_2186 tree2186_2191 2560 2560 size2181_2186 size2186_2191

theorem size2191_2192 : chunk2191.count = 512 := rfl

theorem size2192_2193 : chunk2192.count = 512 := rfl

def tree2191_2193 : PackedTree := .join chunk2191 chunk2192

theorem size2191_2193 : tree2191_2193.count = 1024 := countPair chunk2191 chunk2192 512 512 size2191_2192 size2192_2193

theorem size2193_2194 : chunk2193.count = 512 := rfl

theorem size2194_2195 : chunk2194.count = 512 := rfl

theorem size2195_2196 : chunk2195.count = 512 := rfl

def tree2194_2196 : PackedTree := .join chunk2194 chunk2195

theorem size2194_2196 : tree2194_2196.count = 1024 := countPair chunk2194 chunk2195 512 512 size2194_2195 size2195_2196

def tree2193_2196 : PackedTree := .join chunk2193 tree2194_2196

theorem size2193_2196 : tree2193_2196.count = 1536 := countPair chunk2193 tree2194_2196 512 1024 size2193_2194 size2194_2196

def tree2191_2196 : PackedTree := .join tree2191_2193 tree2193_2196

theorem size2191_2196 : tree2191_2196.count = 2560 := countPair tree2191_2193 tree2193_2196 1024 1536 size2191_2193 size2193_2196

theorem size2196_2197 : chunk2196.count = 512 := rfl

theorem size2197_2198 : chunk2197.count = 512 := rfl

theorem size2198_2199 : chunk2198.count = 512 := rfl

def tree2197_2199 : PackedTree := .join chunk2197 chunk2198

theorem size2197_2199 : tree2197_2199.count = 1024 := countPair chunk2197 chunk2198 512 512 size2197_2198 size2198_2199

def tree2196_2199 : PackedTree := .join chunk2196 tree2197_2199

theorem size2196_2199 : tree2196_2199.count = 1536 := countPair chunk2196 tree2197_2199 512 1024 size2196_2197 size2197_2199

theorem size2199_2200 : chunk2199.count = 512 := rfl

theorem size2200_2201 : chunk2200.count = 512 := rfl

theorem size2201_2202 : chunk2201.count = 512 := rfl

def tree2200_2202 : PackedTree := .join chunk2200 chunk2201

theorem size2200_2202 : tree2200_2202.count = 1024 := countPair chunk2200 chunk2201 512 512 size2200_2201 size2201_2202

def tree2199_2202 : PackedTree := .join chunk2199 tree2200_2202

theorem size2199_2202 : tree2199_2202.count = 1536 := countPair chunk2199 tree2200_2202 512 1024 size2199_2200 size2200_2202

def tree2196_2202 : PackedTree := .join tree2196_2199 tree2199_2202

theorem size2196_2202 : tree2196_2202.count = 3072 := countPair tree2196_2199 tree2199_2202 1536 1536 size2196_2199 size2199_2202

def tree2191_2202 : PackedTree := .join tree2191_2196 tree2196_2202

theorem size2191_2202 : tree2191_2202.count = 5632 := countPair tree2191_2196 tree2196_2202 2560 3072 size2191_2196 size2196_2202

def tree2181_2202 : PackedTree := .join tree2181_2191 tree2191_2202

theorem size2181_2202 : tree2181_2202.count = 10752 := countPair tree2181_2191 tree2191_2202 5120 5632 size2181_2191 size2191_2202

theorem size2202_2203 : chunk2202.count = 512 := rfl

theorem size2203_2204 : chunk2203.count = 512 := rfl

def tree2202_2204 : PackedTree := .join chunk2202 chunk2203

theorem size2202_2204 : tree2202_2204.count = 1024 := countPair chunk2202 chunk2203 512 512 size2202_2203 size2203_2204

theorem size2204_2205 : chunk2204.count = 512 := rfl

theorem size2205_2206 : chunk2205.count = 512 := rfl

theorem size2206_2207 : chunk2206.count = 512 := rfl

def tree2205_2207 : PackedTree := .join chunk2205 chunk2206

theorem size2205_2207 : tree2205_2207.count = 1024 := countPair chunk2205 chunk2206 512 512 size2205_2206 size2206_2207

def tree2204_2207 : PackedTree := .join chunk2204 tree2205_2207

theorem size2204_2207 : tree2204_2207.count = 1536 := countPair chunk2204 tree2205_2207 512 1024 size2204_2205 size2205_2207

def tree2202_2207 : PackedTree := .join tree2202_2204 tree2204_2207

theorem size2202_2207 : tree2202_2207.count = 2560 := countPair tree2202_2204 tree2204_2207 1024 1536 size2202_2204 size2204_2207

theorem size2207_2208 : chunk2207.count = 512 := rfl

theorem size2208_2209 : chunk2208.count = 512 := rfl

theorem size2209_2210 : chunk2209.count = 512 := rfl

def tree2208_2210 : PackedTree := .join chunk2208 chunk2209

theorem size2208_2210 : tree2208_2210.count = 1024 := countPair chunk2208 chunk2209 512 512 size2208_2209 size2209_2210

def tree2207_2210 : PackedTree := .join chunk2207 tree2208_2210

theorem size2207_2210 : tree2207_2210.count = 1536 := countPair chunk2207 tree2208_2210 512 1024 size2207_2208 size2208_2210

theorem size2210_2211 : chunk2210.count = 512 := rfl

theorem size2211_2212 : chunk2211.count = 512 := rfl

theorem size2212_2213 : chunk2212.count = 512 := rfl

def tree2211_2213 : PackedTree := .join chunk2211 chunk2212

theorem size2211_2213 : tree2211_2213.count = 1024 := countPair chunk2211 chunk2212 512 512 size2211_2212 size2212_2213

def tree2210_2213 : PackedTree := .join chunk2210 tree2211_2213

theorem size2210_2213 : tree2210_2213.count = 1536 := countPair chunk2210 tree2211_2213 512 1024 size2210_2211 size2211_2213

def tree2207_2213 : PackedTree := .join tree2207_2210 tree2210_2213

theorem size2207_2213 : tree2207_2213.count = 3072 := countPair tree2207_2210 tree2210_2213 1536 1536 size2207_2210 size2210_2213

def tree2202_2213 : PackedTree := .join tree2202_2207 tree2207_2213

theorem size2202_2213 : tree2202_2213.count = 5632 := countPair tree2202_2207 tree2207_2213 2560 3072 size2202_2207 size2207_2213

theorem size2213_2214 : chunk2213.count = 512 := rfl

theorem size2214_2215 : chunk2214.count = 512 := rfl

def tree2213_2215 : PackedTree := .join chunk2213 chunk2214

theorem size2213_2215 : tree2213_2215.count = 1024 := countPair chunk2213 chunk2214 512 512 size2213_2214 size2214_2215

theorem size2215_2216 : chunk2215.count = 512 := rfl

theorem size2216_2217 : chunk2216.count = 512 := rfl

theorem size2217_2218 : chunk2217.count = 512 := rfl

def tree2216_2218 : PackedTree := .join chunk2216 chunk2217

theorem size2216_2218 : tree2216_2218.count = 1024 := countPair chunk2216 chunk2217 512 512 size2216_2217 size2217_2218

def tree2215_2218 : PackedTree := .join chunk2215 tree2216_2218

theorem size2215_2218 : tree2215_2218.count = 1536 := countPair chunk2215 tree2216_2218 512 1024 size2215_2216 size2216_2218

def tree2213_2218 : PackedTree := .join tree2213_2215 tree2215_2218

theorem size2213_2218 : tree2213_2218.count = 2560 := countPair tree2213_2215 tree2215_2218 1024 1536 size2213_2215 size2215_2218

theorem size2218_2219 : chunk2218.count = 512 := rfl

theorem size2219_2220 : chunk2219.count = 512 := rfl

theorem size2220_2221 : chunk2220.count = 512 := rfl

def tree2219_2221 : PackedTree := .join chunk2219 chunk2220

theorem size2219_2221 : tree2219_2221.count = 1024 := countPair chunk2219 chunk2220 512 512 size2219_2220 size2220_2221

def tree2218_2221 : PackedTree := .join chunk2218 tree2219_2221

theorem size2218_2221 : tree2218_2221.count = 1536 := countPair chunk2218 tree2219_2221 512 1024 size2218_2219 size2219_2221

theorem size2221_2222 : chunk2221.count = 512 := rfl

theorem size2222_2223 : chunk2222.count = 512 := rfl

theorem size2223_2224 : chunk2223.count = 512 := rfl

def tree2222_2224 : PackedTree := .join chunk2222 chunk2223

theorem size2222_2224 : tree2222_2224.count = 1024 := countPair chunk2222 chunk2223 512 512 size2222_2223 size2223_2224

def tree2221_2224 : PackedTree := .join chunk2221 tree2222_2224

theorem size2221_2224 : tree2221_2224.count = 1536 := countPair chunk2221 tree2222_2224 512 1024 size2221_2222 size2222_2224

def tree2218_2224 : PackedTree := .join tree2218_2221 tree2221_2224

theorem size2218_2224 : tree2218_2224.count = 3072 := countPair tree2218_2221 tree2221_2224 1536 1536 size2218_2221 size2221_2224

def tree2213_2224 : PackedTree := .join tree2213_2218 tree2218_2224

theorem size2213_2224 : tree2213_2224.count = 5632 := countPair tree2213_2218 tree2218_2224 2560 3072 size2213_2218 size2218_2224

def tree2202_2224 : PackedTree := .join tree2202_2213 tree2213_2224

theorem size2202_2224 : tree2202_2224.count = 11264 := countPair tree2202_2213 tree2213_2224 5632 5632 size2202_2213 size2213_2224

def tree2181_2224 : PackedTree := .join tree2181_2202 tree2202_2224

theorem size2181_2224 : tree2181_2224.count = 22016 := countPair tree2181_2202 tree2202_2224 10752 11264 size2181_2202 size2202_2224

theorem size2224_2225 : chunk2224.count = 512 := rfl

theorem size2225_2226 : chunk2225.count = 512 := rfl

def tree2224_2226 : PackedTree := .join chunk2224 chunk2225

theorem size2224_2226 : tree2224_2226.count = 1024 := countPair chunk2224 chunk2225 512 512 size2224_2225 size2225_2226

theorem size2226_2227 : chunk2226.count = 512 := rfl

theorem size2227_2228 : chunk2227.count = 512 := rfl

theorem size2228_2229 : chunk2228.count = 512 := rfl

def tree2227_2229 : PackedTree := .join chunk2227 chunk2228

theorem size2227_2229 : tree2227_2229.count = 1024 := countPair chunk2227 chunk2228 512 512 size2227_2228 size2228_2229

def tree2226_2229 : PackedTree := .join chunk2226 tree2227_2229

theorem size2226_2229 : tree2226_2229.count = 1536 := countPair chunk2226 tree2227_2229 512 1024 size2226_2227 size2227_2229

def tree2224_2229 : PackedTree := .join tree2224_2226 tree2226_2229

theorem size2224_2229 : tree2224_2229.count = 2560 := countPair tree2224_2226 tree2226_2229 1024 1536 size2224_2226 size2226_2229

theorem size2229_2230 : chunk2229.count = 512 := rfl

theorem size2230_2231 : chunk2230.count = 512 := rfl

theorem size2231_2232 : chunk2231.count = 512 := rfl

def tree2230_2232 : PackedTree := .join chunk2230 chunk2231

theorem size2230_2232 : tree2230_2232.count = 1024 := countPair chunk2230 chunk2231 512 512 size2230_2231 size2231_2232

def tree2229_2232 : PackedTree := .join chunk2229 tree2230_2232

theorem size2229_2232 : tree2229_2232.count = 1536 := countPair chunk2229 tree2230_2232 512 1024 size2229_2230 size2230_2232

theorem size2232_2233 : chunk2232.count = 512 := rfl

theorem size2233_2234 : chunk2233.count = 512 := rfl

theorem size2234_2235 : chunk2234.count = 512 := rfl

def tree2233_2235 : PackedTree := .join chunk2233 chunk2234

theorem size2233_2235 : tree2233_2235.count = 1024 := countPair chunk2233 chunk2234 512 512 size2233_2234 size2234_2235

def tree2232_2235 : PackedTree := .join chunk2232 tree2233_2235

theorem size2232_2235 : tree2232_2235.count = 1536 := countPair chunk2232 tree2233_2235 512 1024 size2232_2233 size2233_2235

def tree2229_2235 : PackedTree := .join tree2229_2232 tree2232_2235

theorem size2229_2235 : tree2229_2235.count = 3072 := countPair tree2229_2232 tree2232_2235 1536 1536 size2229_2232 size2232_2235

def tree2224_2235 : PackedTree := .join tree2224_2229 tree2229_2235

theorem size2224_2235 : tree2224_2235.count = 5632 := countPair tree2224_2229 tree2229_2235 2560 3072 size2224_2229 size2229_2235

theorem size2235_2236 : chunk2235.count = 512 := rfl

theorem size2236_2237 : chunk2236.count = 512 := rfl

def tree2235_2237 : PackedTree := .join chunk2235 chunk2236

theorem size2235_2237 : tree2235_2237.count = 1024 := countPair chunk2235 chunk2236 512 512 size2235_2236 size2236_2237

theorem size2237_2238 : chunk2237.count = 512 := rfl

theorem size2238_2239 : chunk2238.count = 512 := rfl

theorem size2239_2240 : chunk2239.count = 512 := rfl

def tree2238_2240 : PackedTree := .join chunk2238 chunk2239

theorem size2238_2240 : tree2238_2240.count = 1024 := countPair chunk2238 chunk2239 512 512 size2238_2239 size2239_2240

def tree2237_2240 : PackedTree := .join chunk2237 tree2238_2240

theorem size2237_2240 : tree2237_2240.count = 1536 := countPair chunk2237 tree2238_2240 512 1024 size2237_2238 size2238_2240

def tree2235_2240 : PackedTree := .join tree2235_2237 tree2237_2240

theorem size2235_2240 : tree2235_2240.count = 2560 := countPair tree2235_2237 tree2237_2240 1024 1536 size2235_2237 size2237_2240

theorem size2240_2241 : chunk2240.count = 512 := rfl

theorem size2241_2242 : chunk2241.count = 512 := rfl

theorem size2242_2243 : chunk2242.count = 512 := rfl

def tree2241_2243 : PackedTree := .join chunk2241 chunk2242

theorem size2241_2243 : tree2241_2243.count = 1024 := countPair chunk2241 chunk2242 512 512 size2241_2242 size2242_2243

def tree2240_2243 : PackedTree := .join chunk2240 tree2241_2243

theorem size2240_2243 : tree2240_2243.count = 1536 := countPair chunk2240 tree2241_2243 512 1024 size2240_2241 size2241_2243

theorem size2243_2244 : chunk2243.count = 512 := rfl

theorem size2244_2245 : chunk2244.count = 512 := rfl

theorem size2245_2246 : chunk2245.count = 512 := rfl

def tree2244_2246 : PackedTree := .join chunk2244 chunk2245

theorem size2244_2246 : tree2244_2246.count = 1024 := countPair chunk2244 chunk2245 512 512 size2244_2245 size2245_2246

def tree2243_2246 : PackedTree := .join chunk2243 tree2244_2246

theorem size2243_2246 : tree2243_2246.count = 1536 := countPair chunk2243 tree2244_2246 512 1024 size2243_2244 size2244_2246

def tree2240_2246 : PackedTree := .join tree2240_2243 tree2243_2246

theorem size2240_2246 : tree2240_2246.count = 3072 := countPair tree2240_2243 tree2243_2246 1536 1536 size2240_2243 size2243_2246

def tree2235_2246 : PackedTree := .join tree2235_2240 tree2240_2246

theorem size2235_2246 : tree2235_2246.count = 5632 := countPair tree2235_2240 tree2240_2246 2560 3072 size2235_2240 size2240_2246

def tree2224_2246 : PackedTree := .join tree2224_2235 tree2235_2246

theorem size2224_2246 : tree2224_2246.count = 11264 := countPair tree2224_2235 tree2235_2246 5632 5632 size2224_2235 size2235_2246

theorem size2246_2247 : chunk2246.count = 512 := rfl

theorem size2247_2248 : chunk2247.count = 512 := rfl

def tree2246_2248 : PackedTree := .join chunk2246 chunk2247

theorem size2246_2248 : tree2246_2248.count = 1024 := countPair chunk2246 chunk2247 512 512 size2246_2247 size2247_2248

theorem size2248_2249 : chunk2248.count = 512 := rfl

theorem size2249_2250 : chunk2249.count = 512 := rfl

theorem size2250_2251 : chunk2250.count = 512 := rfl

def tree2249_2251 : PackedTree := .join chunk2249 chunk2250

theorem size2249_2251 : tree2249_2251.count = 1024 := countPair chunk2249 chunk2250 512 512 size2249_2250 size2250_2251

def tree2248_2251 : PackedTree := .join chunk2248 tree2249_2251

theorem size2248_2251 : tree2248_2251.count = 1536 := countPair chunk2248 tree2249_2251 512 1024 size2248_2249 size2249_2251

def tree2246_2251 : PackedTree := .join tree2246_2248 tree2248_2251

theorem size2246_2251 : tree2246_2251.count = 2560 := countPair tree2246_2248 tree2248_2251 1024 1536 size2246_2248 size2248_2251

theorem size2251_2252 : chunk2251.count = 512 := rfl

theorem size2252_2253 : chunk2252.count = 512 := rfl

theorem size2253_2254 : chunk2253.count = 512 := rfl

def tree2252_2254 : PackedTree := .join chunk2252 chunk2253

theorem size2252_2254 : tree2252_2254.count = 1024 := countPair chunk2252 chunk2253 512 512 size2252_2253 size2253_2254

def tree2251_2254 : PackedTree := .join chunk2251 tree2252_2254

theorem size2251_2254 : tree2251_2254.count = 1536 := countPair chunk2251 tree2252_2254 512 1024 size2251_2252 size2252_2254

theorem size2254_2255 : chunk2254.count = 512 := rfl

theorem size2255_2256 : chunk2255.count = 512 := rfl

theorem size2256_2257 : chunk2256.count = 512 := rfl

def tree2255_2257 : PackedTree := .join chunk2255 chunk2256

theorem size2255_2257 : tree2255_2257.count = 1024 := countPair chunk2255 chunk2256 512 512 size2255_2256 size2256_2257

def tree2254_2257 : PackedTree := .join chunk2254 tree2255_2257

theorem size2254_2257 : tree2254_2257.count = 1536 := countPair chunk2254 tree2255_2257 512 1024 size2254_2255 size2255_2257

def tree2251_2257 : PackedTree := .join tree2251_2254 tree2254_2257

theorem size2251_2257 : tree2251_2257.count = 3072 := countPair tree2251_2254 tree2254_2257 1536 1536 size2251_2254 size2254_2257

def tree2246_2257 : PackedTree := .join tree2246_2251 tree2251_2257

theorem size2246_2257 : tree2246_2257.count = 5632 := countPair tree2246_2251 tree2251_2257 2560 3072 size2246_2251 size2251_2257

theorem size2257_2258 : chunk2257.count = 512 := rfl

theorem size2258_2259 : chunk2258.count = 512 := rfl

def tree2257_2259 : PackedTree := .join chunk2257 chunk2258

theorem size2257_2259 : tree2257_2259.count = 1024 := countPair chunk2257 chunk2258 512 512 size2257_2258 size2258_2259

theorem size2259_2260 : chunk2259.count = 512 := rfl

theorem size2260_2261 : chunk2260.count = 512 := rfl

theorem size2261_2262 : chunk2261.count = 512 := rfl

def tree2260_2262 : PackedTree := .join chunk2260 chunk2261

theorem size2260_2262 : tree2260_2262.count = 1024 := countPair chunk2260 chunk2261 512 512 size2260_2261 size2261_2262

def tree2259_2262 : PackedTree := .join chunk2259 tree2260_2262

theorem size2259_2262 : tree2259_2262.count = 1536 := countPair chunk2259 tree2260_2262 512 1024 size2259_2260 size2260_2262

def tree2257_2262 : PackedTree := .join tree2257_2259 tree2259_2262

theorem size2257_2262 : tree2257_2262.count = 2560 := countPair tree2257_2259 tree2259_2262 1024 1536 size2257_2259 size2259_2262

theorem size2262_2263 : chunk2262.count = 512 := rfl

theorem size2263_2264 : chunk2263.count = 512 := rfl

theorem size2264_2265 : chunk2264.count = 512 := rfl

def tree2263_2265 : PackedTree := .join chunk2263 chunk2264

theorem size2263_2265 : tree2263_2265.count = 1024 := countPair chunk2263 chunk2264 512 512 size2263_2264 size2264_2265

def tree2262_2265 : PackedTree := .join chunk2262 tree2263_2265

theorem size2262_2265 : tree2262_2265.count = 1536 := countPair chunk2262 tree2263_2265 512 1024 size2262_2263 size2263_2265

theorem size2265_2266 : chunk2265.count = 512 := rfl

theorem size2266_2267 : chunk2266.count = 512 := rfl

theorem size2267_2268 : chunk2267.count = 512 := rfl

def tree2266_2268 : PackedTree := .join chunk2266 chunk2267

theorem size2266_2268 : tree2266_2268.count = 1024 := countPair chunk2266 chunk2267 512 512 size2266_2267 size2267_2268

def tree2265_2268 : PackedTree := .join chunk2265 tree2266_2268

theorem size2265_2268 : tree2265_2268.count = 1536 := countPair chunk2265 tree2266_2268 512 1024 size2265_2266 size2266_2268

def tree2262_2268 : PackedTree := .join tree2262_2265 tree2265_2268

theorem size2262_2268 : tree2262_2268.count = 3072 := countPair tree2262_2265 tree2265_2268 1536 1536 size2262_2265 size2265_2268

def tree2257_2268 : PackedTree := .join tree2257_2262 tree2262_2268

theorem size2257_2268 : tree2257_2268.count = 5632 := countPair tree2257_2262 tree2262_2268 2560 3072 size2257_2262 size2262_2268

def tree2246_2268 : PackedTree := .join tree2246_2257 tree2257_2268

theorem size2246_2268 : tree2246_2268.count = 11264 := countPair tree2246_2257 tree2257_2268 5632 5632 size2246_2257 size2257_2268

def tree2224_2268 : PackedTree := .join tree2224_2246 tree2246_2268

theorem size2224_2268 : tree2224_2268.count = 22528 := countPair tree2224_2246 tree2246_2268 11264 11264 size2224_2246 size2246_2268

def tree2181_2268 : PackedTree := .join tree2181_2224 tree2224_2268

theorem size2181_2268 : tree2181_2268.count = 44544 := countPair tree2181_2224 tree2224_2268 22016 22528 size2181_2224 size2224_2268

def tree2095_2268 : PackedTree := .join tree2095_2181 tree2181_2268

theorem size2095_2268 : tree2095_2268.count = 88576 := countPair tree2095_2181 tree2181_2268 44032 44544 size2095_2181 size2181_2268

theorem size2268_2269 : chunk2268.count = 512 := rfl

theorem size2269_2270 : chunk2269.count = 512 := rfl

def tree2268_2270 : PackedTree := .join chunk2268 chunk2269

theorem size2268_2270 : tree2268_2270.count = 1024 := countPair chunk2268 chunk2269 512 512 size2268_2269 size2269_2270

theorem size2270_2271 : chunk2270.count = 512 := rfl

theorem size2271_2272 : chunk2271.count = 512 := rfl

theorem size2272_2273 : chunk2272.count = 512 := rfl

def tree2271_2273 : PackedTree := .join chunk2271 chunk2272

theorem size2271_2273 : tree2271_2273.count = 1024 := countPair chunk2271 chunk2272 512 512 size2271_2272 size2272_2273

def tree2270_2273 : PackedTree := .join chunk2270 tree2271_2273

theorem size2270_2273 : tree2270_2273.count = 1536 := countPair chunk2270 tree2271_2273 512 1024 size2270_2271 size2271_2273

def tree2268_2273 : PackedTree := .join tree2268_2270 tree2270_2273

theorem size2268_2273 : tree2268_2273.count = 2560 := countPair tree2268_2270 tree2270_2273 1024 1536 size2268_2270 size2270_2273

theorem size2273_2274 : chunk2273.count = 512 := rfl

theorem size2274_2275 : chunk2274.count = 512 := rfl

def tree2273_2275 : PackedTree := .join chunk2273 chunk2274

theorem size2273_2275 : tree2273_2275.count = 1024 := countPair chunk2273 chunk2274 512 512 size2273_2274 size2274_2275

theorem size2275_2276 : chunk2275.count = 512 := rfl

theorem size2276_2277 : chunk2276.count = 512 := rfl

theorem size2277_2278 : chunk2277.count = 512 := rfl

def tree2276_2278 : PackedTree := .join chunk2276 chunk2277

theorem size2276_2278 : tree2276_2278.count = 1024 := countPair chunk2276 chunk2277 512 512 size2276_2277 size2277_2278

def tree2275_2278 : PackedTree := .join chunk2275 tree2276_2278

theorem size2275_2278 : tree2275_2278.count = 1536 := countPair chunk2275 tree2276_2278 512 1024 size2275_2276 size2276_2278

def tree2273_2278 : PackedTree := .join tree2273_2275 tree2275_2278

theorem size2273_2278 : tree2273_2278.count = 2560 := countPair tree2273_2275 tree2275_2278 1024 1536 size2273_2275 size2275_2278

def tree2268_2278 : PackedTree := .join tree2268_2273 tree2273_2278

theorem size2268_2278 : tree2268_2278.count = 5120 := countPair tree2268_2273 tree2273_2278 2560 2560 size2268_2273 size2273_2278

theorem size2278_2279 : chunk2278.count = 512 := rfl

theorem size2279_2280 : chunk2279.count = 512 := rfl

def tree2278_2280 : PackedTree := .join chunk2278 chunk2279

theorem size2278_2280 : tree2278_2280.count = 1024 := countPair chunk2278 chunk2279 512 512 size2278_2279 size2279_2280

theorem size2280_2281 : chunk2280.count = 512 := rfl

theorem size2281_2282 : chunk2281.count = 512 := rfl

theorem size2282_2283 : chunk2282.count = 512 := rfl

def tree2281_2283 : PackedTree := .join chunk2281 chunk2282

theorem size2281_2283 : tree2281_2283.count = 1024 := countPair chunk2281 chunk2282 512 512 size2281_2282 size2282_2283

def tree2280_2283 : PackedTree := .join chunk2280 tree2281_2283

theorem size2280_2283 : tree2280_2283.count = 1536 := countPair chunk2280 tree2281_2283 512 1024 size2280_2281 size2281_2283

def tree2278_2283 : PackedTree := .join tree2278_2280 tree2280_2283

theorem size2278_2283 : tree2278_2283.count = 2560 := countPair tree2278_2280 tree2280_2283 1024 1536 size2278_2280 size2280_2283

theorem size2283_2284 : chunk2283.count = 512 := rfl

theorem size2284_2285 : chunk2284.count = 512 := rfl

theorem size2285_2286 : chunk2285.count = 512 := rfl

def tree2284_2286 : PackedTree := .join chunk2284 chunk2285

theorem size2284_2286 : tree2284_2286.count = 1024 := countPair chunk2284 chunk2285 512 512 size2284_2285 size2285_2286

def tree2283_2286 : PackedTree := .join chunk2283 tree2284_2286

theorem size2283_2286 : tree2283_2286.count = 1536 := countPair chunk2283 tree2284_2286 512 1024 size2283_2284 size2284_2286

theorem size2286_2287 : chunk2286.count = 512 := rfl

theorem size2287_2288 : chunk2287.count = 512 := rfl

theorem size2288_2289 : chunk2288.count = 512 := rfl

def tree2287_2289 : PackedTree := .join chunk2287 chunk2288

theorem size2287_2289 : tree2287_2289.count = 1024 := countPair chunk2287 chunk2288 512 512 size2287_2288 size2288_2289

def tree2286_2289 : PackedTree := .join chunk2286 tree2287_2289

theorem size2286_2289 : tree2286_2289.count = 1536 := countPair chunk2286 tree2287_2289 512 1024 size2286_2287 size2287_2289

def tree2283_2289 : PackedTree := .join tree2283_2286 tree2286_2289

theorem size2283_2289 : tree2283_2289.count = 3072 := countPair tree2283_2286 tree2286_2289 1536 1536 size2283_2286 size2286_2289

def tree2278_2289 : PackedTree := .join tree2278_2283 tree2283_2289

theorem size2278_2289 : tree2278_2289.count = 5632 := countPair tree2278_2283 tree2283_2289 2560 3072 size2278_2283 size2283_2289

def tree2268_2289 : PackedTree := .join tree2268_2278 tree2278_2289

theorem size2268_2289 : tree2268_2289.count = 10752 := countPair tree2268_2278 tree2278_2289 5120 5632 size2268_2278 size2278_2289

theorem size2289_2290 : chunk2289.count = 512 := rfl

theorem size2290_2291 : chunk2290.count = 512 := rfl

def tree2289_2291 : PackedTree := .join chunk2289 chunk2290

theorem size2289_2291 : tree2289_2291.count = 1024 := countPair chunk2289 chunk2290 512 512 size2289_2290 size2290_2291

theorem size2291_2292 : chunk2291.count = 512 := rfl

theorem size2292_2293 : chunk2292.count = 512 := rfl

theorem size2293_2294 : chunk2293.count = 512 := rfl

def tree2292_2294 : PackedTree := .join chunk2292 chunk2293

theorem size2292_2294 : tree2292_2294.count = 1024 := countPair chunk2292 chunk2293 512 512 size2292_2293 size2293_2294

def tree2291_2294 : PackedTree := .join chunk2291 tree2292_2294

theorem size2291_2294 : tree2291_2294.count = 1536 := countPair chunk2291 tree2292_2294 512 1024 size2291_2292 size2292_2294

def tree2289_2294 : PackedTree := .join tree2289_2291 tree2291_2294

theorem size2289_2294 : tree2289_2294.count = 2560 := countPair tree2289_2291 tree2291_2294 1024 1536 size2289_2291 size2291_2294

theorem size2294_2295 : chunk2294.count = 512 := rfl

theorem size2295_2296 : chunk2295.count = 512 := rfl

theorem size2296_2297 : chunk2296.count = 512 := rfl

def tree2295_2297 : PackedTree := .join chunk2295 chunk2296

theorem size2295_2297 : tree2295_2297.count = 1024 := countPair chunk2295 chunk2296 512 512 size2295_2296 size2296_2297

def tree2294_2297 : PackedTree := .join chunk2294 tree2295_2297

theorem size2294_2297 : tree2294_2297.count = 1536 := countPair chunk2294 tree2295_2297 512 1024 size2294_2295 size2295_2297

theorem size2297_2298 : chunk2297.count = 512 := rfl

theorem size2298_2299 : chunk2298.count = 512 := rfl

theorem size2299_2300 : chunk2299.count = 512 := rfl

def tree2298_2300 : PackedTree := .join chunk2298 chunk2299

theorem size2298_2300 : tree2298_2300.count = 1024 := countPair chunk2298 chunk2299 512 512 size2298_2299 size2299_2300

def tree2297_2300 : PackedTree := .join chunk2297 tree2298_2300

theorem size2297_2300 : tree2297_2300.count = 1536 := countPair chunk2297 tree2298_2300 512 1024 size2297_2298 size2298_2300

def tree2294_2300 : PackedTree := .join tree2294_2297 tree2297_2300

theorem size2294_2300 : tree2294_2300.count = 3072 := countPair tree2294_2297 tree2297_2300 1536 1536 size2294_2297 size2297_2300

def tree2289_2300 : PackedTree := .join tree2289_2294 tree2294_2300

theorem size2289_2300 : tree2289_2300.count = 5632 := countPair tree2289_2294 tree2294_2300 2560 3072 size2289_2294 size2294_2300

theorem size2300_2301 : chunk2300.count = 512 := rfl

theorem size2301_2302 : chunk2301.count = 512 := rfl

def tree2300_2302 : PackedTree := .join chunk2300 chunk2301

theorem size2300_2302 : tree2300_2302.count = 1024 := countPair chunk2300 chunk2301 512 512 size2300_2301 size2301_2302

theorem size2302_2303 : chunk2302.count = 512 := rfl

theorem size2303_2304 : chunk2303.count = 512 := rfl

theorem size2304_2305 : chunk2304.count = 512 := rfl

def tree2303_2305 : PackedTree := .join chunk2303 chunk2304

theorem size2303_2305 : tree2303_2305.count = 1024 := countPair chunk2303 chunk2304 512 512 size2303_2304 size2304_2305

def tree2302_2305 : PackedTree := .join chunk2302 tree2303_2305

theorem size2302_2305 : tree2302_2305.count = 1536 := countPair chunk2302 tree2303_2305 512 1024 size2302_2303 size2303_2305

def tree2300_2305 : PackedTree := .join tree2300_2302 tree2302_2305

theorem size2300_2305 : tree2300_2305.count = 2560 := countPair tree2300_2302 tree2302_2305 1024 1536 size2300_2302 size2302_2305

theorem size2305_2306 : chunk2305.count = 512 := rfl

theorem size2306_2307 : chunk2306.count = 512 := rfl

theorem size2307_2308 : chunk2307.count = 512 := rfl

def tree2306_2308 : PackedTree := .join chunk2306 chunk2307

theorem size2306_2308 : tree2306_2308.count = 1024 := countPair chunk2306 chunk2307 512 512 size2306_2307 size2307_2308

def tree2305_2308 : PackedTree := .join chunk2305 tree2306_2308

theorem size2305_2308 : tree2305_2308.count = 1536 := countPair chunk2305 tree2306_2308 512 1024 size2305_2306 size2306_2308

theorem size2308_2309 : chunk2308.count = 512 := rfl

theorem size2309_2310 : chunk2309.count = 512 := rfl

theorem size2310_2311 : chunk2310.count = 512 := rfl

def tree2309_2311 : PackedTree := .join chunk2309 chunk2310

theorem size2309_2311 : tree2309_2311.count = 1024 := countPair chunk2309 chunk2310 512 512 size2309_2310 size2310_2311

def tree2308_2311 : PackedTree := .join chunk2308 tree2309_2311

theorem size2308_2311 : tree2308_2311.count = 1536 := countPair chunk2308 tree2309_2311 512 1024 size2308_2309 size2309_2311

def tree2305_2311 : PackedTree := .join tree2305_2308 tree2308_2311

theorem size2305_2311 : tree2305_2311.count = 3072 := countPair tree2305_2308 tree2308_2311 1536 1536 size2305_2308 size2308_2311

def tree2300_2311 : PackedTree := .join tree2300_2305 tree2305_2311

theorem size2300_2311 : tree2300_2311.count = 5632 := countPair tree2300_2305 tree2305_2311 2560 3072 size2300_2305 size2305_2311

def tree2289_2311 : PackedTree := .join tree2289_2300 tree2300_2311

theorem size2289_2311 : tree2289_2311.count = 11264 := countPair tree2289_2300 tree2300_2311 5632 5632 size2289_2300 size2300_2311

def tree2268_2311 : PackedTree := .join tree2268_2289 tree2289_2311

theorem size2268_2311 : tree2268_2311.count = 22016 := countPair tree2268_2289 tree2289_2311 10752 11264 size2268_2289 size2289_2311

theorem size2311_2312 : chunk2311.count = 512 := rfl

theorem size2312_2313 : chunk2312.count = 512 := rfl

def tree2311_2313 : PackedTree := .join chunk2311 chunk2312

theorem size2311_2313 : tree2311_2313.count = 1024 := countPair chunk2311 chunk2312 512 512 size2311_2312 size2312_2313

theorem size2313_2314 : chunk2313.count = 512 := rfl

theorem size2314_2315 : chunk2314.count = 512 := rfl

theorem size2315_2316 : chunk2315.count = 512 := rfl

def tree2314_2316 : PackedTree := .join chunk2314 chunk2315

theorem size2314_2316 : tree2314_2316.count = 1024 := countPair chunk2314 chunk2315 512 512 size2314_2315 size2315_2316

def tree2313_2316 : PackedTree := .join chunk2313 tree2314_2316

theorem size2313_2316 : tree2313_2316.count = 1536 := countPair chunk2313 tree2314_2316 512 1024 size2313_2314 size2314_2316

def tree2311_2316 : PackedTree := .join tree2311_2313 tree2313_2316

theorem size2311_2316 : tree2311_2316.count = 2560 := countPair tree2311_2313 tree2313_2316 1024 1536 size2311_2313 size2313_2316

theorem size2316_2317 : chunk2316.count = 512 := rfl

theorem size2317_2318 : chunk2317.count = 512 := rfl

theorem size2318_2319 : chunk2318.count = 512 := rfl

def tree2317_2319 : PackedTree := .join chunk2317 chunk2318

theorem size2317_2319 : tree2317_2319.count = 1024 := countPair chunk2317 chunk2318 512 512 size2317_2318 size2318_2319

def tree2316_2319 : PackedTree := .join chunk2316 tree2317_2319

theorem size2316_2319 : tree2316_2319.count = 1536 := countPair chunk2316 tree2317_2319 512 1024 size2316_2317 size2317_2319

theorem size2319_2320 : chunk2319.count = 512 := rfl

theorem size2320_2321 : chunk2320.count = 512 := rfl

theorem size2321_2322 : chunk2321.count = 512 := rfl

def tree2320_2322 : PackedTree := .join chunk2320 chunk2321

theorem size2320_2322 : tree2320_2322.count = 1024 := countPair chunk2320 chunk2321 512 512 size2320_2321 size2321_2322

def tree2319_2322 : PackedTree := .join chunk2319 tree2320_2322

theorem size2319_2322 : tree2319_2322.count = 1536 := countPair chunk2319 tree2320_2322 512 1024 size2319_2320 size2320_2322

def tree2316_2322 : PackedTree := .join tree2316_2319 tree2319_2322

theorem size2316_2322 : tree2316_2322.count = 3072 := countPair tree2316_2319 tree2319_2322 1536 1536 size2316_2319 size2319_2322

def tree2311_2322 : PackedTree := .join tree2311_2316 tree2316_2322

theorem size2311_2322 : tree2311_2322.count = 5632 := countPair tree2311_2316 tree2316_2322 2560 3072 size2311_2316 size2316_2322

theorem size2322_2323 : chunk2322.count = 512 := rfl

theorem size2323_2324 : chunk2323.count = 512 := rfl

def tree2322_2324 : PackedTree := .join chunk2322 chunk2323

theorem size2322_2324 : tree2322_2324.count = 1024 := countPair chunk2322 chunk2323 512 512 size2322_2323 size2323_2324

theorem size2324_2325 : chunk2324.count = 512 := rfl

theorem size2325_2326 : chunk2325.count = 512 := rfl

theorem size2326_2327 : chunk2326.count = 512 := rfl

def tree2325_2327 : PackedTree := .join chunk2325 chunk2326

theorem size2325_2327 : tree2325_2327.count = 1024 := countPair chunk2325 chunk2326 512 512 size2325_2326 size2326_2327

def tree2324_2327 : PackedTree := .join chunk2324 tree2325_2327

theorem size2324_2327 : tree2324_2327.count = 1536 := countPair chunk2324 tree2325_2327 512 1024 size2324_2325 size2325_2327

def tree2322_2327 : PackedTree := .join tree2322_2324 tree2324_2327

theorem size2322_2327 : tree2322_2327.count = 2560 := countPair tree2322_2324 tree2324_2327 1024 1536 size2322_2324 size2324_2327

theorem size2327_2328 : chunk2327.count = 512 := rfl

theorem size2328_2329 : chunk2328.count = 512 := rfl

theorem size2329_2330 : chunk2329.count = 512 := rfl

def tree2328_2330 : PackedTree := .join chunk2328 chunk2329

theorem size2328_2330 : tree2328_2330.count = 1024 := countPair chunk2328 chunk2329 512 512 size2328_2329 size2329_2330

def tree2327_2330 : PackedTree := .join chunk2327 tree2328_2330

theorem size2327_2330 : tree2327_2330.count = 1536 := countPair chunk2327 tree2328_2330 512 1024 size2327_2328 size2328_2330

theorem size2330_2331 : chunk2330.count = 512 := rfl

theorem size2331_2332 : chunk2331.count = 512 := rfl

theorem size2332_2333 : chunk2332.count = 512 := rfl

def tree2331_2333 : PackedTree := .join chunk2331 chunk2332

theorem size2331_2333 : tree2331_2333.count = 1024 := countPair chunk2331 chunk2332 512 512 size2331_2332 size2332_2333

def tree2330_2333 : PackedTree := .join chunk2330 tree2331_2333

theorem size2330_2333 : tree2330_2333.count = 1536 := countPair chunk2330 tree2331_2333 512 1024 size2330_2331 size2331_2333

def tree2327_2333 : PackedTree := .join tree2327_2330 tree2330_2333

theorem size2327_2333 : tree2327_2333.count = 3072 := countPair tree2327_2330 tree2330_2333 1536 1536 size2327_2330 size2330_2333

def tree2322_2333 : PackedTree := .join tree2322_2327 tree2327_2333

theorem size2322_2333 : tree2322_2333.count = 5632 := countPair tree2322_2327 tree2327_2333 2560 3072 size2322_2327 size2327_2333

def tree2311_2333 : PackedTree := .join tree2311_2322 tree2322_2333

theorem size2311_2333 : tree2311_2333.count = 11264 := countPair tree2311_2322 tree2322_2333 5632 5632 size2311_2322 size2322_2333

theorem size2333_2334 : chunk2333.count = 512 := rfl

theorem size2334_2335 : chunk2334.count = 512 := rfl

def tree2333_2335 : PackedTree := .join chunk2333 chunk2334

theorem size2333_2335 : tree2333_2335.count = 1024 := countPair chunk2333 chunk2334 512 512 size2333_2334 size2334_2335

theorem size2335_2336 : chunk2335.count = 512 := rfl

theorem size2336_2337 : chunk2336.count = 512 := rfl

theorem size2337_2338 : chunk2337.count = 512 := rfl

def tree2336_2338 : PackedTree := .join chunk2336 chunk2337

theorem size2336_2338 : tree2336_2338.count = 1024 := countPair chunk2336 chunk2337 512 512 size2336_2337 size2337_2338

def tree2335_2338 : PackedTree := .join chunk2335 tree2336_2338

theorem size2335_2338 : tree2335_2338.count = 1536 := countPair chunk2335 tree2336_2338 512 1024 size2335_2336 size2336_2338

def tree2333_2338 : PackedTree := .join tree2333_2335 tree2335_2338

theorem size2333_2338 : tree2333_2338.count = 2560 := countPair tree2333_2335 tree2335_2338 1024 1536 size2333_2335 size2335_2338

theorem size2338_2339 : chunk2338.count = 512 := rfl

theorem size2339_2340 : chunk2339.count = 512 := rfl

theorem size2340_2341 : chunk2340.count = 512 := rfl

def tree2339_2341 : PackedTree := .join chunk2339 chunk2340

theorem size2339_2341 : tree2339_2341.count = 1024 := countPair chunk2339 chunk2340 512 512 size2339_2340 size2340_2341

def tree2338_2341 : PackedTree := .join chunk2338 tree2339_2341

theorem size2338_2341 : tree2338_2341.count = 1536 := countPair chunk2338 tree2339_2341 512 1024 size2338_2339 size2339_2341

theorem size2341_2342 : chunk2341.count = 512 := rfl

theorem size2342_2343 : chunk2342.count = 512 := rfl

theorem size2343_2344 : chunk2343.count = 512 := rfl

def tree2342_2344 : PackedTree := .join chunk2342 chunk2343

theorem size2342_2344 : tree2342_2344.count = 1024 := countPair chunk2342 chunk2343 512 512 size2342_2343 size2343_2344

def tree2341_2344 : PackedTree := .join chunk2341 tree2342_2344

theorem size2341_2344 : tree2341_2344.count = 1536 := countPair chunk2341 tree2342_2344 512 1024 size2341_2342 size2342_2344

def tree2338_2344 : PackedTree := .join tree2338_2341 tree2341_2344

theorem size2338_2344 : tree2338_2344.count = 3072 := countPair tree2338_2341 tree2341_2344 1536 1536 size2338_2341 size2341_2344

def tree2333_2344 : PackedTree := .join tree2333_2338 tree2338_2344

theorem size2333_2344 : tree2333_2344.count = 5632 := countPair tree2333_2338 tree2338_2344 2560 3072 size2333_2338 size2338_2344

theorem size2344_2345 : chunk2344.count = 512 := rfl

theorem size2345_2346 : chunk2345.count = 512 := rfl

def tree2344_2346 : PackedTree := .join chunk2344 chunk2345

theorem size2344_2346 : tree2344_2346.count = 1024 := countPair chunk2344 chunk2345 512 512 size2344_2345 size2345_2346

theorem size2346_2347 : chunk2346.count = 512 := rfl

theorem size2347_2348 : chunk2347.count = 512 := rfl

theorem size2348_2349 : chunk2348.count = 512 := rfl

def tree2347_2349 : PackedTree := .join chunk2347 chunk2348

theorem size2347_2349 : tree2347_2349.count = 1024 := countPair chunk2347 chunk2348 512 512 size2347_2348 size2348_2349

def tree2346_2349 : PackedTree := .join chunk2346 tree2347_2349

theorem size2346_2349 : tree2346_2349.count = 1536 := countPair chunk2346 tree2347_2349 512 1024 size2346_2347 size2347_2349

def tree2344_2349 : PackedTree := .join tree2344_2346 tree2346_2349

theorem size2344_2349 : tree2344_2349.count = 2560 := countPair tree2344_2346 tree2346_2349 1024 1536 size2344_2346 size2346_2349

theorem size2349_2350 : chunk2349.count = 512 := rfl

theorem size2350_2351 : chunk2350.count = 512 := rfl

theorem size2351_2352 : chunk2351.count = 512 := rfl

def tree2350_2352 : PackedTree := .join chunk2350 chunk2351

theorem size2350_2352 : tree2350_2352.count = 1024 := countPair chunk2350 chunk2351 512 512 size2350_2351 size2351_2352

def tree2349_2352 : PackedTree := .join chunk2349 tree2350_2352

theorem size2349_2352 : tree2349_2352.count = 1536 := countPair chunk2349 tree2350_2352 512 1024 size2349_2350 size2350_2352

theorem size2352_2353 : chunk2352.count = 512 := rfl

theorem size2353_2354 : chunk2353.count = 512 := rfl

theorem size2354_2355 : chunk2354.count = 512 := rfl

def tree2353_2355 : PackedTree := .join chunk2353 chunk2354

theorem size2353_2355 : tree2353_2355.count = 1024 := countPair chunk2353 chunk2354 512 512 size2353_2354 size2354_2355

def tree2352_2355 : PackedTree := .join chunk2352 tree2353_2355

theorem size2352_2355 : tree2352_2355.count = 1536 := countPair chunk2352 tree2353_2355 512 1024 size2352_2353 size2353_2355

def tree2349_2355 : PackedTree := .join tree2349_2352 tree2352_2355

theorem size2349_2355 : tree2349_2355.count = 3072 := countPair tree2349_2352 tree2352_2355 1536 1536 size2349_2352 size2352_2355

def tree2344_2355 : PackedTree := .join tree2344_2349 tree2349_2355

theorem size2344_2355 : tree2344_2355.count = 5632 := countPair tree2344_2349 tree2349_2355 2560 3072 size2344_2349 size2349_2355

def tree2333_2355 : PackedTree := .join tree2333_2344 tree2344_2355

theorem size2333_2355 : tree2333_2355.count = 11264 := countPair tree2333_2344 tree2344_2355 5632 5632 size2333_2344 size2344_2355

def tree2311_2355 : PackedTree := .join tree2311_2333 tree2333_2355

theorem size2311_2355 : tree2311_2355.count = 22528 := countPair tree2311_2333 tree2333_2355 11264 11264 size2311_2333 size2333_2355

def tree2268_2355 : PackedTree := .join tree2268_2311 tree2311_2355

theorem size2268_2355 : tree2268_2355.count = 44544 := countPair tree2268_2311 tree2311_2355 22016 22528 size2268_2311 size2311_2355

theorem size2355_2356 : chunk2355.count = 512 := rfl

theorem size2356_2357 : chunk2356.count = 512 := rfl

def tree2355_2357 : PackedTree := .join chunk2355 chunk2356

theorem size2355_2357 : tree2355_2357.count = 1024 := countPair chunk2355 chunk2356 512 512 size2355_2356 size2356_2357

theorem size2357_2358 : chunk2357.count = 512 := rfl

theorem size2358_2359 : chunk2358.count = 512 := rfl

theorem size2359_2360 : chunk2359.count = 512 := rfl

def tree2358_2360 : PackedTree := .join chunk2358 chunk2359

theorem size2358_2360 : tree2358_2360.count = 1024 := countPair chunk2358 chunk2359 512 512 size2358_2359 size2359_2360

def tree2357_2360 : PackedTree := .join chunk2357 tree2358_2360

theorem size2357_2360 : tree2357_2360.count = 1536 := countPair chunk2357 tree2358_2360 512 1024 size2357_2358 size2358_2360

def tree2355_2360 : PackedTree := .join tree2355_2357 tree2357_2360

theorem size2355_2360 : tree2355_2360.count = 2560 := countPair tree2355_2357 tree2357_2360 1024 1536 size2355_2357 size2357_2360

theorem size2360_2361 : chunk2360.count = 512 := rfl

theorem size2361_2362 : chunk2361.count = 512 := rfl

def tree2360_2362 : PackedTree := .join chunk2360 chunk2361

theorem size2360_2362 : tree2360_2362.count = 1024 := countPair chunk2360 chunk2361 512 512 size2360_2361 size2361_2362

theorem size2362_2363 : chunk2362.count = 512 := rfl

theorem size2363_2364 : chunk2363.count = 512 := rfl

theorem size2364_2365 : chunk2364.count = 512 := rfl

def tree2363_2365 : PackedTree := .join chunk2363 chunk2364

theorem size2363_2365 : tree2363_2365.count = 1024 := countPair chunk2363 chunk2364 512 512 size2363_2364 size2364_2365

def tree2362_2365 : PackedTree := .join chunk2362 tree2363_2365

theorem size2362_2365 : tree2362_2365.count = 1536 := countPair chunk2362 tree2363_2365 512 1024 size2362_2363 size2363_2365

def tree2360_2365 : PackedTree := .join tree2360_2362 tree2362_2365

theorem size2360_2365 : tree2360_2365.count = 2560 := countPair tree2360_2362 tree2362_2365 1024 1536 size2360_2362 size2362_2365

def tree2355_2365 : PackedTree := .join tree2355_2360 tree2360_2365

theorem size2355_2365 : tree2355_2365.count = 5120 := countPair tree2355_2360 tree2360_2365 2560 2560 size2355_2360 size2360_2365

theorem size2365_2366 : chunk2365.count = 512 := rfl

theorem size2366_2367 : chunk2366.count = 512 := rfl

def tree2365_2367 : PackedTree := .join chunk2365 chunk2366

theorem size2365_2367 : tree2365_2367.count = 1024 := countPair chunk2365 chunk2366 512 512 size2365_2366 size2366_2367

theorem size2367_2368 : chunk2367.count = 512 := rfl

theorem size2368_2369 : chunk2368.count = 512 := rfl

theorem size2369_2370 : chunk2369.count = 512 := rfl

def tree2368_2370 : PackedTree := .join chunk2368 chunk2369

theorem size2368_2370 : tree2368_2370.count = 1024 := countPair chunk2368 chunk2369 512 512 size2368_2369 size2369_2370

def tree2367_2370 : PackedTree := .join chunk2367 tree2368_2370

theorem size2367_2370 : tree2367_2370.count = 1536 := countPair chunk2367 tree2368_2370 512 1024 size2367_2368 size2368_2370

def tree2365_2370 : PackedTree := .join tree2365_2367 tree2367_2370

theorem size2365_2370 : tree2365_2370.count = 2560 := countPair tree2365_2367 tree2367_2370 1024 1536 size2365_2367 size2367_2370

theorem size2370_2371 : chunk2370.count = 512 := rfl

theorem size2371_2372 : chunk2371.count = 512 := rfl

theorem size2372_2373 : chunk2372.count = 512 := rfl

def tree2371_2373 : PackedTree := .join chunk2371 chunk2372

theorem size2371_2373 : tree2371_2373.count = 1024 := countPair chunk2371 chunk2372 512 512 size2371_2372 size2372_2373

def tree2370_2373 : PackedTree := .join chunk2370 tree2371_2373

theorem size2370_2373 : tree2370_2373.count = 1536 := countPair chunk2370 tree2371_2373 512 1024 size2370_2371 size2371_2373

theorem size2373_2374 : chunk2373.count = 512 := rfl

theorem size2374_2375 : chunk2374.count = 512 := rfl

theorem size2375_2376 : chunk2375.count = 512 := rfl

def tree2374_2376 : PackedTree := .join chunk2374 chunk2375

theorem size2374_2376 : tree2374_2376.count = 1024 := countPair chunk2374 chunk2375 512 512 size2374_2375 size2375_2376

def tree2373_2376 : PackedTree := .join chunk2373 tree2374_2376

theorem size2373_2376 : tree2373_2376.count = 1536 := countPair chunk2373 tree2374_2376 512 1024 size2373_2374 size2374_2376

def tree2370_2376 : PackedTree := .join tree2370_2373 tree2373_2376

theorem size2370_2376 : tree2370_2376.count = 3072 := countPair tree2370_2373 tree2373_2376 1536 1536 size2370_2373 size2373_2376

def tree2365_2376 : PackedTree := .join tree2365_2370 tree2370_2376

theorem size2365_2376 : tree2365_2376.count = 5632 := countPair tree2365_2370 tree2370_2376 2560 3072 size2365_2370 size2370_2376

def tree2355_2376 : PackedTree := .join tree2355_2365 tree2365_2376

theorem size2355_2376 : tree2355_2376.count = 10752 := countPair tree2355_2365 tree2365_2376 5120 5632 size2355_2365 size2365_2376

theorem size2376_2377 : chunk2376.count = 512 := rfl

theorem size2377_2378 : chunk2377.count = 512 := rfl

def tree2376_2378 : PackedTree := .join chunk2376 chunk2377

theorem size2376_2378 : tree2376_2378.count = 1024 := countPair chunk2376 chunk2377 512 512 size2376_2377 size2377_2378

theorem size2378_2379 : chunk2378.count = 512 := rfl

theorem size2379_2380 : chunk2379.count = 512 := rfl

theorem size2380_2381 : chunk2380.count = 512 := rfl

def tree2379_2381 : PackedTree := .join chunk2379 chunk2380

theorem size2379_2381 : tree2379_2381.count = 1024 := countPair chunk2379 chunk2380 512 512 size2379_2380 size2380_2381

def tree2378_2381 : PackedTree := .join chunk2378 tree2379_2381

theorem size2378_2381 : tree2378_2381.count = 1536 := countPair chunk2378 tree2379_2381 512 1024 size2378_2379 size2379_2381

def tree2376_2381 : PackedTree := .join tree2376_2378 tree2378_2381

theorem size2376_2381 : tree2376_2381.count = 2560 := countPair tree2376_2378 tree2378_2381 1024 1536 size2376_2378 size2378_2381

theorem size2381_2382 : chunk2381.count = 512 := rfl

theorem size2382_2383 : chunk2382.count = 512 := rfl

theorem size2383_2384 : chunk2383.count = 512 := rfl

def tree2382_2384 : PackedTree := .join chunk2382 chunk2383

theorem size2382_2384 : tree2382_2384.count = 1024 := countPair chunk2382 chunk2383 512 512 size2382_2383 size2383_2384

def tree2381_2384 : PackedTree := .join chunk2381 tree2382_2384

theorem size2381_2384 : tree2381_2384.count = 1536 := countPair chunk2381 tree2382_2384 512 1024 size2381_2382 size2382_2384

theorem size2384_2385 : chunk2384.count = 512 := rfl

theorem size2385_2386 : chunk2385.count = 512 := rfl

theorem size2386_2387 : chunk2386.count = 512 := rfl

def tree2385_2387 : PackedTree := .join chunk2385 chunk2386

theorem size2385_2387 : tree2385_2387.count = 1024 := countPair chunk2385 chunk2386 512 512 size2385_2386 size2386_2387

def tree2384_2387 : PackedTree := .join chunk2384 tree2385_2387

theorem size2384_2387 : tree2384_2387.count = 1536 := countPair chunk2384 tree2385_2387 512 1024 size2384_2385 size2385_2387

def tree2381_2387 : PackedTree := .join tree2381_2384 tree2384_2387

theorem size2381_2387 : tree2381_2387.count = 3072 := countPair tree2381_2384 tree2384_2387 1536 1536 size2381_2384 size2384_2387

def tree2376_2387 : PackedTree := .join tree2376_2381 tree2381_2387

theorem size2376_2387 : tree2376_2387.count = 5632 := countPair tree2376_2381 tree2381_2387 2560 3072 size2376_2381 size2381_2387

theorem size2387_2388 : chunk2387.count = 512 := rfl

theorem size2388_2389 : chunk2388.count = 512 := rfl

def tree2387_2389 : PackedTree := .join chunk2387 chunk2388

theorem size2387_2389 : tree2387_2389.count = 1024 := countPair chunk2387 chunk2388 512 512 size2387_2388 size2388_2389

theorem size2389_2390 : chunk2389.count = 512 := rfl

theorem size2390_2391 : chunk2390.count = 512 := rfl

theorem size2391_2392 : chunk2391.count = 512 := rfl

def tree2390_2392 : PackedTree := .join chunk2390 chunk2391

theorem size2390_2392 : tree2390_2392.count = 1024 := countPair chunk2390 chunk2391 512 512 size2390_2391 size2391_2392

def tree2389_2392 : PackedTree := .join chunk2389 tree2390_2392

theorem size2389_2392 : tree2389_2392.count = 1536 := countPair chunk2389 tree2390_2392 512 1024 size2389_2390 size2390_2392

def tree2387_2392 : PackedTree := .join tree2387_2389 tree2389_2392

theorem size2387_2392 : tree2387_2392.count = 2560 := countPair tree2387_2389 tree2389_2392 1024 1536 size2387_2389 size2389_2392

theorem size2392_2393 : chunk2392.count = 512 := rfl

theorem size2393_2394 : chunk2393.count = 512 := rfl

theorem size2394_2395 : chunk2394.count = 512 := rfl

def tree2393_2395 : PackedTree := .join chunk2393 chunk2394

theorem size2393_2395 : tree2393_2395.count = 1024 := countPair chunk2393 chunk2394 512 512 size2393_2394 size2394_2395

def tree2392_2395 : PackedTree := .join chunk2392 tree2393_2395

theorem size2392_2395 : tree2392_2395.count = 1536 := countPair chunk2392 tree2393_2395 512 1024 size2392_2393 size2393_2395

theorem size2395_2396 : chunk2395.count = 512 := rfl

theorem size2396_2397 : chunk2396.count = 512 := rfl

theorem size2397_2398 : chunk2397.count = 512 := rfl

def tree2396_2398 : PackedTree := .join chunk2396 chunk2397

theorem size2396_2398 : tree2396_2398.count = 1024 := countPair chunk2396 chunk2397 512 512 size2396_2397 size2397_2398

def tree2395_2398 : PackedTree := .join chunk2395 tree2396_2398

theorem size2395_2398 : tree2395_2398.count = 1536 := countPair chunk2395 tree2396_2398 512 1024 size2395_2396 size2396_2398

def tree2392_2398 : PackedTree := .join tree2392_2395 tree2395_2398

theorem size2392_2398 : tree2392_2398.count = 3072 := countPair tree2392_2395 tree2395_2398 1536 1536 size2392_2395 size2395_2398

def tree2387_2398 : PackedTree := .join tree2387_2392 tree2392_2398

theorem size2387_2398 : tree2387_2398.count = 5632 := countPair tree2387_2392 tree2392_2398 2560 3072 size2387_2392 size2392_2398

def tree2376_2398 : PackedTree := .join tree2376_2387 tree2387_2398

theorem size2376_2398 : tree2376_2398.count = 11264 := countPair tree2376_2387 tree2387_2398 5632 5632 size2376_2387 size2387_2398

def tree2355_2398 : PackedTree := .join tree2355_2376 tree2376_2398

theorem size2355_2398 : tree2355_2398.count = 22016 := countPair tree2355_2376 tree2376_2398 10752 11264 size2355_2376 size2376_2398

theorem size2398_2399 : chunk2398.count = 512 := rfl

theorem size2399_2400 : chunk2399.count = 512 := rfl

def tree2398_2400 : PackedTree := .join chunk2398 chunk2399

theorem size2398_2400 : tree2398_2400.count = 1024 := countPair chunk2398 chunk2399 512 512 size2398_2399 size2399_2400

theorem size2400_2401 : chunk2400.count = 512 := rfl

theorem size2401_2402 : chunk2401.count = 512 := rfl

theorem size2402_2403 : chunk2402.count = 512 := rfl

def tree2401_2403 : PackedTree := .join chunk2401 chunk2402

theorem size2401_2403 : tree2401_2403.count = 1024 := countPair chunk2401 chunk2402 512 512 size2401_2402 size2402_2403

def tree2400_2403 : PackedTree := .join chunk2400 tree2401_2403

theorem size2400_2403 : tree2400_2403.count = 1536 := countPair chunk2400 tree2401_2403 512 1024 size2400_2401 size2401_2403

def tree2398_2403 : PackedTree := .join tree2398_2400 tree2400_2403

theorem size2398_2403 : tree2398_2403.count = 2560 := countPair tree2398_2400 tree2400_2403 1024 1536 size2398_2400 size2400_2403

theorem size2403_2404 : chunk2403.count = 512 := rfl

theorem size2404_2405 : chunk2404.count = 512 := rfl

theorem size2405_2406 : chunk2405.count = 512 := rfl

def tree2404_2406 : PackedTree := .join chunk2404 chunk2405

theorem size2404_2406 : tree2404_2406.count = 1024 := countPair chunk2404 chunk2405 512 512 size2404_2405 size2405_2406

def tree2403_2406 : PackedTree := .join chunk2403 tree2404_2406

theorem size2403_2406 : tree2403_2406.count = 1536 := countPair chunk2403 tree2404_2406 512 1024 size2403_2404 size2404_2406

theorem size2406_2407 : chunk2406.count = 512 := rfl

theorem size2407_2408 : chunk2407.count = 512 := rfl

theorem size2408_2409 : chunk2408.count = 512 := rfl

def tree2407_2409 : PackedTree := .join chunk2407 chunk2408

theorem size2407_2409 : tree2407_2409.count = 1024 := countPair chunk2407 chunk2408 512 512 size2407_2408 size2408_2409

def tree2406_2409 : PackedTree := .join chunk2406 tree2407_2409

theorem size2406_2409 : tree2406_2409.count = 1536 := countPair chunk2406 tree2407_2409 512 1024 size2406_2407 size2407_2409

def tree2403_2409 : PackedTree := .join tree2403_2406 tree2406_2409

theorem size2403_2409 : tree2403_2409.count = 3072 := countPair tree2403_2406 tree2406_2409 1536 1536 size2403_2406 size2406_2409

def tree2398_2409 : PackedTree := .join tree2398_2403 tree2403_2409

theorem size2398_2409 : tree2398_2409.count = 5632 := countPair tree2398_2403 tree2403_2409 2560 3072 size2398_2403 size2403_2409

theorem size2409_2410 : chunk2409.count = 512 := rfl

theorem size2410_2411 : chunk2410.count = 512 := rfl

def tree2409_2411 : PackedTree := .join chunk2409 chunk2410

theorem size2409_2411 : tree2409_2411.count = 1024 := countPair chunk2409 chunk2410 512 512 size2409_2410 size2410_2411

theorem size2411_2412 : chunk2411.count = 512 := rfl

theorem size2412_2413 : chunk2412.count = 512 := rfl

theorem size2413_2414 : chunk2413.count = 512 := rfl

def tree2412_2414 : PackedTree := .join chunk2412 chunk2413

theorem size2412_2414 : tree2412_2414.count = 1024 := countPair chunk2412 chunk2413 512 512 size2412_2413 size2413_2414

def tree2411_2414 : PackedTree := .join chunk2411 tree2412_2414

theorem size2411_2414 : tree2411_2414.count = 1536 := countPair chunk2411 tree2412_2414 512 1024 size2411_2412 size2412_2414

def tree2409_2414 : PackedTree := .join tree2409_2411 tree2411_2414

theorem size2409_2414 : tree2409_2414.count = 2560 := countPair tree2409_2411 tree2411_2414 1024 1536 size2409_2411 size2411_2414

theorem size2414_2415 : chunk2414.count = 512 := rfl

theorem size2415_2416 : chunk2415.count = 512 := rfl

theorem size2416_2417 : chunk2416.count = 512 := rfl

def tree2415_2417 : PackedTree := .join chunk2415 chunk2416

theorem size2415_2417 : tree2415_2417.count = 1024 := countPair chunk2415 chunk2416 512 512 size2415_2416 size2416_2417

def tree2414_2417 : PackedTree := .join chunk2414 tree2415_2417

theorem size2414_2417 : tree2414_2417.count = 1536 := countPair chunk2414 tree2415_2417 512 1024 size2414_2415 size2415_2417

theorem size2417_2418 : chunk2417.count = 512 := rfl

theorem size2418_2419 : chunk2418.count = 512 := rfl

theorem size2419_2420 : chunk2419.count = 512 := rfl

def tree2418_2420 : PackedTree := .join chunk2418 chunk2419

theorem size2418_2420 : tree2418_2420.count = 1024 := countPair chunk2418 chunk2419 512 512 size2418_2419 size2419_2420

def tree2417_2420 : PackedTree := .join chunk2417 tree2418_2420

theorem size2417_2420 : tree2417_2420.count = 1536 := countPair chunk2417 tree2418_2420 512 1024 size2417_2418 size2418_2420

def tree2414_2420 : PackedTree := .join tree2414_2417 tree2417_2420

theorem size2414_2420 : tree2414_2420.count = 3072 := countPair tree2414_2417 tree2417_2420 1536 1536 size2414_2417 size2417_2420

def tree2409_2420 : PackedTree := .join tree2409_2414 tree2414_2420

theorem size2409_2420 : tree2409_2420.count = 5632 := countPair tree2409_2414 tree2414_2420 2560 3072 size2409_2414 size2414_2420

def tree2398_2420 : PackedTree := .join tree2398_2409 tree2409_2420

theorem size2398_2420 : tree2398_2420.count = 11264 := countPair tree2398_2409 tree2409_2420 5632 5632 size2398_2409 size2409_2420

theorem size2420_2421 : chunk2420.count = 512 := rfl

theorem size2421_2422 : chunk2421.count = 512 := rfl

def tree2420_2422 : PackedTree := .join chunk2420 chunk2421

theorem size2420_2422 : tree2420_2422.count = 1024 := countPair chunk2420 chunk2421 512 512 size2420_2421 size2421_2422

theorem size2422_2423 : chunk2422.count = 512 := rfl

theorem size2423_2424 : chunk2423.count = 512 := rfl

theorem size2424_2425 : chunk2424.count = 512 := rfl

def tree2423_2425 : PackedTree := .join chunk2423 chunk2424

theorem size2423_2425 : tree2423_2425.count = 1024 := countPair chunk2423 chunk2424 512 512 size2423_2424 size2424_2425

def tree2422_2425 : PackedTree := .join chunk2422 tree2423_2425

theorem size2422_2425 : tree2422_2425.count = 1536 := countPair chunk2422 tree2423_2425 512 1024 size2422_2423 size2423_2425

def tree2420_2425 : PackedTree := .join tree2420_2422 tree2422_2425

theorem size2420_2425 : tree2420_2425.count = 2560 := countPair tree2420_2422 tree2422_2425 1024 1536 size2420_2422 size2422_2425

theorem size2425_2426 : chunk2425.count = 512 := rfl

theorem size2426_2427 : chunk2426.count = 512 := rfl

theorem size2427_2428 : chunk2427.count = 512 := rfl

def tree2426_2428 : PackedTree := .join chunk2426 chunk2427

theorem size2426_2428 : tree2426_2428.count = 1024 := countPair chunk2426 chunk2427 512 512 size2426_2427 size2427_2428

def tree2425_2428 : PackedTree := .join chunk2425 tree2426_2428

theorem size2425_2428 : tree2425_2428.count = 1536 := countPair chunk2425 tree2426_2428 512 1024 size2425_2426 size2426_2428

theorem size2428_2429 : chunk2428.count = 512 := rfl

theorem size2429_2430 : chunk2429.count = 512 := rfl

theorem size2430_2431 : chunk2430.count = 512 := rfl

def tree2429_2431 : PackedTree := .join chunk2429 chunk2430

theorem size2429_2431 : tree2429_2431.count = 1024 := countPair chunk2429 chunk2430 512 512 size2429_2430 size2430_2431

def tree2428_2431 : PackedTree := .join chunk2428 tree2429_2431

theorem size2428_2431 : tree2428_2431.count = 1536 := countPair chunk2428 tree2429_2431 512 1024 size2428_2429 size2429_2431

def tree2425_2431 : PackedTree := .join tree2425_2428 tree2428_2431

theorem size2425_2431 : tree2425_2431.count = 3072 := countPair tree2425_2428 tree2428_2431 1536 1536 size2425_2428 size2428_2431

def tree2420_2431 : PackedTree := .join tree2420_2425 tree2425_2431

theorem size2420_2431 : tree2420_2431.count = 5632 := countPair tree2420_2425 tree2425_2431 2560 3072 size2420_2425 size2425_2431

theorem size2431_2432 : chunk2431.count = 512 := rfl

theorem size2432_2433 : chunk2432.count = 512 := rfl

def tree2431_2433 : PackedTree := .join chunk2431 chunk2432

theorem size2431_2433 : tree2431_2433.count = 1024 := countPair chunk2431 chunk2432 512 512 size2431_2432 size2432_2433

theorem size2433_2434 : chunk2433.count = 512 := rfl

theorem size2434_2435 : chunk2434.count = 512 := rfl

theorem size2435_2436 : chunk2435.count = 512 := rfl

def tree2434_2436 : PackedTree := .join chunk2434 chunk2435

theorem size2434_2436 : tree2434_2436.count = 1024 := countPair chunk2434 chunk2435 512 512 size2434_2435 size2435_2436

def tree2433_2436 : PackedTree := .join chunk2433 tree2434_2436

theorem size2433_2436 : tree2433_2436.count = 1536 := countPair chunk2433 tree2434_2436 512 1024 size2433_2434 size2434_2436

def tree2431_2436 : PackedTree := .join tree2431_2433 tree2433_2436

theorem size2431_2436 : tree2431_2436.count = 2560 := countPair tree2431_2433 tree2433_2436 1024 1536 size2431_2433 size2433_2436

theorem size2436_2437 : chunk2436.count = 512 := rfl

theorem size2437_2438 : chunk2437.count = 512 := rfl

theorem size2438_2439 : chunk2438.count = 512 := rfl

def tree2437_2439 : PackedTree := .join chunk2437 chunk2438

theorem size2437_2439 : tree2437_2439.count = 1024 := countPair chunk2437 chunk2438 512 512 size2437_2438 size2438_2439

def tree2436_2439 : PackedTree := .join chunk2436 tree2437_2439

theorem size2436_2439 : tree2436_2439.count = 1536 := countPair chunk2436 tree2437_2439 512 1024 size2436_2437 size2437_2439

theorem size2439_2440 : chunk2439.count = 512 := rfl

theorem size2440_2441 : chunk2440.count = 512 := rfl

theorem size2441_2442 : chunk2441.count = 512 := rfl

def tree2440_2442 : PackedTree := .join chunk2440 chunk2441

theorem size2440_2442 : tree2440_2442.count = 1024 := countPair chunk2440 chunk2441 512 512 size2440_2441 size2441_2442

def tree2439_2442 : PackedTree := .join chunk2439 tree2440_2442

theorem size2439_2442 : tree2439_2442.count = 1536 := countPair chunk2439 tree2440_2442 512 1024 size2439_2440 size2440_2442

def tree2436_2442 : PackedTree := .join tree2436_2439 tree2439_2442

theorem size2436_2442 : tree2436_2442.count = 3072 := countPair tree2436_2439 tree2439_2442 1536 1536 size2436_2439 size2439_2442

def tree2431_2442 : PackedTree := .join tree2431_2436 tree2436_2442

theorem size2431_2442 : tree2431_2442.count = 5632 := countPair tree2431_2436 tree2436_2442 2560 3072 size2431_2436 size2436_2442

def tree2420_2442 : PackedTree := .join tree2420_2431 tree2431_2442

theorem size2420_2442 : tree2420_2442.count = 11264 := countPair tree2420_2431 tree2431_2442 5632 5632 size2420_2431 size2431_2442

def tree2398_2442 : PackedTree := .join tree2398_2420 tree2420_2442

theorem size2398_2442 : tree2398_2442.count = 22528 := countPair tree2398_2420 tree2420_2442 11264 11264 size2398_2420 size2420_2442

def tree2355_2442 : PackedTree := .join tree2355_2398 tree2398_2442

theorem size2355_2442 : tree2355_2442.count = 44544 := countPair tree2355_2398 tree2398_2442 22016 22528 size2355_2398 size2398_2442

def tree2268_2442 : PackedTree := .join tree2268_2355 tree2355_2442

theorem size2268_2442 : tree2268_2442.count = 89088 := countPair tree2268_2355 tree2355_2442 44544 44544 size2268_2355 size2355_2442

def tree2095_2442 : PackedTree := .join tree2095_2268 tree2268_2442

theorem size2095_2442 : tree2095_2442.count = 177664 := countPair tree2095_2268 tree2268_2442 88576 89088 size2095_2268 size2268_2442

theorem size2442_2443 : chunk2442.count = 512 := rfl

theorem size2443_2444 : chunk2443.count = 512 := rfl

def tree2442_2444 : PackedTree := .join chunk2442 chunk2443

theorem size2442_2444 : tree2442_2444.count = 1024 := countPair chunk2442 chunk2443 512 512 size2442_2443 size2443_2444

theorem size2444_2445 : chunk2444.count = 512 := rfl

theorem size2445_2446 : chunk2445.count = 512 := rfl

theorem size2446_2447 : chunk2446.count = 512 := rfl

def tree2445_2447 : PackedTree := .join chunk2445 chunk2446

theorem size2445_2447 : tree2445_2447.count = 1024 := countPair chunk2445 chunk2446 512 512 size2445_2446 size2446_2447

def tree2444_2447 : PackedTree := .join chunk2444 tree2445_2447

theorem size2444_2447 : tree2444_2447.count = 1536 := countPair chunk2444 tree2445_2447 512 1024 size2444_2445 size2445_2447

def tree2442_2447 : PackedTree := .join tree2442_2444 tree2444_2447

theorem size2442_2447 : tree2442_2447.count = 2560 := countPair tree2442_2444 tree2444_2447 1024 1536 size2442_2444 size2444_2447

theorem size2447_2448 : chunk2447.count = 512 := rfl

theorem size2448_2449 : chunk2448.count = 512 := rfl

def tree2447_2449 : PackedTree := .join chunk2447 chunk2448

theorem size2447_2449 : tree2447_2449.count = 1024 := countPair chunk2447 chunk2448 512 512 size2447_2448 size2448_2449

theorem size2449_2450 : chunk2449.count = 512 := rfl

theorem size2450_2451 : chunk2450.count = 512 := rfl

theorem size2451_2452 : chunk2451.count = 512 := rfl

def tree2450_2452 : PackedTree := .join chunk2450 chunk2451

theorem size2450_2452 : tree2450_2452.count = 1024 := countPair chunk2450 chunk2451 512 512 size2450_2451 size2451_2452

def tree2449_2452 : PackedTree := .join chunk2449 tree2450_2452

theorem size2449_2452 : tree2449_2452.count = 1536 := countPair chunk2449 tree2450_2452 512 1024 size2449_2450 size2450_2452

def tree2447_2452 : PackedTree := .join tree2447_2449 tree2449_2452

theorem size2447_2452 : tree2447_2452.count = 2560 := countPair tree2447_2449 tree2449_2452 1024 1536 size2447_2449 size2449_2452

def tree2442_2452 : PackedTree := .join tree2442_2447 tree2447_2452

theorem size2442_2452 : tree2442_2452.count = 5120 := countPair tree2442_2447 tree2447_2452 2560 2560 size2442_2447 size2447_2452

theorem size2452_2453 : chunk2452.count = 512 := rfl

theorem size2453_2454 : chunk2453.count = 512 := rfl

def tree2452_2454 : PackedTree := .join chunk2452 chunk2453

theorem size2452_2454 : tree2452_2454.count = 1024 := countPair chunk2452 chunk2453 512 512 size2452_2453 size2453_2454

theorem size2454_2455 : chunk2454.count = 512 := rfl

theorem size2455_2456 : chunk2455.count = 512 := rfl

theorem size2456_2457 : chunk2456.count = 512 := rfl

def tree2455_2457 : PackedTree := .join chunk2455 chunk2456

theorem size2455_2457 : tree2455_2457.count = 1024 := countPair chunk2455 chunk2456 512 512 size2455_2456 size2456_2457

def tree2454_2457 : PackedTree := .join chunk2454 tree2455_2457

theorem size2454_2457 : tree2454_2457.count = 1536 := countPair chunk2454 tree2455_2457 512 1024 size2454_2455 size2455_2457

def tree2452_2457 : PackedTree := .join tree2452_2454 tree2454_2457

theorem size2452_2457 : tree2452_2457.count = 2560 := countPair tree2452_2454 tree2454_2457 1024 1536 size2452_2454 size2454_2457

theorem size2457_2458 : chunk2457.count = 512 := rfl

theorem size2458_2459 : chunk2458.count = 512 := rfl

theorem size2459_2460 : chunk2459.count = 512 := rfl

def tree2458_2460 : PackedTree := .join chunk2458 chunk2459

theorem size2458_2460 : tree2458_2460.count = 1024 := countPair chunk2458 chunk2459 512 512 size2458_2459 size2459_2460

def tree2457_2460 : PackedTree := .join chunk2457 tree2458_2460

theorem size2457_2460 : tree2457_2460.count = 1536 := countPair chunk2457 tree2458_2460 512 1024 size2457_2458 size2458_2460

theorem size2460_2461 : chunk2460.count = 512 := rfl

theorem size2461_2462 : chunk2461.count = 512 := rfl

theorem size2462_2463 : chunk2462.count = 512 := rfl

def tree2461_2463 : PackedTree := .join chunk2461 chunk2462

theorem size2461_2463 : tree2461_2463.count = 1024 := countPair chunk2461 chunk2462 512 512 size2461_2462 size2462_2463

def tree2460_2463 : PackedTree := .join chunk2460 tree2461_2463

theorem size2460_2463 : tree2460_2463.count = 1536 := countPair chunk2460 tree2461_2463 512 1024 size2460_2461 size2461_2463

def tree2457_2463 : PackedTree := .join tree2457_2460 tree2460_2463

theorem size2457_2463 : tree2457_2463.count = 3072 := countPair tree2457_2460 tree2460_2463 1536 1536 size2457_2460 size2460_2463

def tree2452_2463 : PackedTree := .join tree2452_2457 tree2457_2463

theorem size2452_2463 : tree2452_2463.count = 5632 := countPair tree2452_2457 tree2457_2463 2560 3072 size2452_2457 size2457_2463

def tree2442_2463 : PackedTree := .join tree2442_2452 tree2452_2463

theorem size2442_2463 : tree2442_2463.count = 10752 := countPair tree2442_2452 tree2452_2463 5120 5632 size2442_2452 size2452_2463

theorem size2463_2464 : chunk2463.count = 512 := rfl

theorem size2464_2465 : chunk2464.count = 512 := rfl

def tree2463_2465 : PackedTree := .join chunk2463 chunk2464

theorem size2463_2465 : tree2463_2465.count = 1024 := countPair chunk2463 chunk2464 512 512 size2463_2464 size2464_2465

theorem size2465_2466 : chunk2465.count = 512 := rfl

theorem size2466_2467 : chunk2466.count = 512 := rfl

theorem size2467_2468 : chunk2467.count = 512 := rfl

def tree2466_2468 : PackedTree := .join chunk2466 chunk2467

theorem size2466_2468 : tree2466_2468.count = 1024 := countPair chunk2466 chunk2467 512 512 size2466_2467 size2467_2468

def tree2465_2468 : PackedTree := .join chunk2465 tree2466_2468

theorem size2465_2468 : tree2465_2468.count = 1536 := countPair chunk2465 tree2466_2468 512 1024 size2465_2466 size2466_2468

def tree2463_2468 : PackedTree := .join tree2463_2465 tree2465_2468

theorem size2463_2468 : tree2463_2468.count = 2560 := countPair tree2463_2465 tree2465_2468 1024 1536 size2463_2465 size2465_2468

theorem size2468_2469 : chunk2468.count = 512 := rfl

theorem size2469_2470 : chunk2469.count = 512 := rfl

theorem size2470_2471 : chunk2470.count = 512 := rfl

def tree2469_2471 : PackedTree := .join chunk2469 chunk2470

theorem size2469_2471 : tree2469_2471.count = 1024 := countPair chunk2469 chunk2470 512 512 size2469_2470 size2470_2471

def tree2468_2471 : PackedTree := .join chunk2468 tree2469_2471

theorem size2468_2471 : tree2468_2471.count = 1536 := countPair chunk2468 tree2469_2471 512 1024 size2468_2469 size2469_2471

theorem size2471_2472 : chunk2471.count = 512 := rfl

theorem size2472_2473 : chunk2472.count = 512 := rfl

theorem size2473_2474 : chunk2473.count = 512 := rfl

def tree2472_2474 : PackedTree := .join chunk2472 chunk2473

theorem size2472_2474 : tree2472_2474.count = 1024 := countPair chunk2472 chunk2473 512 512 size2472_2473 size2473_2474

def tree2471_2474 : PackedTree := .join chunk2471 tree2472_2474

theorem size2471_2474 : tree2471_2474.count = 1536 := countPair chunk2471 tree2472_2474 512 1024 size2471_2472 size2472_2474

def tree2468_2474 : PackedTree := .join tree2468_2471 tree2471_2474

theorem size2468_2474 : tree2468_2474.count = 3072 := countPair tree2468_2471 tree2471_2474 1536 1536 size2468_2471 size2471_2474

def tree2463_2474 : PackedTree := .join tree2463_2468 tree2468_2474

theorem size2463_2474 : tree2463_2474.count = 5632 := countPair tree2463_2468 tree2468_2474 2560 3072 size2463_2468 size2468_2474

theorem size2474_2475 : chunk2474.count = 512 := rfl

theorem size2475_2476 : chunk2475.count = 512 := rfl

def tree2474_2476 : PackedTree := .join chunk2474 chunk2475

theorem size2474_2476 : tree2474_2476.count = 1024 := countPair chunk2474 chunk2475 512 512 size2474_2475 size2475_2476

theorem size2476_2477 : chunk2476.count = 512 := rfl

theorem size2477_2478 : chunk2477.count = 512 := rfl

theorem size2478_2479 : chunk2478.count = 512 := rfl

def tree2477_2479 : PackedTree := .join chunk2477 chunk2478

theorem size2477_2479 : tree2477_2479.count = 1024 := countPair chunk2477 chunk2478 512 512 size2477_2478 size2478_2479

def tree2476_2479 : PackedTree := .join chunk2476 tree2477_2479

theorem size2476_2479 : tree2476_2479.count = 1536 := countPair chunk2476 tree2477_2479 512 1024 size2476_2477 size2477_2479

def tree2474_2479 : PackedTree := .join tree2474_2476 tree2476_2479

theorem size2474_2479 : tree2474_2479.count = 2560 := countPair tree2474_2476 tree2476_2479 1024 1536 size2474_2476 size2476_2479

theorem size2479_2480 : chunk2479.count = 512 := rfl

theorem size2480_2481 : chunk2480.count = 512 := rfl

theorem size2481_2482 : chunk2481.count = 512 := rfl

def tree2480_2482 : PackedTree := .join chunk2480 chunk2481

theorem size2480_2482 : tree2480_2482.count = 1024 := countPair chunk2480 chunk2481 512 512 size2480_2481 size2481_2482

def tree2479_2482 : PackedTree := .join chunk2479 tree2480_2482

theorem size2479_2482 : tree2479_2482.count = 1536 := countPair chunk2479 tree2480_2482 512 1024 size2479_2480 size2480_2482

theorem size2482_2483 : chunk2482.count = 512 := rfl

theorem size2483_2484 : chunk2483.count = 512 := rfl

theorem size2484_2485 : chunk2484.count = 512 := rfl

def tree2483_2485 : PackedTree := .join chunk2483 chunk2484

theorem size2483_2485 : tree2483_2485.count = 1024 := countPair chunk2483 chunk2484 512 512 size2483_2484 size2484_2485

def tree2482_2485 : PackedTree := .join chunk2482 tree2483_2485

theorem size2482_2485 : tree2482_2485.count = 1536 := countPair chunk2482 tree2483_2485 512 1024 size2482_2483 size2483_2485

def tree2479_2485 : PackedTree := .join tree2479_2482 tree2482_2485

theorem size2479_2485 : tree2479_2485.count = 3072 := countPair tree2479_2482 tree2482_2485 1536 1536 size2479_2482 size2482_2485

def tree2474_2485 : PackedTree := .join tree2474_2479 tree2479_2485

theorem size2474_2485 : tree2474_2485.count = 5632 := countPair tree2474_2479 tree2479_2485 2560 3072 size2474_2479 size2479_2485

def tree2463_2485 : PackedTree := .join tree2463_2474 tree2474_2485

theorem size2463_2485 : tree2463_2485.count = 11264 := countPair tree2463_2474 tree2474_2485 5632 5632 size2463_2474 size2474_2485

def tree2442_2485 : PackedTree := .join tree2442_2463 tree2463_2485

theorem size2442_2485 : tree2442_2485.count = 22016 := countPair tree2442_2463 tree2463_2485 10752 11264 size2442_2463 size2463_2485

theorem size2485_2486 : chunk2485.count = 512 := rfl

theorem size2486_2487 : chunk2486.count = 512 := rfl

def tree2485_2487 : PackedTree := .join chunk2485 chunk2486

theorem size2485_2487 : tree2485_2487.count = 1024 := countPair chunk2485 chunk2486 512 512 size2485_2486 size2486_2487

theorem size2487_2488 : chunk2487.count = 512 := rfl

theorem size2488_2489 : chunk2488.count = 512 := rfl

theorem size2489_2490 : chunk2489.count = 512 := rfl

def tree2488_2490 : PackedTree := .join chunk2488 chunk2489

theorem size2488_2490 : tree2488_2490.count = 1024 := countPair chunk2488 chunk2489 512 512 size2488_2489 size2489_2490

def tree2487_2490 : PackedTree := .join chunk2487 tree2488_2490

theorem size2487_2490 : tree2487_2490.count = 1536 := countPair chunk2487 tree2488_2490 512 1024 size2487_2488 size2488_2490

def tree2485_2490 : PackedTree := .join tree2485_2487 tree2487_2490

theorem size2485_2490 : tree2485_2490.count = 2560 := countPair tree2485_2487 tree2487_2490 1024 1536 size2485_2487 size2487_2490

theorem size2490_2491 : chunk2490.count = 512 := rfl

theorem size2491_2492 : chunk2491.count = 512 := rfl

def tree2490_2492 : PackedTree := .join chunk2490 chunk2491

theorem size2490_2492 : tree2490_2492.count = 1024 := countPair chunk2490 chunk2491 512 512 size2490_2491 size2491_2492

theorem size2492_2493 : chunk2492.count = 512 := rfl

theorem size2493_2494 : chunk2493.count = 512 := rfl

theorem size2494_2495 : chunk2494.count = 512 := rfl

def tree2493_2495 : PackedTree := .join chunk2493 chunk2494

theorem size2493_2495 : tree2493_2495.count = 1024 := countPair chunk2493 chunk2494 512 512 size2493_2494 size2494_2495

def tree2492_2495 : PackedTree := .join chunk2492 tree2493_2495

theorem size2492_2495 : tree2492_2495.count = 1536 := countPair chunk2492 tree2493_2495 512 1024 size2492_2493 size2493_2495

def tree2490_2495 : PackedTree := .join tree2490_2492 tree2492_2495

theorem size2490_2495 : tree2490_2495.count = 2560 := countPair tree2490_2492 tree2492_2495 1024 1536 size2490_2492 size2492_2495

def tree2485_2495 : PackedTree := .join tree2485_2490 tree2490_2495

theorem size2485_2495 : tree2485_2495.count = 5120 := countPair tree2485_2490 tree2490_2495 2560 2560 size2485_2490 size2490_2495

theorem size2495_2496 : chunk2495.count = 512 := rfl

theorem size2496_2497 : chunk2496.count = 512 := rfl

def tree2495_2497 : PackedTree := .join chunk2495 chunk2496

theorem size2495_2497 : tree2495_2497.count = 1024 := countPair chunk2495 chunk2496 512 512 size2495_2496 size2496_2497

theorem size2497_2498 : chunk2497.count = 512 := rfl

theorem size2498_2499 : chunk2498.count = 512 := rfl

theorem size2499_2500 : chunk2499.count = 512 := rfl

def tree2498_2500 : PackedTree := .join chunk2498 chunk2499

theorem size2498_2500 : tree2498_2500.count = 1024 := countPair chunk2498 chunk2499 512 512 size2498_2499 size2499_2500

def tree2497_2500 : PackedTree := .join chunk2497 tree2498_2500

theorem size2497_2500 : tree2497_2500.count = 1536 := countPair chunk2497 tree2498_2500 512 1024 size2497_2498 size2498_2500

def tree2495_2500 : PackedTree := .join tree2495_2497 tree2497_2500

theorem size2495_2500 : tree2495_2500.count = 2560 := countPair tree2495_2497 tree2497_2500 1024 1536 size2495_2497 size2497_2500

theorem size2500_2501 : chunk2500.count = 512 := rfl

theorem size2501_2502 : chunk2501.count = 512 := rfl

theorem size2502_2503 : chunk2502.count = 512 := rfl

def tree2501_2503 : PackedTree := .join chunk2501 chunk2502

theorem size2501_2503 : tree2501_2503.count = 1024 := countPair chunk2501 chunk2502 512 512 size2501_2502 size2502_2503

def tree2500_2503 : PackedTree := .join chunk2500 tree2501_2503

theorem size2500_2503 : tree2500_2503.count = 1536 := countPair chunk2500 tree2501_2503 512 1024 size2500_2501 size2501_2503

theorem size2503_2504 : chunk2503.count = 512 := rfl

theorem size2504_2505 : chunk2504.count = 512 := rfl

theorem size2505_2506 : chunk2505.count = 512 := rfl

def tree2504_2506 : PackedTree := .join chunk2504 chunk2505

theorem size2504_2506 : tree2504_2506.count = 1024 := countPair chunk2504 chunk2505 512 512 size2504_2505 size2505_2506

def tree2503_2506 : PackedTree := .join chunk2503 tree2504_2506

theorem size2503_2506 : tree2503_2506.count = 1536 := countPair chunk2503 tree2504_2506 512 1024 size2503_2504 size2504_2506

def tree2500_2506 : PackedTree := .join tree2500_2503 tree2503_2506

theorem size2500_2506 : tree2500_2506.count = 3072 := countPair tree2500_2503 tree2503_2506 1536 1536 size2500_2503 size2503_2506

end ZiminF37.Lower
