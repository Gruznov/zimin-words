import ZiminF37.Lower.Counts2

namespace ZiminF37.Lower

set_option maxRecDepth 8192

def tree1504_1506 : PackedTree := .join chunk1504 chunk1505

theorem size1504_1506 : tree1504_1506.count = 1024 := countPair chunk1504 chunk1505 512 512 size1504_1505 size1505_1506

def tree1503_1506 : PackedTree := .join chunk1503 tree1504_1506

theorem size1503_1506 : tree1503_1506.count = 1536 := countPair chunk1503 tree1504_1506 512 1024 size1503_1504 size1504_1506

theorem size1506_1507 : chunk1506.count = 512 := rfl

theorem size1507_1508 : chunk1507.count = 512 := rfl

theorem size1508_1509 : chunk1508.count = 512 := rfl

def tree1507_1509 : PackedTree := .join chunk1507 chunk1508

theorem size1507_1509 : tree1507_1509.count = 1024 := countPair chunk1507 chunk1508 512 512 size1507_1508 size1508_1509

def tree1506_1509 : PackedTree := .join chunk1506 tree1507_1509

theorem size1506_1509 : tree1506_1509.count = 1536 := countPair chunk1506 tree1507_1509 512 1024 size1506_1507 size1507_1509

def tree1503_1509 : PackedTree := .join tree1503_1506 tree1506_1509

theorem size1503_1509 : tree1503_1509.count = 3072 := countPair tree1503_1506 tree1506_1509 1536 1536 size1503_1506 size1506_1509

def tree1498_1509 : PackedTree := .join tree1498_1503 tree1503_1509

theorem size1498_1509 : tree1498_1509.count = 5632 := countPair tree1498_1503 tree1503_1509 2560 3072 size1498_1503 size1503_1509

def tree1488_1509 : PackedTree := .join tree1488_1498 tree1498_1509

theorem size1488_1509 : tree1488_1509.count = 10752 := countPair tree1488_1498 tree1498_1509 5120 5632 size1488_1498 size1498_1509

theorem size1509_1510 : chunk1509.count = 512 := rfl

theorem size1510_1511 : chunk1510.count = 512 := rfl

def tree1509_1511 : PackedTree := .join chunk1509 chunk1510

theorem size1509_1511 : tree1509_1511.count = 1024 := countPair chunk1509 chunk1510 512 512 size1509_1510 size1510_1511

theorem size1511_1512 : chunk1511.count = 512 := rfl

theorem size1512_1513 : chunk1512.count = 512 := rfl

theorem size1513_1514 : chunk1513.count = 512 := rfl

def tree1512_1514 : PackedTree := .join chunk1512 chunk1513

theorem size1512_1514 : tree1512_1514.count = 1024 := countPair chunk1512 chunk1513 512 512 size1512_1513 size1513_1514

def tree1511_1514 : PackedTree := .join chunk1511 tree1512_1514

theorem size1511_1514 : tree1511_1514.count = 1536 := countPair chunk1511 tree1512_1514 512 1024 size1511_1512 size1512_1514

def tree1509_1514 : PackedTree := .join tree1509_1511 tree1511_1514

theorem size1509_1514 : tree1509_1514.count = 2560 := countPair tree1509_1511 tree1511_1514 1024 1536 size1509_1511 size1511_1514

theorem size1514_1515 : chunk1514.count = 512 := rfl

theorem size1515_1516 : chunk1515.count = 512 := rfl

theorem size1516_1517 : chunk1516.count = 512 := rfl

def tree1515_1517 : PackedTree := .join chunk1515 chunk1516

theorem size1515_1517 : tree1515_1517.count = 1024 := countPair chunk1515 chunk1516 512 512 size1515_1516 size1516_1517

def tree1514_1517 : PackedTree := .join chunk1514 tree1515_1517

theorem size1514_1517 : tree1514_1517.count = 1536 := countPair chunk1514 tree1515_1517 512 1024 size1514_1515 size1515_1517

theorem size1517_1518 : chunk1517.count = 512 := rfl

theorem size1518_1519 : chunk1518.count = 512 := rfl

theorem size1519_1520 : chunk1519.count = 512 := rfl

def tree1518_1520 : PackedTree := .join chunk1518 chunk1519

theorem size1518_1520 : tree1518_1520.count = 1024 := countPair chunk1518 chunk1519 512 512 size1518_1519 size1519_1520

def tree1517_1520 : PackedTree := .join chunk1517 tree1518_1520

theorem size1517_1520 : tree1517_1520.count = 1536 := countPair chunk1517 tree1518_1520 512 1024 size1517_1518 size1518_1520

def tree1514_1520 : PackedTree := .join tree1514_1517 tree1517_1520

theorem size1514_1520 : tree1514_1520.count = 3072 := countPair tree1514_1517 tree1517_1520 1536 1536 size1514_1517 size1517_1520

def tree1509_1520 : PackedTree := .join tree1509_1514 tree1514_1520

theorem size1509_1520 : tree1509_1520.count = 5632 := countPair tree1509_1514 tree1514_1520 2560 3072 size1509_1514 size1514_1520

theorem size1520_1521 : chunk1520.count = 512 := rfl

theorem size1521_1522 : chunk1521.count = 512 := rfl

def tree1520_1522 : PackedTree := .join chunk1520 chunk1521

theorem size1520_1522 : tree1520_1522.count = 1024 := countPair chunk1520 chunk1521 512 512 size1520_1521 size1521_1522

theorem size1522_1523 : chunk1522.count = 512 := rfl

theorem size1523_1524 : chunk1523.count = 512 := rfl

theorem size1524_1525 : chunk1524.count = 512 := rfl

def tree1523_1525 : PackedTree := .join chunk1523 chunk1524

theorem size1523_1525 : tree1523_1525.count = 1024 := countPair chunk1523 chunk1524 512 512 size1523_1524 size1524_1525

def tree1522_1525 : PackedTree := .join chunk1522 tree1523_1525

theorem size1522_1525 : tree1522_1525.count = 1536 := countPair chunk1522 tree1523_1525 512 1024 size1522_1523 size1523_1525

def tree1520_1525 : PackedTree := .join tree1520_1522 tree1522_1525

theorem size1520_1525 : tree1520_1525.count = 2560 := countPair tree1520_1522 tree1522_1525 1024 1536 size1520_1522 size1522_1525

theorem size1525_1526 : chunk1525.count = 512 := rfl

theorem size1526_1527 : chunk1526.count = 512 := rfl

theorem size1527_1528 : chunk1527.count = 512 := rfl

def tree1526_1528 : PackedTree := .join chunk1526 chunk1527

theorem size1526_1528 : tree1526_1528.count = 1024 := countPair chunk1526 chunk1527 512 512 size1526_1527 size1527_1528

def tree1525_1528 : PackedTree := .join chunk1525 tree1526_1528

theorem size1525_1528 : tree1525_1528.count = 1536 := countPair chunk1525 tree1526_1528 512 1024 size1525_1526 size1526_1528

theorem size1528_1529 : chunk1528.count = 512 := rfl

theorem size1529_1530 : chunk1529.count = 512 := rfl

theorem size1530_1531 : chunk1530.count = 512 := rfl

def tree1529_1531 : PackedTree := .join chunk1529 chunk1530

theorem size1529_1531 : tree1529_1531.count = 1024 := countPair chunk1529 chunk1530 512 512 size1529_1530 size1530_1531

def tree1528_1531 : PackedTree := .join chunk1528 tree1529_1531

theorem size1528_1531 : tree1528_1531.count = 1536 := countPair chunk1528 tree1529_1531 512 1024 size1528_1529 size1529_1531

def tree1525_1531 : PackedTree := .join tree1525_1528 tree1528_1531

theorem size1525_1531 : tree1525_1531.count = 3072 := countPair tree1525_1528 tree1528_1531 1536 1536 size1525_1528 size1528_1531

def tree1520_1531 : PackedTree := .join tree1520_1525 tree1525_1531

theorem size1520_1531 : tree1520_1531.count = 5632 := countPair tree1520_1525 tree1525_1531 2560 3072 size1520_1525 size1525_1531

def tree1509_1531 : PackedTree := .join tree1509_1520 tree1520_1531

theorem size1509_1531 : tree1509_1531.count = 11264 := countPair tree1509_1520 tree1520_1531 5632 5632 size1509_1520 size1520_1531

def tree1488_1531 : PackedTree := .join tree1488_1509 tree1509_1531

theorem size1488_1531 : tree1488_1531.count = 22016 := countPair tree1488_1509 tree1509_1531 10752 11264 size1488_1509 size1509_1531

theorem size1531_1532 : chunk1531.count = 512 := rfl

theorem size1532_1533 : chunk1532.count = 512 := rfl

def tree1531_1533 : PackedTree := .join chunk1531 chunk1532

theorem size1531_1533 : tree1531_1533.count = 1024 := countPair chunk1531 chunk1532 512 512 size1531_1532 size1532_1533

theorem size1533_1534 : chunk1533.count = 512 := rfl

theorem size1534_1535 : chunk1534.count = 512 := rfl

theorem size1535_1536 : chunk1535.count = 512 := rfl

def tree1534_1536 : PackedTree := .join chunk1534 chunk1535

theorem size1534_1536 : tree1534_1536.count = 1024 := countPair chunk1534 chunk1535 512 512 size1534_1535 size1535_1536

def tree1533_1536 : PackedTree := .join chunk1533 tree1534_1536

theorem size1533_1536 : tree1533_1536.count = 1536 := countPair chunk1533 tree1534_1536 512 1024 size1533_1534 size1534_1536

def tree1531_1536 : PackedTree := .join tree1531_1533 tree1533_1536

theorem size1531_1536 : tree1531_1536.count = 2560 := countPair tree1531_1533 tree1533_1536 1024 1536 size1531_1533 size1533_1536

theorem size1536_1537 : chunk1536.count = 512 := rfl

theorem size1537_1538 : chunk1537.count = 512 := rfl

theorem size1538_1539 : chunk1538.count = 512 := rfl

def tree1537_1539 : PackedTree := .join chunk1537 chunk1538

theorem size1537_1539 : tree1537_1539.count = 1024 := countPair chunk1537 chunk1538 512 512 size1537_1538 size1538_1539

def tree1536_1539 : PackedTree := .join chunk1536 tree1537_1539

theorem size1536_1539 : tree1536_1539.count = 1536 := countPair chunk1536 tree1537_1539 512 1024 size1536_1537 size1537_1539

theorem size1539_1540 : chunk1539.count = 512 := rfl

theorem size1540_1541 : chunk1540.count = 512 := rfl

theorem size1541_1542 : chunk1541.count = 512 := rfl

def tree1540_1542 : PackedTree := .join chunk1540 chunk1541

theorem size1540_1542 : tree1540_1542.count = 1024 := countPair chunk1540 chunk1541 512 512 size1540_1541 size1541_1542

def tree1539_1542 : PackedTree := .join chunk1539 tree1540_1542

theorem size1539_1542 : tree1539_1542.count = 1536 := countPair chunk1539 tree1540_1542 512 1024 size1539_1540 size1540_1542

def tree1536_1542 : PackedTree := .join tree1536_1539 tree1539_1542

theorem size1536_1542 : tree1536_1542.count = 3072 := countPair tree1536_1539 tree1539_1542 1536 1536 size1536_1539 size1539_1542

def tree1531_1542 : PackedTree := .join tree1531_1536 tree1536_1542

theorem size1531_1542 : tree1531_1542.count = 5632 := countPair tree1531_1536 tree1536_1542 2560 3072 size1531_1536 size1536_1542

theorem size1542_1543 : chunk1542.count = 512 := rfl

theorem size1543_1544 : chunk1543.count = 512 := rfl

def tree1542_1544 : PackedTree := .join chunk1542 chunk1543

theorem size1542_1544 : tree1542_1544.count = 1024 := countPair chunk1542 chunk1543 512 512 size1542_1543 size1543_1544

theorem size1544_1545 : chunk1544.count = 512 := rfl

theorem size1545_1546 : chunk1545.count = 512 := rfl

theorem size1546_1547 : chunk1546.count = 512 := rfl

def tree1545_1547 : PackedTree := .join chunk1545 chunk1546

theorem size1545_1547 : tree1545_1547.count = 1024 := countPair chunk1545 chunk1546 512 512 size1545_1546 size1546_1547

def tree1544_1547 : PackedTree := .join chunk1544 tree1545_1547

theorem size1544_1547 : tree1544_1547.count = 1536 := countPair chunk1544 tree1545_1547 512 1024 size1544_1545 size1545_1547

def tree1542_1547 : PackedTree := .join tree1542_1544 tree1544_1547

theorem size1542_1547 : tree1542_1547.count = 2560 := countPair tree1542_1544 tree1544_1547 1024 1536 size1542_1544 size1544_1547

theorem size1547_1548 : chunk1547.count = 512 := rfl

theorem size1548_1549 : chunk1548.count = 512 := rfl

theorem size1549_1550 : chunk1549.count = 512 := rfl

def tree1548_1550 : PackedTree := .join chunk1548 chunk1549

theorem size1548_1550 : tree1548_1550.count = 1024 := countPair chunk1548 chunk1549 512 512 size1548_1549 size1549_1550

def tree1547_1550 : PackedTree := .join chunk1547 tree1548_1550

theorem size1547_1550 : tree1547_1550.count = 1536 := countPair chunk1547 tree1548_1550 512 1024 size1547_1548 size1548_1550

theorem size1550_1551 : chunk1550.count = 512 := rfl

theorem size1551_1552 : chunk1551.count = 512 := rfl

theorem size1552_1553 : chunk1552.count = 512 := rfl

def tree1551_1553 : PackedTree := .join chunk1551 chunk1552

theorem size1551_1553 : tree1551_1553.count = 1024 := countPair chunk1551 chunk1552 512 512 size1551_1552 size1552_1553

def tree1550_1553 : PackedTree := .join chunk1550 tree1551_1553

theorem size1550_1553 : tree1550_1553.count = 1536 := countPair chunk1550 tree1551_1553 512 1024 size1550_1551 size1551_1553

def tree1547_1553 : PackedTree := .join tree1547_1550 tree1550_1553

theorem size1547_1553 : tree1547_1553.count = 3072 := countPair tree1547_1550 tree1550_1553 1536 1536 size1547_1550 size1550_1553

def tree1542_1553 : PackedTree := .join tree1542_1547 tree1547_1553

theorem size1542_1553 : tree1542_1553.count = 5632 := countPair tree1542_1547 tree1547_1553 2560 3072 size1542_1547 size1547_1553

def tree1531_1553 : PackedTree := .join tree1531_1542 tree1542_1553

theorem size1531_1553 : tree1531_1553.count = 11264 := countPair tree1531_1542 tree1542_1553 5632 5632 size1531_1542 size1542_1553

theorem size1553_1554 : chunk1553.count = 512 := rfl

theorem size1554_1555 : chunk1554.count = 512 := rfl

def tree1553_1555 : PackedTree := .join chunk1553 chunk1554

theorem size1553_1555 : tree1553_1555.count = 1024 := countPair chunk1553 chunk1554 512 512 size1553_1554 size1554_1555

theorem size1555_1556 : chunk1555.count = 512 := rfl

theorem size1556_1557 : chunk1556.count = 512 := rfl

theorem size1557_1558 : chunk1557.count = 512 := rfl

def tree1556_1558 : PackedTree := .join chunk1556 chunk1557

theorem size1556_1558 : tree1556_1558.count = 1024 := countPair chunk1556 chunk1557 512 512 size1556_1557 size1557_1558

def tree1555_1558 : PackedTree := .join chunk1555 tree1556_1558

theorem size1555_1558 : tree1555_1558.count = 1536 := countPair chunk1555 tree1556_1558 512 1024 size1555_1556 size1556_1558

def tree1553_1558 : PackedTree := .join tree1553_1555 tree1555_1558

theorem size1553_1558 : tree1553_1558.count = 2560 := countPair tree1553_1555 tree1555_1558 1024 1536 size1553_1555 size1555_1558

theorem size1558_1559 : chunk1558.count = 512 := rfl

theorem size1559_1560 : chunk1559.count = 512 := rfl

theorem size1560_1561 : chunk1560.count = 512 := rfl

def tree1559_1561 : PackedTree := .join chunk1559 chunk1560

theorem size1559_1561 : tree1559_1561.count = 1024 := countPair chunk1559 chunk1560 512 512 size1559_1560 size1560_1561

def tree1558_1561 : PackedTree := .join chunk1558 tree1559_1561

theorem size1558_1561 : tree1558_1561.count = 1536 := countPair chunk1558 tree1559_1561 512 1024 size1558_1559 size1559_1561

theorem size1561_1562 : chunk1561.count = 512 := rfl

theorem size1562_1563 : chunk1562.count = 512 := rfl

theorem size1563_1564 : chunk1563.count = 512 := rfl

def tree1562_1564 : PackedTree := .join chunk1562 chunk1563

theorem size1562_1564 : tree1562_1564.count = 1024 := countPair chunk1562 chunk1563 512 512 size1562_1563 size1563_1564

def tree1561_1564 : PackedTree := .join chunk1561 tree1562_1564

theorem size1561_1564 : tree1561_1564.count = 1536 := countPair chunk1561 tree1562_1564 512 1024 size1561_1562 size1562_1564

def tree1558_1564 : PackedTree := .join tree1558_1561 tree1561_1564

theorem size1558_1564 : tree1558_1564.count = 3072 := countPair tree1558_1561 tree1561_1564 1536 1536 size1558_1561 size1561_1564

def tree1553_1564 : PackedTree := .join tree1553_1558 tree1558_1564

theorem size1553_1564 : tree1553_1564.count = 5632 := countPair tree1553_1558 tree1558_1564 2560 3072 size1553_1558 size1558_1564

theorem size1564_1565 : chunk1564.count = 512 := rfl

theorem size1565_1566 : chunk1565.count = 512 := rfl

def tree1564_1566 : PackedTree := .join chunk1564 chunk1565

theorem size1564_1566 : tree1564_1566.count = 1024 := countPair chunk1564 chunk1565 512 512 size1564_1565 size1565_1566

theorem size1566_1567 : chunk1566.count = 512 := rfl

theorem size1567_1568 : chunk1567.count = 512 := rfl

theorem size1568_1569 : chunk1568.count = 512 := rfl

def tree1567_1569 : PackedTree := .join chunk1567 chunk1568

theorem size1567_1569 : tree1567_1569.count = 1024 := countPair chunk1567 chunk1568 512 512 size1567_1568 size1568_1569

