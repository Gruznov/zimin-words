import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer1440 : strictStarts anchor 512 737280 (chunk1440.word ++ chunk1441.word) = true := by
  decide +kernel

theorem range1440 : coveredStarts anchor 512 737280 (witness.drop 737280) = true :=
  ofBuffer 737280 chunk1440 chunk1441 at1440_1441 at1441_1442 size1440_1441 buffer1440

private theorem buffer1441 : strictStarts anchor 512 737792 (chunk1441.word ++ chunk1442.word) = true := by
  decide +kernel

theorem range1441 : coveredStarts anchor 512 737792 (witness.drop 737792) = true :=
  ofBuffer 737792 chunk1441 chunk1442 at1441_1442 at1442_1443 size1441_1442 buffer1441

private theorem buffer1442 : strictStarts anchor 512 738304 (chunk1442.word ++ chunk1443.word) = true := by
  decide +kernel

theorem range1442 : coveredStarts anchor 512 738304 (witness.drop 738304) = true :=
  ofBuffer 738304 chunk1442 chunk1443 at1442_1443 at1443_1444 size1442_1443 buffer1442

private theorem buffer1443 : strictStarts anchor 512 738816 (chunk1443.word ++ chunk1444.word) = true := by
  decide +kernel

theorem range1443 : coveredStarts anchor 512 738816 (witness.drop 738816) = true :=
  ofBuffer 738816 chunk1443 chunk1444 at1443_1444 at1444_1445 size1443_1444 buffer1443

private theorem buffer1444 : strictStarts anchor 512 739328 (chunk1444.word ++ chunk1445.word) = true := by
  decide +kernel

theorem range1444 : coveredStarts anchor 512 739328 (witness.drop 739328) = true :=
  ofBuffer 739328 chunk1444 chunk1445 at1444_1445 at1445_1446 size1444_1445 buffer1444

private theorem buffer1445 : strictStarts anchor 512 739840 (chunk1445.word ++ chunk1446.word) = true := by
  decide +kernel

theorem range1445 : coveredStarts anchor 512 739840 (witness.drop 739840) = true :=
  ofBuffer 739840 chunk1445 chunk1446 at1445_1446 at1446_1447 size1445_1446 buffer1445

private theorem buffer1446 : strictStarts anchor 512 740352 (chunk1446.word ++ chunk1447.word) = true := by
  decide +kernel

theorem range1446 : coveredStarts anchor 512 740352 (witness.drop 740352) = true :=
  ofBuffer 740352 chunk1446 chunk1447 at1446_1447 at1447_1448 size1446_1447 buffer1446

private theorem buffer1447 : strictStarts anchor 512 740864 (chunk1447.word ++ chunk1448.word) = true := by
  decide +kernel

theorem range1447 : coveredStarts anchor 512 740864 (witness.drop 740864) = true :=
  ofBuffer 740864 chunk1447 chunk1448 at1447_1448 at1448_1449 size1447_1448 buffer1447

private theorem buffer1448 : strictStarts anchor 512 741376 (chunk1448.word ++ chunk1449.word) = true := by
  decide +kernel

theorem range1448 : coveredStarts anchor 512 741376 (witness.drop 741376) = true :=
  ofBuffer 741376 chunk1448 chunk1449 at1448_1449 at1449_1450 size1448_1449 buffer1448

private theorem buffer1449 : strictStarts anchor 512 741888 (chunk1449.word ++ chunk1450.word) = true := by
  decide +kernel

theorem range1449 : coveredStarts anchor 512 741888 (witness.drop 741888) = true :=
  ofBuffer 741888 chunk1449 chunk1450 at1449_1450 at1450_1451 size1449_1450 buffer1449

private theorem buffer1450 : strictStarts anchor 512 742400 (chunk1450.word ++ chunk1451.word) = true := by
  decide +kernel

theorem range1450 : coveredStarts anchor 512 742400 (witness.drop 742400) = true :=
  ofBuffer 742400 chunk1450 chunk1451 at1450_1451 at1451_1452 size1450_1451 buffer1450

private theorem buffer1451 : strictStarts anchor 512 742912 (chunk1451.word ++ chunk1452.word) = true := by
  decide +kernel

theorem range1451 : coveredStarts anchor 512 742912 (witness.drop 742912) = true :=
  ofBuffer 742912 chunk1451 chunk1452 at1451_1452 at1452_1453 size1451_1452 buffer1451

private theorem buffer1452 : strictStarts anchor 512 743424 (chunk1452.word ++ chunk1453.word) = true := by
  decide +kernel

theorem range1452 : coveredStarts anchor 512 743424 (witness.drop 743424) = true :=
  ofBuffer 743424 chunk1452 chunk1453 at1452_1453 at1453_1454 size1452_1453 buffer1452

private theorem buffer1453 : strictStarts anchor 512 743936 (chunk1453.word ++ chunk1454.word) = true := by
  decide +kernel

theorem range1453 : coveredStarts anchor 512 743936 (witness.drop 743936) = true :=
  ofBuffer 743936 chunk1453 chunk1454 at1453_1454 at1454_1455 size1453_1454 buffer1453

private theorem buffer1454 : strictStarts anchor 512 744448 (chunk1454.word ++ chunk1455.word) = true := by
  decide +kernel

theorem range1454 : coveredStarts anchor 512 744448 (witness.drop 744448) = true :=
  ofBuffer 744448 chunk1454 chunk1455 at1454_1455 at1455_1456 size1454_1455 buffer1454

private theorem buffer1455 : strictStarts anchor 512 744960 (chunk1455.word ++ chunk1456.word) = true := by
  decide +kernel

theorem range1455 : coveredStarts anchor 512 744960 (witness.drop 744960) = true :=
  ofBuffer 744960 chunk1455 chunk1456 at1455_1456 at1456_1457 size1455_1456 buffer1455

end ZiminF37.Lower
