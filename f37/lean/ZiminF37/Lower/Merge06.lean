import ZiminF37.Lower.Merge05

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem span1543_1545 : coveredStarts anchor 1024 790016 (witness.drop 790016) = true :=
  join 790016 512 512 range1543 range1544

theorem span1542_1545 : coveredStarts anchor 1536 789504 (witness.drop 789504) = true :=
  join 789504 512 1024 range1542 span1543_1545

theorem span1545_1547 : coveredStarts anchor 1024 791040 (witness.drop 791040) = true :=
  join 791040 512 512 range1545 range1546

theorem span1547_1549 : coveredStarts anchor 1024 792064 (witness.drop 792064) = true :=
  join 792064 512 512 range1547 range1548

theorem span1545_1549 : coveredStarts anchor 2048 791040 (witness.drop 791040) = true :=
  join 791040 1024 1024 span1545_1547 span1547_1549

theorem span1542_1549 : coveredStarts anchor 3584 789504 (witness.drop 789504) = true :=
  join 789504 1536 2048 span1542_1545 span1545_1549

theorem span1536_1549 : coveredStarts anchor 6656 786432 (witness.drop 786432) = true :=
  join 786432 3072 3584 span1536_1542 span1542_1549

theorem span1550_1552 : coveredStarts anchor 1024 793600 (witness.drop 793600) = true :=
  join 793600 512 512 range1550 range1551

theorem span1549_1552 : coveredStarts anchor 1536 793088 (witness.drop 793088) = true :=
  join 793088 512 1024 range1549 span1550_1552

theorem span1553_1555 : coveredStarts anchor 1024 795136 (witness.drop 795136) = true :=
  join 795136 512 512 range1553 range1554

theorem span1552_1555 : coveredStarts anchor 1536 794624 (witness.drop 794624) = true :=
  join 794624 512 1024 range1552 span1553_1555

theorem span1549_1555 : coveredStarts anchor 3072 793088 (witness.drop 793088) = true :=
  join 793088 1536 1536 span1549_1552 span1552_1555

theorem span1556_1558 : coveredStarts anchor 1024 796672 (witness.drop 796672) = true :=
  join 796672 512 512 range1556 range1557

theorem span1555_1558 : coveredStarts anchor 1536 796160 (witness.drop 796160) = true :=
  join 796160 512 1024 range1555 span1556_1558

theorem span1558_1560 : coveredStarts anchor 1024 797696 (witness.drop 797696) = true :=
  join 797696 512 512 range1558 range1559

theorem span1560_1562 : coveredStarts anchor 1024 798720 (witness.drop 798720) = true :=
  join 798720 512 512 range1560 range1561

theorem span1558_1562 : coveredStarts anchor 2048 797696 (witness.drop 797696) = true :=
  join 797696 1024 1024 span1558_1560 span1560_1562

theorem span1555_1562 : coveredStarts anchor 3584 796160 (witness.drop 796160) = true :=
  join 796160 1536 2048 span1555_1558 span1558_1562

theorem span1549_1562 : coveredStarts anchor 6656 793088 (witness.drop 793088) = true :=
  join 793088 3072 3584 span1549_1555 span1555_1562

theorem span1536_1562 : coveredStarts anchor 13312 786432 (witness.drop 786432) = true :=
  join 786432 6656 6656 span1536_1549 span1549_1562

theorem span1563_1565 : coveredStarts anchor 1024 800256 (witness.drop 800256) = true :=
  join 800256 512 512 range1563 range1564

theorem span1562_1565 : coveredStarts anchor 1536 799744 (witness.drop 799744) = true :=
  join 799744 512 1024 range1562 span1563_1565

theorem span1566_1568 : coveredStarts anchor 1024 801792 (witness.drop 801792) = true :=
  join 801792 512 512 range1566 range1567

theorem span1565_1568 : coveredStarts anchor 1536 801280 (witness.drop 801280) = true :=
  join 801280 512 1024 range1565 span1566_1568

theorem span1562_1568 : coveredStarts anchor 3072 799744 (witness.drop 799744) = true :=
  join 799744 1536 1536 span1562_1565 span1565_1568

theorem span1569_1571 : coveredStarts anchor 1024 803328 (witness.drop 803328) = true :=
  join 803328 512 512 range1569 range1570

theorem span1568_1571 : coveredStarts anchor 1536 802816 (witness.drop 802816) = true :=
  join 802816 512 1024 range1568 span1569_1571

theorem span1571_1573 : coveredStarts anchor 1024 804352 (witness.drop 804352) = true :=
  join 804352 512 512 range1571 range1572

theorem span1573_1575 : coveredStarts anchor 1024 805376 (witness.drop 805376) = true :=
  join 805376 512 512 range1573 range1574

theorem span1571_1575 : coveredStarts anchor 2048 804352 (witness.drop 804352) = true :=
  join 804352 1024 1024 span1571_1573 span1573_1575

theorem span1568_1575 : coveredStarts anchor 3584 802816 (witness.drop 802816) = true :=
  join 802816 1536 2048 span1568_1571 span1571_1575

theorem span1562_1575 : coveredStarts anchor 6656 799744 (witness.drop 799744) = true :=
  join 799744 3072 3584 span1562_1568 span1568_1575

