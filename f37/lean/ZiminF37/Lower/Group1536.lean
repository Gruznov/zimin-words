import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer1536 : strictStarts anchor 512 786432 (chunk1536.word ++ chunk1537.word) = true := by
  decide +kernel

theorem range1536 : coveredStarts anchor 512 786432 (witness.drop 786432) = true :=
  ofBuffer 786432 chunk1536 chunk1537 at1536_1537 at1537_1538 size1536_1537 buffer1536

private theorem buffer1537 : strictStarts anchor 512 786944 (chunk1537.word ++ chunk1538.word) = true := by
  decide +kernel

theorem range1537 : coveredStarts anchor 512 786944 (witness.drop 786944) = true :=
  ofBuffer 786944 chunk1537 chunk1538 at1537_1538 at1538_1539 size1537_1538 buffer1537

private theorem buffer1538 : strictStarts anchor 512 787456 (chunk1538.word ++ chunk1539.word) = true := by
  decide +kernel

theorem range1538 : coveredStarts anchor 512 787456 (witness.drop 787456) = true :=
  ofBuffer 787456 chunk1538 chunk1539 at1538_1539 at1539_1540 size1538_1539 buffer1538

private theorem buffer1539 : strictStarts anchor 512 787968 (chunk1539.word ++ chunk1540.word) = true := by
  decide +kernel

theorem range1539 : coveredStarts anchor 512 787968 (witness.drop 787968) = true :=
  ofBuffer 787968 chunk1539 chunk1540 at1539_1540 at1540_1541 size1539_1540 buffer1539

private theorem buffer1540 : strictStarts anchor 512 788480 (chunk1540.word ++ chunk1541.word) = true := by
  decide +kernel

theorem range1540 : coveredStarts anchor 512 788480 (witness.drop 788480) = true :=
  ofBuffer 788480 chunk1540 chunk1541 at1540_1541 at1541_1542 size1540_1541 buffer1540

private theorem buffer1541 : strictStarts anchor 512 788992 (chunk1541.word ++ chunk1542.word) = true := by
  decide +kernel

theorem range1541 : coveredStarts anchor 512 788992 (witness.drop 788992) = true :=
  ofBuffer 788992 chunk1541 chunk1542 at1541_1542 at1542_1543 size1541_1542 buffer1541

private theorem buffer1542 : strictStarts anchor 512 789504 (chunk1542.word ++ chunk1543.word) = true := by
  decide +kernel

theorem range1542 : coveredStarts anchor 512 789504 (witness.drop 789504) = true :=
  ofBuffer 789504 chunk1542 chunk1543 at1542_1543 at1543_1544 size1542_1543 buffer1542

private theorem buffer1543 : strictStarts anchor 512 790016 (chunk1543.word ++ chunk1544.word) = true := by
  decide +kernel

theorem range1543 : coveredStarts anchor 512 790016 (witness.drop 790016) = true :=
  ofBuffer 790016 chunk1543 chunk1544 at1543_1544 at1544_1545 size1543_1544 buffer1543

private theorem buffer1544 : strictStarts anchor 512 790528 (chunk1544.word ++ chunk1545.word) = true := by
  decide +kernel

theorem range1544 : coveredStarts anchor 512 790528 (witness.drop 790528) = true :=
  ofBuffer 790528 chunk1544 chunk1545 at1544_1545 at1545_1546 size1544_1545 buffer1544

private theorem buffer1545 : strictStarts anchor 512 791040 (chunk1545.word ++ chunk1546.word) = true := by
  decide +kernel

theorem range1545 : coveredStarts anchor 512 791040 (witness.drop 791040) = true :=
  ofBuffer 791040 chunk1545 chunk1546 at1545_1546 at1546_1547 size1545_1546 buffer1545

private theorem buffer1546 : strictStarts anchor 512 791552 (chunk1546.word ++ chunk1547.word) = true := by
  decide +kernel

theorem range1546 : coveredStarts anchor 512 791552 (witness.drop 791552) = true :=
  ofBuffer 791552 chunk1546 chunk1547 at1546_1547 at1547_1548 size1546_1547 buffer1546

private theorem buffer1547 : strictStarts anchor 512 792064 (chunk1547.word ++ chunk1548.word) = true := by
  decide +kernel

theorem range1547 : coveredStarts anchor 512 792064 (witness.drop 792064) = true :=
  ofBuffer 792064 chunk1547 chunk1548 at1547_1548 at1548_1549 size1547_1548 buffer1547

private theorem buffer1548 : strictStarts anchor 512 792576 (chunk1548.word ++ chunk1549.word) = true := by
  decide +kernel

theorem range1548 : coveredStarts anchor 512 792576 (witness.drop 792576) = true :=
  ofBuffer 792576 chunk1548 chunk1549 at1548_1549 at1549_1550 size1548_1549 buffer1548

private theorem buffer1549 : strictStarts anchor 512 793088 (chunk1549.word ++ chunk1550.word) = true := by
  decide +kernel

theorem range1549 : coveredStarts anchor 512 793088 (witness.drop 793088) = true :=
  ofBuffer 793088 chunk1549 chunk1550 at1549_1550 at1550_1551 size1549_1550 buffer1549

private theorem buffer1550 : strictStarts anchor 512 793600 (chunk1550.word ++ chunk1551.word) = true := by
  decide +kernel

theorem range1550 : coveredStarts anchor 512 793600 (witness.drop 793600) = true :=
  ofBuffer 793600 chunk1550 chunk1551 at1550_1551 at1551_1552 size1550_1551 buffer1550

private theorem buffer1551 : strictStarts anchor 512 794112 (chunk1551.word ++ chunk1552.word) = true := by
  decide +kernel

theorem range1551 : coveredStarts anchor 512 794112 (witness.drop 794112) = true :=
  ofBuffer 794112 chunk1551 chunk1552 at1551_1552 at1552_1553 size1551_1552 buffer1551

end ZiminF37.Lower