def tree1566_1569 : PackedTree := .join chunk1566 tree1567_1569

theorem size1566_1569 : tree1566_1569.count = 1536 := countPair chunk1566 tree1567_1569 512 1024 size1566_1567 size1567_1569

def tree1564_1569 : PackedTree := .join tree1564_1566 tree1566_1569

theorem size1564_1569 : tree1564_1569.count = 2560 := countPair tree1564_1566 tree1566_1569 1024 1536 size1564_1566 size1566_1569

theorem size1569_1570 : chunk1569.count = 512 := rfl

theorem size1570_1571 : chunk1570.count = 512 := rfl

theorem size1571_1572 : chunk1571.count = 512 := rfl

def tree1570_1572 : PackedTree := .join chunk1570 chunk1571

theorem size1570_1572 : tree1570_1572.count = 1024 := countPair chunk1570 chunk1571 512 512 size1570_1571 size1571_1572

def tree1569_1572 : PackedTree := .join chunk1569 tree1570_1572

theorem size1569_1572 : tree1569_1572.count = 1536 := countPair chunk1569 tree1570_1572 512 1024 size1569_1570 size1570_1572

theorem size1572_1573 : chunk1572.count = 512 := rfl

theorem size1573_1574 : chunk1573.count = 512 := rfl

theorem size1574_1575 : chunk1574.count = 512 := rfl

def tree1573_1575 : PackedTree := .join chunk1573 chunk1574

theorem size1573_1575 : tree1573_1575.count = 1024 := countPair chunk1573 chunk1574 512 512 size1573_1574 size1574_1575

def tree1572_1575 : PackedTree := .join chunk1572 tree1573_1575

theorem size1572_1575 : tree1572_1575.count = 1536 := countPair chunk1572 tree1573_1575 512 1024 size1572_1573 size1573_1575

def tree1569_1575 : PackedTree := .join tree1569_1572 tree1572_1575

theorem size1569_1575 : tree1569_1575.count = 3072 := countPair tree1569_1572 tree1572_1575 1536 1536 size1569_1572 size1572_1575

def tree1564_1575 : PackedTree := .join tree1564_1569 tree1569_1575

theorem size1564_1575 : tree1564_1575.count = 5632 := countPair tree1564_1569 tree1569_1575 2560 3072 size1564_1569 size1569_1575

def tree1553_1575 : PackedTree := .join tree1553_1564 tree1564_1575

theorem size1553_1575 : tree1553_1575.count = 11264 := countPair tree1553_1564 tree1564_1575 5632 5632 size1553_1564 size1564_1575

def tree1531_1575 : PackedTree := .join tree1531_1553 tree1553_1575

theorem size1531_1575 : tree1531_1575.count = 22528 := countPair tree1531_1553 tree1553_1575 11264 11264 size1531_1553 size1553_1575

def tree1488_1575 : PackedTree := .join tree1488_1531 tree1531_1575

theorem size1488_1575 : tree1488_1575.count = 44544 := countPair tree1488_1531 tree1531_1575 22016 22528 size1488_1531 size1531_1575

def tree1402_1575 : PackedTree := .join tree1402_1488 tree1488_1575

theorem size1402_1575 : tree1402_1575.count = 88576 := countPair tree1402_1488 tree1488_1575 44032 44544 size1402_1488 size1488_1575

theorem size1575_1576 : chunk1575.count = 512 := rfl

theorem size1576_1577 : chunk1576.count = 512 := rfl

def tree1575_1577 : PackedTree := .join chunk1575 chunk1576

theorem size1575_1577 : tree1575_1577.count = 1024 := countPair chunk1575 chunk1576 512 512 size1575_1576 size1576_1577

theorem size1577_1578 : chunk1577.count = 512 := rfl

theorem size1578_1579 : chunk1578.count = 512 := rfl

theorem size1579_1580 : chunk1579.count = 512 := rfl

def tree1578_1580 : PackedTree := .join chunk1578 chunk1579

theorem size1578_1580 : tree1578_1580.count = 1024 := countPair chunk1578 chunk1579 512 512 size1578_1579 size1579_1580

def tree1577_1580 : PackedTree := .join chunk1577 tree1578_1580

theorem size1577_1580 : tree1577_1580.count = 1536 := countPair chunk1577 tree1578_1580 512 1024 size1577_1578 size1578_1580

def tree1575_1580 : PackedTree := .join tree1575_1577 tree1577_1580

theorem size1575_1580 : tree1575_1580.count = 2560 := countPair tree1575_1577 tree1577_1580 1024 1536 size1575_1577 size1577_1580

theorem size1580_1581 : chunk1580.count = 512 := rfl

theorem size1581_1582 : chunk1581.count = 512 := rfl

def tree1580_1582 : PackedTree := .join chunk1580 chunk1581

theorem size1580_1582 : tree1580_1582.count = 1024 := countPair chunk1580 chunk1581 512 512 size1580_1581 size1581_1582

theorem size1582_1583 : chunk1582.count = 512 := rfl

theorem size1583_1584 : chunk1583.count = 512 := rfl

theorem size1584_1585 : chunk1584.count = 512 := rfl

def tree1583_1585 : PackedTree := .join chunk1583 chunk1584

theorem size1583_1585 : tree1583_1585.count = 1024 := countPair chunk1583 chunk1584 512 512 size1583_1584 size1584_1585

def tree1582_1585 : PackedTree := .join chunk1582 tree1583_1585

theorem size1582_1585 : tree1582_1585.count = 1536 := countPair chunk1582 tree1583_1585 512 1024 size1582_1583 size1583_1585

def tree1580_1585 : PackedTree := .join tree1580_1582 tree1582_1585

theorem size1580_1585 : tree1580_1585.count = 2560 := countPair tree1580_1582 tree1582_1585 1024 1536 size1580_1582 size1582_1585

def tree1575_1585 : PackedTree := .join tree1575_1580 tree1580_1585

theorem size1575_1585 : tree1575_1585.count = 5120 := countPair tree1575_1580 tree1580_1585 2560 2560 size1575_1580 size1580_1585

theorem size1585_1586 : chunk1585.count = 512 := rfl

theorem size1586_1587 : chunk1586.count = 512 := rfl

def tree1585_1587 : PackedTree := .join chunk1585 chunk1586

theorem size1585_1587 : tree1585_1587.count = 1024 := countPair chunk1585 chunk1586 512 512 size1585_1586 size1586_1587

theorem size1587_1588 : chunk1587.count = 512 := rfl

theorem size1588_1589 : chunk1588.count = 512 := rfl

theorem size1589_1590 : chunk1589.count = 512 := rfl

def tree1588_1590 : PackedTree := .join chunk1588 chunk1589

theorem size1588_1590 : tree1588_1590.count = 1024 := countPair chunk1588 chunk1589 512 512 size1588_1589 size1589_1590

def tree1587_1590 : PackedTree := .join chunk1587 tree1588_1590

theorem size1587_1590 : tree1587_1590.count = 1536 := countPair chunk1587 tree1588_1590 512 1024 size1587_1588 size1588_1590

def tree1585_1590 : PackedTree := .join tree1585_1587 tree1587_1590

theorem size1585_1590 : tree1585_1590.count = 2560 := countPair tree1585_1587 tree1587_1590 1024 1536 size1585_1587 size1587_1590

theorem size1590_1591 : chunk1590.count = 512 := rfl

theorem size1591_1592 : chunk1591.count = 512 := rfl

theorem size1592_1593 : chunk1592.count = 512 := rfl

def tree1591_1593 : PackedTree := .join chunk1591 chunk1592

theorem size1591_1593 : tree1591_1593.count = 1024 := countPair chunk1591 chunk1592 512 512 size1591_1592 size1592_1593

def tree1590_1593 : PackedTree := .join chunk1590 tree1591_1593

theorem size1590_1593 : tree1590_1593.count = 1536 := countPair chunk1590 tree1591_1593 512 1024 size1590_1591 size1591_1593

theorem size1593_1594 : chunk1593.count = 512 := rfl

theorem size1594_1595 : chunk1594.count = 512 := rfl

theorem size1595_1596 : chunk1595.count = 512 := rfl

def tree1594_1596 : PackedTree := .join chunk1594 chunk1595

theorem size1594_1596 : tree1594_1596.count = 1024 := countPair chunk1594 chunk1595 512 512 size1594_1595 size1595_1596

def tree1593_1596 : PackedTree := .join chunk1593 tree1594_1596

theorem size1593_1596 : tree1593_1596.count = 1536 := countPair chunk1593 tree1594_1596 512 1024 size1593_1594 size1594_1596

def tree1590_1596 : PackedTree := .join tree1590_1593 tree1593_1596

theorem size1590_1596 : tree1590_1596.count = 3072 := countPair tree1590_1593 tree1593_1596 1536 1536 size1590_1593 size1593_1596

def tree1585_1596 : PackedTree := .join tree1585_1590 tree1590_1596

theorem size1585_1596 : tree1585_1596.count = 5632 := countPair tree1585_1590 tree1590_1596 2560 3072 size1585_1590 size1590_1596

def tree1575_1596 : PackedTree := .join tree1575_1585 tree1585_1596

theorem size1575_1596 : tree1575_1596.count = 10752 := countPair tree1575_1585 tree1585_1596 5120 5632 size1575_1585 size1585_1596

theorem size1596_1597 : chunk1596.count = 512 := rfl

theorem size1597_1598 : chunk1597.count = 512 := rfl

def tree1596_1598 : PackedTree := .join chunk1596 chunk1597

theorem size1596_1598 : tree1596_1598.count = 1024 := countPair chunk1596 chunk1597 512 512 size1596_1597 size1597_1598

theorem size1598_1599 : chunk1598.count = 512 := rfl

theorem size1599_1600 : chunk1599.count = 512 := rfl

theorem size1600_1601 : chunk1600.count = 512 := rfl

def tree1599_1601 : PackedTree := .join chunk1599 chunk1600

theorem size1599_1601 : tree1599_1601.count = 1024 := countPair chunk1599 chunk1600 512 512 size1599_1600 size1600_1601

def tree1598_1601 : PackedTree := .join chunk1598 tree1599_1601

theorem size1598_1601 : tree1598_1601.count = 1536 := countPair chunk1598 tree1599_1601 512 1024 size1598_1599 size1599_1601

def tree1596_1601 : PackedTree := .join tree1596_1598 tree1598_1601

theorem size1596_1601 : tree1596_1601.count = 2560 := countPair tree1596_1598 tree1598_1601 1024 1536 size1596_1598 size1598_1601

theorem size1601_1602 : chunk1601.count = 512 := rfl

theorem size1602_1603 : chunk1602.count = 512 := rfl

theorem size1603_1604 : chunk1603.count = 512 := rfl

def tree1602_1604 : PackedTree := .join chunk1602 chunk1603

theorem size1602_1604 : tree1602_1604.count = 1024 := countPair chunk1602 chunk1603 512 512 size1602_1603 size1603_1604

def tree1601_1604 : PackedTree := .join chunk1601 tree1602_1604

theorem size1601_1604 : tree1601_1604.count = 1536 := countPair chunk1601 tree1602_1604 512 1024 size1601_1602 size1602_1604

theorem size1604_1605 : chunk1604.count = 512 := rfl

theorem size1605_1606 : chunk1605.count = 512 := rfl

theorem size1606_1607 : chunk1606.count = 512 := rfl

def tree1605_1607 : PackedTree := .join chunk1605 chunk1606

theorem size1605_1607 : tree1605_1607.count = 1024 := countPair chunk1605 chunk1606 512 512 size1605_1606 size1606_1607

def tree1604_1607 : PackedTree := .join chunk1604 tree1605_1607

theorem size1604_1607 : tree1604_1607.count = 1536 := countPair chunk1604 tree1605_1607 512 1024 size1604_1605 size1605_1607

def tree1601_1607 : PackedTree := .join tree1601_1604 tree1604_1607

theorem size1601_1607 : tree1601_1607.count = 3072 := countPair tree1601_1604 tree1604_1607 1536 1536 size1601_1604 size1604_1607

def tree1596_1607 : PackedTree := .join tree1596_1601 tree1601_1607

theorem size1596_1607 : tree1596_1607.count = 5632 := countPair tree1596_1601 tree1601_1607 2560 3072 size1596_1601 size1601_1607

theorem size1607_1608 : chunk1607.count = 512 := rfl

theorem size1608_1609 : chunk1608.count = 512 := rfl

def tree1607_1609 : PackedTree := .join chunk1607 chunk1608

theorem size1607_1609 : tree1607_1609.count = 1024 := countPair chunk1607 chunk1608 512 512 size1607_1608 size1608_1609

theorem size1609_1610 : chunk1609.count = 512 := rfl

theorem size1610_1611 : chunk1610.count = 512 := rfl

theorem size1611_1612 : chunk1611.count = 512 := rfl

def tree1610_1612 : PackedTree := .join chunk1610 chunk1611

theorem size1610_1612 : tree1610_1612.count = 1024 := countPair chunk1610 chunk1611 512 512 size1610_1611 size1611_1612

def tree1609_1612 : PackedTree := .join chunk1609 tree1610_1612

theorem size1609_1612 : tree1609_1612.count = 1536 := countPair chunk1609 tree1610_1612 512 1024 size1609_1610 size1610_1612

def tree1607_1612 : PackedTree := .join tree1607_1609 tree1609_1612

theorem size1607_1612 : tree1607_1612.count = 2560 := countPair tree1607_1609 tree1609_1612 1024 1536 size1607_1609 size1609_1612

theorem size1612_1613 : chunk1612.count = 512 := rfl

theorem size1613_1614 : chunk1613.count = 512 := rfl

theorem size1614_1615 : chunk1614.count = 512 := rfl

def tree1613_1615 : PackedTree := .join chunk1613 chunk1614

theorem size1613_1615 : tree1613_1615.count = 1024 := countPair chunk1613 chunk1614 512 512 size1613_1614 size1614_1615

def tree1612_1615 : PackedTree := .join chunk1612 tree1613_1615

theorem size1612_1615 : tree1612_1615.count = 1536 := countPair chunk1612 tree1613_1615 512 1024 size1612_1613 size1613_1615

theorem size1615_1616 : chunk1615.count = 512 := rfl

theorem size1616_1617 : chunk1616.count = 512 := rfl

theorem size1617_1618 : chunk1617.count = 512 := rfl

def tree1616_1618 : PackedTree := .join chunk1616 chunk1617

theorem size1616_1618 : tree1616_1618.count = 1024 := countPair chunk1616 chunk1617 512 512 size1616_1617 size1617_1618

def tree1615_1618 : PackedTree := .join chunk1615 tree1616_1618

theorem size1615_1618 : tree1615_1618.count = 1536 := countPair chunk1615 tree1616_1618 512 1024 size1615_1616 size1616_1618

def tree1612_1618 : PackedTree := .join tree1612_1615 tree1615_1618

theorem size1612_1618 : tree1612_1618.count = 3072 := countPair tree1612_1615 tree1615_1618 1536 1536 size1612_1615 size1615_1618

def tree1607_1618 : PackedTree := .join tree1607_1612 tree1612_1618

theorem size1607_1618 : tree1607_1618.count = 5632 := countPair tree1607_1612 tree1612_1618 2560 3072 size1607_1612 size1612_1618

def tree1596_1618 : PackedTree := .join tree1596_1607 tree1607_1618

theorem size1596_1618 : tree1596_1618.count = 11264 := countPair tree1596_1607 tree1607_1618 5632 5632 size1596_1607 size1607_1618

def tree1575_1618 : PackedTree := .join tree1575_1596 tree1596_1618

theorem size1575_1618 : tree1575_1618.count = 22016 := countPair tree1575_1596 tree1596_1618 10752 11264 size1575_1596 size1596_1618

theorem size1618_1619 : chunk1618.count = 512 := rfl

theorem size1619_1620 : chunk1619.count = 512 := rfl

def tree1618_1620 : PackedTree := .join chunk1618 chunk1619

theorem size1618_1620 : tree1618_1620.count = 1024 := countPair chunk1618 chunk1619 512 512 size1618_1619 size1619_1620

theorem size1620_1621 : chunk1620.count = 512 := rfl

theorem size1621_1622 : chunk1621.count = 512 := rfl

theorem size1622_1623 : chunk1622.count = 512 := rfl

def tree1621_1623 : PackedTree := .join chunk1621 chunk1622

theorem size1621_1623 : tree1621_1623.count = 1024 := countPair chunk1621 chunk1622 512 512 size1621_1622 size1622_1623

def tree1620_1623 : PackedTree := .join chunk1620 tree1621_1623

theorem size1620_1623 : tree1620_1623.count = 1536 := countPair chunk1620 tree1621_1623 512 1024 size1620_1621 size1621_1623

def tree1618_1623 : PackedTree := .join tree1618_1620 tree1620_1623

theorem size1618_1623 : tree1618_1623.count = 2560 := countPair tree1618_1620 tree1620_1623 1024 1536 size1618_1620 size1620_1623

theorem size1623_1624 : chunk1623.count = 512 := rfl

theorem size1624_1625 : chunk1624.count = 512 := rfl

def tree1623_1625 : PackedTree := .join chunk1623 chunk1624

theorem size1623_1625 : tree1623_1625.count = 1024 := countPair chunk1623 chunk1624 512 512 size1623_1624 size1624_1625

theorem size1625_1626 : chunk1625.count = 512 := rfl

theorem size1626_1627 : chunk1626.count = 512 := rfl

theorem size1627_1628 : chunk1627.count = 512 := rfl

def tree1626_1628 : PackedTree := .join chunk1626 chunk1627

theorem size1626_1628 : tree1626_1628.count = 1024 := countPair chunk1626 chunk1627 512 512 size1626_1627 size1627_1628

def tree1625_1628 : PackedTree := .join chunk1625 tree1626_1628

theorem size1625_1628 : tree1625_1628.count = 1536 := countPair chunk1625 tree1626_1628 512 1024 size1625_1626 size1626_1628

def tree1623_1628 : PackedTree := .join tree1623_1625 tree1625_1628

theorem size1623_1628 : tree1623_1628.count = 2560 := countPair tree1623_1625 tree1625_1628 1024 1536 size1623_1625 size1625_1628

def tree1618_1628 : PackedTree := .join tree1618_1623 tree1623_1628

theorem size1618_1628 : tree1618_1628.count = 5120 := countPair tree1618_1623 tree1623_1628 2560 2560 size1618_1623 size1623_1628

theorem size1628_1629 : chunk1628.count = 512 := rfl