theorem span1576_1578 : coveredStarts anchor 1024 806912 (witness.drop 806912) = true :=
  join 806912 512 512 range1576 range1577

theorem span1575_1578 : coveredStarts anchor 1536 806400 (witness.drop 806400) = true :=
  join 806400 512 1024 range1575 span1576_1578

theorem span1578_1580 : coveredStarts anchor 1024 807936 (witness.drop 807936) = true :=
  join 807936 512 512 range1578 range1579

theorem span1580_1582 : coveredStarts anchor 1024 808960 (witness.drop 808960) = true :=
  join 808960 512 512 range1580 range1581

theorem span1578_1582 : coveredStarts anchor 2048 807936 (witness.drop 807936) = true :=
  join 807936 1024 1024 span1578_1580 span1580_1582

theorem span1575_1582 : coveredStarts anchor 3584 806400 (witness.drop 806400) = true :=
  join 806400 1536 2048 span1575_1578 span1578_1582

theorem span1583_1585 : coveredStarts anchor 1024 810496 (witness.drop 810496) = true :=
  join 810496 512 512 range1583 range1584

theorem span1582_1585 : coveredStarts anchor 1536 809984 (witness.drop 809984) = true :=
  join 809984 512 1024 range1582 span1583_1585

theorem span1585_1587 : coveredStarts anchor 1024 811520 (witness.drop 811520) = true :=
  join 811520 512 512 range1585 range1586

theorem span1587_1589 : coveredStarts anchor 1024 812544 (witness.drop 812544) = true :=
  join 812544 512 512 range1587 range1588

theorem span1585_1589 : coveredStarts anchor 2048 811520 (witness.drop 811520) = true :=
  join 811520 1024 1024 span1585_1587 span1587_1589

theorem span1582_1589 : coveredStarts anchor 3584 809984 (witness.drop 809984) = true :=
  join 809984 1536 2048 span1582_1585 span1585_1589

theorem span1575_1589 : coveredStarts anchor 7168 806400 (witness.drop 806400) = true :=
  join 806400 3584 3584 span1575_1582 span1582_1589

theorem span1562_1589 : coveredStarts anchor 13824 799744 (witness.drop 799744) = true :=
  join 799744 6656 7168 span1562_1575 span1575_1589

theorem span1536_1589 : coveredStarts anchor 27136 786432 (witness.drop 786432) = true :=
  join 786432 13312 13824 span1536_1562 span1562_1589

theorem span1483_1589 : coveredStarts anchor 54272 759296 (witness.drop 759296) = true :=
  join 759296 27136 27136 span1483_1536 span1536_1589

theorem span1590_1592 : coveredStarts anchor 1024 814080 (witness.drop 814080) = true :=
  join 814080 512 512 range1590 range1591

theorem span1589_1592 : coveredStarts anchor 1536 813568 (witness.drop 813568) = true :=
  join 813568 512 1024 range1589 span1590_1592

theorem span1593_1595 : coveredStarts anchor 1024 815616 (witness.drop 815616) = true :=
  join 815616 512 512 range1593 range1594

theorem span1592_1595 : coveredStarts anchor 1536 815104 (witness.drop 815104) = true :=
  join 815104 512 1024 range1592 span1593_1595

theorem span1589_1595 : coveredStarts anchor 3072 813568 (witness.drop 813568) = true :=
  join 813568 1536 1536 span1589_1592 span1592_1595

theorem span1596_1598 : coveredStarts anchor 1024 817152 (witness.drop 817152) = true :=
  join 817152 512 512 range1596 range1597

theorem span1595_1598 : coveredStarts anchor 1536 816640 (witness.drop 816640) = true :=
  join 816640 512 1024 range1595 span1596_1598

theorem span1598_1600 : coveredStarts anchor 1024 818176 (witness.drop 818176) = true :=
  join 818176 512 512 range1598 range1599

theorem span1600_1602 : coveredStarts anchor 1024 819200 (witness.drop 819200) = true :=
  join 819200 512 512 range1600 range1601

theorem span1598_1602 : coveredStarts anchor 2048 818176 (witness.drop 818176) = true :=
  join 818176 1024 1024 span1598_1600 span1600_1602

theorem span1595_1602 : coveredStarts anchor 3584 816640 (witness.drop 816640) = true :=
  join 816640 1536 2048 span1595_1598 span1598_1602

theorem span1589_1602 : coveredStarts anchor 6656 813568 (witness.drop 813568) = true :=
  join 813568 3072 3584 span1589_1595 span1595_1602

theorem span1603_1605 : coveredStarts anchor 1024 820736 (witness.drop 820736) = true :=
  join 820736 512 512 range1603 range1604

theorem span1602_1605 : coveredStarts anchor 1536 820224 (witness.drop 820224) = true :=
  join 820224 512 1024 range1602 span1603_1605

theorem span1606_1608 : coveredStarts anchor 1024 822272 (witness.drop 822272) = true :=
  join 822272 512 512 range1606 range1607

theorem span1605_1608 : coveredStarts anchor 1536 821760 (witness.drop 821760) = true :=
  join 821760 512 1024 range1605 span1606_1608

