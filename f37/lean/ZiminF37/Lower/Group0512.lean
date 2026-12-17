import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer0512 : strictStarts anchor 512 262144 (chunk0512.word ++ chunk0513.word) = true := by
  decide +kernel

theorem range0512 : coveredStarts anchor 512 262144 (witness.drop 262144) = true :=
  ofBuffer 262144 chunk0512 chunk0513 at0512_0513 at0513_0514 size0512_0513 buffer0512

private theorem buffer0513 : strictStarts anchor 512 262656 (chunk0513.word ++ chunk0514.word) = true := by
  decide +kernel

theorem range0513 : coveredStarts anchor 512 262656 (witness.drop 262656) = true :=
  ofBuffer 262656 chunk0513 chunk0514 at0513_0514 at0514_0515 size0513_0514 buffer0513

private theorem buffer0514 : strictStarts anchor 512 263168 (chunk0514.word ++ chunk0515.word) = true := by
  decide +kernel

theorem range0514 : coveredStarts anchor 512 263168 (witness.drop 263168) = true :=
  ofBuffer 263168 chunk0514 chunk0515 at0514_0515 at0515_0516 size0514_0515 buffer0514

private theorem buffer0515 : strictStarts anchor 512 263680 (chunk0515.word ++ chunk0516.word) = true := by
  decide +kernel

theorem range0515 : coveredStarts anchor 512 263680 (witness.drop 263680) = true :=
  ofBuffer 263680 chunk0515 chunk0516 at0515_0516 at0516_0517 size0515_0516 buffer0515

private theorem buffer0516 : strictStarts anchor 512 264192 (chunk0516.word ++ chunk0517.word) = true := by
  decide +kernel

theorem range0516 : coveredStarts anchor 512 264192 (witness.drop 264192) = true :=
  ofBuffer 264192 chunk0516 chunk0517 at0516_0517 at0517_0518 size0516_0517 buffer0516

private theorem buffer0517 : strictStarts anchor 512 264704 (chunk0517.word ++ chunk0518.word) = true := by
  decide +kernel

theorem range0517 : coveredStarts anchor 512 264704 (witness.drop 264704) = true :=
  ofBuffer 264704 chunk0517 chunk0518 at0517_0518 at0518_0519 size0517_0518 buffer0517

private theorem buffer0518 : strictStarts anchor 512 265216 (chunk0518.word ++ chunk0519.word) = true := by
  decide +kernel

theorem range0518 : coveredStarts anchor 512 265216 (witness.drop 265216) = true :=
  ofBuffer 265216 chunk0518 chunk0519 at0518_0519 at0519_0520 size0518_0519 buffer0518

private theorem buffer0519 : strictStarts anchor 512 265728 (chunk0519.word ++ chunk0520.word) = true := by
  decide +kernel

theorem range0519 : coveredStarts anchor 512 265728 (witness.drop 265728) = true :=
  ofBuffer 265728 chunk0519 chunk0520 at0519_0520 at0520_0521 size0519_0520 buffer0519

private theorem buffer0520 : strictStarts anchor 512 266240 (chunk0520.word ++ chunk0521.word) = true := by
  decide +kernel

theorem range0520 : coveredStarts anchor 512 266240 (witness.drop 266240) = true :=
  ofBuffer 266240 chunk0520 chunk0521 at0520_0521 at0521_0522 size0520_0521 buffer0520

private theorem buffer0521 : strictStarts anchor 512 266752 (chunk0521.word ++ chunk0522.word) = true := by
  decide +kernel

theorem range0521 : coveredStarts anchor 512 266752 (witness.drop 266752) = true :=
  ofBuffer 266752 chunk0521 chunk0522 at0521_0522 at0522_0523 size0521_0522 buffer0521

private theorem buffer0522 : strictStarts anchor 512 267264 (chunk0522.word ++ chunk0523.word) = true := by
  decide +kernel

theorem range0522 : coveredStarts anchor 512 267264 (witness.drop 267264) = true :=
  ofBuffer 267264 chunk0522 chunk0523 at0522_0523 at0523_0524 size0522_0523 buffer0522

private theorem buffer0523 : strictStarts anchor 512 267776 (chunk0523.word ++ chunk0524.word) = true := by
  decide +kernel

theorem range0523 : coveredStarts anchor 512 267776 (witness.drop 267776) = true :=
  ofBuffer 267776 chunk0523 chunk0524 at0523_0524 at0524_0525 size0523_0524 buffer0523

private theorem buffer0524 : strictStarts anchor 512 268288 (chunk0524.word ++ chunk0525.word) = true := by
  decide +kernel

theorem range0524 : coveredStarts anchor 512 268288 (witness.drop 268288) = true :=
  ofBuffer 268288 chunk0524 chunk0525 at0524_0525 at0525_0526 size0524_0525 buffer0524

private theorem buffer0525 : strictStarts anchor 512 268800 (chunk0525.word ++ chunk0526.word) = true := by
  decide +kernel

theorem range0525 : coveredStarts anchor 512 268800 (witness.drop 268800) = true :=
  ofBuffer 268800 chunk0525 chunk0526 at0525_0526 at0526_0527 size0525_0526 buffer0525

private theorem buffer0526 : strictStarts anchor 512 269312 (chunk0526.word ++ chunk0527.word) = true := by
  decide +kernel

theorem range0526 : coveredStarts anchor 512 269312 (witness.drop 269312) = true :=
  ofBuffer 269312 chunk0526 chunk0527 at0526_0527 at0527_0528 size0526_0527 buffer0526

private theorem buffer0527 : strictStarts anchor 512 269824 (chunk0527.word ++ chunk0528.word) = true := by
  decide +kernel

theorem range0527 : coveredStarts anchor 512 269824 (witness.drop 269824) = true :=
  ofBuffer 269824 chunk0527 chunk0528 at0527_0528 at0528_0529 size0527_0528 buffer0527

end ZiminF37.Lower
