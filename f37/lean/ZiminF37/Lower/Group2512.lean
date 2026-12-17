import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer2512 : strictStarts anchor 512 1286144 (chunk2512.word ++ chunk2513.word) = true := by
  decide +kernel

theorem range2512 : coveredStarts anchor 512 1286144 (witness.drop 1286144) = true :=
  ofBuffer 1286144 chunk2512 chunk2513 at2512_2513 at2513_2514 size2512_2513 buffer2512

private theorem buffer2513 : strictStarts anchor 512 1286656 (chunk2513.word ++ chunk2514.word) = true := by
  decide +kernel

theorem range2513 : coveredStarts anchor 512 1286656 (witness.drop 1286656) = true :=
  ofBuffer 1286656 chunk2513 chunk2514 at2513_2514 at2514_2515 size2513_2514 buffer2513

private theorem buffer2514 : strictStarts anchor 512 1287168 (chunk2514.word ++ chunk2515.word) = true := by
  decide +kernel

theorem range2514 : coveredStarts anchor 512 1287168 (witness.drop 1287168) = true :=
  ofBuffer 1287168 chunk2514 chunk2515 at2514_2515 at2515_2516 size2514_2515 buffer2514

private theorem buffer2515 : strictStarts anchor 512 1287680 (chunk2515.word ++ chunk2516.word) = true := by
  decide +kernel

theorem range2515 : coveredStarts anchor 512 1287680 (witness.drop 1287680) = true :=
  ofBuffer 1287680 chunk2515 chunk2516 at2515_2516 at2516_2517 size2515_2516 buffer2515

private theorem buffer2516 : strictStarts anchor 512 1288192 (chunk2516.word ++ chunk2517.word) = true := by
  decide +kernel

theorem range2516 : coveredStarts anchor 512 1288192 (witness.drop 1288192) = true :=
  ofBuffer 1288192 chunk2516 chunk2517 at2516_2517 at2517_2518 size2516_2517 buffer2516

private theorem buffer2517 : strictStarts anchor 512 1288704 (chunk2517.word ++ chunk2518.word) = true := by
  decide +kernel

theorem range2517 : coveredStarts anchor 512 1288704 (witness.drop 1288704) = true :=
  ofBuffer 1288704 chunk2517 chunk2518 at2517_2518 at2518_2519 size2517_2518 buffer2517

private theorem buffer2518 : strictStarts anchor 512 1289216 (chunk2518.word ++ chunk2519.word) = true := by
  decide +kernel

theorem range2518 : coveredStarts anchor 512 1289216 (witness.drop 1289216) = true :=
  ofBuffer 1289216 chunk2518 chunk2519 at2518_2519 at2519_2520 size2518_2519 buffer2518

private theorem buffer2519 : strictStarts anchor 512 1289728 (chunk2519.word ++ chunk2520.word) = true := by
  decide +kernel

theorem range2519 : coveredStarts anchor 512 1289728 (witness.drop 1289728) = true :=
  ofBuffer 1289728 chunk2519 chunk2520 at2519_2520 at2520_2521 size2519_2520 buffer2519

private theorem buffer2520 : strictStarts anchor 512 1290240 (chunk2520.word ++ chunk2521.word) = true := by
  decide +kernel

theorem range2520 : coveredStarts anchor 512 1290240 (witness.drop 1290240) = true :=
  ofBuffer 1290240 chunk2520 chunk2521 at2520_2521 at2521_2522 size2520_2521 buffer2520

private theorem buffer2521 : strictStarts anchor 512 1290752 (chunk2521.word ++ chunk2522.word) = true := by
  decide +kernel

theorem range2521 : coveredStarts anchor 512 1290752 (witness.drop 1290752) = true :=
  ofBuffer 1290752 chunk2521 chunk2522 at2521_2522 at2522_2523 size2521_2522 buffer2521

private theorem buffer2522 : strictStarts anchor 512 1291264 (chunk2522.word ++ chunk2523.word) = true := by
  decide +kernel

theorem range2522 : coveredStarts anchor 512 1291264 (witness.drop 1291264) = true :=
  ofBuffer 1291264 chunk2522 chunk2523 at2522_2523 at2523_2524 size2522_2523 buffer2522

private theorem buffer2523 : strictStarts anchor 512 1291776 (chunk2523.word ++ chunk2524.word) = true := by
  decide +kernel

theorem range2523 : coveredStarts anchor 512 1291776 (witness.drop 1291776) = true :=
  ofBuffer 1291776 chunk2523 chunk2524 at2523_2524 at2524_2525 size2523_2524 buffer2523

private theorem buffer2524 : strictStarts anchor 512 1292288 (chunk2524.word ++ chunk2525.word) = true := by
  decide +kernel

theorem range2524 : coveredStarts anchor 512 1292288 (witness.drop 1292288) = true :=
  ofBuffer 1292288 chunk2524 chunk2525 at2524_2525 at2525_2526 size2524_2525 buffer2524

private theorem buffer2525 : strictStarts anchor 512 1292800 (chunk2525.word ++ chunk2526.word) = true := by
  decide +kernel

theorem range2525 : coveredStarts anchor 512 1292800 (witness.drop 1292800) = true :=
  ofBuffer 1292800 chunk2525 chunk2526 at2525_2526 at2526_2527 size2525_2526 buffer2525

private theorem buffer2526 : strictStarts anchor 512 1293312 (chunk2526.word ++ chunk2527.word) = true := by
  decide +kernel

theorem range2526 : coveredStarts anchor 512 1293312 (witness.drop 1293312) = true :=
  ofBuffer 1293312 chunk2526 chunk2527 at2526_2527 at2527_2528 size2526_2527 buffer2526

private theorem buffer2527 : strictStarts anchor 512 1293824 (chunk2527.word ++ chunk2528.word) = true := by
  decide +kernel

theorem range2527 : coveredStarts anchor 512 1293824 (witness.drop 1293824) = true :=
  ofBuffer 1293824 chunk2527 chunk2528 at2527_2528 at2528_2529 size2527_2528 buffer2527

end ZiminF37.Lower