theorem span1602_1608 : coveredStarts anchor 3072 820224 (witness.drop 820224) = true :=
  join 820224 1536 1536 span1602_1605 span1605_1608

theorem span1609_1611 : coveredStarts anchor 1024 823808 (witness.drop 823808) = true :=
  join 823808 512 512 range1609 range1610

theorem span1608_1611 : coveredStarts anchor 1536 823296 (witness.drop 823296) = true :=
  join 823296 512 1024 range1608 span1609_1611

theorem span1611_1613 : coveredStarts anchor 1024 824832 (witness.drop 824832) = true :=
  join 824832 512 512 range1611 range1612

theorem span1613_1615 : coveredStarts anchor 1024 825856 (witness.drop 825856) = true :=
  join 825856 512 512 range1613 range1614

theorem span1611_1615 : coveredStarts anchor 2048 824832 (witness.drop 824832) = true :=
  join 824832 1024 1024 span1611_1613 span1613_1615

theorem span1608_1615 : coveredStarts anchor 3584 823296 (witness.drop 823296) = true :=
  join 823296 1536 2048 span1608_1611 span1611_1615

theorem span1602_1615 : coveredStarts anchor 6656 820224 (witness.drop 820224) = true :=
  join 820224 3072 3584 span1602_1608 span1608_1615

theorem span1589_1615 : coveredStarts anchor 13312 813568 (witness.drop 813568) = true :=
  join 813568 6656 6656 span1589_1602 span1602_1615

theorem span1616_1618 : coveredStarts anchor 1024 827392 (witness.drop 827392) = true :=
  join 827392 512 512 range1616 range1617

theorem span1615_1618 : coveredStarts anchor 1536 826880 (witness.drop 826880) = true :=
  join 826880 512 1024 range1615 span1616_1618

theorem span1619_1621 : coveredStarts anchor 1024 828928 (witness.drop 828928) = true :=
  join 828928 512 512 range1619 range1620

theorem span1618_1621 : coveredStarts anchor 1536 828416 (witness.drop 828416) = true :=
  join 828416 512 1024 range1618 span1619_1621

theorem span1615_1621 : coveredStarts anchor 3072 826880 (witness.drop 826880) = true :=
  join 826880 1536 1536 span1615_1618 span1618_1621

theorem span1622_1624 : coveredStarts anchor 1024 830464 (witness.drop 830464) = true :=
  join 830464 512 512 range1622 range1623

theorem span1621_1624 : coveredStarts anchor 1536 829952 (witness.drop 829952) = true :=
  join 829952 512 1024 range1621 span1622_1624

theorem span1624_1626 : coveredStarts anchor 1024 831488 (witness.drop 831488) = true :=
  join 831488 512 512 range1624 range1625

theorem span1626_1628 : coveredStarts anchor 1024 832512 (witness.drop 832512) = true :=
  join 832512 512 512 range1626 range1627

theorem span1624_1628 : coveredStarts anchor 2048 831488 (witness.drop 831488) = true :=
  join 831488 1024 1024 span1624_1626 span1626_1628

theorem span1621_1628 : coveredStarts anchor 3584 829952 (witness.drop 829952) = true :=
  join 829952 1536 2048 span1621_1624 span1624_1628

theorem span1615_1628 : coveredStarts anchor 6656 826880 (witness.drop 826880) = true :=
  join 826880 3072 3584 span1615_1621 span1621_1628

theorem span1629_1631 : coveredStarts anchor 1024 834048 (witness.drop 834048) = true :=
  join 834048 512 512 range1629 range1630

theorem span1628_1631 : coveredStarts anchor 1536 833536 (witness.drop 833536) = true :=
  join 833536 512 1024 range1628 span1629_1631

theorem span1631_1633 : coveredStarts anchor 1024 835072 (witness.drop 835072) = true :=
  join 835072 512 512 range1631 range1632

theorem span1633_1635 : coveredStarts anchor 1024 836096 (witness.drop 836096) = true :=
  join 836096 512 512 range1633 range1634

theorem span1631_1635 : coveredStarts anchor 2048 835072 (witness.drop 835072) = true :=
  join 835072 1024 1024 span1631_1633 span1633_1635

theorem span1628_1635 : coveredStarts anchor 3584 833536 (witness.drop 833536) = true :=
  join 833536 1536 2048 span1628_1631 span1631_1635

theorem span1636_1638 : coveredStarts anchor 1024 837632 (witness.drop 837632) = true :=
  join 837632 512 512 range1636 range1637

theorem span1635_1638 : coveredStarts anchor 1536 837120 (witness.drop 837120) = true :=
  join 837120 512 1024 range1635 span1636_1638

theorem span1638_1640 : coveredStarts anchor 1024 838656 (witness.drop 838656) = true :=
  join 838656 512 512 range1638 range1639

theorem span1640_1642 : coveredStarts anchor 1024 839680 (witness.drop 839680) = true :=
  join 839680 512 512 range1640 range1641

theorem span1638_1642 : coveredStarts anchor 2048 838656 (witness.drop 838656) = true :=
  join 838656 1024 1024 span1638_1640 span1640_1642