theorem size1629_1630 : chunk1629.count = 512 := rfl

def tree1628_1630 : PackedTree := .join chunk1628 chunk1629

theorem size1628_1630 : tree1628_1630.count = 1024 := countPair chunk1628 chunk1629 512 512 size1628_1629 size1629_1630

theorem size1630_1631 : chunk1630.count = 512 := rfl

theorem size1631_1632 : chunk1631.count = 512 := rfl

theorem size1632_1633 : chunk1632.count = 512 := rfl

def tree1631_1633 : PackedTree := .join chunk1631 chunk1632

theorem size1631_1633 : tree1631_1633.count = 1024 := countPair chunk1631 chunk1632 512 512 size1631_1632 size1632_1633

def tree1630_1633 : PackedTree := .join chunk1630 tree1631_1633

theorem size1630_1633 : tree1630_1633.count = 1536 := countPair chunk1630 tree1631_1633 512 1024 size1630_1631 size1631_1633

def tree1628_1633 : PackedTree := .join tree1628_1630 tree1630_1633

theorem size1628_1633 : tree1628_1633.count = 2560 := countPair tree1628_1630 tree1630_1633 1024 1536 size1628_1630 size1630_1633

theorem size1633_1634 : chunk1633.count = 512 := rfl

theorem size1634_1635 : chunk1634.count = 512 := rfl

theorem size1635_1636 : chunk1635.count = 512 := rfl

def tree1634_1636 : PackedTree := .join chunk1634 chunk1635

theorem size1634_1636 : tree1634_1636.count = 1024 := countPair chunk1634 chunk1635 512 512 size1634_1635 size1635_1636

def tree1633_1636 : PackedTree := .join chunk1633 tree1634_1636

theorem size1633_1636 : tree1633_1636.count = 1536 := countPair chunk1633 tree1634_1636 512 1024 size1633_1634 size1634_1636

theorem size1636_1637 : chunk1636.count = 512 := rfl

theorem size1637_1638 : chunk1637.count = 512 := rfl

theorem size1638_1639 : chunk1638.count = 512 := rfl

def tree1637_1639 : PackedTree := .join chunk1637 chunk1638

theorem size1637_1639 : tree1637_1639.count = 1024 := countPair chunk1637 chunk1638 512 512 size1637_1638 size1638_1639

def tree1636_1639 : PackedTree := .join chunk1636 tree1637_1639

theorem size1636_1639 : tree1636_1639.count = 1536 := countPair chunk1636 tree1637_1639 512 1024 size1636_1637 size1637_1639

def tree1633_1639 : PackedTree := .join tree1633_1636 tree1636_1639

theorem size1633_1639 : tree1633_1639.count = 3072 := countPair tree1633_1636 tree1636_1639 1536 1536 size1633_1636 size1636_1639

def tree1628_1639 : PackedTree := .join tree1628_1633 tree1633_1639

theorem size1628_1639 : tree1628_1639.count = 5632 := countPair tree1628_1633 tree1633_1639 2560 3072 size1628_1633 size1633_1639

def tree1618_1639 : PackedTree := .join tree1618_1628 tree1628_1639

theorem size1618_1639 : tree1618_1639.count = 10752 := countPair tree1618_1628 tree1628_1639 5120 5632 size1618_1628 size1628_1639

theorem size1639_1640 : chunk1639.count = 512 := rfl

theorem size1640_1641 : chunk1640.count = 512 := rfl

def tree1639_1641 : PackedTree := .join chunk1639 chunk1640

theorem size1639_1641 : tree1639_1641.count = 1024 := countPair chunk1639 chunk1640 512 512 size1639_1640 size1640_1641

theorem size1641_1642 : chunk1641.count = 512 := rfl

theorem size1642_1643 : chunk1642.count = 512 := rfl

theorem size1643_1644 : chunk1643.count = 512 := rfl

def tree1642_1644 : PackedTree := .join chunk1642 chunk1643

theorem size1642_1644 : tree1642_1644.count = 1024 := countPair chunk1642 chunk1643 512 512 size1642_1643 size1643_1644

def tree1641_1644 : PackedTree := .join chunk1641 tree1642_1644

theorem size1641_1644 : tree1641_1644.count = 1536 := countPair chunk1641 tree1642_1644 512 1024 size1641_1642 size1642_1644

def tree1639_1644 : PackedTree := .join tree1639_1641 tree1641_1644

theorem size1639_1644 : tree1639_1644.count = 2560 := countPair tree1639_1641 tree1641_1644 1024 1536 size1639_1641 size1641_1644

theorem size1644_1645 : chunk1644.count = 512 := rfl

theorem size1645_1646 : chunk1645.count = 512 := rfl

theorem size1646_1647 : chunk1646.count = 512 := rfl

def tree1645_1647 : PackedTree := .join chunk1645 chunk1646

theorem size1645_1647 : tree1645_1647.count = 1024 := countPair chunk1645 chunk1646 512 512 size1645_1646 size1646_1647

def tree1644_1647 : PackedTree := .join chunk1644 tree1645_1647

theorem size1644_1647 : tree1644_1647.count = 1536 := countPair chunk1644 tree1645_1647 512 1024 size1644_1645 size1645_1647

theorem size1647_1648 : chunk1647.count = 512 := rfl

theorem size1648_1649 : chunk1648.count = 512 := rfl

theorem size1649_1650 : chunk1649.count = 512 := rfl

def tree1648_1650 : PackedTree := .join chunk1648 chunk1649

theorem size1648_1650 : tree1648_1650.count = 1024 := countPair chunk1648 chunk1649 512 512 size1648_1649 size1649_1650

def tree1647_1650 : PackedTree := .join chunk1647 tree1648_1650

theorem size1647_1650 : tree1647_1650.count = 1536 := countPair chunk1647 tree1648_1650 512 1024 size1647_1648 size1648_1650

def tree1644_1650 : PackedTree := .join tree1644_1647 tree1647_1650

theorem size1644_1650 : tree1644_1650.count = 3072 := countPair tree1644_1647 tree1647_1650 1536 1536 size1644_1647 size1647_1650

def tree1639_1650 : PackedTree := .join tree1639_1644 tree1644_1650

theorem size1639_1650 : tree1639_1650.count = 5632 := countPair tree1639_1644 tree1644_1650 2560 3072 size1639_1644 size1644_1650

theorem size1650_1651 : chunk1650.count = 512 := rfl

theorem size1651_1652 : chunk1651.count = 512 := rfl

def tree1650_1652 : PackedTree := .join chunk1650 chunk1651

theorem size1650_1652 : tree1650_1652.count = 1024 := countPair chunk1650 chunk1651 512 512 size1650_1651 size1651_1652

theorem size1652_1653 : chunk1652.count = 512 := rfl

theorem size1653_1654 : chunk1653.count = 512 := rfl

theorem size1654_1655 : chunk1654.count = 512 := rfl

def tree1653_1655 : PackedTree := .join chunk1653 chunk1654

theorem size1653_1655 : tree1653_1655.count = 1024 := countPair chunk1653 chunk1654 512 512 size1653_1654 size1654_1655

def tree1652_1655 : PackedTree := .join chunk1652 tree1653_1655

theorem size1652_1655 : tree1652_1655.count = 1536 := countPair chunk1652 tree1653_1655 512 1024 size1652_1653 size1653_1655

def tree1650_1655 : PackedTree := .join tree1650_1652 tree1652_1655

theorem size1650_1655 : tree1650_1655.count = 2560 := countPair tree1650_1652 tree1652_1655 1024 1536 size1650_1652 size1652_1655

theorem size1655_1656 : chunk1655.count = 512 := rfl

theorem size1656_1657 : chunk1656.count = 512 := rfl

theorem size1657_1658 : chunk1657.count = 512 := rfl

def tree1656_1658 : PackedTree := .join chunk1656 chunk1657

theorem size1656_1658 : tree1656_1658.count = 1024 := countPair chunk1656 chunk1657 512 512 size1656_1657 size1657_1658

def tree1655_1658 : PackedTree := .join chunk1655 tree1656_1658

theorem size1655_1658 : tree1655_1658.count = 1536 := countPair chunk1655 tree1656_1658 512 1024 size1655_1656 size1656_1658

theorem size1658_1659 : chunk1658.count = 512 := rfl

theorem size1659_1660 : chunk1659.count = 512 := rfl

theorem size1660_1661 : chunk1660.count = 512 := rfl

def tree1659_1661 : PackedTree := .join chunk1659 chunk1660

theorem size1659_1661 : tree1659_1661.count = 1024 := countPair chunk1659 chunk1660 512 512 size1659_1660 size1660_1661

def tree1658_1661 : PackedTree := .join chunk1658 tree1659_1661

theorem size1658_1661 : tree1658_1661.count = 1536 := countPair chunk1658 tree1659_1661 512 1024 size1658_1659 size1659_1661

def tree1655_1661 : PackedTree := .join tree1655_1658 tree1658_1661

theorem size1655_1661 : tree1655_1661.count = 3072 := countPair tree1655_1658 tree1658_1661 1536 1536 size1655_1658 size1658_1661

def tree1650_1661 : PackedTree := .join tree1650_1655 tree1655_1661

theorem size1650_1661 : tree1650_1661.count = 5632 := countPair tree1650_1655 tree1655_1661 2560 3072 size1650_1655 size1655_1661

def tree1639_1661 : PackedTree := .join tree1639_1650 tree1650_1661

theorem size1639_1661 : tree1639_1661.count = 11264 := countPair tree1639_1650 tree1650_1661 5632 5632 size1639_1650 size1650_1661

def tree1618_1661 : PackedTree := .join tree1618_1639 tree1639_1661

theorem size1618_1661 : tree1618_1661.count = 22016 := countPair tree1618_1639 tree1639_1661 10752 11264 size1618_1639 size1639_1661

def tree1575_1661 : PackedTree := .join tree1575_1618 tree1618_1661

theorem size1575_1661 : tree1575_1661.count = 44032 := countPair tree1575_1618 tree1618_1661 22016 22016 size1575_1618 size1618_1661

theorem size1661_1662 : chunk1661.count = 512 := rfl

theorem size1662_1663 : chunk1662.count = 512 := rfl

def tree1661_1663 : PackedTree := .join chunk1661 chunk1662

theorem size1661_1663 : tree1661_1663.count = 1024 := countPair chunk1661 chunk1662 512 512 size1661_1662 size1662_1663

theorem size1663_1664 : chunk1663.count = 512 := rfl

theorem size1664_1665 : chunk1664.count = 512 := rfl

theorem size1665_1666 : chunk1665.count = 512 := rfl

def tree1664_1666 : PackedTree := .join chunk1664 chunk1665

theorem size1664_1666 : tree1664_1666.count = 1024 := countPair chunk1664 chunk1665 512 512 size1664_1665 size1665_1666

def tree1663_1666 : PackedTree := .join chunk1663 tree1664_1666

theorem size1663_1666 : tree1663_1666.count = 1536 := countPair chunk1663 tree1664_1666 512 1024 size1663_1664 size1664_1666

def tree1661_1666 : PackedTree := .join tree1661_1663 tree1663_1666

theorem size1661_1666 : tree1661_1666.count = 2560 := countPair tree1661_1663 tree1663_1666 1024 1536 size1661_1663 size1663_1666

theorem size1666_1667 : chunk1666.count = 512 := rfl

theorem size1667_1668 : chunk1667.count = 512 := rfl

def tree1666_1668 : PackedTree := .join chunk1666 chunk1667

theorem size1666_1668 : tree1666_1668.count = 1024 := countPair chunk1666 chunk1667 512 512 size1666_1667 size1667_1668

theorem size1668_1669 : chunk1668.count = 512 := rfl

theorem size1669_1670 : chunk1669.count = 512 := rfl

theorem size1670_1671 : chunk1670.count = 512 := rfl

def tree1669_1671 : PackedTree := .join chunk1669 chunk1670

theorem size1669_1671 : tree1669_1671.count = 1024 := countPair chunk1669 chunk1670 512 512 size1669_1670 size1670_1671

def tree1668_1671 : PackedTree := .join chunk1668 tree1669_1671

theorem size1668_1671 : tree1668_1671.count = 1536 := countPair chunk1668 tree1669_1671 512 1024 size1668_1669 size1669_1671

def tree1666_1671 : PackedTree := .join tree1666_1668 tree1668_1671

theorem size1666_1671 : tree1666_1671.count = 2560 := countPair tree1666_1668 tree1668_1671 1024 1536 size1666_1668 size1668_1671

def tree1661_1671 : PackedTree := .join tree1661_1666 tree1666_1671

theorem size1661_1671 : tree1661_1671.count = 5120 := countPair tree1661_1666 tree1666_1671 2560 2560 size1661_1666 size1666_1671

theorem size1671_1672 : chunk1671.count = 512 := rfl

theorem size1672_1673 : chunk1672.count = 512 := rfl

def tree1671_1673 : PackedTree := .join chunk1671 chunk1672

theorem size1671_1673 : tree1671_1673.count = 1024 := countPair chunk1671 chunk1672 512 512 size1671_1672 size1672_1673

theorem size1673_1674 : chunk1673.count = 512 := rfl

theorem size1674_1675 : chunk1674.count = 512 := rfl

theorem size1675_1676 : chunk1675.count = 512 := rfl

def tree1674_1676 : PackedTree := .join chunk1674 chunk1675

theorem size1674_1676 : tree1674_1676.count = 1024 := countPair chunk1674 chunk1675 512 512 size1674_1675 size1675_1676

def tree1673_1676 : PackedTree := .join chunk1673 tree1674_1676

theorem size1673_1676 : tree1673_1676.count = 1536 := countPair chunk1673 tree1674_1676 512 1024 size1673_1674 size1674_1676

def tree1671_1676 : PackedTree := .join tree1671_1673 tree1673_1676

theorem size1671_1676 : tree1671_1676.count = 2560 := countPair tree1671_1673 tree1673_1676 1024 1536 size1671_1673 size1673_1676

theorem size1676_1677 : chunk1676.count = 512 := rfl

theorem size1677_1678 : chunk1677.count = 512 := rfl

theorem size1678_1679 : chunk1678.count = 512 := rfl

def tree1677_1679 : PackedTree := .join chunk1677 chunk1678

theorem size1677_1679 : tree1677_1679.count = 1024 := countPair chunk1677 chunk1678 512 512 size1677_1678 size1678_1679

def tree1676_1679 : PackedTree := .join chunk1676 tree1677_1679

theorem size1676_1679 : tree1676_1679.count = 1536 := countPair chunk1676 tree1677_1679 512 1024 size1676_1677 size1677_1679

theorem size1679_1680 : chunk1679.count = 512 := rfl

theorem size1680_1681 : chunk1680.count = 512 := rfl

theorem size1681_1682 : chunk1681.count = 512 := rfl

def tree1680_1682 : PackedTree := .join chunk1680 chunk1681

theorem size1680_1682 : tree1680_1682.count = 1024 := countPair chunk1680 chunk1681 512 512 size1680_1681 size1681_1682

def tree1679_1682 : PackedTree := .join chunk1679 tree1680_1682

theorem size1679_1682 : tree1679_1682.count = 1536 := countPair chunk1679 tree1680_1682 512 1024 size1679_1680 size1680_1682

def tree1676_1682 : PackedTree := .join tree1676_1679 tree1679_1682

theorem size1676_1682 : tree1676_1682.count = 3072 := countPair tree1676_1679 tree1679_1682 1536 1536 size1676_1679 size1679_1682

def tree1671_1682 : PackedTree := .join tree1671_1676 tree1676_1682

theorem size1671_1682 : tree1671_1682.count = 5632 := countPair tree1671_1676 tree1676_1682 2560 3072 size1671_1676 size1676_1682

def tree1661_1682 : PackedTree := .join tree1661_1671 tree1671_1682

theorem size1661_1682 : tree1661_1682.count = 10752 := countPair tree1661_1671 tree1671_1682 5120 5632 size1661_1671 size1671_1682

theorem size1682_1683 : chunk1682.count = 512 := rfl

theorem size1683_1684 : chunk1683.count = 512 := rfl

def tree1682_1684 : PackedTree := .join chunk1682 chunk1683

theorem size1682_1684 : tree1682_1684.count = 1024 := countPair chunk1682 chunk1683 512 512 size1682_1683 size1683_1684

theorem size1684_1685 : chunk1684.count = 512 := rfl

theorem size1685_1686 : chunk1685.count = 512 := rfl

theorem size1686_1687 : chunk1686.count = 512 := rfl

def tree1685_1687 : PackedTree := .join chunk1685 chunk1686

theorem size1685_1687 : tree1685_1687.count = 1024 := countPair chunk1685 chunk1686 512 512 size1685_1686 size1686_1687

def tree1684_1687 : PackedTree := .join chunk1684 tree1685_1687

theorem size1684_1687 : tree1684_1687.count = 1536 := countPair chunk1684 tree1685_1687 512 1024 size1684_1685 size1685_1687

def tree1682_1687 : PackedTree := .join tree1682_1684 tree1684_1687

theorem size1682_1687 : tree1682_1687.count = 2560 := countPair tree1682_1684 tree1684_1687 1024 1536 size1682_1684 size1684_1687

theorem size1687_1688 : chunk1687.count = 512 := rfl

theorem size1688_1689 : chunk1688.count = 512 := rfl

theorem size1689_1690 : chunk1689.count = 512 := rfl

def tree1688_1690 : PackedTree := .join chunk1688 chunk1689

theorem size1688_1690 : tree1688_1690.count = 1024 := countPair chunk1688 chunk1689 512 512 size1688_1689 size1689_1690

def tree1687_1690 : PackedTree := .join chunk1687 tree1688_1690

theorem size1687_1690 : tree1687_1690.count = 1536 := countPair chunk1687 tree1688_1690 512 1024 size1687_1688 size1688_1690

theorem size1690_1691 : chunk1690.count = 512 := rfl

theorem size1691_1692 : chunk1691.count = 512 := rfl

theorem size1692_1693 : chunk1692.count = 512 := rfl

def tree1691_1693 : PackedTree := .join chunk1691 chunk1692

theorem size1691_1693 : tree1691_1693.count = 1024 := countPair chunk1691 chunk1692 512 512 size1691_1692 size1692_1693

def tree1690_1693 : PackedTree := .join chunk1690 tree1691_1693

theorem size1690_1693 : tree1690_1693.count = 1536 := countPair chunk1690 tree1691_1693 512 1024 size1690_1691 size1691_1693

def tree1687_1693 : PackedTree := .join tree1687_1690 tree1690_1693

