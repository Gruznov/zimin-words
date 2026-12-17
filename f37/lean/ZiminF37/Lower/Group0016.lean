import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer0016 : strictStarts anchor 512 8192 (chunk0016.word ++ chunk0017.word) = true := by
  decide +kernel

theorem range0016 : coveredStarts anchor 512 8192 (witness.drop 8192) = true :=
  ofBuffer 8192 chunk0016 chunk0017 at0016_0017 at0017_0018 size0016_0017 buffer0016

private theorem buffer0017 : strictStarts anchor 512 8704 (chunk0017.word ++ chunk0018.word) = true := by
  decide +kernel

theorem range0017 : coveredStarts anchor 512 8704 (witness.drop 8704) = true :=
  ofBuffer 8704 chunk0017 chunk0018 at0017_0018 at0018_0019 size0017_0018 buffer0017

private theorem buffer0018 : strictStarts anchor 512 9216 (chunk0018.word ++ chunk0019.word) = true := by
  decide +kernel

theorem range0018 : coveredStarts anchor 512 9216 (witness.drop 9216) = true :=
  ofBuffer 9216 chunk0018 chunk0019 at0018_0019 at0019_0020 size0018_0019 buffer0018

private theorem buffer0019 : strictStarts anchor 512 9728 (chunk0019.word ++ chunk0020.word) = true := by
  decide +kernel

theorem range0019 : coveredStarts anchor 512 9728 (witness.drop 9728) = true :=
  ofBuffer 9728 chunk0019 chunk0020 at0019_0020 at0020_0021 size0019_0020 buffer0019

private theorem buffer0020 : strictStarts anchor 512 10240 (chunk0020.word ++ chunk0021.word) = true := by
  decide +kernel

theorem range0020 : coveredStarts anchor 512 10240 (witness.drop 10240) = true :=
  ofBuffer 10240 chunk0020 chunk0021 at0020_0021 at0021_0022 size0020_0021 buffer0020

private theorem buffer0021 : strictStarts anchor 512 10752 (chunk0021.word ++ chunk0022.word) = true := by
  decide +kernel

theorem range0021 : coveredStarts anchor 512 10752 (witness.drop 10752) = true :=
  ofBuffer 10752 chunk0021 chunk0022 at0021_0022 at0022_0023 size0021_0022 buffer0021

private theorem buffer0022 : strictStarts anchor 512 11264 (chunk0022.word ++ chunk0023.word) = true := by
  decide +kernel

theorem range0022 : coveredStarts anchor 512 11264 (witness.drop 11264) = true :=
  ofBuffer 11264 chunk0022 chunk0023 at0022_0023 at0023_0024 size0022_0023 buffer0022

private theorem buffer0023 : strictStarts anchor 512 11776 (chunk0023.word ++ chunk0024.word) = true := by
  decide +kernel

theorem range0023 : coveredStarts anchor 512 11776 (witness.drop 11776) = true :=
  ofBuffer 11776 chunk0023 chunk0024 at0023_0024 at0024_0025 size0023_0024 buffer0023

private theorem buffer0024 : strictStarts anchor 512 12288 (chunk0024.word ++ chunk0025.word) = true := by
  decide +kernel

theorem range0024 : coveredStarts anchor 512 12288 (witness.drop 12288) = true :=
  ofBuffer 12288 chunk0024 chunk0025 at0024_0025 at0025_0026 size0024_0025 buffer0024

private theorem buffer0025 : strictStarts anchor 512 12800 (chunk0025.word ++ chunk0026.word) = true := by
  decide +kernel

theorem range0025 : coveredStarts anchor 512 12800 (witness.drop 12800) = true :=
  ofBuffer 12800 chunk0025 chunk0026 at0025_0026 at0026_0027 size0025_0026 buffer0025

private theorem buffer0026 : strictStarts anchor 512 13312 (chunk0026.word ++ chunk0027.word) = true := by
  decide +kernel

theorem range0026 : coveredStarts anchor 512 13312 (witness.drop 13312) = true :=
  ofBuffer 13312 chunk0026 chunk0027 at0026_0027 at0027_0028 size0026_0027 buffer0026

private theorem buffer0027 : strictStarts anchor 512 13824 (chunk0027.word ++ chunk0028.word) = true := by
  decide +kernel

theorem range0027 : coveredStarts anchor 512 13824 (witness.drop 13824) = true :=
  ofBuffer 13824 chunk0027 chunk0028 at0027_0028 at0028_0029 size0027_0028 buffer0027

private theorem buffer0028 : strictStarts anchor 512 14336 (chunk0028.word ++ chunk0029.word) = true := by
  decide +kernel

theorem range0028 : coveredStarts anchor 512 14336 (witness.drop 14336) = true :=
  ofBuffer 14336 chunk0028 chunk0029 at0028_0029 at0029_0030 size0028_0029 buffer0028

private theorem buffer0029 : strictStarts anchor 512 14848 (chunk0029.word ++ chunk0030.word) = true := by
  decide +kernel

theorem range0029 : coveredStarts anchor 512 14848 (witness.drop 14848) = true :=
  ofBuffer 14848 chunk0029 chunk0030 at0029_0030 at0030_0031 size0029_0030 buffer0029

private theorem buffer0030 : strictStarts anchor 512 15360 (chunk0030.word ++ chunk0031.word) = true := by
  decide +kernel

theorem range0030 : coveredStarts anchor 512 15360 (witness.drop 15360) = true :=
  ofBuffer 15360 chunk0030 chunk0031 at0030_0031 at0031_0032 size0030_0031 buffer0030

private theorem buffer0031 : strictStarts anchor 512 15872 (chunk0031.word ++ chunk0032.word) = true := by
  decide +kernel

theorem range0031 : coveredStarts anchor 512 15872 (witness.drop 15872) = true :=
  ofBuffer 15872 chunk0031 chunk0032 at0031_0032 at0032_0033 size0031_0032 buffer0031

end ZiminF37.Lower