theorem span1635_1642 : coveredStarts anchor 3584 837120 (witness.drop 837120) = true :=
  join 837120 1536 2048 span1635_1638 span1638_1642

theorem span1628_1642 : coveredStarts anchor 7168 833536 (witness.drop 833536) = true :=
  join 833536 3584 3584 span1628_1635 span1635_1642

theorem span1615_1642 : coveredStarts anchor 13824 826880 (witness.drop 826880) = true :=
  join 826880 6656 7168 span1615_1628 span1628_1642

theorem span1589_1642 : coveredStarts anchor 27136 813568 (witness.drop 813568) = true :=
  join 813568 13312 13824 span1589_1615 span1615_1642

theorem span1643_1645 : coveredStarts anchor 1024 841216 (witness.drop 841216) = true :=
  join 841216 512 512 range1643 range1644

theorem span1642_1645 : coveredStarts anchor 1536 840704 (witness.drop 840704) = true :=
  join 840704 512 1024 range1642 span1643_1645

theorem span1646_1648 : coveredStarts anchor 1024 842752 (witness.drop 842752) = true :=
  join 842752 512 512 range1646 range1647

theorem span1645_1648 : coveredStarts anchor 1536 842240 (witness.drop 842240) = true :=
  join 842240 512 1024 range1645 span1646_1648

theorem span1642_1648 : coveredStarts anchor 3072 840704 (witness.drop 840704) = true :=
  join 840704 1536 1536 span1642_1645 span1645_1648

theorem span1649_1651 : coveredStarts anchor 1024 844288 (witness.drop 844288) = true :=
  join 844288 512 512 range1649 range1650

theorem span1648_1651 : coveredStarts anchor 1536 843776 (witness.drop 843776) = true :=
  join 843776 512 1024 range1648 span1649_1651

theorem span1651_1653 : coveredStarts anchor 1024 845312 (witness.drop 845312) = true :=
  join 845312 512 512 range1651 range1652

theorem span1653_1655 : coveredStarts anchor 1024 846336 (witness.drop 846336) = true :=
  join 846336 512 512 range1653 range1654

theorem span1651_1655 : coveredStarts anchor 2048 845312 (witness.drop 845312) = true :=
  join 845312 1024 1024 span1651_1653 span1653_1655

theorem span1648_1655 : coveredStarts anchor 3584 843776 (witness.drop 843776) = true :=
  join 843776 1536 2048 span1648_1651 span1651_1655

theorem span1642_1655 : coveredStarts anchor 6656 840704 (witness.drop 840704) = true :=
  join 840704 3072 3584 span1642_1648 span1648_1655

theorem span1656_1658 : coveredStarts anchor 1024 847872 (witness.drop 847872) = true :=
  join 847872 512 512 range1656 range1657

theorem span1655_1658 : coveredStarts anchor 1536 847360 (witness.drop 847360) = true :=
  join 847360 512 1024 range1655 span1656_1658

theorem span1659_1661 : coveredStarts anchor 1024 849408 (witness.drop 849408) = true :=
  join 849408 512 512 range1659 range1660

theorem span1658_1661 : coveredStarts anchor 1536 848896 (witness.drop 848896) = true :=
  join 848896 512 1024 range1658 span1659_1661

theorem span1655_1661 : coveredStarts anchor 3072 847360 (witness.drop 847360) = true :=
  join 847360 1536 1536 span1655_1658 span1658_1661

theorem span1662_1664 : coveredStarts anchor 1024 850944 (witness.drop 850944) = true :=
  join 850944 512 512 range1662 range1663

theorem span1661_1664 : coveredStarts anchor 1536 850432 (witness.drop 850432) = true :=
  join 850432 512 1024 range1661 span1662_1664

theorem span1664_1666 : coveredStarts anchor 1024 851968 (witness.drop 851968) = true :=
  join 851968 512 512 range1664 range1665

theorem span1666_1668 : coveredStarts anchor 1024 852992 (witness.drop 852992) = true :=
  join 852992 512 512 range1666 range1667

theorem span1664_1668 : coveredStarts anchor 2048 851968 (witness.drop 851968) = true :=
  join 851968 1024 1024 span1664_1666 span1666_1668

theorem span1661_1668 : coveredStarts anchor 3584 850432 (witness.drop 850432) = true :=
  join 850432 1536 2048 span1661_1664 span1664_1668

theorem span1655_1668 : coveredStarts anchor 6656 847360 (witness.drop 847360) = true :=
  join 847360 3072 3584 span1655_1661 span1661_1668

theorem span1642_1668 : coveredStarts anchor 13312 840704 (witness.drop 840704) = true :=
  join 840704 6656 6656 span1642_1655 span1655_1668

theorem span1669_1671 : coveredStarts anchor 1024 854528 (witness.drop 854528) = true :=
  join 854528 512 512 range1669 range1670

theorem span1668_1671 : coveredStarts anchor 1536 854016 (witness.drop 854016) = true :=
  join 854016 512 1024 range1668 span1669_1671

theorem span1672_1674 : coveredStarts anchor 1024 856064 (witness.drop 856064) = true :=
  join 856064 512 512 range1672 range1673