theorem size1687_1693 : tree1687_1693.count = 3072 := countPair tree1687_1690 tree1690_1693 1536 1536 size1687_1690 size1690_1693

def tree1682_1693 : PackedTree := .join tree1682_1687 tree1687_1693

theorem size1682_1693 : tree1682_1693.count = 5632 := countPair tree1682_1687 tree1687_1693 2560 3072 size1682_1687 size1687_1693

theorem size1693_1694 : chunk1693.count = 512 := rfl

theorem size1694_1695 : chunk1694.count = 512 := rfl

def tree1693_1695 : PackedTree := .join chunk1693 chunk1694

theorem size1693_1695 : tree1693_1695.count = 1024 := countPair chunk1693 chunk1694 512 512 size1693_1694 size1694_1695

theorem size1695_1696 : chunk1695.count = 512 := rfl

theorem size1696_1697 : chunk1696.count = 512 := rfl

theorem size1697_1698 : chunk1697.count = 512 := rfl

def tree1696_1698 : PackedTree := .join chunk1696 chunk1697

theorem size1696_1698 : tree1696_1698.count = 1024 := countPair chunk1696 chunk1697 512 512 size1696_1697 size1697_1698

def tree1695_1698 : PackedTree := .join chunk1695 tree1696_1698

theorem size1695_1698 : tree1695_1698.count = 1536 := countPair chunk1695 tree1696_1698 512 1024 size1695_1696 size1696_1698

def tree1693_1698 : PackedTree := .join tree1693_1695 tree1695_1698

theorem size1693_1698 : tree1693_1698.count = 2560 := countPair tree1693_1695 tree1695_1698 1024 1536 size1693_1695 size1695_1698

theorem size1698_1699 : chunk1698.count = 512 := rfl

theorem size1699_1700 : chunk1699.count = 512 := rfl

theorem size1700_1701 : chunk1700.count = 512 := rfl

def tree1699_1701 : PackedTree := .join chunk1699 chunk1700

theorem size1699_1701 : tree1699_1701.count = 1024 := countPair chunk1699 chunk1700 512 512 size1699_1700 size1700_1701

def tree1698_1701 : PackedTree := .join chunk1698 tree1699_1701

theorem size1698_1701 : tree1698_1701.count = 1536 := countPair chunk1698 tree1699_1701 512 1024 size1698_1699 size1699_1701

theorem size1701_1702 : chunk1701.count = 512 := rfl

theorem size1702_1703 : chunk1702.count = 512 := rfl

theorem size1703_1704 : chunk1703.count = 512 := rfl

def tree1702_1704 : PackedTree := .join chunk1702 chunk1703

theorem size1702_1704 : tree1702_1704.count = 1024 := countPair chunk1702 chunk1703 512 512 size1702_1703 size1703_1704

def tree1701_1704 : PackedTree := .join chunk1701 tree1702_1704

theorem size1701_1704 : tree1701_1704.count = 1536 := countPair chunk1701 tree1702_1704 512 1024 size1701_1702 size1702_1704

def tree1698_1704 : PackedTree := .join tree1698_1701 tree1701_1704

theorem size1698_1704 : tree1698_1704.count = 3072 := countPair tree1698_1701 tree1701_1704 1536 1536 size1698_1701 size1701_1704

def tree1693_1704 : PackedTree := .join tree1693_1698 tree1698_1704

theorem size1693_1704 : tree1693_1704.count = 5632 := countPair tree1693_1698 tree1698_1704 2560 3072 size1693_1698 size1698_1704

def tree1682_1704 : PackedTree := .join tree1682_1693 tree1693_1704

theorem size1682_1704 : tree1682_1704.count = 11264 := countPair tree1682_1693 tree1693_1704 5632 5632 size1682_1693 size1693_1704

def tree1661_1704 : PackedTree := .join tree1661_1682 tree1682_1704

theorem size1661_1704 : tree1661_1704.count = 22016 := countPair tree1661_1682 tree1682_1704 10752 11264 size1661_1682 size1682_1704

theorem size1704_1705 : chunk1704.count = 512 := rfl

theorem size1705_1706 : chunk1705.count = 512 := rfl

def tree1704_1706 : PackedTree := .join chunk1704 chunk1705

theorem size1704_1706 : tree1704_1706.count = 1024 := countPair chunk1704 chunk1705 512 512 size1704_1705 size1705_1706

theorem size1706_1707 : chunk1706.count = 512 := rfl

theorem size1707_1708 : chunk1707.count = 512 := rfl

theorem size1708_1709 : chunk1708.count = 512 := rfl

def tree1707_1709 : PackedTree := .join chunk1707 chunk1708

theorem size1707_1709 : tree1707_1709.count = 1024 := countPair chunk1707 chunk1708 512 512 size1707_1708 size1708_1709

def tree1706_1709 : PackedTree := .join chunk1706 tree1707_1709

theorem size1706_1709 : tree1706_1709.count = 1536 := countPair chunk1706 tree1707_1709 512 1024 size1706_1707 size1707_1709

def tree1704_1709 : PackedTree := .join tree1704_1706 tree1706_1709

theorem size1704_1709 : tree1704_1709.count = 2560 := countPair tree1704_1706 tree1706_1709 1024 1536 size1704_1706 size1706_1709

theorem size1709_1710 : chunk1709.count = 512 := rfl

theorem size1710_1711 : chunk1710.count = 512 := rfl

theorem size1711_1712 : chunk1711.count = 512 := rfl

def tree1710_1712 : PackedTree := .join chunk1710 chunk1711

theorem size1710_1712 : tree1710_1712.count = 1024 := countPair chunk1710 chunk1711 512 512 size1710_1711 size1711_1712

def tree1709_1712 : PackedTree := .join chunk1709 tree1710_1712

theorem size1709_1712 : tree1709_1712.count = 1536 := countPair chunk1709 tree1710_1712 512 1024 size1709_1710 size1710_1712

theorem size1712_1713 : chunk1712.count = 512 := rfl

theorem size1713_1714 : chunk1713.count = 512 := rfl

theorem size1714_1715 : chunk1714.count = 512 := rfl

def tree1713_1715 : PackedTree := .join chunk1713 chunk1714

theorem size1713_1715 : tree1713_1715.count = 1024 := countPair chunk1713 chunk1714 512 512 size1713_1714 size1714_1715

def tree1712_1715 : PackedTree := .join chunk1712 tree1713_1715

theorem size1712_1715 : tree1712_1715.count = 1536 := countPair chunk1712 tree1713_1715 512 1024 size1712_1713 size1713_1715

def tree1709_1715 : PackedTree := .join tree1709_1712 tree1712_1715

theorem size1709_1715 : tree1709_1715.count = 3072 := countPair tree1709_1712 tree1712_1715 1536 1536 size1709_1712 size1712_1715

def tree1704_1715 : PackedTree := .join tree1704_1709 tree1709_1715

theorem size1704_1715 : tree1704_1715.count = 5632 := countPair tree1704_1709 tree1709_1715 2560 3072 size1704_1709 size1709_1715

theorem size1715_1716 : chunk1715.count = 512 := rfl

theorem size1716_1717 : chunk1716.count = 512 := rfl

def tree1715_1717 : PackedTree := .join chunk1715 chunk1716

theorem size1715_1717 : tree1715_1717.count = 1024 := countPair chunk1715 chunk1716 512 512 size1715_1716 size1716_1717

theorem size1717_1718 : chunk1717.count = 512 := rfl

theorem size1718_1719 : chunk1718.count = 512 := rfl

theorem size1719_1720 : chunk1719.count = 512 := rfl

def tree1718_1720 : PackedTree := .join chunk1718 chunk1719

theorem size1718_1720 : tree1718_1720.count = 1024 := countPair chunk1718 chunk1719 512 512 size1718_1719 size1719_1720

def tree1717_1720 : PackedTree := .join chunk1717 tree1718_1720

theorem size1717_1720 : tree1717_1720.count = 1536 := countPair chunk1717 tree1718_1720 512 1024 size1717_1718 size1718_1720

def tree1715_1720 : PackedTree := .join tree1715_1717 tree1717_1720

theorem size1715_1720 : tree1715_1720.count = 2560 := countPair tree1715_1717 tree1717_1720 1024 1536 size1715_1717 size1717_1720

theorem size1720_1721 : chunk1720.count = 512 := rfl

theorem size1721_1722 : chunk1721.count = 512 := rfl

theorem size1722_1723 : chunk1722.count = 512 := rfl

def tree1721_1723 : PackedTree := .join chunk1721 chunk1722

theorem size1721_1723 : tree1721_1723.count = 1024 := countPair chunk1721 chunk1722 512 512 size1721_1722 size1722_1723

def tree1720_1723 : PackedTree := .join chunk1720 tree1721_1723

theorem size1720_1723 : tree1720_1723.count = 1536 := countPair chunk1720 tree1721_1723 512 1024 size1720_1721 size1721_1723

theorem size1723_1724 : chunk1723.count = 512 := rfl

theorem size1724_1725 : chunk1724.count = 512 := rfl

theorem size1725_1726 : chunk1725.count = 512 := rfl

def tree1724_1726 : PackedTree := .join chunk1724 chunk1725

theorem size1724_1726 : tree1724_1726.count = 1024 := countPair chunk1724 chunk1725 512 512 size1724_1725 size1725_1726

def tree1723_1726 : PackedTree := .join chunk1723 tree1724_1726

theorem size1723_1726 : tree1723_1726.count = 1536 := countPair chunk1723 tree1724_1726 512 1024 size1723_1724 size1724_1726

def tree1720_1726 : PackedTree := .join tree1720_1723 tree1723_1726

theorem size1720_1726 : tree1720_1726.count = 3072 := countPair tree1720_1723 tree1723_1726 1536 1536 size1720_1723 size1723_1726

def tree1715_1726 : PackedTree := .join tree1715_1720 tree1720_1726

theorem size1715_1726 : tree1715_1726.count = 5632 := countPair tree1715_1720 tree1720_1726 2560 3072 size1715_1720 size1720_1726

def tree1704_1726 : PackedTree := .join tree1704_1715 tree1715_1726

theorem size1704_1726 : tree1704_1726.count = 11264 := countPair tree1704_1715 tree1715_1726 5632 5632 size1704_1715 size1715_1726

theorem size1726_1727 : chunk1726.count = 512 := rfl

theorem size1727_1728 : chunk1727.count = 512 := rfl

def tree1726_1728 : PackedTree := .join chunk1726 chunk1727

theorem size1726_1728 : tree1726_1728.count = 1024 := countPair chunk1726 chunk1727 512 512 size1726_1727 size1727_1728

theorem size1728_1729 : chunk1728.count = 512 := rfl

theorem size1729_1730 : chunk1729.count = 512 := rfl

theorem size1730_1731 : chunk1730.count = 512 := rfl

def tree1729_1731 : PackedTree := .join chunk1729 chunk1730

theorem size1729_1731 : tree1729_1731.count = 1024 := countPair chunk1729 chunk1730 512 512 size1729_1730 size1730_1731

def tree1728_1731 : PackedTree := .join chunk1728 tree1729_1731

theorem size1728_1731 : tree1728_1731.count = 1536 := countPair chunk1728 tree1729_1731 512 1024 size1728_1729 size1729_1731

def tree1726_1731 : PackedTree := .join tree1726_1728 tree1728_1731

theorem size1726_1731 : tree1726_1731.count = 2560 := countPair tree1726_1728 tree1728_1731 1024 1536 size1726_1728 size1728_1731

theorem size1731_1732 : chunk1731.count = 512 := rfl

theorem size1732_1733 : chunk1732.count = 512 := rfl

theorem size1733_1734 : chunk1733.count = 512 := rfl

def tree1732_1734 : PackedTree := .join chunk1732 chunk1733

theorem size1732_1734 : tree1732_1734.count = 1024 := countPair chunk1732 chunk1733 512 512 size1732_1733 size1733_1734

def tree1731_1734 : PackedTree := .join chunk1731 tree1732_1734

theorem size1731_1734 : tree1731_1734.count = 1536 := countPair chunk1731 tree1732_1734 512 1024 size1731_1732 size1732_1734

theorem size1734_1735 : chunk1734.count = 512 := rfl

theorem size1735_1736 : chunk1735.count = 512 := rfl

theorem size1736_1737 : chunk1736.count = 512 := rfl

def tree1735_1737 : PackedTree := .join chunk1735 chunk1736

theorem size1735_1737 : tree1735_1737.count = 1024 := countPair chunk1735 chunk1736 512 512 size1735_1736 size1736_1737

def tree1734_1737 : PackedTree := .join chunk1734 tree1735_1737

theorem size1734_1737 : tree1734_1737.count = 1536 := countPair chunk1734 tree1735_1737 512 1024 size1734_1735 size1735_1737

def tree1731_1737 : PackedTree := .join tree1731_1734 tree1734_1737

theorem size1731_1737 : tree1731_1737.count = 3072 := countPair tree1731_1734 tree1734_1737 1536 1536 size1731_1734 size1734_1737

def tree1726_1737 : PackedTree := .join tree1726_1731 tree1731_1737

theorem size1726_1737 : tree1726_1737.count = 5632 := countPair tree1726_1731 tree1731_1737 2560 3072 size1726_1731 size1731_1737

theorem size1737_1738 : chunk1737.count = 512 := rfl

theorem size1738_1739 : chunk1738.count = 512 := rfl

def tree1737_1739 : PackedTree := .join chunk1737 chunk1738

theorem size1737_1739 : tree1737_1739.count = 1024 := countPair chunk1737 chunk1738 512 512 size1737_1738 size1738_1739

theorem size1739_1740 : chunk1739.count = 512 := rfl

theorem size1740_1741 : chunk1740.count = 512 := rfl

theorem size1741_1742 : chunk1741.count = 512 := rfl

def tree1740_1742 : PackedTree := .join chunk1740 chunk1741

theorem size1740_1742 : tree1740_1742.count = 1024 := countPair chunk1740 chunk1741 512 512 size1740_1741 size1741_1742

def tree1739_1742 : PackedTree := .join chunk1739 tree1740_1742

theorem size1739_1742 : tree1739_1742.count = 1536 := countPair chunk1739 tree1740_1742 512 1024 size1739_1740 size1740_1742

def tree1737_1742 : PackedTree := .join tree1737_1739 tree1739_1742

theorem size1737_1742 : tree1737_1742.count = 2560 := countPair tree1737_1739 tree1739_1742 1024 1536 size1737_1739 size1739_1742

theorem size1742_1743 : chunk1742.count = 512 := rfl

theorem size1743_1744 : chunk1743.count = 512 := rfl

theorem size1744_1745 : chunk1744.count = 512 := rfl

def tree1743_1745 : PackedTree := .join chunk1743 chunk1744

theorem size1743_1745 : tree1743_1745.count = 1024 := countPair chunk1743 chunk1744 512 512 size1743_1744 size1744_1745

def tree1742_1745 : PackedTree := .join chunk1742 tree1743_1745

theorem size1742_1745 : tree1742_1745.count = 1536 := countPair chunk1742 tree1743_1745 512 1024 size1742_1743 size1743_1745

theorem size1745_1746 : chunk1745.count = 512 := rfl

theorem size1746_1747 : chunk1746.count = 512 := rfl

theorem size1747_1748 : chunk1747.count = 512 := rfl

def tree1746_1748 : PackedTree := .join chunk1746 chunk1747

theorem size1746_1748 : tree1746_1748.count = 1024 := countPair chunk1746 chunk1747 512 512 size1746_1747 size1747_1748

def tree1745_1748 : PackedTree := .join chunk1745 tree1746_1748

theorem size1745_1748 : tree1745_1748.count = 1536 := countPair chunk1745 tree1746_1748 512 1024 size1745_1746 size1746_1748

def tree1742_1748 : PackedTree := .join tree1742_1745 tree1745_1748

theorem size1742_1748 : tree1742_1748.count = 3072 := countPair tree1742_1745 tree1745_1748 1536 1536 size1742_1745 size1745_1748

def tree1737_1748 : PackedTree := .join tree1737_1742 tree1742_1748

theorem size1737_1748 : tree1737_1748.count = 5632 := countPair tree1737_1742 tree1742_1748 2560 3072 size1737_1742 size1742_1748

def tree1726_1748 : PackedTree := .join tree1726_1737 tree1737_1748

theorem size1726_1748 : tree1726_1748.count = 11264 := countPair tree1726_1737 tree1737_1748 5632 5632 size1726_1737 size1737_1748

def tree1704_1748 : PackedTree := .join tree1704_1726 tree1726_1748

theorem size1704_1748 : tree1704_1748.count = 22528 := countPair tree1704_1726 tree1726_1748 11264 11264 size1704_1726 size1726_1748

def tree1661_1748 : PackedTree := .join tree1661_1704 tree1704_1748

theorem size1661_1748 : tree1661_1748.count = 44544 := countPair tree1661_1704 tree1704_1748 22016 22528 size1661_1704 size1704_1748

def tree1575_1748 : PackedTree := .join tree1575_1661 tree1661_1748

theorem size1575_1748 : tree1575_1748.count = 88576 := countPair tree1575_1661 tree1661_1748 44032 44544 size1575_1661 size1661_1748

def tree1402_1748 : PackedTree := .join tree1402_1575 tree1575_1748

theorem size1402_1748 : tree1402_1748.count = 177152 := countPair tree1402_1575 tree1575_1748 88576 88576 size1402_1575 size1575_1748

theorem size1748_1749 : chunk1748.count = 512 := rfl

theorem size1749_1750 : chunk1749.count = 512 := rfl

def tree1748_1750 : PackedTree := .join chunk1748 chunk1749

theorem size1748_1750 : tree1748_1750.count = 1024 := countPair chunk1748 chunk1749 512 512 size1748_1749 size1749_1750

theorem size1750_1751 : chunk1750.count = 512 := rfl

theorem size1751_1752 : chunk1751.count = 512 := rfl

theorem size1752_1753 : chunk1752.count = 512 := rfl

def tree1751_1753 : PackedTree := .join chunk1751 chunk1752

theorem size1751_1753 : tree1751_1753.count = 1024 := countPair chunk1751 chunk1752 512 512 size1751_1752 size1752_1753

def tree1750_1753 : PackedTree := .join chunk1750 tree1751_1753

theorem size1750_1753 : tree1750_1753.count = 1536 := countPair chunk1750 tree1751_1753 512 1024 size1750_1751 size1751_1753

def tree1748_1753 : PackedTree := .join tree1748_1750 tree1750_1753

