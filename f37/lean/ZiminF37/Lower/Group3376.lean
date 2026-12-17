import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer3376 : strictStarts anchor 512 1728512 (chunk3376.word ++ chunk3377.word) = true := by
  decide +kernel

theorem range3376 : coveredStarts anchor 512 1728512 (witness.drop 1728512) = true :=
  ofBuffer 1728512 chunk3376 chunk3377 at3376_3377 at3377_3378 size3376_3377 buffer3376

private theorem buffer3377 : strictStarts anchor 512 1729024 (chunk3377.word ++ chunk3378.word) = true := by
  decide +kernel

theorem range3377 : coveredStarts anchor 512 1729024 (witness.drop 1729024) = true :=
  ofBuffer 1729024 chunk3377 chunk3378 at3377_3378 at3378_3379 size3377_3378 buffer3377

private theorem buffer3378 : strictStarts anchor 512 1729536 (chunk3378.word ++ chunk3379.word) = true := by
  decide +kernel

theorem range3378 : coveredStarts anchor 512 1729536 (witness.drop 1729536) = true :=
  ofBuffer 1729536 chunk3378 chunk3379 at3378_3379 at3379_3380 size3378_3379 buffer3378

private theorem buffer3379 : strictStarts anchor 512 1730048 (chunk3379.word ++ chunk3380.word) = true := by
  decide +kernel

theorem range3379 : coveredStarts anchor 512 1730048 (witness.drop 1730048) = true :=
  ofBuffer 1730048 chunk3379 chunk3380 at3379_3380 at3380_3381 size3379_3380 buffer3379

private theorem buffer3380 : strictStarts anchor 512 1730560 (chunk3380.word ++ chunk3381.word) = true := by
  decide +kernel

theorem range3380 : coveredStarts anchor 512 1730560 (witness.drop 1730560) = true :=
  ofBuffer 1730560 chunk3380 chunk3381 at3380_3381 at3381_3382 size3380_3381 buffer3380

private theorem buffer3381 : strictStarts anchor 512 1731072 (chunk3381.word ++ chunk3382.word) = true := by
  decide +kernel

theorem range3381 : coveredStarts anchor 512 1731072 (witness.drop 1731072) = true :=
  ofBuffer 1731072 chunk3381 chunk3382 at3381_3382 at3382_3383 size3381_3382 buffer3381

private theorem buffer3382 : strictStarts anchor 512 1731584 (chunk3382.word ++ chunk3383.word) = true := by
  decide +kernel

theorem range3382 : coveredStarts anchor 512 1731584 (witness.drop 1731584) = true :=
  ofBuffer 1731584 chunk3382 chunk3383 at3382_3383 at3383_3384 size3382_3383 buffer3382

private theorem buffer3383 : strictStarts anchor 512 1732096 (chunk3383.word ++ chunk3384.word) = true := by
  decide +kernel

theorem range3383 : coveredStarts anchor 512 1732096 (witness.drop 1732096) = true :=
  ofBuffer 1732096 chunk3383 chunk3384 at3383_3384 at3384_3385 size3383_3384 buffer3383

private theorem buffer3384 : strictStarts anchor 512 1732608 (chunk3384.word ++ chunk3385.word) = true := by
  decide +kernel

theorem range3384 : coveredStarts anchor 512 1732608 (witness.drop 1732608) = true :=
  ofBuffer 1732608 chunk3384 chunk3385 at3384_3385 at3385_3386 size3384_3385 buffer3384

end ZiminF37.Lower