theorem span1671_1674 : coveredStarts anchor 1536 855552 (witness.drop 855552) = true :=
  join 855552 512 1024 range1671 span1672_1674

theorem span1668_1674 : coveredStarts anchor 3072 854016 (witness.drop 854016) = true :=
  join 854016 1536 1536 span1668_1671 span1671_1674

theorem span1675_1677 : coveredStarts anchor 1024 857600 (witness.drop 857600) = true :=
  join 857600 512 512 range1675 range1676

theorem span1674_1677 : coveredStarts anchor 1536 857088 (witness.drop 857088) = true :=
  join 857088 512 1024 range1674 span1675_1677

theorem span1677_1679 : coveredStarts anchor 1024 858624 (witness.drop 858624) = true :=
  join 858624 512 512 range1677 range1678

theorem span1679_1681 : coveredStarts anchor 1024 859648 (witness.drop 859648) = true :=
  join 859648 512 512 range1679 range1680

theorem span1677_1681 : coveredStarts anchor 2048 858624 (witness.drop 858624) = true :=
  join 858624 1024 1024 span1677_1679 span1679_1681

theorem span1674_1681 : coveredStarts anchor 3584 857088 (witness.drop 857088) = true :=
  join 857088 1536 2048 span1674_1677 span1677_1681

theorem span1668_1681 : coveredStarts anchor 6656 854016 (witness.drop 854016) = true :=
  join 854016 3072 3584 span1668_1674 span1674_1681

theorem span1682_1684 : coveredStarts anchor 1024 861184 (witness.drop 861184) = true :=
  join 861184 512 512 range1682 range1683

theorem span1681_1684 : coveredStarts anchor 1536 860672 (witness.drop 860672) = true :=
  join 860672 512 1024 range1681 span1682_1684

theorem span1684_1686 : coveredStarts anchor 1024 862208 (witness.drop 862208) = true :=
  join 862208 512 512 range1684 range1685

theorem span1686_1688 : coveredStarts anchor 1024 863232 (witness.drop 863232) = true :=
  join 863232 512 512 range1686 range1687

theorem span1684_1688 : coveredStarts anchor 2048 862208 (witness.drop 862208) = true :=
  join 862208 1024 1024 span1684_1686 span1686_1688

theorem span1681_1688 : coveredStarts anchor 3584 860672 (witness.drop 860672) = true :=
  join 860672 1536 2048 span1681_1684 span1684_1688

theorem span1689_1691 : coveredStarts anchor 1024 864768 (witness.drop 864768) = true :=
  join 864768 512 512 range1689 range1690

theorem span1688_1691 : coveredStarts anchor 1536 864256 (witness.drop 864256) = true :=
  join 864256 512 1024 range1688 span1689_1691

theorem span1691_1693 : coveredStarts anchor 1024 865792 (witness.drop 865792) = true :=
  join 865792 512 512 range1691 range1692

theorem span1693_1695 : coveredStarts anchor 1024 866816 (witness.drop 866816) = true :=
  join 866816 512 512 range1693 range1694

theorem span1691_1695 : coveredStarts anchor 2048 865792 (witness.drop 865792) = true :=
  join 865792 1024 1024 span1691_1693 span1693_1695

theorem span1688_1695 : coveredStarts anchor 3584 864256 (witness.drop 864256) = true :=
  join 864256 1536 2048 span1688_1691 span1691_1695

theorem span1681_1695 : coveredStarts anchor 7168 860672 (witness.drop 860672) = true :=
  join 860672 3584 3584 span1681_1688 span1688_1695

theorem span1668_1695 : coveredStarts anchor 13824 854016 (witness.drop 854016) = true :=
  join 854016 6656 7168 span1668_1681 span1681_1695

theorem span1642_1695 : coveredStarts anchor 27136 840704 (witness.drop 840704) = true :=
  join 840704 13312 13824 span1642_1668 span1668_1695

theorem span1589_1695 : coveredStarts anchor 54272 813568 (witness.drop 813568) = true :=
  join 813568 27136 27136 span1589_1642 span1642_1695

theorem span1483_1695 : coveredStarts anchor 108544 759296 (witness.drop 759296) = true :=
  join 759296 54272 54272 span1483_1589 span1589_1695

theorem span1271_1695 : coveredStarts anchor 217088 650752 (witness.drop 650752) = true :=
  join 650752 108544 108544 span1271_1483 span1483_1695

theorem span0847_1695 : coveredStarts anchor 434176 433664 (witness.drop 433664) = true :=
  join 433664 217088 217088 span0847_1271 span1271_1695

theorem span0000_1695 : coveredStarts anchor 867840 0 (witness.drop 0) = true :=
  join 0 433664 434176 span0000_0847 span0847_1695

theorem span1695_1698 : coveredStarts anchor 1536 867840 (witness.drop 867840) = true :=
  join 867840 512 1024 range1695 span1696_1698

theorem span1699_1701 : coveredStarts anchor 1024 869888 (witness.drop 869888) = true :=
  join 869888 512 512 range1699 range1700

theorem span1698_1701 : coveredStarts anchor 1536 869376 (witness.drop 869376) = true :=
  join 869376 512 1024 range1698 span1699_1701