theorem size1748_1753 : tree1748_1753.count = 2560 := countPair tree1748_1750 tree1750_1753 1024 1536 size1748_1750 size1750_1753

theorem size1753_1754 : chunk1753.count = 512 := rfl

theorem size1754_1755 : chunk1754.count = 512 := rfl

def tree1753_1755 : PackedTree := .join chunk1753 chunk1754

theorem size1753_1755 : tree1753_1755.count = 1024 := countPair chunk1753 chunk1754 512 512 size1753_1754 size1754_1755

theorem size1755_1756 : chunk1755.count = 512 := rfl

theorem size1756_1757 : chunk1756.count = 512 := rfl

theorem size1757_1758 : chunk1757.count = 512 := rfl

def tree1756_1758 : PackedTree := .join chunk1756 chunk1757

theorem size1756_1758 : tree1756_1758.count = 1024 := countPair chunk1756 chunk1757 512 512 size1756_1757 size1757_1758

def tree1755_1758 : PackedTree := .join chunk1755 tree1756_1758

theorem size1755_1758 : tree1755_1758.count = 1536 := countPair chunk1755 tree1756_1758 512 1024 size1755_1756 size1756_1758

def tree1753_1758 : PackedTree := .join tree1753_1755 tree1755_1758

theorem size1753_1758 : tree1753_1758.count = 2560 := countPair tree1753_1755 tree1755_1758 1024 1536 size1753_1755 size1755_1758

def tree1748_1758 : PackedTree := .join tree1748_1753 tree1753_1758

theorem size1748_1758 : tree1748_1758.count = 5120 := countPair tree1748_1753 tree1753_1758 2560 2560 size1748_1753 size1753_1758

theorem size1758_1759 : chunk1758.count = 512 := rfl

theorem size1759_1760 : chunk1759.count = 512 := rfl

def tree1758_1760 : PackedTree := .join chunk1758 chunk1759

theorem size1758_1760 : tree1758_1760.count = 1024 := countPair chunk1758 chunk1759 512 512 size1758_1759 size1759_1760

theorem size1760_1761 : chunk1760.count = 512 := rfl

theorem size1761_1762 : chunk1761.count = 512 := rfl

theorem size1762_1763 : chunk1762.count = 512 := rfl

def tree1761_1763 : PackedTree := .join chunk1761 chunk1762

theorem size1761_1763 : tree1761_1763.count = 1024 := countPair chunk1761 chunk1762 512 512 size1761_1762 size1762_1763

def tree1760_1763 : PackedTree := .join chunk1760 tree1761_1763

theorem size1760_1763 : tree1760_1763.count = 1536 := countPair chunk1760 tree1761_1763 512 1024 size1760_1761 size1761_1763

def tree1758_1763 : PackedTree := .join tree1758_1760 tree1760_1763

theorem size1758_1763 : tree1758_1763.count = 2560 := countPair tree1758_1760 tree1760_1763 1024 1536 size1758_1760 size1760_1763

theorem size1763_1764 : chunk1763.count = 512 := rfl

theorem size1764_1765 : chunk1764.count = 512 := rfl

theorem size1765_1766 : chunk1765.count = 512 := rfl

def tree1764_1766 : PackedTree := .join chunk1764 chunk1765

theorem size1764_1766 : tree1764_1766.count = 1024 := countPair chunk1764 chunk1765 512 512 size1764_1765 size1765_1766

def tree1763_1766 : PackedTree := .join chunk1763 tree1764_1766

theorem size1763_1766 : tree1763_1766.count = 1536 := countPair chunk1763 tree1764_1766 512 1024 size1763_1764 size1764_1766

theorem size1766_1767 : chunk1766.count = 512 := rfl

theorem size1767_1768 : chunk1767.count = 512 := rfl

theorem size1768_1769 : chunk1768.count = 512 := rfl

def tree1767_1769 : PackedTree := .join chunk1767 chunk1768

theorem size1767_1769 : tree1767_1769.count = 1024 := countPair chunk1767 chunk1768 512 512 size1767_1768 size1768_1769

def tree1766_1769 : PackedTree := .join chunk1766 tree1767_1769

theorem size1766_1769 : tree1766_1769.count = 1536 := countPair chunk1766 tree1767_1769 512 1024 size1766_1767 size1767_1769

def tree1763_1769 : PackedTree := .join tree1763_1766 tree1766_1769

theorem size1763_1769 : tree1763_1769.count = 3072 := countPair tree1763_1766 tree1766_1769 1536 1536 size1763_1766 size1766_1769

def tree1758_1769 : PackedTree := .join tree1758_1763 tree1763_1769

theorem size1758_1769 : tree1758_1769.count = 5632 := countPair tree1758_1763 tree1763_1769 2560 3072 size1758_1763 size1763_1769

def tree1748_1769 : PackedTree := .join tree1748_1758 tree1758_1769

theorem size1748_1769 : tree1748_1769.count = 10752 := countPair tree1748_1758 tree1758_1769 5120 5632 size1748_1758 size1758_1769

theorem size1769_1770 : chunk1769.count = 512 := rfl

theorem size1770_1771 : chunk1770.count = 512 := rfl

def tree1769_1771 : PackedTree := .join chunk1769 chunk1770

theorem size1769_1771 : tree1769_1771.count = 1024 := countPair chunk1769 chunk1770 512 512 size1769_1770 size1770_1771

theorem size1771_1772 : chunk1771.count = 512 := rfl

theorem size1772_1773 : chunk1772.count = 512 := rfl

theorem size1773_1774 : chunk1773.count = 512 := rfl

def tree1772_1774 : PackedTree := .join chunk1772 chunk1773

theorem size1772_1774 : tree1772_1774.count = 1024 := countPair chunk1772 chunk1773 512 512 size1772_1773 size1773_1774

def tree1771_1774 : PackedTree := .join chunk1771 tree1772_1774

theorem size1771_1774 : tree1771_1774.count = 1536 := countPair chunk1771 tree1772_1774 512 1024 size1771_1772 size1772_1774

def tree1769_1774 : PackedTree := .join tree1769_1771 tree1771_1774

theorem size1769_1774 : tree1769_1774.count = 2560 := countPair tree1769_1771 tree1771_1774 1024 1536 size1769_1771 size1771_1774

theorem size1774_1775 : chunk1774.count = 512 := rfl

theorem size1775_1776 : chunk1775.count = 512 := rfl

theorem size1776_1777 : chunk1776.count = 512 := rfl

def tree1775_1777 : PackedTree := .join chunk1775 chunk1776

theorem size1775_1777 : tree1775_1777.count = 1024 := countPair chunk1775 chunk1776 512 512 size1775_1776 size1776_1777

def tree1774_1777 : PackedTree := .join chunk1774 tree1775_1777

theorem size1774_1777 : tree1774_1777.count = 1536 := countPair chunk1774 tree1775_1777 512 1024 size1774_1775 size1775_1777

theorem size1777_1778 : chunk1777.count = 512 := rfl

theorem size1778_1779 : chunk1778.count = 512 := rfl

theorem size1779_1780 : chunk1779.count = 512 := rfl

def tree1778_1780 : PackedTree := .join chunk1778 chunk1779

theorem size1778_1780 : tree1778_1780.count = 1024 := countPair chunk1778 chunk1779 512 512 size1778_1779 size1779_1780

def tree1777_1780 : PackedTree := .join chunk1777 tree1778_1780

theorem size1777_1780 : tree1777_1780.count = 1536 := countPair chunk1777 tree1778_1780 512 1024 size1777_1778 size1778_1780

def tree1774_1780 : PackedTree := .join tree1774_1777 tree1777_1780

theorem size1774_1780 : tree1774_1780.count = 3072 := countPair tree1774_1777 tree1777_1780 1536 1536 size1774_1777 size1777_1780

def tree1769_1780 : PackedTree := .join tree1769_1774 tree1774_1780

theorem size1769_1780 : tree1769_1780.count = 5632 := countPair tree1769_1774 tree1774_1780 2560 3072 size1769_1774 size1774_1780

theorem size1780_1781 : chunk1780.count = 512 := rfl

theorem size1781_1782 : chunk1781.count = 512 := rfl

def tree1780_1782 : PackedTree := .join chunk1780 chunk1781

theorem size1780_1782 : tree1780_1782.count = 1024 := countPair chunk1780 chunk1781 512 512 size1780_1781 size1781_1782

theorem size1782_1783 : chunk1782.count = 512 := rfl

theorem size1783_1784 : chunk1783.count = 512 := rfl

theorem size1784_1785 : chunk1784.count = 512 := rfl

def tree1783_1785 : PackedTree := .join chunk1783 chunk1784

theorem size1783_1785 : tree1783_1785.count = 1024 := countPair chunk1783 chunk1784 512 512 size1783_1784 size1784_1785

def tree1782_1785 : PackedTree := .join chunk1782 tree1783_1785

theorem size1782_1785 : tree1782_1785.count = 1536 := countPair chunk1782 tree1783_1785 512 1024 size1782_1783 size1783_1785

def tree1780_1785 : PackedTree := .join tree1780_1782 tree1782_1785

theorem size1780_1785 : tree1780_1785.count = 2560 := countPair tree1780_1782 tree1782_1785 1024 1536 size1780_1782 size1782_1785

theorem size1785_1786 : chunk1785.count = 512 := rfl

theorem size1786_1787 : chunk1786.count = 512 := rfl

theorem size1787_1788 : chunk1787.count = 512 := rfl

def tree1786_1788 : PackedTree := .join chunk1786 chunk1787

theorem size1786_1788 : tree1786_1788.count = 1024 := countPair chunk1786 chunk1787 512 512 size1786_1787 size1787_1788

def tree1785_1788 : PackedTree := .join chunk1785 tree1786_1788

theorem size1785_1788 : tree1785_1788.count = 1536 := countPair chunk1785 tree1786_1788 512 1024 size1785_1786 size1786_1788

theorem size1788_1789 : chunk1788.count = 512 := rfl

theorem size1789_1790 : chunk1789.count = 512 := rfl

theorem size1790_1791 : chunk1790.count = 512 := rfl

def tree1789_1791 : PackedTree := .join chunk1789 chunk1790

theorem size1789_1791 : tree1789_1791.count = 1024 := countPair chunk1789 chunk1790 512 512 size1789_1790 size1790_1791

def tree1788_1791 : PackedTree := .join chunk1788 tree1789_1791

theorem size1788_1791 : tree1788_1791.count = 1536 := countPair chunk1788 tree1789_1791 512 1024 size1788_1789 size1789_1791

def tree1785_1791 : PackedTree := .join tree1785_1788 tree1788_1791

theorem size1785_1791 : tree1785_1791.count = 3072 := countPair tree1785_1788 tree1788_1791 1536 1536 size1785_1788 size1788_1791

def tree1780_1791 : PackedTree := .join tree1780_1785 tree1785_1791

theorem size1780_1791 : tree1780_1791.count = 5632 := countPair tree1780_1785 tree1785_1791 2560 3072 size1780_1785 size1785_1791

def tree1769_1791 : PackedTree := .join tree1769_1780 tree1780_1791

theorem size1769_1791 : tree1769_1791.count = 11264 := countPair tree1769_1780 tree1780_1791 5632 5632 size1769_1780 size1780_1791

def tree1748_1791 : PackedTree := .join tree1748_1769 tree1769_1791

theorem size1748_1791 : tree1748_1791.count = 22016 := countPair tree1748_1769 tree1769_1791 10752 11264 size1748_1769 size1769_1791

theorem size1791_1792 : chunk1791.count = 512 := rfl

theorem size1792_1793 : chunk1792.count = 512 := rfl

def tree1791_1793 : PackedTree := .join chunk1791 chunk1792

theorem size1791_1793 : tree1791_1793.count = 1024 := countPair chunk1791 chunk1792 512 512 size1791_1792 size1792_1793

theorem size1793_1794 : chunk1793.count = 512 := rfl

theorem size1794_1795 : chunk1794.count = 512 := rfl

theorem size1795_1796 : chunk1795.count = 512 := rfl

def tree1794_1796 : PackedTree := .join chunk1794 chunk1795

theorem size1794_1796 : tree1794_1796.count = 1024 := countPair chunk1794 chunk1795 512 512 size1794_1795 size1795_1796

def tree1793_1796 : PackedTree := .join chunk1793 tree1794_1796

theorem size1793_1796 : tree1793_1796.count = 1536 := countPair chunk1793 tree1794_1796 512 1024 size1793_1794 size1794_1796

def tree1791_1796 : PackedTree := .join tree1791_1793 tree1793_1796

theorem size1791_1796 : tree1791_1796.count = 2560 := countPair tree1791_1793 tree1793_1796 1024 1536 size1791_1793 size1793_1796

theorem size1796_1797 : chunk1796.count = 512 := rfl

theorem size1797_1798 : chunk1797.count = 512 := rfl

def tree1796_1798 : PackedTree := .join chunk1796 chunk1797

theorem size1796_1798 : tree1796_1798.count = 1024 := countPair chunk1796 chunk1797 512 512 size1796_1797 size1797_1798

theorem size1798_1799 : chunk1798.count = 512 := rfl

theorem size1799_1800 : chunk1799.count = 512 := rfl

theorem size1800_1801 : chunk1800.count = 512 := rfl

def tree1799_1801 : PackedTree := .join chunk1799 chunk1800

theorem size1799_1801 : tree1799_1801.count = 1024 := countPair chunk1799 chunk1800 512 512 size1799_1800 size1800_1801

def tree1798_1801 : PackedTree := .join chunk1798 tree1799_1801

theorem size1798_1801 : tree1798_1801.count = 1536 := countPair chunk1798 tree1799_1801 512 1024 size1798_1799 size1799_1801

def tree1796_1801 : PackedTree := .join tree1796_1798 tree1798_1801

theorem size1796_1801 : tree1796_1801.count = 2560 := countPair tree1796_1798 tree1798_1801 1024 1536 size1796_1798 size1798_1801

def tree1791_1801 : PackedTree := .join tree1791_1796 tree1796_1801

theorem size1791_1801 : tree1791_1801.count = 5120 := countPair tree1791_1796 tree1796_1801 2560 2560 size1791_1796 size1796_1801

theorem size1801_1802 : chunk1801.count = 512 := rfl

theorem size1802_1803 : chunk1802.count = 512 := rfl

def tree1801_1803 : PackedTree := .join chunk1801 chunk1802

theorem size1801_1803 : tree1801_1803.count = 1024 := countPair chunk1801 chunk1802 512 512 size1801_1802 size1802_1803

theorem size1803_1804 : chunk1803.count = 512 := rfl

theorem size1804_1805 : chunk1804.count = 512 := rfl

theorem size1805_1806 : chunk1805.count = 512 := rfl

def tree1804_1806 : PackedTree := .join chunk1804 chunk1805

theorem size1804_1806 : tree1804_1806.count = 1024 := countPair chunk1804 chunk1805 512 512 size1804_1805 size1805_1806

def tree1803_1806 : PackedTree := .join chunk1803 tree1804_1806

theorem size1803_1806 : tree1803_1806.count = 1536 := countPair chunk1803 tree1804_1806 512 1024 size1803_1804 size1804_1806

def tree1801_1806 : PackedTree := .join tree1801_1803 tree1803_1806

theorem size1801_1806 : tree1801_1806.count = 2560 := countPair tree1801_1803 tree1803_1806 1024 1536 size1801_1803 size1803_1806

theorem size1806_1807 : chunk1806.count = 512 := rfl

theorem size1807_1808 : chunk1807.count = 512 := rfl

theorem size1808_1809 : chunk1808.count = 512 := rfl

def tree1807_1809 : PackedTree := .join chunk1807 chunk1808

theorem size1807_1809 : tree1807_1809.count = 1024 := countPair chunk1807 chunk1808 512 512 size1807_1808 size1808_1809

def tree1806_1809 : PackedTree := .join chunk1806 tree1807_1809

theorem size1806_1809 : tree1806_1809.count = 1536 := countPair chunk1806 tree1807_1809 512 1024 size1806_1807 size1807_1809

theorem size1809_1810 : chunk1809.count = 512 := rfl

theorem size1810_1811 : chunk1810.count = 512 := rfl

theorem size1811_1812 : chunk1811.count = 512 := rfl

def tree1810_1812 : PackedTree := .join chunk1810 chunk1811

theorem size1810_1812 : tree1810_1812.count = 1024 := countPair chunk1810 chunk1811 512 512 size1810_1811 size1811_1812

def tree1809_1812 : PackedTree := .join chunk1809 tree1810_1812

theorem size1809_1812 : tree1809_1812.count = 1536 := countPair chunk1809 tree1810_1812 512 1024 size1809_1810 size1810_1812

def tree1806_1812 : PackedTree := .join tree1806_1809 tree1809_1812

theorem size1806_1812 : tree1806_1812.count = 3072 := countPair tree1806_1809 tree1809_1812 1536 1536 size1806_1809 size1809_1812

def tree1801_1812 : PackedTree := .join tree1801_1806 tree1806_1812

theorem size1801_1812 : tree1801_1812.count = 5632 := countPair tree1801_1806 tree1806_1812 2560 3072 size1801_1806 size1806_1812

def tree1791_1812 : PackedTree := .join tree1791_1801 tree1801_1812

theorem size1791_1812 : tree1791_1812.count = 10752 := countPair tree1791_1801 tree1801_1812 5120 5632 size1791_1801 size1801_1812

theorem size1812_1813 : chunk1812.count = 512 := rfl

theorem size1813_1814 : chunk1813.count = 512 := rfl

def tree1812_1814 : PackedTree := .join chunk1812 chunk1813

theorem size1812_1814 : tree1812_1814.count = 1024 := countPair chunk1812 chunk1813 512 512 size1812_1813 size1813_1814

theorem size1814_1815 : chunk1814.count = 512 := rfl

theorem size1815_1816 : chunk1815.count = 512 := rfl

theorem size1816_1817 : chunk1816.count = 512 := rfl

def tree1815_1817 : PackedTree := .join chunk1815 chunk1816

theorem size1815_1817 : tree1815_1817.count = 1024 := countPair chunk1815 chunk1816 512 512 size1815_1816 size1816_1817

def tree1814_1817 : PackedTree := .join chunk1814 tree1815_1817

theorem size1814_1817 : tree1814_1817.count = 1536 := countPair chunk1814 tree1815_1817 512 1024 size1814_1815 size1815_1817

def tree1812_1817 : PackedTree := .join tree1812_1814 tree1814_1817

