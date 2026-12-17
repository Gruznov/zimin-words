import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer1024 : strictStarts anchor 512 524288 (chunk1024.word ++ chunk1025.word) = true := by
  decide +kernel

theorem range1024 : coveredStarts anchor 512 524288 (witness.drop 524288) = true :=
  ofBuffer 524288 chunk1024 chunk1025 at1024_1025 at1025_1026 size1024_1025 buffer1024

private theorem buffer1025 : strictStarts anchor 512 524800 (chunk1025.word ++ chunk1026.word) = true := by
  decide +kernel

theorem range1025 : coveredStarts anchor 512 524800 (witness.drop 524800) = true :=
  ofBuffer 524800 chunk1025 chunk1026 at1025_1026 at1026_1027 size1025_1026 buffer1025

private theorem buffer1026 : strictStarts anchor 512 525312 (chunk1026.word ++ chunk1027.word) = true := by
  decide +kernel

theorem range1026 : coveredStarts anchor 512 525312 (witness.drop 525312) = true :=
  ofBuffer 525312 chunk1026 chunk1027 at1026_1027 at1027_1028 size1026_1027 buffer1026

private theorem buffer1027 : strictStarts anchor 512 525824 (chunk1027.word ++ chunk1028.word) = true := by
  decide +kernel

theorem range1027 : coveredStarts anchor 512 525824 (witness.drop 525824) = true :=
  ofBuffer 525824 chunk1027 chunk1028 at1027_1028 at1028_1029 size1027_1028 buffer1027

private theorem buffer1028 : strictStarts anchor 512 526336 (chunk1028.word ++ chunk1029.word) = true := by
  decide +kernel

theorem range1028 : coveredStarts anchor 512 526336 (witness.drop 526336) = true :=
  ofBuffer 526336 chunk1028 chunk1029 at1028_1029 at1029_1030 size1028_1029 buffer1028

private theorem buffer1029 : strictStarts anchor 512 526848 (chunk1029.word ++ chunk1030.word) = true := by
  decide +kernel

theorem range1029 : coveredStarts anchor 512 526848 (witness.drop 526848) = true :=
  ofBuffer 526848 chunk1029 chunk1030 at1029_1030 at1030_1031 size1029_1030 buffer1029

private theorem buffer1030 : strictStarts anchor 512 527360 (chunk1030.word ++ chunk1031.word) = true := by
  decide +kernel

theorem range1030 : coveredStarts anchor 512 527360 (witness.drop 527360) = true :=
  ofBuffer 527360 chunk1030 chunk1031 at1030_1031 at1031_1032 size1030_1031 buffer1030

private theorem buffer1031 : strictStarts anchor 512 527872 (chunk1031.word ++ chunk1032.word) = true := by
  decide +kernel

theorem range1031 : coveredStarts anchor 512 527872 (witness.drop 527872) = true :=
  ofBuffer 527872 chunk1031 chunk1032 at1031_1032 at1032_1033 size1031_1032 buffer1031

private theorem buffer1032 : strictStarts anchor 512 528384 (chunk1032.word ++ chunk1033.word) = true := by
  decide +kernel

theorem range1032 : coveredStarts anchor 512 528384 (witness.drop 528384) = true :=
  ofBuffer 528384 chunk1032 chunk1033 at1032_1033 at1033_1034 size1032_1033 buffer1032

private theorem buffer1033 : strictStarts anchor 512 528896 (chunk1033.word ++ chunk1034.word) = true := by
  decide +kernel

theorem range1033 : coveredStarts anchor 512 528896 (witness.drop 528896) = true :=
  ofBuffer 528896 chunk1033 chunk1034 at1033_1034 at1034_1035 size1033_1034 buffer1033

private theorem buffer1034 : strictStarts anchor 512 529408 (chunk1034.word ++ chunk1035.word) = true := by
  decide +kernel

theorem range1034 : coveredStarts anchor 512 529408 (witness.drop 529408) = true :=
  ofBuffer 529408 chunk1034 chunk1035 at1034_1035 at1035_1036 size1034_1035 buffer1034

private theorem buffer1035 : strictStarts anchor 512 529920 (chunk1035.word ++ chunk1036.word) = true := by
  decide +kernel

theorem range1035 : coveredStarts anchor 512 529920 (witness.drop 529920) = true :=
  ofBuffer 529920 chunk1035 chunk1036 at1035_1036 at1036_1037 size1035_1036 buffer1035

private theorem buffer1036 : strictStarts anchor 512 530432 (chunk1036.word ++ chunk1037.word) = true := by
  decide +kernel

theorem range1036 : coveredStarts anchor 512 530432 (witness.drop 530432) = true :=
  ofBuffer 530432 chunk1036 chunk1037 at1036_1037 at1037_1038 size1036_1037 buffer1036

private theorem buffer1037 : strictStarts anchor 512 530944 (chunk1037.word ++ chunk1038.word) = true := by
  decide +kernel

theorem range1037 : coveredStarts anchor 512 530944 (witness.drop 530944) = true :=
  ofBuffer 530944 chunk1037 chunk1038 at1037_1038 at1038_1039 size1037_1038 buffer1037

private theorem buffer1038 : strictStarts anchor 512 531456 (chunk1038.word ++ chunk1039.word) = true := by
  decide +kernel

theorem range1038 : coveredStarts anchor 512 531456 (witness.drop 531456) = true :=
  ofBuffer 531456 chunk1038 chunk1039 at1038_1039 at1039_1040 size1038_1039 buffer1038

private theorem buffer1039 : strictStarts anchor 512 531968 (chunk1039.word ++ chunk1040.word) = true := by
  decide +kernel

theorem range1039 : coveredStarts anchor 512 531968 (witness.drop 531968) = true :=
  ofBuffer 531968 chunk1039 chunk1040 at1039_1040 at1040_1041 size1039_1040 buffer1039

end ZiminF37.Lower
