import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer2400 : strictStarts anchor 512 1228800 (chunk2400.word ++ chunk2401.word) = true := by
  decide +kernel

theorem range2400 : coveredStarts anchor 512 1228800 (witness.drop 1228800) = true :=
  ofBuffer 1228800 chunk2400 chunk2401 at2400_2401 at2401_2402 size2400_2401 buffer2400

private theorem buffer2401 : strictStarts anchor 512 1229312 (chunk2401.word ++ chunk2402.word) = true := by
  decide +kernel

theorem range2401 : coveredStarts anchor 512 1229312 (witness.drop 1229312) = true :=
  ofBuffer 1229312 chunk2401 chunk2402 at2401_2402 at2402_2403 size2401_2402 buffer2401

private theorem buffer2402 : strictStarts anchor 512 1229824 (chunk2402.word ++ chunk2403.word) = true := by
  decide +kernel

theorem range2402 : coveredStarts anchor 512 1229824 (witness.drop 1229824) = true :=
  ofBuffer 1229824 chunk2402 chunk2403 at2402_2403 at2403_2404 size2402_2403 buffer2402

private theorem buffer2403 : strictStarts anchor 512 1230336 (chunk2403.word ++ chunk2404.word) = true := by
  decide +kernel

theorem range2403 : coveredStarts anchor 512 1230336 (witness.drop 1230336) = true :=
  ofBuffer 1230336 chunk2403 chunk2404 at2403_2404 at2404_2405 size2403_2404 buffer2403

private theorem buffer2404 : strictStarts anchor 512 1230848 (chunk2404.word ++ chunk2405.word) = true := by
  decide +kernel

theorem range2404 : coveredStarts anchor 512 1230848 (witness.drop 1230848) = true :=
  ofBuffer 1230848 chunk2404 chunk2405 at2404_2405 at2405_2406 size2404_2405 buffer2404

private theorem buffer2405 : strictStarts anchor 512 1231360 (chunk2405.word ++ chunk2406.word) = true := by
  decide +kernel

theorem range2405 : coveredStarts anchor 512 1231360 (witness.drop 1231360) = true :=
  ofBuffer 1231360 chunk2405 chunk2406 at2405_2406 at2406_2407 size2405_2406 buffer2405

private theorem buffer2406 : strictStarts anchor 512 1231872 (chunk2406.word ++ chunk2407.word) = true := by
  decide +kernel

theorem range2406 : coveredStarts anchor 512 1231872 (witness.drop 1231872) = true :=
  ofBuffer 1231872 chunk2406 chunk2407 at2406_2407 at2407_2408 size2406_2407 buffer2406

private theorem buffer2407 : strictStarts anchor 512 1232384 (chunk2407.word ++ chunk2408.word) = true := by
  decide +kernel

theorem range2407 : coveredStarts anchor 512 1232384 (witness.drop 1232384) = true :=
  ofBuffer 1232384 chunk2407 chunk2408 at2407_2408 at2408_2409 size2407_2408 buffer2407

private theorem buffer2408 : strictStarts anchor 512 1232896 (chunk2408.word ++ chunk2409.word) = true := by
  decide +kernel

theorem range2408 : coveredStarts anchor 512 1232896 (witness.drop 1232896) = true :=
  ofBuffer 1232896 chunk2408 chunk2409 at2408_2409 at2409_2410 size2408_2409 buffer2408

private theorem buffer2409 : strictStarts anchor 512 1233408 (chunk2409.word ++ chunk2410.word) = true := by
  decide +kernel

theorem range2409 : coveredStarts anchor 512 1233408 (witness.drop 1233408) = true :=
  ofBuffer 1233408 chunk2409 chunk2410 at2409_2410 at2410_2411 size2409_2410 buffer2409

private theorem buffer2410 : strictStarts anchor 512 1233920 (chunk2410.word ++ chunk2411.word) = true := by
  decide +kernel

theorem range2410 : coveredStarts anchor 512 1233920 (witness.drop 1233920) = true :=
  ofBuffer 1233920 chunk2410 chunk2411 at2410_2411 at2411_2412 size2410_2411 buffer2410

private theorem buffer2411 : strictStarts anchor 512 1234432 (chunk2411.word ++ chunk2412.word) = true := by
  decide +kernel

theorem range2411 : coveredStarts anchor 512 1234432 (witness.drop 1234432) = true :=
  ofBuffer 1234432 chunk2411 chunk2412 at2411_2412 at2412_2413 size2411_2412 buffer2411

private theorem buffer2412 : strictStarts anchor 512 1234944 (chunk2412.word ++ chunk2413.word) = true := by
  decide +kernel

theorem range2412 : coveredStarts anchor 512 1234944 (witness.drop 1234944) = true :=
  ofBuffer 1234944 chunk2412 chunk2413 at2412_2413 at2413_2414 size2412_2413 buffer2412

private theorem buffer2413 : strictStarts anchor 512 1235456 (chunk2413.word ++ chunk2414.word) = true := by
  decide +kernel

theorem range2413 : coveredStarts anchor 512 1235456 (witness.drop 1235456) = true :=
  ofBuffer 1235456 chunk2413 chunk2414 at2413_2414 at2414_2415 size2413_2414 buffer2413

private theorem buffer2414 : strictStarts anchor 512 1235968 (chunk2414.word ++ chunk2415.word) = true := by
  decide +kernel

theorem range2414 : coveredStarts anchor 512 1235968 (witness.drop 1235968) = true :=
  ofBuffer 1235968 chunk2414 chunk2415 at2414_2415 at2415_2416 size2414_2415 buffer2414

private theorem buffer2415 : strictStarts anchor 512 1236480 (chunk2415.word ++ chunk2416.word) = true := by
  decide +kernel

theorem range2415 : coveredStarts anchor 512 1236480 (witness.drop 1236480) = true :=
  ofBuffer 1236480 chunk2415 chunk2416 at2415_2416 at2416_2417 size2415_2416 buffer2415

end ZiminF37.Lower
