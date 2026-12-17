import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer2016 : strictStarts anchor 512 1032192 (chunk2016.word ++ chunk2017.word) = true := by
  decide +kernel

theorem range2016 : coveredStarts anchor 512 1032192 (witness.drop 1032192) = true :=
  ofBuffer 1032192 chunk2016 chunk2017 at2016_2017 at2017_2018 size2016_2017 buffer2016

private theorem buffer2017 : strictStarts anchor 512 1032704 (chunk2017.word ++ chunk2018.word) = true := by
  decide +kernel

theorem range2017 : coveredStarts anchor 512 1032704 (witness.drop 1032704) = true :=
  ofBuffer 1032704 chunk2017 chunk2018 at2017_2018 at2018_2019 size2017_2018 buffer2017

private theorem buffer2018 : strictStarts anchor 512 1033216 (chunk2018.word ++ chunk2019.word) = true := by
  decide +kernel

theorem range2018 : coveredStarts anchor 512 1033216 (witness.drop 1033216) = true :=
  ofBuffer 1033216 chunk2018 chunk2019 at2018_2019 at2019_2020 size2018_2019 buffer2018

private theorem buffer2019 : strictStarts anchor 512 1033728 (chunk2019.word ++ chunk2020.word) = true := by
  decide +kernel

theorem range2019 : coveredStarts anchor 512 1033728 (witness.drop 1033728) = true :=
  ofBuffer 1033728 chunk2019 chunk2020 at2019_2020 at2020_2021 size2019_2020 buffer2019

private theorem buffer2020 : strictStarts anchor 512 1034240 (chunk2020.word ++ chunk2021.word) = true := by
  decide +kernel

theorem range2020 : coveredStarts anchor 512 1034240 (witness.drop 1034240) = true :=
  ofBuffer 1034240 chunk2020 chunk2021 at2020_2021 at2021_2022 size2020_2021 buffer2020

private theorem buffer2021 : strictStarts anchor 512 1034752 (chunk2021.word ++ chunk2022.word) = true := by
  decide +kernel

theorem range2021 : coveredStarts anchor 512 1034752 (witness.drop 1034752) = true :=
  ofBuffer 1034752 chunk2021 chunk2022 at2021_2022 at2022_2023 size2021_2022 buffer2021

private theorem buffer2022 : strictStarts anchor 512 1035264 (chunk2022.word ++ chunk2023.word) = true := by
  decide +kernel

theorem range2022 : coveredStarts anchor 512 1035264 (witness.drop 1035264) = true :=
  ofBuffer 1035264 chunk2022 chunk2023 at2022_2023 at2023_2024 size2022_2023 buffer2022

private theorem buffer2023 : strictStarts anchor 512 1035776 (chunk2023.word ++ chunk2024.word) = true := by
  decide +kernel

theorem range2023 : coveredStarts anchor 512 1035776 (witness.drop 1035776) = true :=
  ofBuffer 1035776 chunk2023 chunk2024 at2023_2024 at2024_2025 size2023_2024 buffer2023

private theorem buffer2024 : strictStarts anchor 512 1036288 (chunk2024.word ++ chunk2025.word) = true := by
  decide +kernel

theorem range2024 : coveredStarts anchor 512 1036288 (witness.drop 1036288) = true :=
  ofBuffer 1036288 chunk2024 chunk2025 at2024_2025 at2025_2026 size2024_2025 buffer2024

private theorem buffer2025 : strictStarts anchor 512 1036800 (chunk2025.word ++ chunk2026.word) = true := by
  decide +kernel

theorem range2025 : coveredStarts anchor 512 1036800 (witness.drop 1036800) = true :=
  ofBuffer 1036800 chunk2025 chunk2026 at2025_2026 at2026_2027 size2025_2026 buffer2025

private theorem buffer2026 : strictStarts anchor 512 1037312 (chunk2026.word ++ chunk2027.word) = true := by
  decide +kernel

theorem range2026 : coveredStarts anchor 512 1037312 (witness.drop 1037312) = true :=
  ofBuffer 1037312 chunk2026 chunk2027 at2026_2027 at2027_2028 size2026_2027 buffer2026

private theorem buffer2027 : strictStarts anchor 512 1037824 (chunk2027.word ++ chunk2028.word) = true := by
  decide +kernel

theorem range2027 : coveredStarts anchor 512 1037824 (witness.drop 1037824) = true :=
  ofBuffer 1037824 chunk2027 chunk2028 at2027_2028 at2028_2029 size2027_2028 buffer2027

private theorem buffer2028 : strictStarts anchor 512 1038336 (chunk2028.word ++ chunk2029.word) = true := by
  decide +kernel

theorem range2028 : coveredStarts anchor 512 1038336 (witness.drop 1038336) = true :=
  ofBuffer 1038336 chunk2028 chunk2029 at2028_2029 at2029_2030 size2028_2029 buffer2028

private theorem buffer2029 : strictStarts anchor 512 1038848 (chunk2029.word ++ chunk2030.word) = true := by
  decide +kernel

theorem range2029 : coveredStarts anchor 512 1038848 (witness.drop 1038848) = true :=
  ofBuffer 1038848 chunk2029 chunk2030 at2029_2030 at2030_2031 size2029_2030 buffer2029

private theorem buffer2030 : strictStarts anchor 512 1039360 (chunk2030.word ++ chunk2031.word) = true := by
  decide +kernel

theorem range2030 : coveredStarts anchor 512 1039360 (witness.drop 1039360) = true :=
  ofBuffer 1039360 chunk2030 chunk2031 at2030_2031 at2031_2032 size2030_2031 buffer2030

private theorem buffer2031 : strictStarts anchor 512 1039872 (chunk2031.word ++ chunk2032.word) = true := by
  decide +kernel

theorem range2031 : coveredStarts anchor 512 1039872 (witness.drop 1039872) = true :=
  ofBuffer 1039872 chunk2031 chunk2032 at2031_2032 at2032_2033 size2031_2032 buffer2031

end ZiminF37.Lower
