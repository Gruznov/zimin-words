import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer1694 : strictStarts anchor 512 867328 (chunk1694.word ++ chunk1695.word) = true := by
  decide +kernel

theorem range1694 : coveredStarts anchor 512 867328 (witness.drop 867328) = true :=
  ofBuffer 867328 chunk1694 chunk1695 at1694_1695 at1695_1696 size1694_1695 buffer1694

private theorem buffer1695 : strictStarts anchor 512 867840 (chunk1695.word ++ chunk1696.word) = true := by
  decide +kernel

theorem range1695 : coveredStarts anchor 512 867840 (witness.drop 867840) = true :=
  ofBuffer 867840 chunk1695 chunk1696 at1695_1696 at1696_1697 size1695_1696 buffer1695

private theorem buffer1696 : strictStarts anchor 512 868352 (chunk1696.word ++ chunk1697.word) = true := by
  decide +kernel

theorem range1696 : coveredStarts anchor 512 868352 (witness.drop 868352) = true :=
  ofBuffer 868352 chunk1696 chunk1697 at1696_1697 at1697_1698 size1696_1697 buffer1696

private theorem buffer1697 : strictStarts anchor 512 868864 (chunk1697.word ++ chunk1698.word) = true := by
  decide +kernel

theorem range1697 : coveredStarts anchor 512 868864 (witness.drop 868864) = true :=
  ofBuffer 868864 chunk1697 chunk1698 at1697_1698 at1698_1699 size1697_1698 buffer1697

end ZiminF37.Lower