theorem size1812_1817 : tree1812_1817.count = 2560 := countPair tree1812_1814 tree1814_1817 1024 1536 size1812_1814 size1814_1817

theorem size1817_1818 : chunk1817.count = 512 := rfl

theorem size1818_1819 : chunk1818.count = 512 := rfl

theorem size1819_1820 : chunk1819.count = 512 := rfl

def tree1818_1820 : PackedTree := .join chunk1818 chunk1819

theorem size1818_1820 : tree1818_1820.count = 1024 := countPair chunk1818 chunk1819 512 512 size1818_1819 size1819_1820

def tree1817_1820 : PackedTree := .join chunk1817 tree1818_1820

theorem size1817_1820 : tree1817_1820.count = 1536 := countPair chunk1817 tree1818_1820 512 1024 size1817_1818 size1818_1820

theorem size1820_1821 : chunk1820.count = 512 := rfl

theorem size1821_1822 : chunk1821.count = 512 := rfl

theorem size1822_1823 : chunk1822.count = 512 := rfl

def tree1821_1823 : PackedTree := .join chunk1821 chunk1822

theorem size1821_1823 : tree1821_1823.count = 1024 := countPair chunk1821 chunk1822 512 512 size1821_1822 size1822_1823

def tree1820_1823 : PackedTree := .join chunk1820 tree1821_1823

theorem size1820_1823 : tree1820_1823.count = 1536 := countPair chunk1820 tree1821_1823 512 1024 size1820_1821 size1821_1823

def tree1817_1823 : PackedTree := .join tree1817_1820 tree1820_1823

theorem size1817_1823 : tree1817_1823.count = 3072 := countPair tree1817_1820 tree1820_1823 1536 1536 size1817_1820 size1820_1823

def tree1812_1823 : PackedTree := .join tree1812_1817 tree1817_1823

theorem size1812_1823 : tree1812_1823.count = 5632 := countPair tree1812_1817 tree1817_1823 2560 3072 size1812_1817 size1817_1823

theorem size1823_1824 : chunk1823.count = 512 := rfl

theorem size1824_1825 : chunk1824.count = 512 := rfl

def tree1823_1825 : PackedTree := .join chunk1823 chunk1824

theorem size1823_1825 : tree1823_1825.count = 1024 := countPair chunk1823 chunk1824 512 512 size1823_1824 size1824_1825

theorem size1825_1826 : chunk1825.count = 512 := rfl

theorem size1826_1827 : chunk1826.count = 512 := rfl

theorem size1827_1828 : chunk1827.count = 512 := rfl

def tree1826_1828 : PackedTree := .join chunk1826 chunk1827

theorem size1826_1828 : tree1826_1828.count = 1024 := countPair chunk1826 chunk1827 512 512 size1826_1827 size1827_1828

def tree1825_1828 : PackedTree := .join chunk1825 tree1826_1828

theorem size1825_1828 : tree1825_1828.count = 1536 := countPair chunk1825 tree1826_1828 512 1024 size1825_1826 size1826_1828

def tree1823_1828 : PackedTree := .join tree1823_1825 tree1825_1828

theorem size1823_1828 : tree1823_1828.count = 2560 := countPair tree1823_1825 tree1825_1828 1024 1536 size1823_1825 size1825_1828

theorem size1828_1829 : chunk1828.count = 512 := rfl

theorem size1829_1830 : chunk1829.count = 512 := rfl

theorem size1830_1831 : chunk1830.count = 512 := rfl

def tree1829_1831 : PackedTree := .join chunk1829 chunk1830

theorem size1829_1831 : tree1829_1831.count = 1024 := countPair chunk1829 chunk1830 512 512 size1829_1830 size1830_1831

def tree1828_1831 : PackedTree := .join chunk1828 tree1829_1831

theorem size1828_1831 : tree1828_1831.count = 1536 := countPair chunk1828 tree1829_1831 512 1024 size1828_1829 size1829_1831

theorem size1831_1832 : chunk1831.count = 512 := rfl

theorem size1832_1833 : chunk1832.count = 512 := rfl

theorem size1833_1834 : chunk1833.count = 512 := rfl

def tree1832_1834 : PackedTree := .join chunk1832 chunk1833

theorem size1832_1834 : tree1832_1834.count = 1024 := countPair chunk1832 chunk1833 512 512 size1832_1833 size1833_1834

def tree1831_1834 : PackedTree := .join chunk1831 tree1832_1834

theorem size1831_1834 : tree1831_1834.count = 1536 := countPair chunk1831 tree1832_1834 512 1024 size1831_1832 size1832_1834

def tree1828_1834 : PackedTree := .join tree1828_1831 tree1831_1834

theorem size1828_1834 : tree1828_1834.count = 3072 := countPair tree1828_1831 tree1831_1834 1536 1536 size1828_1831 size1831_1834

def tree1823_1834 : PackedTree := .join tree1823_1828 tree1828_1834

theorem size1823_1834 : tree1823_1834.count = 5632 := countPair tree1823_1828 tree1828_1834 2560 3072 size1823_1828 size1828_1834

def tree1812_1834 : PackedTree := .join tree1812_1823 tree1823_1834

theorem size1812_1834 : tree1812_1834.count = 11264 := countPair tree1812_1823 tree1823_1834 5632 5632 size1812_1823 size1823_1834

def tree1791_1834 : PackedTree := .join tree1791_1812 tree1812_1834

theorem size1791_1834 : tree1791_1834.count = 22016 := countPair tree1791_1812 tree1812_1834 10752 11264 size1791_1812 size1812_1834

def tree1748_1834 : PackedTree := .join tree1748_1791 tree1791_1834

theorem size1748_1834 : tree1748_1834.count = 44032 := countPair tree1748_1791 tree1791_1834 22016 22016 size1748_1791 size1791_1834

theorem size1834_1835 : chunk1834.count = 512 := rfl

theorem size1835_1836 : chunk1835.count = 512 := rfl

def tree1834_1836 : PackedTree := .join chunk1834 chunk1835

theorem size1834_1836 : tree1834_1836.count = 1024 := countPair chunk1834 chunk1835 512 512 size1834_1835 size1835_1836

theorem size1836_1837 : chunk1836.count = 512 := rfl

theorem size1837_1838 : chunk1837.count = 512 := rfl

theorem size1838_1839 : chunk1838.count = 512 := rfl

def tree1837_1839 : PackedTree := .join chunk1837 chunk1838

theorem size1837_1839 : tree1837_1839.count = 1024 := countPair chunk1837 chunk1838 512 512 size1837_1838 size1838_1839

def tree1836_1839 : PackedTree := .join chunk1836 tree1837_1839

theorem size1836_1839 : tree1836_1839.count = 1536 := countPair chunk1836 tree1837_1839 512 1024 size1836_1837 size1837_1839

def tree1834_1839 : PackedTree := .join tree1834_1836 tree1836_1839

theorem size1834_1839 : tree1834_1839.count = 2560 := countPair tree1834_1836 tree1836_1839 1024 1536 size1834_1836 size1836_1839

theorem size1839_1840 : chunk1839.count = 512 := rfl

theorem size1840_1841 : chunk1840.count = 512 := rfl

def tree1839_1841 : PackedTree := .join chunk1839 chunk1840

theorem size1839_1841 : tree1839_1841.count = 1024 := countPair chunk1839 chunk1840 512 512 size1839_1840 size1840_1841

theorem size1841_1842 : chunk1841.count = 512 := rfl

theorem size1842_1843 : chunk1842.count = 512 := rfl

theorem size1843_1844 : chunk1843.count = 512 := rfl

def tree1842_1844 : PackedTree := .join chunk1842 chunk1843

theorem size1842_1844 : tree1842_1844.count = 1024 := countPair chunk1842 chunk1843 512 512 size1842_1843 size1843_1844

def tree1841_1844 : PackedTree := .join chunk1841 tree1842_1844

theorem size1841_1844 : tree1841_1844.count = 1536 := countPair chunk1841 tree1842_1844 512 1024 size1841_1842 size1842_1844

def tree1839_1844 : PackedTree := .join tree1839_1841 tree1841_1844

theorem size1839_1844 : tree1839_1844.count = 2560 := countPair tree1839_1841 tree1841_1844 1024 1536 size1839_1841 size1841_1844

def tree1834_1844 : PackedTree := .join tree1834_1839 tree1839_1844

theorem size1834_1844 : tree1834_1844.count = 5120 := countPair tree1834_1839 tree1839_1844 2560 2560 size1834_1839 size1839_1844

theorem size1844_1845 : chunk1844.count = 512 := rfl

theorem size1845_1846 : chunk1845.count = 512 := rfl

def tree1844_1846 : PackedTree := .join chunk1844 chunk1845

theorem size1844_1846 : tree1844_1846.count = 1024 := countPair chunk1844 chunk1845 512 512 size1844_1845 size1845_1846

theorem size1846_1847 : chunk1846.count = 512 := rfl

theorem size1847_1848 : chunk1847.count = 512 := rfl

theorem size1848_1849 : chunk1848.count = 512 := rfl

def tree1847_1849 : PackedTree := .join chunk1847 chunk1848

theorem size1847_1849 : tree1847_1849.count = 1024 := countPair chunk1847 chunk1848 512 512 size1847_1848 size1848_1849

def tree1846_1849 : PackedTree := .join chunk1846 tree1847_1849

theorem size1846_1849 : tree1846_1849.count = 1536 := countPair chunk1846 tree1847_1849 512 1024 size1846_1847 size1847_1849

def tree1844_1849 : PackedTree := .join tree1844_1846 tree1846_1849

theorem size1844_1849 : tree1844_1849.count = 2560 := countPair tree1844_1846 tree1846_1849 1024 1536 size1844_1846 size1846_1849

theorem size1849_1850 : chunk1849.count = 512 := rfl

theorem size1850_1851 : chunk1850.count = 512 := rfl

theorem size1851_1852 : chunk1851.count = 512 := rfl

def tree1850_1852 : PackedTree := .join chunk1850 chunk1851

theorem size1850_1852 : tree1850_1852.count = 1024 := countPair chunk1850 chunk1851 512 512 size1850_1851 size1851_1852

def tree1849_1852 : PackedTree := .join chunk1849 tree1850_1852

theorem size1849_1852 : tree1849_1852.count = 1536 := countPair chunk1849 tree1850_1852 512 1024 size1849_1850 size1850_1852

theorem size1852_1853 : chunk1852.count = 512 := rfl

theorem size1853_1854 : chunk1853.count = 512 := rfl

theorem size1854_1855 : chunk1854.count = 512 := rfl

def tree1853_1855 : PackedTree := .join chunk1853 chunk1854

theorem size1853_1855 : tree1853_1855.count = 1024 := countPair chunk1853 chunk1854 512 512 size1853_1854 size1854_1855

def tree1852_1855 : PackedTree := .join chunk1852 tree1853_1855

theorem size1852_1855 : tree1852_1855.count = 1536 := countPair chunk1852 tree1853_1855 512 1024 size1852_1853 size1853_1855

def tree1849_1855 : PackedTree := .join tree1849_1852 tree1852_1855

theorem size1849_1855 : tree1849_1855.count = 3072 := countPair tree1849_1852 tree1852_1855 1536 1536 size1849_1852 size1852_1855

def tree1844_1855 : PackedTree := .join tree1844_1849 tree1849_1855

theorem size1844_1855 : tree1844_1855.count = 5632 := countPair tree1844_1849 tree1849_1855 2560 3072 size1844_1849 size1849_1855

def tree1834_1855 : PackedTree := .join tree1834_1844 tree1844_1855

theorem size1834_1855 : tree1834_1855.count = 10752 := countPair tree1834_1844 tree1844_1855 5120 5632 size1834_1844 size1844_1855

theorem size1855_1856 : chunk1855.count = 512 := rfl

theorem size1856_1857 : chunk1856.count = 512 := rfl

def tree1855_1857 : PackedTree := .join chunk1855 chunk1856

theorem size1855_1857 : tree1855_1857.count = 1024 := countPair chunk1855 chunk1856 512 512 size1855_1856 size1856_1857

theorem size1857_1858 : chunk1857.count = 512 := rfl

theorem size1858_1859 : chunk1858.count = 512 := rfl

theorem size1859_1860 : chunk1859.count = 512 := rfl

def tree1858_1860 : PackedTree := .join chunk1858 chunk1859

theorem size1858_1860 : tree1858_1860.count = 1024 := countPair chunk1858 chunk1859 512 512 size1858_1859 size1859_1860

def tree1857_1860 : PackedTree := .join chunk1857 tree1858_1860

theorem size1857_1860 : tree1857_1860.count = 1536 := countPair chunk1857 tree1858_1860 512 1024 size1857_1858 size1858_1860

def tree1855_1860 : PackedTree := .join tree1855_1857 tree1857_1860

theorem size1855_1860 : tree1855_1860.count = 2560 := countPair tree1855_1857 tree1857_1860 1024 1536 size1855_1857 size1857_1860

theorem size1860_1861 : chunk1860.count = 512 := rfl

theorem size1861_1862 : chunk1861.count = 512 := rfl

theorem size1862_1863 : chunk1862.count = 512 := rfl

def tree1861_1863 : PackedTree := .join chunk1861 chunk1862

theorem size1861_1863 : tree1861_1863.count = 1024 := countPair chunk1861 chunk1862 512 512 size1861_1862 size1862_1863

def tree1860_1863 : PackedTree := .join chunk1860 tree1861_1863

theorem size1860_1863 : tree1860_1863.count = 1536 := countPair chunk1860 tree1861_1863 512 1024 size1860_1861 size1861_1863

theorem size1863_1864 : chunk1863.count = 512 := rfl

theorem size1864_1865 : chunk1864.count = 512 := rfl

theorem size1865_1866 : chunk1865.count = 512 := rfl

def tree1864_1866 : PackedTree := .join chunk1864 chunk1865

theorem size1864_1866 : tree1864_1866.count = 1024 := countPair chunk1864 chunk1865 512 512 size1864_1865 size1865_1866

def tree1863_1866 : PackedTree := .join chunk1863 tree1864_1866

theorem size1863_1866 : tree1863_1866.count = 1536 := countPair chunk1863 tree1864_1866 512 1024 size1863_1864 size1864_1866

def tree1860_1866 : PackedTree := .join tree1860_1863 tree1863_1866

theorem size1860_1866 : tree1860_1866.count = 3072 := countPair tree1860_1863 tree1863_1866 1536 1536 size1860_1863 size1863_1866

def tree1855_1866 : PackedTree := .join tree1855_1860 tree1860_1866

theorem size1855_1866 : tree1855_1866.count = 5632 := countPair tree1855_1860 tree1860_1866 2560 3072 size1855_1860 size1860_1866

theorem size1866_1867 : chunk1866.count = 512 := rfl

theorem size1867_1868 : chunk1867.count = 512 := rfl

def tree1866_1868 : PackedTree := .join chunk1866 chunk1867

theorem size1866_1868 : tree1866_1868.count = 1024 := countPair chunk1866 chunk1867 512 512 size1866_1867 size1867_1868

theorem size1868_1869 : chunk1868.count = 512 := rfl

theorem size1869_1870 : chunk1869.count = 512 := rfl

theorem size1870_1871 : chunk1870.count = 512 := rfl

def tree1869_1871 : PackedTree := .join chunk1869 chunk1870

theorem size1869_1871 : tree1869_1871.count = 1024 := countPair chunk1869 chunk1870 512 512 size1869_1870 size1870_1871

def tree1868_1871 : PackedTree := .join chunk1868 tree1869_1871

theorem size1868_1871 : tree1868_1871.count = 1536 := countPair chunk1868 tree1869_1871 512 1024 size1868_1869 size1869_1871

def tree1866_1871 : PackedTree := .join tree1866_1868 tree1868_1871

theorem size1866_1871 : tree1866_1871.count = 2560 := countPair tree1866_1868 tree1868_1871 1024 1536 size1866_1868 size1868_1871

theorem size1871_1872 : chunk1871.count = 512 := rfl

theorem size1872_1873 : chunk1872.count = 512 := rfl

theorem size1873_1874 : chunk1873.count = 512 := rfl

def tree1872_1874 : PackedTree := .join chunk1872 chunk1873

theorem size1872_1874 : tree1872_1874.count = 1024 := countPair chunk1872 chunk1873 512 512 size1872_1873 size1873_1874

def tree1871_1874 : PackedTree := .join chunk1871 tree1872_1874

theorem size1871_1874 : tree1871_1874.count = 1536 := countPair chunk1871 tree1872_1874 512 1024 size1871_1872 size1872_1874

theorem size1874_1875 : chunk1874.count = 512 := rfl

theorem size1875_1876 : chunk1875.count = 512 := rfl

theorem size1876_1877 : chunk1876.count = 512 := rfl

def tree1875_1877 : PackedTree := .join chunk1875 chunk1876

theorem size1875_1877 : tree1875_1877.count = 1024 := countPair chunk1875 chunk1876 512 512 size1875_1876 size1876_1877

def tree1874_1877 : PackedTree := .join chunk1874 tree1875_1877

theorem size1874_1877 : tree1874_1877.count = 1536 := countPair chunk1874 tree1875_1877 512 1024 size1874_1875 size1875_1877

def tree1871_1877 : PackedTree := .join tree1871_1874 tree1874_1877

theorem size1871_1877 : tree1871_1877.count = 3072 := countPair tree1871_1874 tree1874_1877 1536 1536 size1871_1874 size1874_1877

def tree1866_1877 : PackedTree := .join tree1866_1871 tree1871_1877

theorem size1866_1877 : tree1866_1877.count = 5632 := countPair tree1866_1871 tree1871_1877 2560 3072 size1866_1871 size1871_1877

def tree1855_1877 : PackedTree := .join tree1855_1866 tree1866_1877

theorem size1855_1877 : tree1855_1877.count = 11264 := countPair tree1855_1866 tree1866_1877 5632 5632 size1855_1866 size1866_1877

def tree1834_1877 : PackedTree := .join tree1834_1855 tree1855_1877

theorem size1834_1877 : tree1834_1877.count = 22016 := countPair tree1834_1855 tree1855_1877 10752 11264 size1834_1855 size1855_1877

theorem size1877_1878 : chunk1877.count = 512 := rfl

theorem size1878_1879 : chunk1878.count = 512 := rfl

def tree1877_1879 : PackedTree := .join chunk1877 chunk1878

theorem size1877_1879 : tree1877_1879.count = 1024 := countPair chunk1877 chunk1878 512 512 size1877_1878 size1878_1879

