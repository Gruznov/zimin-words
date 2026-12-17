import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer0400 : strictStarts anchor 512 204800 (chunk0400.word ++ chunk0401.word) = true := by
  decide +kernel

theorem range0400 : coveredStarts anchor 512 204800 (witness.drop 204800) = true :=
  ofBuffer 204800 chunk0400 chunk0401 at0400_0401 at0401_0402 size0400_0401 buffer0400

private theorem buffer0401 : strictStarts anchor 512 205312 (chunk0401.word ++ chunk0402.word) = true := by
  decide +kernel

theorem range0401 : coveredStarts anchor 512 205312 (witness.drop 205312) = true :=
  ofBuffer 205312 chunk0401 chunk0402 at0401_0402 at0402_0403 size0401_0402 buffer0401

private theorem buffer0402 : strictStarts anchor 512 205824 (chunk0402.word ++ chunk0403.word) = true := by
  decide +kernel

theorem range0402 : coveredStarts anchor 512 205824 (witness.drop 205824) = true :=
  ofBuffer 205824 chunk0402 chunk0403 at0402_0403 at0403_0404 size0402_0403 buffer0402

private theorem buffer0403 : strictStarts anchor 512 206336 (chunk0403.word ++ chunk0404.word) = true := by
  decide +kernel

theorem range0403 : coveredStarts anchor 512 206336 (witness.drop 206336) = true :=
  ofBuffer 206336 chunk0403 chunk0404 at0403_0404 at0404_0405 size0403_0404 buffer0403

private theorem buffer0404 : strictStarts anchor 512 206848 (chunk0404.word ++ chunk0405.word) = true := by
  decide +kernel

theorem range0404 : coveredStarts anchor 512 206848 (witness.drop 206848) = true :=
  ofBuffer 206848 chunk0404 chunk0405 at0404_0405 at0405_0406 size0404_0405 buffer0404

private theorem buffer0405 : strictStarts anchor 512 207360 (chunk0405.word ++ chunk0406.word) = true := by
  decide +kernel

theorem range0405 : coveredStarts anchor 512 207360 (witness.drop 207360) = true :=
  ofBuffer 207360 chunk0405 chunk0406 at0405_0406 at0406_0407 size0405_0406 buffer0405

private theorem buffer0406 : strictStarts anchor 512 207872 (chunk0406.word ++ chunk0407.word) = true := by
  decide +kernel

theorem range0406 : coveredStarts anchor 512 207872 (witness.drop 207872) = true :=
  ofBuffer 207872 chunk0406 chunk0407 at0406_0407 at0407_0408 size0406_0407 buffer0406

private theorem buffer0407 : strictStarts anchor 512 208384 (chunk0407.word ++ chunk0408.word) = true := by
  decide +kernel

theorem range0407 : coveredStarts anchor 512 208384 (witness.drop 208384) = true :=
  ofBuffer 208384 chunk0407 chunk0408 at0407_0408 at0408_0409 size0407_0408 buffer0407

private theorem buffer0408 : strictStarts anchor 512 208896 (chunk0408.word ++ chunk0409.word) = true := by
  decide +kernel

theorem range0408 : coveredStarts anchor 512 208896 (witness.drop 208896) = true :=
  ofBuffer 208896 chunk0408 chunk0409 at0408_0409 at0409_0410 size0408_0409 buffer0408

private theorem buffer0409 : strictStarts anchor 512 209408 (chunk0409.word ++ chunk0410.word) = true := by
  decide +kernel

theorem range0409 : coveredStarts anchor 512 209408 (witness.drop 209408) = true :=
  ofBuffer 209408 chunk0409 chunk0410 at0409_0410 at0410_0411 size0409_0410 buffer0409

private theorem buffer0410 : strictStarts anchor 512 209920 (chunk0410.word ++ chunk0411.word) = true := by
  decide +kernel

theorem range0410 : coveredStarts anchor 512 209920 (witness.drop 209920) = true :=
  ofBuffer 209920 chunk0410 chunk0411 at0410_0411 at0411_0412 size0410_0411 buffer0410

private theorem buffer0411 : strictStarts anchor 512 210432 (chunk0411.word ++ chunk0412.word) = true := by
  decide +kernel

theorem range0411 : coveredStarts anchor 512 210432 (witness.drop 210432) = true :=
  ofBuffer 210432 chunk0411 chunk0412 at0411_0412 at0412_0413 size0411_0412 buffer0411

private theorem buffer0412 : strictStarts anchor 512 210944 (chunk0412.word ++ chunk0413.word) = true := by
  decide +kernel

theorem range0412 : coveredStarts anchor 512 210944 (witness.drop 210944) = true :=
  ofBuffer 210944 chunk0412 chunk0413 at0412_0413 at0413_0414 size0412_0413 buffer0412

private theorem buffer0413 : strictStarts anchor 512 211456 (chunk0413.word ++ chunk0414.word) = true := by
  decide +kernel

theorem range0413 : coveredStarts anchor 512 211456 (witness.drop 211456) = true :=
  ofBuffer 211456 chunk0413 chunk0414 at0413_0414 at0414_0415 size0413_0414 buffer0413

private theorem buffer0414 : strictStarts anchor 512 211968 (chunk0414.word ++ chunk0415.word) = true := by
  decide +kernel

theorem range0414 : coveredStarts anchor 512 211968 (witness.drop 211968) = true :=
  ofBuffer 211968 chunk0414 chunk0415 at0414_0415 at0415_0416 size0414_0415 buffer0414

private theorem buffer0415 : strictStarts anchor 512 212480 (chunk0415.word ++ chunk0416.word) = true := by
  decide +kernel

theorem range0415 : coveredStarts anchor 512 212480 (witness.drop 212480) = true :=
  ofBuffer 212480 chunk0415 chunk0416 at0415_0416 at0416_0417 size0415_0416 buffer0415

end ZiminF37.Lower
