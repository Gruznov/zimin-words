import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer1680 : strictStarts anchor 512 860160 (chunk1680.word ++ chunk1681.word) = true := by
  decide +kernel

theorem range1680 : coveredStarts anchor 512 860160 (witness.drop 860160) = true :=
  ofBuffer 860160 chunk1680 chunk1681 at1680_1681 at1681_1682 size1680_1681 buffer1680

private theorem buffer1681 : strictStarts anchor 512 860672 (chunk1681.word ++ chunk1682.word) = true := by
  decide +kernel

theorem range1681 : coveredStarts anchor 512 860672 (witness.drop 860672) = true :=
  ofBuffer 860672 chunk1681 chunk1682 at1681_1682 at1682_1683 size1681_1682 buffer1681

private theorem buffer1682 : strictStarts anchor 512 861184 (chunk1682.word ++ chunk1683.word) = true := by
  decide +kernel

theorem range1682 : coveredStarts anchor 512 861184 (witness.drop 861184) = true :=
  ofBuffer 861184 chunk1682 chunk1683 at1682_1683 at1683_1684 size1682_1683 buffer1682

private theorem buffer1683 : strictStarts anchor 512 861696 (chunk1683.word ++ chunk1684.word) = true := by
  decide +kernel

theorem range1683 : coveredStarts anchor 512 861696 (witness.drop 861696) = true :=
  ofBuffer 861696 chunk1683 chunk1684 at1683_1684 at1684_1685 size1683_1684 buffer1683

private theorem buffer1684 : strictStarts anchor 512 862208 (chunk1684.word ++ chunk1685.word) = true := by
  decide +kernel

theorem range1684 : coveredStarts anchor 512 862208 (witness.drop 862208) = true :=
  ofBuffer 862208 chunk1684 chunk1685 at1684_1685 at1685_1686 size1684_1685 buffer1684

private theorem buffer1685 : strictStarts anchor 512 862720 (chunk1685.word ++ chunk1686.word) = true := by
  decide +kernel

theorem range1685 : coveredStarts anchor 512 862720 (witness.drop 862720) = true :=
  ofBuffer 862720 chunk1685 chunk1686 at1685_1686 at1686_1687 size1685_1686 buffer1685

private theorem buffer1686 : strictStarts anchor 512 863232 (chunk1686.word ++ chunk1687.word) = true := by
  decide +kernel

theorem range1686 : coveredStarts anchor 512 863232 (witness.drop 863232) = true :=
  ofBuffer 863232 chunk1686 chunk1687 at1686_1687 at1687_1688 size1686_1687 buffer1686

private theorem buffer1687 : strictStarts anchor 512 863744 (chunk1687.word ++ chunk1688.word) = true := by
  decide +kernel

theorem range1687 : coveredStarts anchor 512 863744 (witness.drop 863744) = true :=
  ofBuffer 863744 chunk1687 chunk1688 at1687_1688 at1688_1689 size1687_1688 buffer1687

private theorem buffer1688 : strictStarts anchor 512 864256 (chunk1688.word ++ chunk1689.word) = true := by
  decide +kernel

theorem range1688 : coveredStarts anchor 512 864256 (witness.drop 864256) = true :=
  ofBuffer 864256 chunk1688 chunk1689 at1688_1689 at1689_1690 size1688_1689 buffer1688

private theorem buffer1689 : strictStarts anchor 512 864768 (chunk1689.word ++ chunk1690.word) = true := by
  decide +kernel

theorem range1689 : coveredStarts anchor 512 864768 (witness.drop 864768) = true :=
  ofBuffer 864768 chunk1689 chunk1690 at1689_1690 at1690_1691 size1689_1690 buffer1689

private theorem buffer1690 : strictStarts anchor 512 865280 (chunk1690.word ++ chunk1691.word) = true := by
  decide +kernel

theorem range1690 : coveredStarts anchor 512 865280 (witness.drop 865280) = true :=
  ofBuffer 865280 chunk1690 chunk1691 at1690_1691 at1691_1692 size1690_1691 buffer1690

private theorem buffer1691 : strictStarts anchor 512 865792 (chunk1691.word ++ chunk1692.word) = true := by
  decide +kernel

theorem range1691 : coveredStarts anchor 512 865792 (witness.drop 865792) = true :=
  ofBuffer 865792 chunk1691 chunk1692 at1691_1692 at1692_1693 size1691_1692 buffer1691

private theorem buffer1692 : strictStarts anchor 512 866304 (chunk1692.word ++ chunk1693.word) = true := by
  decide +kernel

theorem range1692 : coveredStarts anchor 512 866304 (witness.drop 866304) = true :=
  ofBuffer 866304 chunk1692 chunk1693 at1692_1693 at1693_1694 size1692_1693 buffer1692

private theorem buffer1693 : strictStarts anchor 512 866816 (chunk1693.word ++ chunk1694.word) = true := by
  decide +kernel

theorem range1693 : coveredStarts anchor 512 866816 (witness.drop 866816) = true :=
  ofBuffer 866816 chunk1693 chunk1694 at1693_1694 at1694_1695 size1693_1694 buffer1693

end ZiminF37.Lower