theorem size1879_1880 : chunk1879.count = 512 := rfl

theorem size1880_1881 : chunk1880.count = 512 := rfl

theorem size1881_1882 : chunk1881.count = 512 := rfl

def tree1880_1882 : PackedTree := .join chunk1880 chunk1881

theorem size1880_1882 : tree1880_1882.count = 1024 := countPair chunk1880 chunk1881 512 512 size1880_1881 size1881_1882

def tree1879_1882 : PackedTree := .join chunk1879 tree1880_1882

theorem size1879_1882 : tree1879_1882.count = 1536 := countPair chunk1879 tree1880_1882 512 1024 size1879_1880 size1880_1882

def tree1877_1882 : PackedTree := .join tree1877_1879 tree1879_1882

theorem size1877_1882 : tree1877_1882.count = 2560 := countPair tree1877_1879 tree1879_1882 1024 1536 size1877_1879 size1879_1882

theorem size1882_1883 : chunk1882.count = 512 := rfl

theorem size1883_1884 : chunk1883.count = 512 := rfl

theorem size1884_1885 : chunk1884.count = 512 := rfl

def tree1883_1885 : PackedTree := .join chunk1883 chunk1884

theorem size1883_1885 : tree1883_1885.count = 1024 := countPair chunk1883 chunk1884 512 512 size1883_1884 size1884_1885

def tree1882_1885 : PackedTree := .join chunk1882 tree1883_1885

theorem size1882_1885 : tree1882_1885.count = 1536 := countPair chunk1882 tree1883_1885 512 1024 size1882_1883 size1883_1885

theorem size1885_1886 : chunk1885.count = 512 := rfl

theorem size1886_1887 : chunk1886.count = 512 := rfl

theorem size1887_1888 : chunk1887.count = 512 := rfl

def tree1886_1888 : PackedTree := .join chunk1886 chunk1887

theorem size1886_1888 : tree1886_1888.count = 1024 := countPair chunk1886 chunk1887 512 512 size1886_1887 size1887_1888

def tree1885_1888 : PackedTree := .join chunk1885 tree1886_1888

theorem size1885_1888 : tree1885_1888.count = 1536 := countPair chunk1885 tree1886_1888 512 1024 size1885_1886 size1886_1888

def tree1882_1888 : PackedTree := .join tree1882_1885 tree1885_1888

theorem size1882_1888 : tree1882_1888.count = 3072 := countPair tree1882_1885 tree1885_1888 1536 1536 size1882_1885 size1885_1888

def tree1877_1888 : PackedTree := .join tree1877_1882 tree1882_1888

theorem size1877_1888 : tree1877_1888.count = 5632 := countPair tree1877_1882 tree1882_1888 2560 3072 size1877_1882 size1882_1888

theorem size1888_1889 : chunk1888.count = 512 := rfl

theorem size1889_1890 : chunk1889.count = 512 := rfl

def tree1888_1890 : PackedTree := .join chunk1888 chunk1889

theorem size1888_1890 : tree1888_1890.count = 1024 := countPair chunk1888 chunk1889 512 512 size1888_1889 size1889_1890

theorem size1890_1891 : chunk1890.count = 512 := rfl

theorem size1891_1892 : chunk1891.count = 512 := rfl

theorem size1892_1893 : chunk1892.count = 512 := rfl

def tree1891_1893 : PackedTree := .join chunk1891 chunk1892

theorem size1891_1893 : tree1891_1893.count = 1024 := countPair chunk1891 chunk1892 512 512 size1891_1892 size1892_1893

def tree1890_1893 : PackedTree := .join chunk1890 tree1891_1893

theorem size1890_1893 : tree1890_1893.count = 1536 := countPair chunk1890 tree1891_1893 512 1024 size1890_1891 size1891_1893

def tree1888_1893 : PackedTree := .join tree1888_1890 tree1890_1893

theorem size1888_1893 : tree1888_1893.count = 2560 := countPair tree1888_1890 tree1890_1893 1024 1536 size1888_1890 size1890_1893

theorem size1893_1894 : chunk1893.count = 512 := rfl

theorem size1894_1895 : chunk1894.count = 512 := rfl

theorem size1895_1896 : chunk1895.count = 512 := rfl

def tree1894_1896 : PackedTree := .join chunk1894 chunk1895

theorem size1894_1896 : tree1894_1896.count = 1024 := countPair chunk1894 chunk1895 512 512 size1894_1895 size1895_1896

def tree1893_1896 : PackedTree := .join chunk1893 tree1894_1896

theorem size1893_1896 : tree1893_1896.count = 1536 := countPair chunk1893 tree1894_1896 512 1024 size1893_1894 size1894_1896

theorem size1896_1897 : chunk1896.count = 512 := rfl

theorem size1897_1898 : chunk1897.count = 512 := rfl

theorem size1898_1899 : chunk1898.count = 512 := rfl

def tree1897_1899 : PackedTree := .join chunk1897 chunk1898

theorem size1897_1899 : tree1897_1899.count = 1024 := countPair chunk1897 chunk1898 512 512 size1897_1898 size1898_1899

def tree1896_1899 : PackedTree := .join chunk1896 tree1897_1899

theorem size1896_1899 : tree1896_1899.count = 1536 := countPair chunk1896 tree1897_1899 512 1024 size1896_1897 size1897_1899

def tree1893_1899 : PackedTree := .join tree1893_1896 tree1896_1899

theorem size1893_1899 : tree1893_1899.count = 3072 := countPair tree1893_1896 tree1896_1899 1536 1536 size1893_1896 size1896_1899

def tree1888_1899 : PackedTree := .join tree1888_1893 tree1893_1899

theorem size1888_1899 : tree1888_1899.count = 5632 := countPair tree1888_1893 tree1893_1899 2560 3072 size1888_1893 size1893_1899

def tree1877_1899 : PackedTree := .join tree1877_1888 tree1888_1899

theorem size1877_1899 : tree1877_1899.count = 11264 := countPair tree1877_1888 tree1888_1899 5632 5632 size1877_1888 size1888_1899

theorem size1899_1900 : chunk1899.count = 512 := rfl

theorem size1900_1901 : chunk1900.count = 512 := rfl

def tree1899_1901 : PackedTree := .join chunk1899 chunk1900

theorem size1899_1901 : tree1899_1901.count = 1024 := countPair chunk1899 chunk1900 512 512 size1899_1900 size1900_1901

theorem size1901_1902 : chunk1901.count = 512 := rfl

theorem size1902_1903 : chunk1902.count = 512 := rfl

theorem size1903_1904 : chunk1903.count = 512 := rfl

def tree1902_1904 : PackedTree := .join chunk1902 chunk1903

theorem size1902_1904 : tree1902_1904.count = 1024 := countPair chunk1902 chunk1903 512 512 size1902_1903 size1903_1904

def tree1901_1904 : PackedTree := .join chunk1901 tree1902_1904

theorem size1901_1904 : tree1901_1904.count = 1536 := countPair chunk1901 tree1902_1904 512 1024 size1901_1902 size1902_1904

def tree1899_1904 : PackedTree := .join tree1899_1901 tree1901_1904

theorem size1899_1904 : tree1899_1904.count = 2560 := countPair tree1899_1901 tree1901_1904 1024 1536 size1899_1901 size1901_1904

theorem size1904_1905 : chunk1904.count = 512 := rfl

theorem size1905_1906 : chunk1905.count = 512 := rfl

theorem size1906_1907 : chunk1906.count = 512 := rfl

def tree1905_1907 : PackedTree := .join chunk1905 chunk1906

theorem size1905_1907 : tree1905_1907.count = 1024 := countPair chunk1905 chunk1906 512 512 size1905_1906 size1906_1907

def tree1904_1907 : PackedTree := .join chunk1904 tree1905_1907

theorem size1904_1907 : tree1904_1907.count = 1536 := countPair chunk1904 tree1905_1907 512 1024 size1904_1905 size1905_1907

theorem size1907_1908 : chunk1907.count = 512 := rfl

theorem size1908_1909 : chunk1908.count = 512 := rfl

theorem size1909_1910 : chunk1909.count = 512 := rfl

def tree1908_1910 : PackedTree := .join chunk1908 chunk1909

theorem size1908_1910 : tree1908_1910.count = 1024 := countPair chunk1908 chunk1909 512 512 size1908_1909 size1909_1910

def tree1907_1910 : PackedTree := .join chunk1907 tree1908_1910

theorem size1907_1910 : tree1907_1910.count = 1536 := countPair chunk1907 tree1908_1910 512 1024 size1907_1908 size1908_1910

def tree1904_1910 : PackedTree := .join tree1904_1907 tree1907_1910

theorem size1904_1910 : tree1904_1910.count = 3072 := countPair tree1904_1907 tree1907_1910 1536 1536 size1904_1907 size1907_1910

def tree1899_1910 : PackedTree := .join tree1899_1904 tree1904_1910

theorem size1899_1910 : tree1899_1910.count = 5632 := countPair tree1899_1904 tree1904_1910 2560 3072 size1899_1904 size1904_1910

theorem size1910_1911 : chunk1910.count = 512 := rfl

theorem size1911_1912 : chunk1911.count = 512 := rfl

def tree1910_1912 : PackedTree := .join chunk1910 chunk1911

theorem size1910_1912 : tree1910_1912.count = 1024 := countPair chunk1910 chunk1911 512 512 size1910_1911 size1911_1912

theorem size1912_1913 : chunk1912.count = 512 := rfl

theorem size1913_1914 : chunk1913.count = 512 := rfl

theorem size1914_1915 : chunk1914.count = 512 := rfl

def tree1913_1915 : PackedTree := .join chunk1913 chunk1914

theorem size1913_1915 : tree1913_1915.count = 1024 := countPair chunk1913 chunk1914 512 512 size1913_1914 size1914_1915

def tree1912_1915 : PackedTree := .join chunk1912 tree1913_1915

theorem size1912_1915 : tree1912_1915.count = 1536 := countPair chunk1912 tree1913_1915 512 1024 size1912_1913 size1913_1915

def tree1910_1915 : PackedTree := .join tree1910_1912 tree1912_1915

theorem size1910_1915 : tree1910_1915.count = 2560 := countPair tree1910_1912 tree1912_1915 1024 1536 size1910_1912 size1912_1915

theorem size1915_1916 : chunk1915.count = 512 := rfl

theorem size1916_1917 : chunk1916.count = 512 := rfl

theorem size1917_1918 : chunk1917.count = 512 := rfl

def tree1916_1918 : PackedTree := .join chunk1916 chunk1917

theorem size1916_1918 : tree1916_1918.count = 1024 := countPair chunk1916 chunk1917 512 512 size1916_1917 size1917_1918

def tree1915_1918 : PackedTree := .join chunk1915 tree1916_1918

theorem size1915_1918 : tree1915_1918.count = 1536 := countPair chunk1915 tree1916_1918 512 1024 size1915_1916 size1916_1918

theorem size1918_1919 : chunk1918.count = 512 := rfl

theorem size1919_1920 : chunk1919.count = 512 := rfl

theorem size1920_1921 : chunk1920.count = 512 := rfl

def tree1919_1921 : PackedTree := .join chunk1919 chunk1920

theorem size1919_1921 : tree1919_1921.count = 1024 := countPair chunk1919 chunk1920 512 512 size1919_1920 size1920_1921

def tree1918_1921 : PackedTree := .join chunk1918 tree1919_1921

theorem size1918_1921 : tree1918_1921.count = 1536 := countPair chunk1918 tree1919_1921 512 1024 size1918_1919 size1919_1921

def tree1915_1921 : PackedTree := .join tree1915_1918 tree1918_1921

theorem size1915_1921 : tree1915_1921.count = 3072 := countPair tree1915_1918 tree1918_1921 1536 1536 size1915_1918 size1918_1921

def tree1910_1921 : PackedTree := .join tree1910_1915 tree1915_1921

theorem size1910_1921 : tree1910_1921.count = 5632 := countPair tree1910_1915 tree1915_1921 2560 3072 size1910_1915 size1915_1921

def tree1899_1921 : PackedTree := .join tree1899_1910 tree1910_1921

theorem size1899_1921 : tree1899_1921.count = 11264 := countPair tree1899_1910 tree1910_1921 5632 5632 size1899_1910 size1910_1921

def tree1877_1921 : PackedTree := .join tree1877_1899 tree1899_1921

theorem size1877_1921 : tree1877_1921.count = 22528 := countPair tree1877_1899 tree1899_1921 11264 11264 size1877_1899 size1899_1921

def tree1834_1921 : PackedTree := .join tree1834_1877 tree1877_1921

theorem size1834_1921 : tree1834_1921.count = 44544 := countPair tree1834_1877 tree1877_1921 22016 22528 size1834_1877 size1877_1921

def tree1748_1921 : PackedTree := .join tree1748_1834 tree1834_1921

theorem size1748_1921 : tree1748_1921.count = 88576 := countPair tree1748_1834 tree1834_1921 44032 44544 size1748_1834 size1834_1921

theorem size1921_1922 : chunk1921.count = 512 := rfl

theorem size1922_1923 : chunk1922.count = 512 := rfl

def tree1921_1923 : PackedTree := .join chunk1921 chunk1922

theorem size1921_1923 : tree1921_1923.count = 1024 := countPair chunk1921 chunk1922 512 512 size1921_1922 size1922_1923

theorem size1923_1924 : chunk1923.count = 512 := rfl

theorem size1924_1925 : chunk1924.count = 512 := rfl

theorem size1925_1926 : chunk1925.count = 512 := rfl

def tree1924_1926 : PackedTree := .join chunk1924 chunk1925

theorem size1924_1926 : tree1924_1926.count = 1024 := countPair chunk1924 chunk1925 512 512 size1924_1925 size1925_1926

def tree1923_1926 : PackedTree := .join chunk1923 tree1924_1926

theorem size1923_1926 : tree1923_1926.count = 1536 := countPair chunk1923 tree1924_1926 512 1024 size1923_1924 size1924_1926

def tree1921_1926 : PackedTree := .join tree1921_1923 tree1923_1926

theorem size1921_1926 : tree1921_1926.count = 2560 := countPair tree1921_1923 tree1923_1926 1024 1536 size1921_1923 size1923_1926

theorem size1926_1927 : chunk1926.count = 512 := rfl

theorem size1927_1928 : chunk1927.count = 512 := rfl

def tree1926_1928 : PackedTree := .join chunk1926 chunk1927

theorem size1926_1928 : tree1926_1928.count = 1024 := countPair chunk1926 chunk1927 512 512 size1926_1927 size1927_1928

theorem size1928_1929 : chunk1928.count = 512 := rfl

theorem size1929_1930 : chunk1929.count = 512 := rfl

theorem size1930_1931 : chunk1930.count = 512 := rfl

def tree1929_1931 : PackedTree := .join chunk1929 chunk1930

theorem size1929_1931 : tree1929_1931.count = 1024 := countPair chunk1929 chunk1930 512 512 size1929_1930 size1930_1931

def tree1928_1931 : PackedTree := .join chunk1928 tree1929_1931

theorem size1928_1931 : tree1928_1931.count = 1536 := countPair chunk1928 tree1929_1931 512 1024 size1928_1929 size1929_1931

def tree1926_1931 : PackedTree := .join tree1926_1928 tree1928_1931

theorem size1926_1931 : tree1926_1931.count = 2560 := countPair tree1926_1928 tree1928_1931 1024 1536 size1926_1928 size1928_1931

def tree1921_1931 : PackedTree := .join tree1921_1926 tree1926_1931

theorem size1921_1931 : tree1921_1931.count = 5120 := countPair tree1921_1926 tree1926_1931 2560 2560 size1921_1926 size1926_1931

theorem size1931_1932 : chunk1931.count = 512 := rfl

theorem size1932_1933 : chunk1932.count = 512 := rfl

def tree1931_1933 : PackedTree := .join chunk1931 chunk1932

theorem size1931_1933 : tree1931_1933.count = 1024 := countPair chunk1931 chunk1932 512 512 size1931_1932 size1932_1933

theorem size1933_1934 : chunk1933.count = 512 := rfl

theorem size1934_1935 : chunk1934.count = 512 := rfl

theorem size1935_1936 : chunk1935.count = 512 := rfl

def tree1934_1936 : PackedTree := .join chunk1934 chunk1935

theorem size1934_1936 : tree1934_1936.count = 1024 := countPair chunk1934 chunk1935 512 512 size1934_1935 size1935_1936

def tree1933_1936 : PackedTree := .join chunk1933 tree1934_1936

theorem size1933_1936 : tree1933_1936.count = 1536 := countPair chunk1933 tree1934_1936 512 1024 size1933_1934 size1934_1936

def tree1931_1936 : PackedTree := .join tree1931_1933 tree1933_1936

theorem size1931_1936 : tree1931_1936.count = 2560 := countPair tree1931_1933 tree1933_1936 1024 1536 size1931_1933 size1933_1936

theorem size1936_1937 : chunk1936.count = 512 := rfl

theorem size1937_1938 : chunk1937.count = 512 := rfl

theorem size1938_1939 : chunk1938.count = 512 := rfl

def tree1937_1939 : PackedTree := .join chunk1937 chunk1938

theorem size1937_1939 : tree1937_1939.count = 1024 := countPair chunk1937 chunk1938 512 512 size1937_1938 size1938_1939

def tree1936_1939 : PackedTree := .join chunk1936 tree1937_1939

theorem size1936_1939 : tree1936_1939.count = 1536 := countPair chunk1936 tree1937_1939 512 1024 size1936_1937 size1937_1939

theorem size1939_1940 : chunk1939.count = 512 := rfl

theorem size1940_1941 : chunk1940.count = 512 := rfl

theorem size1941_1942 : chunk1941.count = 512 := rfl

def tree1940_1942 : PackedTree := .join chunk1940 chunk1941

theorem size1940_1942 : tree1940_1942.count = 1024 := countPair chunk1940 chunk1941 512 512 size1940_1941 size1941_1942

def tree1939_1942 : PackedTree := .join chunk1939 tree1940_1942

theorem size1939_1942 : tree1939_1942.count = 1536 := countPair chunk1939 tree1940_1942 512 1024 size1939_1940 size1940_1942

def tree1936_1942 : PackedTree := .join tree1936_1939 tree1939_1942

theorem size1936_1942 : tree1936_1942.count = 3072 := countPair tree1936_1939 tree1939_1942 1536 1536 size1936_1939 size1939_1942

def tree1931_1942 : PackedTree := .join tree1931_1936 tree1936_1942

