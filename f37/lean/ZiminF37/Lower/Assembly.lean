import ZiminF37.Lower.Merge12

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem span3284_3337 : coveredStarts anchor 27136 1681408 (witness.drop 1681408) = true :=
  join 1681408 13312 13824 span3284_3310 span3310_3337

theorem span3338_3340 : coveredStarts anchor 1024 1709056 (witness.drop 1709056) = true :=
  join 1709056 512 512 range3338 range3339

theorem span3337_3340 : coveredStarts anchor 1536 1708544 (witness.drop 1708544) = true :=
  join 1708544 512 1024 range3337 span3338_3340

theorem span3341_3343 : coveredStarts anchor 1024 1710592 (witness.drop 1710592) = true :=
  join 1710592 512 512 range3341 range3342

theorem span3340_3343 : coveredStarts anchor 1536 1710080 (witness.drop 1710080) = true :=
  join 1710080 512 1024 range3340 span3341_3343

theorem span3337_3343 : coveredStarts anchor 3072 1708544 (witness.drop 1708544) = true :=
  join 1708544 1536 1536 span3337_3340 span3340_3343

theorem span3344_3346 : coveredStarts anchor 1024 1712128 (witness.drop 1712128) = true :=
  join 1712128 512 512 range3344 range3345

theorem span3343_3346 : coveredStarts anchor 1536 1711616 (witness.drop 1711616) = true :=
  join 1711616 512 1024 range3343 span3344_3346

theorem span3346_3348 : coveredStarts anchor 1024 1713152 (witness.drop 1713152) = true :=
  join 1713152 512 512 range3346 range3347

theorem span3348_3350 : coveredStarts anchor 1024 1714176 (witness.drop 1714176) = true :=
  join 1714176 512 512 range3348 range3349

theorem span3346_3350 : coveredStarts anchor 2048 1713152 (witness.drop 1713152) = true :=
  join 1713152 1024 1024 span3346_3348 span3348_3350

theorem span3343_3350 : coveredStarts anchor 3584 1711616 (witness.drop 1711616) = true :=
  join 1711616 1536 2048 span3343_3346 span3346_3350

theorem span3337_3350 : coveredStarts anchor 6656 1708544 (witness.drop 1708544) = true :=
  join 1708544 3072 3584 span3337_3343 span3343_3350

theorem span3351_3353 : coveredStarts anchor 1024 1715712 (witness.drop 1715712) = true :=
  join 1715712 512 512 range3351 range3352

theorem span3350_3353 : coveredStarts anchor 1536 1715200 (witness.drop 1715200) = true :=
  join 1715200 512 1024 range3350 span3351_3353

theorem span3354_3356 : coveredStarts anchor 1024 1717248 (witness.drop 1717248) = true :=
  join 1717248 512 512 range3354 range3355

theorem span3353_3356 : coveredStarts anchor 1536 1716736 (witness.drop 1716736) = true :=
  join 1716736 512 1024 range3353 span3354_3356

theorem span3350_3356 : coveredStarts anchor 3072 1715200 (witness.drop 1715200) = true :=
  join 1715200 1536 1536 span3350_3353 span3353_3356

theorem span3357_3359 : coveredStarts anchor 1024 1718784 (witness.drop 1718784) = true :=
  join 1718784 512 512 range3357 range3358

theorem span3356_3359 : coveredStarts anchor 1536 1718272 (witness.drop 1718272) = true :=
  join 1718272 512 1024 range3356 span3357_3359

theorem span3359_3361 : coveredStarts anchor 1024 1719808 (witness.drop 1719808) = true :=
  join 1719808 512 512 range3359 range3360

theorem span3361_3363 : coveredStarts anchor 1024 1720832 (witness.drop 1720832) = true :=
  join 1720832 512 512 range3361 range3362

theorem span3359_3363 : coveredStarts anchor 2048 1719808 (witness.drop 1719808) = true :=
  join 1719808 1024 1024 span3359_3361 span3361_3363

theorem span3356_3363 : coveredStarts anchor 3584 1718272 (witness.drop 1718272) = true :=
  join 1718272 1536 2048 span3356_3359 span3359_3363

theorem span3350_3363 : coveredStarts anchor 6656 1715200 (witness.drop 1715200) = true :=
  join 1715200 3072 3584 span3350_3356 span3356_3363

theorem span3337_3363 : coveredStarts anchor 13312 1708544 (witness.drop 1708544) = true :=
  join 1708544 6656 6656 span3337_3350 span3350_3363

theorem span3364_3366 : coveredStarts anchor 1024 1722368 (witness.drop 1722368) = true :=
  join 1722368 512 512 range3364 range3365

theorem span3363_3366 : coveredStarts anchor 1536 1721856 (witness.drop 1721856) = true :=
  join 1721856 512 1024 range3363 span3364_3366

theorem span3367_3369 : coveredStarts anchor 1024 1723904 (witness.drop 1723904) = true :=
  join 1723904 512 512 range3367 range3368

theorem span3366_3369 : coveredStarts anchor 1536 1723392 (witness.drop 1723392) = true :=
  join 1723392 512 1024 range3366 span3367_3369

