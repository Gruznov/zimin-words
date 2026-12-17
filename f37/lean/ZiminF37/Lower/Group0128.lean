import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer0128 : strictStarts anchor 512 65536 (chunk0128.word ++ chunk0129.word) = true := by
  decide +kernel

theorem range0128 : coveredStarts anchor 512 65536 (witness.drop 65536) = true :=
  ofBuffer 65536 chunk0128 chunk0129 at0128_0129 at0129_0130 size0128_0129 buffer0128

private theorem buffer0129 : strictStarts anchor 512 66048 (chunk0129.word ++ chunk0130.word) = true := by
  decide +kernel

theorem range0129 : coveredStarts anchor 512 66048 (witness.drop 66048) = true :=
  ofBuffer 66048 chunk0129 chunk0130 at0129_0130 at0130_0131 size0129_0130 buffer0129

private theorem buffer0130 : strictStarts anchor 512 66560 (chunk0130.word ++ chunk0131.word) = true := by
  decide +kernel

theorem range0130 : coveredStarts anchor 512 66560 (witness.drop 66560) = true :=
  ofBuffer 66560 chunk0130 chunk0131 at0130_0131 at0131_0132 size0130_0131 buffer0130

private theorem buffer0131 : strictStarts anchor 512 67072 (chunk0131.word ++ chunk0132.word) = true := by
  decide +kernel

theorem range0131 : coveredStarts anchor 512 67072 (witness.drop 67072) = true :=
  ofBuffer 67072 chunk0131 chunk0132 at0131_0132 at0132_0133 size0131_0132 buffer0131

private theorem buffer0132 : strictStarts anchor 512 67584 (chunk0132.word ++ chunk0133.word) = true := by
  decide +kernel

theorem range0132 : coveredStarts anchor 512 67584 (witness.drop 67584) = true :=
  ofBuffer 67584 chunk0132 chunk0133 at0132_0133 at0133_0134 size0132_0133 buffer0132

private theorem buffer0133 : strictStarts anchor 512 68096 (chunk0133.word ++ chunk0134.word) = true := by
  decide +kernel

theorem range0133 : coveredStarts anchor 512 68096 (witness.drop 68096) = true :=
  ofBuffer 68096 chunk0133 chunk0134 at0133_0134 at0134_0135 size0133_0134 buffer0133

private theorem buffer0134 : strictStarts anchor 512 68608 (chunk0134.word ++ chunk0135.word) = true := by
  decide +kernel

theorem range0134 : coveredStarts anchor 512 68608 (witness.drop 68608) = true :=
  ofBuffer 68608 chunk0134 chunk0135 at0134_0135 at0135_0136 size0134_0135 buffer0134

private theorem buffer0135 : strictStarts anchor 512 69120 (chunk0135.word ++ chunk0136.word) = true := by
  decide +kernel

theorem range0135 : coveredStarts anchor 512 69120 (witness.drop 69120) = true :=
  ofBuffer 69120 chunk0135 chunk0136 at0135_0136 at0136_0137 size0135_0136 buffer0135

private theorem buffer0136 : strictStarts anchor 512 69632 (chunk0136.word ++ chunk0137.word) = true := by
  decide +kernel

theorem range0136 : coveredStarts anchor 512 69632 (witness.drop 69632) = true :=
  ofBuffer 69632 chunk0136 chunk0137 at0136_0137 at0137_0138 size0136_0137 buffer0136

private theorem buffer0137 : strictStarts anchor 512 70144 (chunk0137.word ++ chunk0138.word) = true := by
  decide +kernel

theorem range0137 : coveredStarts anchor 512 70144 (witness.drop 70144) = true :=
  ofBuffer 70144 chunk0137 chunk0138 at0137_0138 at0138_0139 size0137_0138 buffer0137

private theorem buffer0138 : strictStarts anchor 512 70656 (chunk0138.word ++ chunk0139.word) = true := by
  decide +kernel

theorem range0138 : coveredStarts anchor 512 70656 (witness.drop 70656) = true :=
  ofBuffer 70656 chunk0138 chunk0139 at0138_0139 at0139_0140 size0138_0139 buffer0138

private theorem buffer0139 : strictStarts anchor 512 71168 (chunk0139.word ++ chunk0140.word) = true := by
  decide +kernel

theorem range0139 : coveredStarts anchor 512 71168 (witness.drop 71168) = true :=
  ofBuffer 71168 chunk0139 chunk0140 at0139_0140 at0140_0141 size0139_0140 buffer0139

private theorem buffer0140 : strictStarts anchor 512 71680 (chunk0140.word ++ chunk0141.word) = true := by
  decide +kernel

theorem range0140 : coveredStarts anchor 512 71680 (witness.drop 71680) = true :=
  ofBuffer 71680 chunk0140 chunk0141 at0140_0141 at0141_0142 size0140_0141 buffer0140

private theorem buffer0141 : strictStarts anchor 512 72192 (chunk0141.word ++ chunk0142.word) = true := by
  decide +kernel

theorem range0141 : coveredStarts anchor 512 72192 (witness.drop 72192) = true :=
  ofBuffer 72192 chunk0141 chunk0142 at0141_0142 at0142_0143 size0141_0142 buffer0141

private theorem buffer0142 : strictStarts anchor 512 72704 (chunk0142.word ++ chunk0143.word) = true := by
  decide +kernel

theorem range0142 : coveredStarts anchor 512 72704 (witness.drop 72704) = true :=
  ofBuffer 72704 chunk0142 chunk0143 at0142_0143 at0143_0144 size0142_0143 buffer0142

private theorem buffer0143 : strictStarts anchor 512 73216 (chunk0143.word ++ chunk0144.word) = true := by
  decide +kernel

theorem range0143 : coveredStarts anchor 512 73216 (witness.drop 73216) = true :=
  ofBuffer 73216 chunk0143 chunk0144 at0143_0144 at0144_0145 size0143_0144 buffer0143

end ZiminF37.Lower