theorem size1931_1942 : tree1931_1942.count = 5632 := countPair tree1931_1936 tree1936_1942 2560 3072 size1931_1936 size1936_1942

def tree1921_1942 : PackedTree := .join tree1921_1931 tree1931_1942

theorem size1921_1942 : tree1921_1942.count = 10752 := countPair tree1921_1931 tree1931_1942 5120 5632 size1921_1931 size1931_1942

theorem size1942_1943 : chunk1942.count = 512 := rfl

theorem size1943_1944 : chunk1943.count = 512 := rfl

def tree1942_1944 : PackedTree := .join chunk1942 chunk1943

theorem size1942_1944 : tree1942_1944.count = 1024 := countPair chunk1942 chunk1943 512 512 size1942_1943 size1943_1944

theorem size1944_1945 : chunk1944.count = 512 := rfl

theorem size1945_1946 : chunk1945.count = 512 := rfl

theorem size1946_1947 : chunk1946.count = 512 := rfl

def tree1945_1947 : PackedTree := .join chunk1945 chunk1946

theorem size1945_1947 : tree1945_1947.count = 1024 := countPair chunk1945 chunk1946 512 512 size1945_1946 size1946_1947

def tree1944_1947 : PackedTree := .join chunk1944 tree1945_1947

theorem size1944_1947 : tree1944_1947.count = 1536 := countPair chunk1944 tree1945_1947 512 1024 size1944_1945 size1945_1947

def tree1942_1947 : PackedTree := .join tree1942_1944 tree1944_1947

theorem size1942_1947 : tree1942_1947.count = 2560 := countPair tree1942_1944 tree1944_1947 1024 1536 size1942_1944 size1944_1947

theorem size1947_1948 : chunk1947.count = 512 := rfl

theorem size1948_1949 : chunk1948.count = 512 := rfl

theorem size1949_1950 : chunk1949.count = 512 := rfl

def tree1948_1950 : PackedTree := .join chunk1948 chunk1949

theorem size1948_1950 : tree1948_1950.count = 1024 := countPair chunk1948 chunk1949 512 512 size1948_1949 size1949_1950

def tree1947_1950 : PackedTree := .join chunk1947 tree1948_1950

theorem size1947_1950 : tree1947_1950.count = 1536 := countPair chunk1947 tree1948_1950 512 1024 size1947_1948 size1948_1950

theorem size1950_1951 : chunk1950.count = 512 := rfl

theorem size1951_1952 : chunk1951.count = 512 := rfl

theorem size1952_1953 : chunk1952.count = 512 := rfl

def tree1951_1953 : PackedTree := .join chunk1951 chunk1952

theorem size1951_1953 : tree1951_1953.count = 1024 := countPair chunk1951 chunk1952 512 512 size1951_1952 size1952_1953

def tree1950_1953 : PackedTree := .join chunk1950 tree1951_1953

theorem size1950_1953 : tree1950_1953.count = 1536 := countPair chunk1950 tree1951_1953 512 1024 size1950_1951 size1951_1953

def tree1947_1953 : PackedTree := .join tree1947_1950 tree1950_1953

theorem size1947_1953 : tree1947_1953.count = 3072 := countPair tree1947_1950 tree1950_1953 1536 1536 size1947_1950 size1950_1953

def tree1942_1953 : PackedTree := .join tree1942_1947 tree1947_1953

theorem size1942_1953 : tree1942_1953.count = 5632 := countPair tree1942_1947 tree1947_1953 2560 3072 size1942_1947 size1947_1953

theorem size1953_1954 : chunk1953.count = 512 := rfl

theorem size1954_1955 : chunk1954.count = 512 := rfl

def tree1953_1955 : PackedTree := .join chunk1953 chunk1954

theorem size1953_1955 : tree1953_1955.count = 1024 := countPair chunk1953 chunk1954 512 512 size1953_1954 size1954_1955

theorem size1955_1956 : chunk1955.count = 512 := rfl

theorem size1956_1957 : chunk1956.count = 512 := rfl

theorem size1957_1958 : chunk1957.count = 512 := rfl

def tree1956_1958 : PackedTree := .join chunk1956 chunk1957

theorem size1956_1958 : tree1956_1958.count = 1024 := countPair chunk1956 chunk1957 512 512 size1956_1957 size1957_1958

def tree1955_1958 : PackedTree := .join chunk1955 tree1956_1958

theorem size1955_1958 : tree1955_1958.count = 1536 := countPair chunk1955 tree1956_1958 512 1024 size1955_1956 size1956_1958

def tree1953_1958 : PackedTree := .join tree1953_1955 tree1955_1958

theorem size1953_1958 : tree1953_1958.count = 2560 := countPair tree1953_1955 tree1955_1958 1024 1536 size1953_1955 size1955_1958

theorem size1958_1959 : chunk1958.count = 512 := rfl

theorem size1959_1960 : chunk1959.count = 512 := rfl

theorem size1960_1961 : chunk1960.count = 512 := rfl

def tree1959_1961 : PackedTree := .join chunk1959 chunk1960

theorem size1959_1961 : tree1959_1961.count = 1024 := countPair chunk1959 chunk1960 512 512 size1959_1960 size1960_1961

def tree1958_1961 : PackedTree := .join chunk1958 tree1959_1961

theorem size1958_1961 : tree1958_1961.count = 1536 := countPair chunk1958 tree1959_1961 512 1024 size1958_1959 size1959_1961

theorem size1961_1962 : chunk1961.count = 512 := rfl

theorem size1962_1963 : chunk1962.count = 512 := rfl

theorem size1963_1964 : chunk1963.count = 512 := rfl

def tree1962_1964 : PackedTree := .join chunk1962 chunk1963

theorem size1962_1964 : tree1962_1964.count = 1024 := countPair chunk1962 chunk1963 512 512 size1962_1963 size1963_1964

def tree1961_1964 : PackedTree := .join chunk1961 tree1962_1964

theorem size1961_1964 : tree1961_1964.count = 1536 := countPair chunk1961 tree1962_1964 512 1024 size1961_1962 size1962_1964

def tree1958_1964 : PackedTree := .join tree1958_1961 tree1961_1964

theorem size1958_1964 : tree1958_1964.count = 3072 := countPair tree1958_1961 tree1961_1964 1536 1536 size1958_1961 size1961_1964

def tree1953_1964 : PackedTree := .join tree1953_1958 tree1958_1964

theorem size1953_1964 : tree1953_1964.count = 5632 := countPair tree1953_1958 tree1958_1964 2560 3072 size1953_1958 size1958_1964

def tree1942_1964 : PackedTree := .join tree1942_1953 tree1953_1964

theorem size1942_1964 : tree1942_1964.count = 11264 := countPair tree1942_1953 tree1953_1964 5632 5632 size1942_1953 size1953_1964

def tree1921_1964 : PackedTree := .join tree1921_1942 tree1942_1964

theorem size1921_1964 : tree1921_1964.count = 22016 := countPair tree1921_1942 tree1942_1964 10752 11264 size1921_1942 size1942_1964

theorem size1964_1965 : chunk1964.count = 512 := rfl

theorem size1965_1966 : chunk1965.count = 512 := rfl

def tree1964_1966 : PackedTree := .join chunk1964 chunk1965

theorem size1964_1966 : tree1964_1966.count = 1024 := countPair chunk1964 chunk1965 512 512 size1964_1965 size1965_1966

theorem size1966_1967 : chunk1966.count = 512 := rfl

theorem size1967_1968 : chunk1967.count = 512 := rfl

theorem size1968_1969 : chunk1968.count = 512 := rfl

def tree1967_1969 : PackedTree := .join chunk1967 chunk1968

theorem size1967_1969 : tree1967_1969.count = 1024 := countPair chunk1967 chunk1968 512 512 size1967_1968 size1968_1969

def tree1966_1969 : PackedTree := .join chunk1966 tree1967_1969

theorem size1966_1969 : tree1966_1969.count = 1536 := countPair chunk1966 tree1967_1969 512 1024 size1966_1967 size1967_1969

def tree1964_1969 : PackedTree := .join tree1964_1966 tree1966_1969

theorem size1964_1969 : tree1964_1969.count = 2560 := countPair tree1964_1966 tree1966_1969 1024 1536 size1964_1966 size1966_1969

theorem size1969_1970 : chunk1969.count = 512 := rfl

theorem size1970_1971 : chunk1970.count = 512 := rfl

theorem size1971_1972 : chunk1971.count = 512 := rfl

def tree1970_1972 : PackedTree := .join chunk1970 chunk1971

theorem size1970_1972 : tree1970_1972.count = 1024 := countPair chunk1970 chunk1971 512 512 size1970_1971 size1971_1972

def tree1969_1972 : PackedTree := .join chunk1969 tree1970_1972

theorem size1969_1972 : tree1969_1972.count = 1536 := countPair chunk1969 tree1970_1972 512 1024 size1969_1970 size1970_1972

theorem size1972_1973 : chunk1972.count = 512 := rfl

theorem size1973_1974 : chunk1973.count = 512 := rfl

theorem size1974_1975 : chunk1974.count = 512 := rfl

def tree1973_1975 : PackedTree := .join chunk1973 chunk1974

theorem size1973_1975 : tree1973_1975.count = 1024 := countPair chunk1973 chunk1974 512 512 size1973_1974 size1974_1975

def tree1972_1975 : PackedTree := .join chunk1972 tree1973_1975

theorem size1972_1975 : tree1972_1975.count = 1536 := countPair chunk1972 tree1973_1975 512 1024 size1972_1973 size1973_1975

def tree1969_1975 : PackedTree := .join tree1969_1972 tree1972_1975

theorem size1969_1975 : tree1969_1975.count = 3072 := countPair tree1969_1972 tree1972_1975 1536 1536 size1969_1972 size1972_1975

def tree1964_1975 : PackedTree := .join tree1964_1969 tree1969_1975

theorem size1964_1975 : tree1964_1975.count = 5632 := countPair tree1964_1969 tree1969_1975 2560 3072 size1964_1969 size1969_1975

theorem size1975_1976 : chunk1975.count = 512 := rfl

theorem size1976_1977 : chunk1976.count = 512 := rfl

def tree1975_1977 : PackedTree := .join chunk1975 chunk1976

theorem size1975_1977 : tree1975_1977.count = 1024 := countPair chunk1975 chunk1976 512 512 size1975_1976 size1976_1977

theorem size1977_1978 : chunk1977.count = 512 := rfl

theorem size1978_1979 : chunk1978.count = 512 := rfl

theorem size1979_1980 : chunk1979.count = 512 := rfl

def tree1978_1980 : PackedTree := .join chunk1978 chunk1979

theorem size1978_1980 : tree1978_1980.count = 1024 := countPair chunk1978 chunk1979 512 512 size1978_1979 size1979_1980

def tree1977_1980 : PackedTree := .join chunk1977 tree1978_1980

theorem size1977_1980 : tree1977_1980.count = 1536 := countPair chunk1977 tree1978_1980 512 1024 size1977_1978 size1978_1980

def tree1975_1980 : PackedTree := .join tree1975_1977 tree1977_1980

theorem size1975_1980 : tree1975_1980.count = 2560 := countPair tree1975_1977 tree1977_1980 1024 1536 size1975_1977 size1977_1980

theorem size1980_1981 : chunk1980.count = 512 := rfl

theorem size1981_1982 : chunk1981.count = 512 := rfl

theorem size1982_1983 : chunk1982.count = 512 := rfl

def tree1981_1983 : PackedTree := .join chunk1981 chunk1982

theorem size1981_1983 : tree1981_1983.count = 1024 := countPair chunk1981 chunk1982 512 512 size1981_1982 size1982_1983

def tree1980_1983 : PackedTree := .join chunk1980 tree1981_1983

theorem size1980_1983 : tree1980_1983.count = 1536 := countPair chunk1980 tree1981_1983 512 1024 size1980_1981 size1981_1983

theorem size1983_1984 : chunk1983.count = 512 := rfl

theorem size1984_1985 : chunk1984.count = 512 := rfl

theorem size1985_1986 : chunk1985.count = 512 := rfl

def tree1984_1986 : PackedTree := .join chunk1984 chunk1985

theorem size1984_1986 : tree1984_1986.count = 1024 := countPair chunk1984 chunk1985 512 512 size1984_1985 size1985_1986

def tree1983_1986 : PackedTree := .join chunk1983 tree1984_1986

theorem size1983_1986 : tree1983_1986.count = 1536 := countPair chunk1983 tree1984_1986 512 1024 size1983_1984 size1984_1986

def tree1980_1986 : PackedTree := .join tree1980_1983 tree1983_1986

theorem size1980_1986 : tree1980_1986.count = 3072 := countPair tree1980_1983 tree1983_1986 1536 1536 size1980_1983 size1983_1986

def tree1975_1986 : PackedTree := .join tree1975_1980 tree1980_1986

theorem size1975_1986 : tree1975_1986.count = 5632 := countPair tree1975_1980 tree1980_1986 2560 3072 size1975_1980 size1980_1986

def tree1964_1986 : PackedTree := .join tree1964_1975 tree1975_1986

theorem size1964_1986 : tree1964_1986.count = 11264 := countPair tree1964_1975 tree1975_1986 5632 5632 size1964_1975 size1975_1986

theorem size1986_1987 : chunk1986.count = 512 := rfl

theorem size1987_1988 : chunk1987.count = 512 := rfl

def tree1986_1988 : PackedTree := .join chunk1986 chunk1987

theorem size1986_1988 : tree1986_1988.count = 1024 := countPair chunk1986 chunk1987 512 512 size1986_1987 size1987_1988

theorem size1988_1989 : chunk1988.count = 512 := rfl

theorem size1989_1990 : chunk1989.count = 512 := rfl

theorem size1990_1991 : chunk1990.count = 512 := rfl

def tree1989_1991 : PackedTree := .join chunk1989 chunk1990

theorem size1989_1991 : tree1989_1991.count = 1024 := countPair chunk1989 chunk1990 512 512 size1989_1990 size1990_1991

def tree1988_1991 : PackedTree := .join chunk1988 tree1989_1991

theorem size1988_1991 : tree1988_1991.count = 1536 := countPair chunk1988 tree1989_1991 512 1024 size1988_1989 size1989_1991

def tree1986_1991 : PackedTree := .join tree1986_1988 tree1988_1991

theorem size1986_1991 : tree1986_1991.count = 2560 := countPair tree1986_1988 tree1988_1991 1024 1536 size1986_1988 size1988_1991

theorem size1991_1992 : chunk1991.count = 512 := rfl

theorem size1992_1993 : chunk1992.count = 512 := rfl

theorem size1993_1994 : chunk1993.count = 512 := rfl

def tree1992_1994 : PackedTree := .join chunk1992 chunk1993

theorem size1992_1994 : tree1992_1994.count = 1024 := countPair chunk1992 chunk1993 512 512 size1992_1993 size1993_1994

def tree1991_1994 : PackedTree := .join chunk1991 tree1992_1994

theorem size1991_1994 : tree1991_1994.count = 1536 := countPair chunk1991 tree1992_1994 512 1024 size1991_1992 size1992_1994

theorem size1994_1995 : chunk1994.count = 512 := rfl

theorem size1995_1996 : chunk1995.count = 512 := rfl

theorem size1996_1997 : chunk1996.count = 512 := rfl

def tree1995_1997 : PackedTree := .join chunk1995 chunk1996

theorem size1995_1997 : tree1995_1997.count = 1024 := countPair chunk1995 chunk1996 512 512 size1995_1996 size1996_1997

def tree1994_1997 : PackedTree := .join chunk1994 tree1995_1997

theorem size1994_1997 : tree1994_1997.count = 1536 := countPair chunk1994 tree1995_1997 512 1024 size1994_1995 size1995_1997

def tree1991_1997 : PackedTree := .join tree1991_1994 tree1994_1997

theorem size1991_1997 : tree1991_1997.count = 3072 := countPair tree1991_1994 tree1994_1997 1536 1536 size1991_1994 size1994_1997

def tree1986_1997 : PackedTree := .join tree1986_1991 tree1991_1997

theorem size1986_1997 : tree1986_1997.count = 5632 := countPair tree1986_1991 tree1991_1997 2560 3072 size1986_1991 size1991_1997

theorem size1997_1998 : chunk1997.count = 512 := rfl

theorem size1998_1999 : chunk1998.count = 512 := rfl

def tree1997_1999 : PackedTree := .join chunk1997 chunk1998

theorem size1997_1999 : tree1997_1999.count = 1024 := countPair chunk1997 chunk1998 512 512 size1997_1998 size1998_1999

theorem size1999_2000 : chunk1999.count = 512 := rfl

theorem size2000_2001 : chunk2000.count = 512 := rfl

theorem size2001_2002 : chunk2001.count = 512 := rfl

def tree2000_2002 : PackedTree := .join chunk2000 chunk2001

theorem size2000_2002 : tree2000_2002.count = 1024 := countPair chunk2000 chunk2001 512 512 size2000_2001 size2001_2002

def tree1999_2002 : PackedTree := .join chunk1999 tree2000_2002

theorem size1999_2002 : tree1999_2002.count = 1536 := countPair chunk1999 tree2000_2002 512 1024 size1999_2000 size2000_2002

def tree1997_2002 : PackedTree := .join tree1997_1999 tree1999_2002

theorem size1997_2002 : tree1997_2002.count = 2560 := countPair tree1997_1999 tree1999_2002 1024 1536 size1997_1999 size1999_2002

theorem size2002_2003 : chunk2002.count = 512 := rfl

theorem size2003_2004 : chunk2003.count = 512 := rfl

theorem size2004_2005 : chunk2004.count = 512 := rfl

def tree2003_2005 : PackedTree := .join chunk2003 chunk2004

theorem size2003_2005 : tree2003_2005.count = 1024 := countPair chunk2003 chunk2004 512 512 size2003_2004 size2004_2005

def tree2002_2005 : PackedTree := .join chunk2002 tree2003_2005

theorem size2002_2005 : tree2002_2005.count = 1536 := countPair chunk2002 tree2003_2005 512 1024 size2002_2003 size2003_2005

theorem size2005_2006 : chunk2005.count = 512 := rfl

theorem size2006_2007 : chunk2006.count = 512 := rfl

theorem size2007_2008 : chunk2007.count = 512 := rfl

def tree2006_2008 : PackedTree := .join chunk2006 chunk2007

theorem size2006_2008 : tree2006_2008.count = 1024 := countPair chunk2006 chunk2007 512 512 size2006_2007 size2007_2008

end ZiminF37.Lower
