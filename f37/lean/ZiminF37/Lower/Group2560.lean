import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer2560 : strictStarts anchor 512 1310720 (chunk2560.word ++ chunk2561.word) = true := by
  decide +kernel

theorem range2560 : coveredStarts anchor 512 1310720 (witness.drop 1310720) = true :=
  ofBuffer 1310720 chunk2560 chunk2561 at2560_2561 at2561_2562 size2560_2561 buffer2560

private theorem buffer2561 : strictStarts anchor 512 1311232 (chunk2561.word ++ chunk2562.word) = true := by
  decide +kernel

theorem range2561 : coveredStarts anchor 512 1311232 (witness.drop 1311232) = true :=
  ofBuffer 1311232 chunk2561 chunk2562 at2561_2562 at2562_2563 size2561_2562 buffer2561

private theorem buffer2562 : strictStarts anchor 512 1311744 (chunk2562.word ++ chunk2563.word) = true := by
  decide +kernel

theorem range2562 : coveredStarts anchor 512 1311744 (witness.drop 1311744) = true :=
  ofBuffer 1311744 chunk2562 chunk2563 at2562_2563 at2563_2564 size2562_2563 buffer2562

private theorem buffer2563 : strictStarts anchor 512 1312256 (chunk2563.word ++ chunk2564.word) = true := by
  decide +kernel

theorem range2563 : coveredStarts anchor 512 1312256 (witness.drop 1312256) = true :=
  ofBuffer 1312256 chunk2563 chunk2564 at2563_2564 at2564_2565 size2563_2564 buffer2563

private theorem buffer2564 : strictStarts anchor 512 1312768 (chunk2564.word ++ chunk2565.word) = true := by
  decide +kernel

theorem range2564 : coveredStarts anchor 512 1312768 (witness.drop 1312768) = true :=
  ofBuffer 1312768 chunk2564 chunk2565 at2564_2565 at2565_2566 size2564_2565 buffer2564

private theorem buffer2565 : strictStarts anchor 512 1313280 (chunk2565.word ++ chunk2566.word) = true := by
  decide +kernel

theorem range2565 : coveredStarts anchor 512 1313280 (witness.drop 1313280) = true :=
  ofBuffer 1313280 chunk2565 chunk2566 at2565_2566 at2566_2567 size2565_2566 buffer2565

private theorem buffer2566 : strictStarts anchor 512 1313792 (chunk2566.word ++ chunk2567.word) = true := by
  decide +kernel

theorem range2566 : coveredStarts anchor 512 1313792 (witness.drop 1313792) = true :=
  ofBuffer 1313792 chunk2566 chunk2567 at2566_2567 at2567_2568 size2566_2567 buffer2566

private theorem buffer2567 : strictStarts anchor 512 1314304 (chunk2567.word ++ chunk2568.word) = true := by
  decide +kernel

theorem range2567 : coveredStarts anchor 512 1314304 (witness.drop 1314304) = true :=
  ofBuffer 1314304 chunk2567 chunk2568 at2567_2568 at2568_2569 size2567_2568 buffer2567

private theorem buffer2568 : strictStarts anchor 512 1314816 (chunk2568.word ++ chunk2569.word) = true := by
  decide +kernel

theorem range2568 : coveredStarts anchor 512 1314816 (witness.drop 1314816) = true :=
  ofBuffer 1314816 chunk2568 chunk2569 at2568_2569 at2569_2570 size2568_2569 buffer2568

private theorem buffer2569 : strictStarts anchor 512 1315328 (chunk2569.word ++ chunk2570.word) = true := by
  decide +kernel

theorem range2569 : coveredStarts anchor 512 1315328 (witness.drop 1315328) = true :=
  ofBuffer 1315328 chunk2569 chunk2570 at2569_2570 at2570_2571 size2569_2570 buffer2569

private theorem buffer2570 : strictStarts anchor 512 1315840 (chunk2570.word ++ chunk2571.word) = true := by
  decide +kernel

theorem range2570 : coveredStarts anchor 512 1315840 (witness.drop 1315840) = true :=
  ofBuffer 1315840 chunk2570 chunk2571 at2570_2571 at2571_2572 size2570_2571 buffer2570

private theorem buffer2571 : strictStarts anchor 512 1316352 (chunk2571.word ++ chunk2572.word) = true := by
  decide +kernel

theorem range2571 : coveredStarts anchor 512 1316352 (witness.drop 1316352) = true :=
  ofBuffer 1316352 chunk2571 chunk2572 at2571_2572 at2572_2573 size2571_2572 buffer2571

private theorem buffer2572 : strictStarts anchor 512 1316864 (chunk2572.word ++ chunk2573.word) = true := by
  decide +kernel

theorem range2572 : coveredStarts anchor 512 1316864 (witness.drop 1316864) = true :=
  ofBuffer 1316864 chunk2572 chunk2573 at2572_2573 at2573_2574 size2572_2573 buffer2572

private theorem buffer2573 : strictStarts anchor 512 1317376 (chunk2573.word ++ chunk2574.word) = true := by
  decide +kernel

theorem range2573 : coveredStarts anchor 512 1317376 (witness.drop 1317376) = true :=
  ofBuffer 1317376 chunk2573 chunk2574 at2573_2574 at2574_2575 size2573_2574 buffer2573

private theorem buffer2574 : strictStarts anchor 512 1317888 (chunk2574.word ++ chunk2575.word) = true := by
  decide +kernel

theorem range2574 : coveredStarts anchor 512 1317888 (witness.drop 1317888) = true :=
  ofBuffer 1317888 chunk2574 chunk2575 at2574_2575 at2575_2576 size2574_2575 buffer2574

private theorem buffer2575 : strictStarts anchor 512 1318400 (chunk2575.word ++ chunk2576.word) = true := by
  decide +kernel

theorem range2575 : coveredStarts anchor 512 1318400 (witness.drop 1318400) = true :=
  ofBuffer 1318400 chunk2575 chunk2576 at2575_2576 at2576_2577 size2575_2576 buffer2575

end ZiminF37.Lower