theorem span3363_3369 : coveredStarts anchor 3072 1721856 (witness.drop 1721856) = true :=
  join 1721856 1536 1536 span3363_3366 span3366_3369

theorem span3370_3372 : coveredStarts anchor 1024 1725440 (witness.drop 1725440) = true :=
  join 1725440 512 512 range3370 range3371

theorem span3369_3372 : coveredStarts anchor 1536 1724928 (witness.drop 1724928) = true :=
  join 1724928 512 1024 range3369 span3370_3372

theorem span3372_3374 : coveredStarts anchor 1024 1726464 (witness.drop 1726464) = true :=
  join 1726464 512 512 range3372 range3373

theorem span3374_3376 : coveredStarts anchor 1024 1727488 (witness.drop 1727488) = true :=
  join 1727488 512 512 range3374 range3375

theorem span3372_3376 : coveredStarts anchor 2048 1726464 (witness.drop 1726464) = true :=
  join 1726464 1024 1024 span3372_3374 span3374_3376

theorem span3369_3376 : coveredStarts anchor 3584 1724928 (witness.drop 1724928) = true :=
  join 1724928 1536 2048 span3369_3372 span3372_3376

theorem span3363_3376 : coveredStarts anchor 6656 1721856 (witness.drop 1721856) = true :=
  join 1721856 3072 3584 span3363_3369 span3369_3376

theorem span3377_3379 : coveredStarts anchor 1024 1729024 (witness.drop 1729024) = true :=
  join 1729024 512 512 range3377 range3378

theorem span3376_3379 : coveredStarts anchor 1536 1728512 (witness.drop 1728512) = true :=
  join 1728512 512 1024 range3376 span3377_3379

theorem span3379_3381 : coveredStarts anchor 1024 1730048 (witness.drop 1730048) = true :=
  join 1730048 512 512 range3379 range3380

theorem span3381_3383 : coveredStarts anchor 1024 1731072 (witness.drop 1731072) = true :=
  join 1731072 512 512 range3381 range3382

theorem span3379_3383 : coveredStarts anchor 2048 1730048 (witness.drop 1730048) = true :=
  join 1730048 1024 1024 span3379_3381 span3381_3383

theorem span3376_3383 : coveredStarts anchor 3584 1728512 (witness.drop 1728512) = true :=
  join 1728512 1536 2048 span3376_3379 span3379_3383

theorem span3384_3386 : coveredStarts anchor 1024 1732608 (witness.drop 1732608) = true :=
  join 1732608 512 512 range3384 range3385

theorem span3383_3386 : coveredStarts anchor 1536 1732096 (witness.drop 1732096) = true :=
  join 1732096 512 1024 range3383 span3384_3386

theorem span3386_3388 : coveredStarts anchor 1024 1733632 (witness.drop 1733632) = true :=
  join 1733632 512 512 range3386 range3387

theorem span3388_3390 : coveredStarts anchor 1036 1734656 (witness.drop 1734656) = true :=
  join 1734656 512 524 range3388 pilot3389

theorem span3386_3390 : coveredStarts anchor 2060 1733632 (witness.drop 1733632) = true :=
  join 1733632 1024 1036 span3386_3388 span3388_3390

theorem span3383_3390 : coveredStarts anchor 3596 1732096 (witness.drop 1732096) = true :=
  join 1732096 1536 2060 span3383_3386 span3386_3390

theorem span3376_3390 : coveredStarts anchor 7180 1728512 (witness.drop 1728512) = true :=
  join 1728512 3584 3596 span3376_3383 span3383_3390

theorem span3363_3390 : coveredStarts anchor 13836 1721856 (witness.drop 1721856) = true :=
  join 1721856 6656 7180 span3363_3376 span3376_3390

theorem span3337_3390 : coveredStarts anchor 27148 1708544 (witness.drop 1708544) = true :=
  join 1708544 13312 13836 span3337_3363 span3363_3390

theorem span3284_3390 : coveredStarts anchor 54284 1681408 (witness.drop 1681408) = true :=
  join 1681408 27136 27148 span3284_3337 span3337_3390

theorem span3178_3390 : coveredStarts anchor 108556 1627136 (witness.drop 1627136) = true :=
  join 1627136 54272 54284 span3178_3284 span3284_3390

theorem span2966_3390 : coveredStarts anchor 217100 1518592 (witness.drop 1518592) = true :=
  join 1518592 108544 108556 span2966_3178 span3178_3390

theorem span2542_3390 : coveredStarts anchor 434188 1301504 (witness.drop 1301504) = true :=
  join 1301504 217088 217100 span2542_2966 span2966_3390

theorem span1695_3390 : coveredStarts anchor 867852 867840 (witness.drop 867840) = true :=
  join 867840 433664 434188 span1695_2542 span2542_3390

theorem span0000_3390 : coveredStarts anchor 1735692 0 (witness.drop 0) = true :=
  join 0 867840 867852 span0000_1695 span1695_3390

end ZiminF37.Lower