theorem span1695_1701 : coveredStarts anchor 3072 867840 (witness.drop 867840) = true :=
  join 867840 1536 1536 span1695_1698 span1698_1701

theorem span1702_1704 : coveredStarts anchor 1024 871424 (witness.drop 871424) = true :=
  join 871424 512 512 range1702 range1703

theorem span1701_1704 : coveredStarts anchor 1536 870912 (witness.drop 870912) = true :=
  join 870912 512 1024 range1701 span1702_1704

theorem span1704_1706 : coveredStarts anchor 1024 872448 (witness.drop 872448) = true :=
  join 872448 512 512 range1704 range1705

theorem span1706_1708 : coveredStarts anchor 1024 873472 (witness.drop 873472) = true :=
  join 873472 512 512 range1706 range1707

theorem span1704_1708 : coveredStarts anchor 2048 872448 (witness.drop 872448) = true :=
  join 872448 1024 1024 span1704_1706 span1706_1708

theorem span1701_1708 : coveredStarts anchor 3584 870912 (witness.drop 870912) = true :=
  join 870912 1536 2048 span1701_1704 span1704_1708

theorem span1695_1708 : coveredStarts anchor 6656 867840 (witness.drop 867840) = true :=
  join 867840 3072 3584 span1695_1701 span1701_1708

theorem span1709_1711 : coveredStarts anchor 1024 875008 (witness.drop 875008) = true :=
  join 875008 512 512 range1709 range1710

theorem span1708_1711 : coveredStarts anchor 1536 874496 (witness.drop 874496) = true :=
  join 874496 512 1024 range1708 span1709_1711

theorem span1712_1714 : coveredStarts anchor 1024 876544 (witness.drop 876544) = true :=
  join 876544 512 512 range1712 range1713

theorem span1711_1714 : coveredStarts anchor 1536 876032 (witness.drop 876032) = true :=
  join 876032 512 1024 range1711 span1712_1714

theorem span1708_1714 : coveredStarts anchor 3072 874496 (witness.drop 874496) = true :=
  join 874496 1536 1536 span1708_1711 span1711_1714

theorem span1715_1717 : coveredStarts anchor 1024 878080 (witness.drop 878080) = true :=
  join 878080 512 512 range1715 range1716

theorem span1714_1717 : coveredStarts anchor 1536 877568 (witness.drop 877568) = true :=
  join 877568 512 1024 range1714 span1715_1717

theorem span1717_1719 : coveredStarts anchor 1024 879104 (witness.drop 879104) = true :=
  join 879104 512 512 range1717 range1718

theorem span1719_1721 : coveredStarts anchor 1024 880128 (witness.drop 880128) = true :=
  join 880128 512 512 range1719 range1720

theorem span1717_1721 : coveredStarts anchor 2048 879104 (witness.drop 879104) = true :=
  join 879104 1024 1024 span1717_1719 span1719_1721

theorem span1714_1721 : coveredStarts anchor 3584 877568 (witness.drop 877568) = true :=
  join 877568 1536 2048 span1714_1717 span1717_1721

theorem span1708_1721 : coveredStarts anchor 6656 874496 (witness.drop 874496) = true :=
  join 874496 3072 3584 span1708_1714 span1714_1721

theorem span1695_1721 : coveredStarts anchor 13312 867840 (witness.drop 867840) = true :=
  join 867840 6656 6656 span1695_1708 span1708_1721

theorem span1722_1724 : coveredStarts anchor 1024 881664 (witness.drop 881664) = true :=
  join 881664 512 512 range1722 range1723

theorem span1721_1724 : coveredStarts anchor 1536 881152 (witness.drop 881152) = true :=
  join 881152 512 1024 range1721 span1722_1724

theorem span1725_1727 : coveredStarts anchor 1024 883200 (witness.drop 883200) = true :=
  join 883200 512 512 range1725 range1726

theorem span1724_1727 : coveredStarts anchor 1536 882688 (witness.drop 882688) = true :=
  join 882688 512 1024 range1724 span1725_1727

theorem span1721_1727 : coveredStarts anchor 3072 881152 (witness.drop 881152) = true :=
  join 881152 1536 1536 span1721_1724 span1724_1727

theorem span1728_1730 : coveredStarts anchor 1024 884736 (witness.drop 884736) = true :=
  join 884736 512 512 range1728 range1729

theorem span1727_1730 : coveredStarts anchor 1536 884224 (witness.drop 884224) = true :=
  join 884224 512 1024 range1727 span1728_1730

theorem span1730_1732 : coveredStarts anchor 1024 885760 (witness.drop 885760) = true :=
  join 885760 512 512 range1730 range1731

theorem span1732_1734 : coveredStarts anchor 1024 886784 (witness.drop 886784) = true :=
  join 886784 512 512 range1732 range1733

theorem span1730_1734 : coveredStarts anchor 2048 885760 (witness.drop 885760) = true :=
  join 885760 1024 1024 span1730_1732 span1732_1734

theorem span1727_1734 : coveredStarts anchor 3584 884224 (witness.drop 884224) = true :=
  join 884224 1536 2048 span1727_1730 span1730_1734

