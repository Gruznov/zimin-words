import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer1600 : strictStarts anchor 512 819200 (chunk1600.word ++ chunk1601.word) = true := by
  decide +kernel

theorem range1600 : coveredStarts anchor 512 819200 (witness.drop 819200) = true :=
  ofBuffer 819200 chunk1600 chunk1601 at1600_1601 at1601_1602 size1600_1601 buffer1600

private theorem buffer1601 : strictStarts anchor 512 819712 (chunk1601.word ++ chunk1602.word) = true := by
  decide +kernel

theorem range1601 : coveredStarts anchor 512 819712 (witness.drop 819712) = true :=
  ofBuffer 819712 chunk1601 chunk1602 at1601_1602 at1602_1603 size1601_1602 buffer1601

private theorem buffer1602 : strictStarts anchor 512 820224 (chunk1602.word ++ chunk1603.word) = true := by
  decide +kernel

theorem range1602 : coveredStarts anchor 512 820224 (witness.drop 820224) = true :=
  ofBuffer 820224 chunk1602 chunk1603 at1602_1603 at1603_1604 size1602_1603 buffer1602

private theorem buffer1603 : strictStarts anchor 512 820736 (chunk1603.word ++ chunk1604.word) = true := by
  decide +kernel

theorem range1603 : coveredStarts anchor 512 820736 (witness.drop 820736) = true :=
  ofBuffer 820736 chunk1603 chunk1604 at1603_1604 at1604_1605 size1603_1604 buffer1603

private theorem buffer1604 : strictStarts anchor 512 821248 (chunk1604.word ++ chunk1605.word) = true := by
  decide +kernel

theorem range1604 : coveredStarts anchor 512 821248 (witness.drop 821248) = true :=
  ofBuffer 821248 chunk1604 chunk1605 at1604_1605 at1605_1606 size1604_1605 buffer1604

private theorem buffer1605 : strictStarts anchor 512 821760 (chunk1605.word ++ chunk1606.word) = true := by
  decide +kernel

theorem range1605 : coveredStarts anchor 512 821760 (witness.drop 821760) = true :=
  ofBuffer 821760 chunk1605 chunk1606 at1605_1606 at1606_1607 size1605_1606 buffer1605

private theorem buffer1606 : strictStarts anchor 512 822272 (chunk1606.word ++ chunk1607.word) = true := by
  decide +kernel

theorem range1606 : coveredStarts anchor 512 822272 (witness.drop 822272) = true :=
  ofBuffer 822272 chunk1606 chunk1607 at1606_1607 at1607_1608 size1606_1607 buffer1606

private theorem buffer1607 : strictStarts anchor 512 822784 (chunk1607.word ++ chunk1608.word) = true := by
  decide +kernel

theorem range1607 : coveredStarts anchor 512 822784 (witness.drop 822784) = true :=
  ofBuffer 822784 chunk1607 chunk1608 at1607_1608 at1608_1609 size1607_1608 buffer1607

private theorem buffer1608 : strictStarts anchor 512 823296 (chunk1608.word ++ chunk1609.word) = true := by
  decide +kernel

theorem range1608 : coveredStarts anchor 512 823296 (witness.drop 823296) = true :=
  ofBuffer 823296 chunk1608 chunk1609 at1608_1609 at1609_1610 size1608_1609 buffer1608

private theorem buffer1609 : strictStarts anchor 512 823808 (chunk1609.word ++ chunk1610.word) = true := by
  decide +kernel

theorem range1609 : coveredStarts anchor 512 823808 (witness.drop 823808) = true :=
  ofBuffer 823808 chunk1609 chunk1610 at1609_1610 at1610_1611 size1609_1610 buffer1609

private theorem buffer1610 : strictStarts anchor 512 824320 (chunk1610.word ++ chunk1611.word) = true := by
  decide +kernel

theorem range1610 : coveredStarts anchor 512 824320 (witness.drop 824320) = true :=
  ofBuffer 824320 chunk1610 chunk1611 at1610_1611 at1611_1612 size1610_1611 buffer1610

private theorem buffer1611 : strictStarts anchor 512 824832 (chunk1611.word ++ chunk1612.word) = true := by
  decide +kernel

theorem range1611 : coveredStarts anchor 512 824832 (witness.drop 824832) = true :=
  ofBuffer 824832 chunk1611 chunk1612 at1611_1612 at1612_1613 size1611_1612 buffer1611

private theorem buffer1612 : strictStarts anchor 512 825344 (chunk1612.word ++ chunk1613.word) = true := by
  decide +kernel

theorem range1612 : coveredStarts anchor 512 825344 (witness.drop 825344) = true :=
  ofBuffer 825344 chunk1612 chunk1613 at1612_1613 at1613_1614 size1612_1613 buffer1612

private theorem buffer1613 : strictStarts anchor 512 825856 (chunk1613.word ++ chunk1614.word) = true := by
  decide +kernel

theorem range1613 : coveredStarts anchor 512 825856 (witness.drop 825856) = true :=
  ofBuffer 825856 chunk1613 chunk1614 at1613_1614 at1614_1615 size1613_1614 buffer1613

private theorem buffer1614 : strictStarts anchor 512 826368 (chunk1614.word ++ chunk1615.word) = true := by
  decide +kernel

theorem range1614 : coveredStarts anchor 512 826368 (witness.drop 826368) = true :=
  ofBuffer 826368 chunk1614 chunk1615 at1614_1615 at1615_1616 size1614_1615 buffer1614

private theorem buffer1615 : strictStarts anchor 512 826880 (chunk1615.word ++ chunk1616.word) = true := by
  decide +kernel

theorem range1615 : coveredStarts anchor 512 826880 (witness.drop 826880) = true :=
  ofBuffer 826880 chunk1615 chunk1616 at1615_1616 at1616_1617 size1615_1616 buffer1615

end ZiminF37.Lower