theorem span1721_1734 : coveredStarts anchor 6656 881152 (witness.drop 881152) = true :=
  join 881152 3072 3584 span1721_1727 span1727_1734

theorem span1735_1737 : coveredStarts anchor 1024 888320 (witness.drop 888320) = true :=
  join 888320 512 512 range1735 range1736

theorem span1734_1737 : coveredStarts anchor 1536 887808 (witness.drop 887808) = true :=
  join 887808 512 1024 range1734 span1735_1737

theorem span1738_1740 : coveredStarts anchor 1024 889856 (witness.drop 889856) = true :=
  join 889856 512 512 range1738 range1739

theorem span1737_1740 : coveredStarts anchor 1536 889344 (witness.drop 889344) = true :=
  join 889344 512 1024 range1737 span1738_1740

theorem span1734_1740 : coveredStarts anchor 3072 887808 (witness.drop 887808) = true :=
  join 887808 1536 1536 span1734_1737 span1737_1740

theorem span1741_1743 : coveredStarts anchor 1024 891392 (witness.drop 891392) = true :=
  join 891392 512 512 range1741 range1742

theorem span1740_1743 : coveredStarts anchor 1536 890880 (witness.drop 890880) = true :=
  join 890880 512 1024 range1740 span1741_1743

theorem span1743_1745 : coveredStarts anchor 1024 892416 (witness.drop 892416) = true :=
  join 892416 512 512 range1743 range1744

theorem span1745_1747 : coveredStarts anchor 1024 893440 (witness.drop 893440) = true :=
  join 893440 512 512 range1745 range1746

theorem span1743_1747 : coveredStarts anchor 2048 892416 (witness.drop 892416) = true :=
  join 892416 1024 1024 span1743_1745 span1745_1747

theorem span1740_1747 : coveredStarts anchor 3584 890880 (witness.drop 890880) = true :=
  join 890880 1536 2048 span1740_1743 span1743_1747

theorem span1734_1747 : coveredStarts anchor 6656 887808 (witness.drop 887808) = true :=
  join 887808 3072 3584 span1734_1740 span1740_1747

theorem span1721_1747 : coveredStarts anchor 13312 881152 (witness.drop 881152) = true :=
  join 881152 6656 6656 span1721_1734 span1734_1747

theorem span1695_1747 : coveredStarts anchor 26624 867840 (witness.drop 867840) = true :=
  join 867840 13312 13312 span1695_1721 span1721_1747

theorem span1748_1750 : coveredStarts anchor 1024 894976 (witness.drop 894976) = true :=
  join 894976 512 512 range1748 range1749

theorem span1747_1750 : coveredStarts anchor 1536 894464 (witness.drop 894464) = true :=
  join 894464 512 1024 range1747 span1748_1750

theorem span1751_1753 : coveredStarts anchor 1024 896512 (witness.drop 896512) = true :=
  join 896512 512 512 range1751 range1752

theorem span1750_1753 : coveredStarts anchor 1536 896000 (witness.drop 896000) = true :=
  join 896000 512 1024 range1750 span1751_1753

theorem span1747_1753 : coveredStarts anchor 3072 894464 (witness.drop 894464) = true :=
  join 894464 1536 1536 span1747_1750 span1750_1753

theorem span1754_1756 : coveredStarts anchor 1024 898048 (witness.drop 898048) = true :=
  join 898048 512 512 range1754 range1755

theorem span1753_1756 : coveredStarts anchor 1536 897536 (witness.drop 897536) = true :=
  join 897536 512 1024 range1753 span1754_1756

theorem span1756_1758 : coveredStarts anchor 1024 899072 (witness.drop 899072) = true :=
  join 899072 512 512 range1756 range1757

theorem span1758_1760 : coveredStarts anchor 1024 900096 (witness.drop 900096) = true :=
  join 900096 512 512 range1758 range1759

theorem span1756_1760 : coveredStarts anchor 2048 899072 (witness.drop 899072) = true :=
  join 899072 1024 1024 span1756_1758 span1758_1760

theorem span1753_1760 : coveredStarts anchor 3584 897536 (witness.drop 897536) = true :=
  join 897536 1536 2048 span1753_1756 span1756_1760

theorem span1747_1760 : coveredStarts anchor 6656 894464 (witness.drop 894464) = true :=
  join 894464 3072 3584 span1747_1753 span1753_1760

theorem span1761_1763 : coveredStarts anchor 1024 901632 (witness.drop 901632) = true :=
  join 901632 512 512 range1761 range1762

theorem span1760_1763 : coveredStarts anchor 1536 901120 (witness.drop 901120) = true :=
  join 901120 512 1024 range1760 span1761_1763

theorem span1764_1766 : coveredStarts anchor 1024 903168 (witness.drop 903168) = true :=
  join 903168 512 512 range1764 range1765

theorem span1763_1766 : coveredStarts anchor 1536 902656 (witness.drop 902656) = true :=
  join 902656 512 1024 range1763 span1764_1766

theorem span1760_1766 : coveredStarts anchor 3072 901120 (witness.drop 901120) = true :=
  join 901120 1536 1536 span1760_1763 span1763_1766

theorem span1767_1769 : coveredStarts anchor 1024 904704 (witness.drop 904704) = true :=
  join 904704 512 512 range1767 range1768

theorem span1766_1769 : coveredStarts anchor 1536 904192 (witness.drop 904192) = true :=
  join 904192 512 1024 range1766 span1767_1769

theorem span1769_1771 : coveredStarts anchor 1024 905728 (witness.drop 905728) = true :=
  join 905728 512 512 range1769 range1770

theorem span1771_1773 : coveredStarts anchor 1024 906752 (witness.drop 906752) = true :=
  join 906752 512 512 range1771 range1772

theorem span1769_1773 : coveredStarts anchor 2048 905728 (witness.drop 905728) = true :=
  join 905728 1024 1024 span1769_1771 span1771_1773

theorem span1766_1773 : coveredStarts anchor 3584 904192 (witness.drop 904192) = true :=
  join 904192 1536 2048 span1766_1769 span1769_1773

theorem span1760_1773 : coveredStarts anchor 6656 901120 (witness.drop 901120) = true :=
  join 901120 3072 3584 span1760_1766 span1766_1773

theorem span1747_1773 : coveredStarts anchor 13312 894464 (witness.drop 894464) = true :=
  join 894464 6656 6656 span1747_1760 span1760_1773

theorem span1774_1776 : coveredStarts anchor 1024 908288 (witness.drop 908288) = true :=
  join 908288 512 512 range1774 range1775

theorem span1773_1776 : coveredStarts anchor 1536 907776 (witness.drop 907776) = true :=
  join 907776 512 1024 range1773 span1774_1776

theorem span1777_1779 : coveredStarts anchor 1024 909824 (witness.drop 909824) = true :=
  join 909824 512 512 range1777 range1778

theorem span1776_1779 : coveredStarts anchor 1536 909312 (witness.drop 909312) = true :=
  join 909312 512 1024 range1776 span1777_1779

theorem span1773_1779 : coveredStarts anchor 3072 907776 (witness.drop 907776) = true :=
  join 907776 1536 1536 span1773_1776 span1776_1779

theorem span1780_1782 : coveredStarts anchor 1024 911360 (witness.drop 911360) = true :=
  join 911360 512 512 range1780 range1781

theorem span1779_1782 : coveredStarts anchor 1536 910848 (witness.drop 910848) = true :=
  join 910848 512 1024 range1779 span1780_1782

theorem span1782_1784 : coveredStarts anchor 1024 912384 (witness.drop 912384) = true :=
  join 912384 512 512 range1782 range1783

theorem span1784_1786 : coveredStarts anchor 1024 913408 (witness.drop 913408) = true :=
  join 913408 512 512 range1784 range1785

theorem span1782_1786 : coveredStarts anchor 2048 912384 (witness.drop 912384) = true :=
  join 912384 1024 1024 span1782_1784 span1784_1786

theorem span1779_1786 : coveredStarts anchor 3584 910848 (witness.drop 910848) = true :=
  join 910848 1536 2048 span1779_1782 span1782_1786

theorem span1773_1786 : coveredStarts anchor 6656 907776 (witness.drop 907776) = true :=
  join 907776 3072 3584 span1773_1779 span1779_1786

theorem span1787_1789 : coveredStarts anchor 1024 914944 (witness.drop 914944) = true :=
  join 914944 512 512 range1787 range1788

theorem span1786_1789 : coveredStarts anchor 1536 914432 (witness.drop 914432) = true :=
  join 914432 512 1024 range1786 span1787_1789

theorem span1789_1791 : coveredStarts anchor 1024 915968 (witness.drop 915968) = true :=
  join 915968 512 512 range1789 range1790

theorem span1791_1793 : coveredStarts anchor 1024 916992 (witness.drop 916992) = true :=
  join 916992 512 512 range1791 range1792

theorem span1789_1793 : coveredStarts anchor 2048 915968 (witness.drop 915968) = true :=
  join 915968 1024 1024 span1789_1791 span1791_1793

theorem span1786_1793 : coveredStarts anchor 3584 914432 (witness.drop 914432) = true :=
  join 914432 1536 2048 span1786_1789 span1789_1793

theorem span1794_1796 : coveredStarts anchor 1024 918528 (witness.drop 918528) = true :=
  join 918528 512 512 range1794 range1795

theorem span1793_1796 : coveredStarts anchor 1536 918016 (witness.drop 918016) = true :=
  join 918016 512 1024 range1793 span1794_1796

theorem span1796_1798 : coveredStarts anchor 1024 919552 (witness.drop 919552) = true :=
  join 919552 512 512 range1796 range1797

theorem span1798_1800 : coveredStarts anchor 1024 920576 (witness.drop 920576) = true :=
  join 920576 512 512 range1798 range1799

theorem span1796_1800 : coveredStarts anchor 2048 919552 (witness.drop 919552) = true :=
  join 919552 1024 1024 span1796_1798 span1798_1800

theorem span1793_1800 : coveredStarts anchor 3584 918016 (witness.drop 918016) = true :=
  join 918016 1536 2048 span1793_1796 span1796_1800

end ZiminF37.Lower
