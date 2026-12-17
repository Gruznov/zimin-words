import ZiminF37.Lower.Counts0

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem size0506_0507 : chunk0506.count = 512 := rfl

def tree0505_0507 : PackedTree := .join chunk0505 chunk0506

theorem size0505_0507 : tree0505_0507.count = 1024 := countPair chunk0505 chunk0506 512 512 size0505_0506 size0506_0507

def tree0504_0507 : PackedTree := .join chunk0504 tree0505_0507

theorem size0504_0507 : tree0504_0507.count = 1536 := countPair chunk0504 tree0505_0507 512 1024 size0504_0505 size0505_0507

def tree0502_0507 : PackedTree := .join tree0502_0504 tree0504_0507

theorem size0502_0507 : tree0502_0507.count = 2560 := countPair tree0502_0504 tree0504_0507 1024 1536 size0502_0504 size0504_0507

theorem size0507_0508 : chunk0507.count = 512 := rfl

theorem size0508_0509 : chunk0508.count = 512 := rfl

theorem size0509_0510 : chunk0509.count = 512 := rfl

def tree0508_0510 : PackedTree := .join chunk0508 chunk0509

theorem size0508_0510 : tree0508_0510.count = 1024 := countPair chunk0508 chunk0509 512 512 size0508_0509 size0509_0510

def tree0507_0510 : PackedTree := .join chunk0507 tree0508_0510

theorem size0507_0510 : tree0507_0510.count = 1536 := countPair chunk0507 tree0508_0510 512 1024 size0507_0508 size0508_0510

theorem size0510_0511 : chunk0510.count = 512 := rfl

theorem size0511_0512 : chunk0511.count = 512 := rfl

theorem size0512_0513 : chunk0512.count = 512 := rfl

def tree0511_0513 : PackedTree := .join chunk0511 chunk0512

theorem size0511_0513 : tree0511_0513.count = 1024 := countPair chunk0511 chunk0512 512 512 size0511_0512 size0512_0513

def tree0510_0513 : PackedTree := .join chunk0510 tree0511_0513

theorem size0510_0513 : tree0510_0513.count = 1536 := countPair chunk0510 tree0511_0513 512 1024 size0510_0511 size0511_0513

def tree0507_0513 : PackedTree := .join tree0507_0510 tree0510_0513

theorem size0507_0513 : tree0507_0513.count = 3072 := countPair tree0507_0510 tree0510_0513 1536 1536 size0507_0510 size0510_0513

def tree0502_0513 : PackedTree := .join tree0502_0507 tree0507_0513

theorem size0502_0513 : tree0502_0513.count = 5632 := countPair tree0502_0507 tree0507_0513 2560 3072 size0502_0507 size0507_0513

def tree0491_0513 : PackedTree := .join tree0491_0502 tree0502_0513

theorem size0491_0513 : tree0491_0513.count = 11264 := countPair tree0491_0502 tree0502_0513 5632 5632 size0491_0502 size0502_0513

theorem size0513_0514 : chunk0513.count = 512 := rfl

theorem size0514_0515 : chunk0514.count = 512 := rfl

def tree0513_0515 : PackedTree := .join chunk0513 chunk0514

theorem size0513_0515 : tree0513_0515.count = 1024 := countPair chunk0513 chunk0514 512 512 size0513_0514 size0514_0515

theorem size0515_0516 : chunk0515.count = 512 := rfl

theorem size0516_0517 : chunk0516.count = 512 := rfl

theorem size0517_0518 : chunk0517.count = 512 := rfl

def tree0516_0518 : PackedTree := .join chunk0516 chunk0517

theorem size0516_0518 : tree0516_0518.count = 1024 := countPair chunk0516 chunk0517 512 512 size0516_0517 size0517_0518

def tree0515_0518 : PackedTree := .join chunk0515 tree0516_0518

theorem size0515_0518 : tree0515_0518.count = 1536 := countPair chunk0515 tree0516_0518 512 1024 size0515_0516 size0516_0518

def tree0513_0518 : PackedTree := .join tree0513_0515 tree0515_0518

theorem size0513_0518 : tree0513_0518.count = 2560 := countPair tree0513_0515 tree0515_0518 1024 1536 size0513_0515 size0515_0518

theorem size0518_0519 : chunk0518.count = 512 := rfl

theorem size0519_0520 : chunk0519.count = 512 := rfl

theorem size0520_0521 : chunk0520.count = 512 := rfl

def tree0519_0521 : PackedTree := .join chunk0519 chunk0520

theorem size0519_0521 : tree0519_0521.count = 1024 := countPair chunk0519 chunk0520 512 512 size0519_0520 size0520_0521

def tree0518_0521 : PackedTree := .join chunk0518 tree0519_0521

theorem size0518_0521 : tree0518_0521.count = 1536 := countPair chunk0518 tree0519_0521 512 1024 size0518_0519 size0519_0521

theorem size0521_0522 : chunk0521.count = 512 := rfl

theorem size0522_0523 : chunk0522.count = 512 := rfl

theorem size0523_0524 : chunk0523.count = 512 := rfl

def tree0522_0524 : PackedTree := .join chunk0522 chunk0523

theorem size0522_0524 : tree0522_0524.count = 1024 := countPair chunk0522 chunk0523 512 512 size0522_0523 size0523_0524

def tree0521_0524 : PackedTree := .join chunk0521 tree0522_0524

theorem size0521_0524 : tree0521_0524.count = 1536 := countPair chunk0521 tree0522_0524 512 1024 size0521_0522 size0522_0524

def tree0518_0524 : PackedTree := .join tree0518_0521 tree0521_0524

theorem size0518_0524 : tree0518_0524.count = 3072 := countPair tree0518_0521 tree0521_0524 1536 1536 size0518_0521 size0521_0524

def tree0513_0524 : PackedTree := .join tree0513_0518 tree0518_0524

theorem size0513_0524 : tree0513_0524.count = 5632 := countPair tree0513_0518 tree0518_0524 2560 3072 size0513_0518 size0518_0524

theorem size0524_0525 : chunk0524.count = 512 := rfl

theorem size0525_0526 : chunk0525.count = 512 := rfl

def tree0524_0526 : PackedTree := .join chunk0524 chunk0525

theorem size0524_0526 : tree0524_0526.count = 1024 := countPair chunk0524 chunk0525 512 512 size0524_0525 size0525_0526

theorem size0526_0527 : chunk0526.count = 512 := rfl

theorem size0527_0528 : chunk0527.count = 512 := rfl

theorem size0528_0529 : chunk0528.count = 512 := rfl

def tree0527_0529 : PackedTree := .join chunk0527 chunk0528

theorem size0527_0529 : tree0527_0529.count = 1024 := countPair chunk0527 chunk0528 512 512 size0527_0528 size0528_0529

def tree0526_0529 : PackedTree := .join chunk0526 tree0527_0529

theorem size0526_0529 : tree0526_0529.count = 1536 := countPair chunk0526 tree0527_0529 512 1024 size0526_0527 size0527_0529

def tree0524_0529 : PackedTree := .join tree0524_0526 tree0526_0529

theorem size0524_0529 : tree0524_0529.count = 2560 := countPair tree0524_0526 tree0526_0529 1024 1536 size0524_0526 size0526_0529

theorem size0529_0530 : chunk0529.count = 512 := rfl

theorem size0530_0531 : chunk0530.count = 512 := rfl

theorem size0531_0532 : chunk0531.count = 512 := rfl

def tree0530_0532 : PackedTree := .join chunk0530 chunk0531

theorem size0530_0532 : tree0530_0532.count = 1024 := countPair chunk0530 chunk0531 512 512 size0530_0531 size0531_0532

def tree0529_0532 : PackedTree := .join chunk0529 tree0530_0532

theorem size0529_0532 : tree0529_0532.count = 1536 := countPair chunk0529 tree0530_0532 512 1024 size0529_0530 size0530_0532

theorem size0532_0533 : chunk0532.count = 512 := rfl

theorem size0533_0534 : chunk0533.count = 512 := rfl

theorem size0534_0535 : chunk0534.count = 512 := rfl

def tree0533_0535 : PackedTree := .join chunk0533 chunk0534

theorem size0533_0535 : tree0533_0535.count = 1024 := countPair chunk0533 chunk0534 512 512 size0533_0534 size0534_0535

def tree0532_0535 : PackedTree := .join chunk0532 tree0533_0535

theorem size0532_0535 : tree0532_0535.count = 1536 := countPair chunk0532 tree0533_0535 512 1024 size0532_0533 size0533_0535

def tree0529_0535 : PackedTree := .join tree0529_0532 tree0532_0535

theorem size0529_0535 : tree0529_0535.count = 3072 := countPair tree0529_0532 tree0532_0535 1536 1536 size0529_0532 size0532_0535

def tree0524_0535 : PackedTree := .join tree0524_0529 tree0529_0535

theorem size0524_0535 : tree0524_0535.count = 5632 := countPair tree0524_0529 tree0529_0535 2560 3072 size0524_0529 size0529_0535

def tree0513_0535 : PackedTree := .join tree0513_0524 tree0524_0535

theorem size0513_0535 : tree0513_0535.count = 11264 := countPair tree0513_0524 tree0524_0535 5632 5632 size0513_0524 size0524_0535

def tree0491_0535 : PackedTree := .join tree0491_0513 tree0513_0535

theorem size0491_0535 : tree0491_0535.count = 22528 := countPair tree0491_0513 tree0513_0535 11264 11264 size0491_0513 size0513_0535

def tree0448_0535 : PackedTree := .join tree0448_0491 tree0491_0535

theorem size0448_0535 : tree0448_0535.count = 44544 := countPair tree0448_0491 tree0491_0535 22016 22528 size0448_0491 size0491_0535

def tree0362_0535 : PackedTree := .join tree0362_0448 tree0448_0535

theorem size0362_0535 : tree0362_0535.count = 88576 := countPair tree0362_0448 tree0448_0535 44032 44544 size0362_0448 size0448_0535

theorem size0535_0536 : chunk0535.count = 512 := rfl

theorem size0536_0537 : chunk0536.count = 512 := rfl

def tree0535_0537 : PackedTree := .join chunk0535 chunk0536

theorem size0535_0537 : tree0535_0537.count = 1024 := countPair chunk0535 chunk0536 512 512 size0535_0536 size0536_0537

theorem size0537_0538 : chunk0537.count = 512 := rfl

theorem size0538_0539 : chunk0538.count = 512 := rfl

theorem size0539_0540 : chunk0539.count = 512 := rfl

def tree0538_0540 : PackedTree := .join chunk0538 chunk0539

theorem size0538_0540 : tree0538_0540.count = 1024 := countPair chunk0538 chunk0539 512 512 size0538_0539 size0539_0540

def tree0537_0540 : PackedTree := .join chunk0537 tree0538_0540

theorem size0537_0540 : tree0537_0540.count = 1536 := countPair chunk0537 tree0538_0540 512 1024 size0537_0538 size0538_0540

def tree0535_0540 : PackedTree := .join tree0535_0537 tree0537_0540

theorem size0535_0540 : tree0535_0540.count = 2560 := countPair tree0535_0537 tree0537_0540 1024 1536 size0535_0537 size0537_0540

theorem size0540_0541 : chunk0540.count = 512 := rfl

theorem size0541_0542 : chunk0541.count = 512 := rfl

def tree0540_0542 : PackedTree := .join chunk0540 chunk0541

theorem size0540_0542 : tree0540_0542.count = 1024 := countPair chunk0540 chunk0541 512 512 size0540_0541 size0541_0542

theorem size0542_0543 : chunk0542.count = 512 := rfl

theorem size0543_0544 : chunk0543.count = 512 := rfl

theorem size0544_0545 : chunk0544.count = 512 := rfl

def tree0543_0545 : PackedTree := .join chunk0543 chunk0544

theorem size0543_0545 : tree0543_0545.count = 1024 := countPair chunk0543 chunk0544 512 512 size0543_0544 size0544_0545

def tree0542_0545 : PackedTree := .join chunk0542 tree0543_0545

theorem size0542_0545 : tree0542_0545.count = 1536 := countPair chunk0542 tree0543_0545 512 1024 size0542_0543 size0543_0545

def tree0540_0545 : PackedTree := .join tree0540_0542 tree0542_0545

theorem size0540_0545 : tree0540_0545.count = 2560 := countPair tree0540_0542 tree0542_0545 1024 1536 size0540_0542 size0542_0545

def tree0535_0545 : PackedTree := .join tree0535_0540 tree0540_0545

theorem size0535_0545 : tree0535_0545.count = 5120 := countPair tree0535_0540 tree0540_0545 2560 2560 size0535_0540 size0540_0545

theorem size0545_0546 : chunk0545.count = 512 := rfl

theorem size0546_0547 : chunk0546.count = 512 := rfl

def tree0545_0547 : PackedTree := .join chunk0545 chunk0546

theorem size0545_0547 : tree0545_0547.count = 1024 := countPair chunk0545 chunk0546 512 512 size0545_0546 size0546_0547

theorem size0547_0548 : chunk0547.count = 512 := rfl

theorem size0548_0549 : chunk0548.count = 512 := rfl

theorem size0549_0550 : chunk0549.count = 512 := rfl

def tree0548_0550 : PackedTree := .join chunk0548 chunk0549

theorem size0548_0550 : tree0548_0550.count = 1024 := countPair chunk0548 chunk0549 512 512 size0548_0549 size0549_0550

def tree0547_0550 : PackedTree := .join chunk0547 tree0548_0550

theorem size0547_0550 : tree0547_0550.count = 1536 := countPair chunk0547 tree0548_0550 512 1024 size0547_0548 size0548_0550

def tree0545_0550 : PackedTree := .join tree0545_0547 tree0547_0550

theorem size0545_0550 : tree0545_0550.count = 2560 := countPair tree0545_0547 tree0547_0550 1024 1536 size0545_0547 size0547_0550

theorem size0550_0551 : chunk0550.count = 512 := rfl

theorem size0551_0552 : chunk0551.count = 512 := rfl

theorem size0552_0553 : chunk0552.count = 512 := rfl

def tree0551_0553 : PackedTree := .join chunk0551 chunk0552

theorem size0551_0553 : tree0551_0553.count = 1024 := countPair chunk0551 chunk0552 512 512 size0551_0552 size0552_0553

def tree0550_0553 : PackedTree := .join chunk0550 tree0551_0553

theorem size0550_0553 : tree0550_0553.count = 1536 := countPair chunk0550 tree0551_0553 512 1024 size0550_0551 size0551_0553

theorem size0553_0554 : chunk0553.count = 512 := rfl

theorem size0554_0555 : chunk0554.count = 512 := rfl

theorem size0555_0556 : chunk0555.count = 512 := rfl

def tree0554_0556 : PackedTree := .join chunk0554 chunk0555

theorem size0554_0556 : tree0554_0556.count = 1024 := countPair chunk0554 chunk0555 512 512 size0554_0555 size0555_0556

def tree0553_0556 : PackedTree := .join chunk0553 tree0554_0556

theorem size0553_0556 : tree0553_0556.count = 1536 := countPair chunk0553 tree0554_0556 512 1024 size0553_0554 size0554_0556

def tree0550_0556 : PackedTree := .join tree0550_0553 tree0553_0556

theorem size0550_0556 : tree0550_0556.count = 3072 := countPair tree0550_0553 tree0553_0556 1536 1536 size0550_0553 size0553_0556

def tree0545_0556 : PackedTree := .join tree0545_0550 tree0550_0556

theorem size0545_0556 : tree0545_0556.count = 5632 := countPair tree0545_0550 tree0550_0556 2560 3072 size0545_0550 size0550_0556

def tree0535_0556 : PackedTree := .join tree0535_0545 tree0545_0556

theorem size0535_0556 : tree0535_0556.count = 10752 := countPair tree0535_0545 tree0545_0556 5120 5632 size0535_0545 size0545_0556

theorem size0556_0557 : chunk0556.count = 512 := rfl

theorem size0557_0558 : chunk0557.count = 512 := rfl

def tree0556_0558 : PackedTree := .join chunk0556 chunk0557

theorem size0556_0558 : tree0556_0558.count = 1024 := countPair chunk0556 chunk0557 512 512 size0556_0557 size0557_0558

theorem size0558_0559 : chunk0558.count = 512 := rfl

theorem size0559_0560 : chunk0559.count = 512 := rfl

theorem size0560_0561 : chunk0560.count = 512 := rfl

def tree0559_0561 : PackedTree := .join chunk0559 chunk0560

theorem size0559_0561 : tree0559_0561.count = 1024 := countPair chunk0559 chunk0560 512 512 size0559_0560 size0560_0561

def tree0558_0561 : PackedTree := .join chunk0558 tree0559_0561

theorem size0558_0561 : tree0558_0561.count = 1536 := countPair chunk0558 tree0559_0561 512 1024 size0558_0559 size0559_0561

def tree0556_0561 : PackedTree := .join tree0556_0558 tree0558_0561

theorem size0556_0561 : tree0556_0561.count = 2560 := countPair tree0556_0558 tree0558_0561 1024 1536 size0556_0558 size0558_0561

theorem size0561_0562 : chunk0561.count = 512 := rfl

theorem size0562_0563 : chunk0562.count = 512 := rfl

theorem size0563_0564 : chunk0563.count = 512 := rfl

def tree0562_0564 : PackedTree := .join chunk0562 chunk0563

theorem size0562_0564 : tree0562_0564.count = 1024 := countPair chunk0562 chunk0563 512 512 size0562_0563 size0563_0564

def tree0561_0564 : PackedTree := .join chunk0561 tree0562_0564

theorem size0561_0564 : tree0561_0564.count = 1536 := countPair chunk0561 tree0562_0564 512 1024 size0561_0562 size0562_0564

theorem size0564_0565 : chunk0564.count = 512 := rfl

theorem size0565_0566 : chunk0565.count = 512 := rfl

theorem size0566_0567 : chunk0566.count = 512 := rfl

def tree0565_0567 : PackedTree := .join chunk0565 chunk0566

theorem size0565_0567 : tree0565_0567.count = 1024 := countPair chunk0565 chunk0566 512 512 size0565_0566 size0566_0567

def tree0564_0567 : PackedTree := .join chunk0564 tree0565_0567

theorem size0564_0567 : tree0564_0567.count = 1536 := countPair chunk0564 tree0565_0567 512 1024 size0564_0565 size0565_0567

def tree0561_0567 : PackedTree := .join tree0561_0564 tree0564_0567

theorem size0561_0567 : tree0561_0567.count = 3072 := countPair tree0561_0564 tree0564_0567 1536 1536 size0561_0564 size0564_0567

def tree0556_0567 : PackedTree := .join tree0556_0561 tree0561_0567

theorem size0556_0567 : tree0556_0567.count = 5632 := countPair tree0556_0561 tree0561_0567 2560 3072 size0556_0561 size0561_0567

theorem size0567_0568 : chunk0567.count = 512 := rfl

theorem size0568_0569 : chunk0568.count = 512 := rfl

def tree0567_0569 : PackedTree := .join chunk0567 chunk0568

theorem size0567_0569 : tree0567_0569.count = 1024 := countPair chunk0567 chunk0568 512 512 size0567_0568 size0568_0569

theorem size0569_0570 : chunk0569.count = 512 := rfl

theorem size0570_0571 : chunk0570.count = 512 := rfl

theorem size0571_0572 : chunk0571.count = 512 := rfl

def tree0570_0572 : PackedTree := .join chunk0570 chunk0571

theorem size0570_0572 : tree0570_0572.count = 1024 := countPair chunk0570 chunk0571 512 512 size0570_0571 size0571_0572

def tree0569_0572 : PackedTree := .join chunk0569 tree0570_0572

theorem size0569_0572 : tree0569_0572.count = 1536 := countPair chunk0569 tree0570_0572 512 1024 size0569_0570 size0570_0572

def tree0567_0572 : PackedTree := .join tree0567_0569 tree0569_0572

theorem size0567_0572 : tree0567_0572.count = 2560 := countPair tree0567_0569 tree0569_0572 1024 1536 size0567_0569 size0569_0572

theorem size0572_0573 : chunk0572.count = 512 := rfl

theorem size0573_0574 : chunk0573.count = 512 := rfl

theorem size0574_0575 : chunk0574.count = 512 := rfl

def tree0573_0575 : PackedTree := .join chunk0573 chunk0574

theorem size0573_0575 : tree0573_0575.count = 1024 := countPair chunk0573 chunk0574 512 512 size0573_0574 size0574_0575

def tree0572_0575 : PackedTree := .join chunk0572 tree0573_0575

theorem size0572_0575 : tree0572_0575.count = 1536 := countPair chunk0572 tree0573_0575 512 1024 size0572_0573 size0573_0575

theorem size0575_0576 : chunk0575.count = 512 := rfl

theorem size0576_0577 : chunk0576.count = 512 := rfl

theorem size0577_0578 : chunk0577.count = 512 := rfl

def tree0576_0578 : PackedTree := .join chunk0576 chunk0577

theorem size0576_0578 : tree0576_0578.count = 1024 := countPair chunk0576 chunk0577 512 512 size0576_0577 size0577_0578

def tree0575_0578 : PackedTree := .join chunk0575 tree0576_0578

theorem size0575_0578 : tree0575_0578.count = 1536 := countPair chunk0575 tree0576_0578 512 1024 size0575_0576 size0576_0578

def tree0572_0578 : PackedTree := .join tree0572_0575 tree0575_0578

theorem size0572_0578 : tree0572_0578.count = 3072 := countPair tree0572_0575 tree0575_0578 1536 1536 size0572_0575 size0575_0578

def tree0567_0578 : PackedTree := .join tree0567_0572 tree0572_0578

theorem size0567_0578 : tree0567_0578.count = 5632 := countPair tree0567_0572 tree0572_0578 2560 3072 size0567_0572 size0572_0578

def tree0556_0578 : PackedTree := .join tree0556_0567 tree0567_0578

theorem size0556_0578 : tree0556_0578.count = 11264 := countPair tree0556_0567 tree0567_0578 5632 5632 size0556_0567 size0567_0578

def tree0535_0578 : PackedTree := .join tree0535_0556 tree0556_0578

theorem size0535_0578 : tree0535_0578.count = 22016 := countPair tree0535_0556 tree0556_0578 10752 11264 size0535_0556 size0556_0578

theorem size0578_0579 : chunk0578.count = 512 := rfl

theorem size0579_0580 : chunk0579.count = 512 := rfl

def tree0578_0580 : PackedTree := .join chunk0578 chunk0579

theorem size0578_0580 : tree0578_0580.count = 1024 := countPair chunk0578 chunk0579 512 512 size0578_0579 size0579_0580

theorem size0580_0581 : chunk0580.count = 512 := rfl

theorem size0581_0582 : chunk0581.count = 512 := rfl

theorem size0582_0583 : chunk0582.count = 512 := rfl

def tree0581_0583 : PackedTree := .join chunk0581 chunk0582

theorem size0581_0583 : tree0581_0583.count = 1024 := countPair chunk0581 chunk0582 512 512 size0581_0582 size0582_0583

def tree0580_0583 : PackedTree := .join chunk0580 tree0581_0583

theorem size0580_0583 : tree0580_0583.count = 1536 := countPair chunk0580 tree0581_0583 512 1024 size0580_0581 size0581_0583

def tree0578_0583 : PackedTree := .join tree0578_0580 tree0580_0583

theorem size0578_0583 : tree0578_0583.count = 2560 := countPair tree0578_0580 tree0580_0583 1024 1536 size0578_0580 size0580_0583

theorem size0583_0584 : chunk0583.count = 512 := rfl

theorem size0584_0585 : chunk0584.count = 512 := rfl

theorem size0585_0586 : chunk0585.count = 512 := rfl

def tree0584_0586 : PackedTree := .join chunk0584 chunk0585

theorem size0584_0586 : tree0584_0586.count = 1024 := countPair chunk0584 chunk0585 512 512 size0584_0585 size0585_0586

def tree0583_0586 : PackedTree := .join chunk0583 tree0584_0586

theorem size0583_0586 : tree0583_0586.count = 1536 := countPair chunk0583 tree0584_0586 512 1024 size0583_0584 size0584_0586

theorem size0586_0587 : chunk0586.count = 512 := rfl

theorem size0587_0588 : chunk0587.count = 512 := rfl

theorem size0588_0589 : chunk0588.count = 512 := rfl

def tree0587_0589 : PackedTree := .join chunk0587 chunk0588

theorem size0587_0589 : tree0587_0589.count = 1024 := countPair chunk0587 chunk0588 512 512 size0587_0588 size0588_0589

def tree0586_0589 : PackedTree := .join chunk0586 tree0587_0589

theorem size0586_0589 : tree0586_0589.count = 1536 := countPair chunk0586 tree0587_0589 512 1024 size0586_0587 size0587_0589

def tree0583_0589 : PackedTree := .join tree0583_0586 tree0586_0589

theorem size0583_0589 : tree0583_0589.count = 3072 := countPair tree0583_0586 tree0586_0589 1536 1536 size0583_0586 size0586_0589

def tree0578_0589 : PackedTree := .join tree0578_0583 tree0583_0589

theorem size0578_0589 : tree0578_0589.count = 5632 := countPair tree0578_0583 tree0583_0589 2560 3072 size0578_0583 size0583_0589

theorem size0589_0590 : chunk0589.count = 512 := rfl

theorem size0590_0591 : chunk0590.count = 512 := rfl

def tree0589_0591 : PackedTree := .join chunk0589 chunk0590

theorem size0589_0591 : tree0589_0591.count = 1024 := countPair chunk0589 chunk0590 512 512 size0589_0590 size0590_0591

theorem size0591_0592 : chunk0591.count = 512 := rfl

theorem size0592_0593 : chunk0592.count = 512 := rfl

theorem size0593_0594 : chunk0593.count = 512 := rfl

def tree0592_0594 : PackedTree := .join chunk0592 chunk0593

theorem size0592_0594 : tree0592_0594.count = 1024 := countPair chunk0592 chunk0593 512 512 size0592_0593 size0593_0594

def tree0591_0594 : PackedTree := .join chunk0591 tree0592_0594

theorem size0591_0594 : tree0591_0594.count = 1536 := countPair chunk0591 tree0592_0594 512 1024 size0591_0592 size0592_0594

def tree0589_0594 : PackedTree := .join tree0589_0591 tree0591_0594

theorem size0589_0594 : tree0589_0594.count = 2560 := countPair tree0589_0591 tree0591_0594 1024 1536 size0589_0591 size0591_0594

theorem size0594_0595 : chunk0594.count = 512 := rfl

theorem size0595_0596 : chunk0595.count = 512 := rfl

theorem size0596_0597 : chunk0596.count = 512 := rfl

def tree0595_0597 : PackedTree := .join chunk0595 chunk0596

theorem size0595_0597 : tree0595_0597.count = 1024 := countPair chunk0595 chunk0596 512 512 size0595_0596 size0596_0597

def tree0594_0597 : PackedTree := .join chunk0594 tree0595_0597

theorem size0594_0597 : tree0594_0597.count = 1536 := countPair chunk0594 tree0595_0597 512 1024 size0594_0595 size0595_0597

theorem size0597_0598 : chunk0597.count = 512 := rfl

theorem size0598_0599 : chunk0598.count = 512 := rfl

theorem size0599_0600 : chunk0599.count = 512 := rfl

def tree0598_0600 : PackedTree := .join chunk0598 chunk0599

theorem size0598_0600 : tree0598_0600.count = 1024 := countPair chunk0598 chunk0599 512 512 size0598_0599 size0599_0600

def tree0597_0600 : PackedTree := .join chunk0597 tree0598_0600

theorem size0597_0600 : tree0597_0600.count = 1536 := countPair chunk0597 tree0598_0600 512 1024 size0597_0598 size0598_0600

def tree0594_0600 : PackedTree := .join tree0594_0597 tree0597_0600

theorem size0594_0600 : tree0594_0600.count = 3072 := countPair tree0594_0597 tree0597_0600 1536 1536 size0594_0597 size0597_0600

def tree0589_0600 : PackedTree := .join tree0589_0594 tree0594_0600

theorem size0589_0600 : tree0589_0600.count = 5632 := countPair tree0589_0594 tree0594_0600 2560 3072 size0589_0594 size0594_0600

def tree0578_0600 : PackedTree := .join tree0578_0589 tree0589_0600

theorem size0578_0600 : tree0578_0600.count = 11264 := countPair tree0578_0589 tree0589_0600 5632 5632 size0578_0589 size0589_0600

theorem size0600_0601 : chunk0600.count = 512 := rfl

theorem size0601_0602 : chunk0601.count = 512 := rfl

def tree0600_0602 : PackedTree := .join chunk0600 chunk0601

theorem size0600_0602 : tree0600_0602.count = 1024 := countPair chunk0600 chunk0601 512 512 size0600_0601 size0601_0602

theorem size0602_0603 : chunk0602.count = 512 := rfl

theorem size0603_0604 : chunk0603.count = 512 := rfl

theorem size0604_0605 : chunk0604.count = 512 := rfl

def tree0603_0605 : PackedTree := .join chunk0603 chunk0604

theorem size0603_0605 : tree0603_0605.count = 1024 := countPair chunk0603 chunk0604 512 512 size0603_0604 size0604_0605

def tree0602_0605 : PackedTree := .join chunk0602 tree0603_0605

theorem size0602_0605 : tree0602_0605.count = 1536 := countPair chunk0602 tree0603_0605 512 1024 size0602_0603 size0603_0605

def tree0600_0605 : PackedTree := .join tree0600_0602 tree0602_0605

theorem size0600_0605 : tree0600_0605.count = 2560 := countPair tree0600_0602 tree0602_0605 1024 1536 size0600_0602 size0602_0605

theorem size0605_0606 : chunk0605.count = 512 := rfl

theorem size0606_0607 : chunk0606.count = 512 := rfl

theorem size0607_0608 : chunk0607.count = 512 := rfl

def tree0606_0608 : PackedTree := .join chunk0606 chunk0607

theorem size0606_0608 : tree0606_0608.count = 1024 := countPair chunk0606 chunk0607 512 512 size0606_0607 size0607_0608

def tree0605_0608 : PackedTree := .join chunk0605 tree0606_0608

theorem size0605_0608 : tree0605_0608.count = 1536 := countPair chunk0605 tree0606_0608 512 1024 size0605_0606 size0606_0608

theorem size0608_0609 : chunk0608.count = 512 := rfl

theorem size0609_0610 : chunk0609.count = 512 := rfl

theorem size0610_0611 : chunk0610.count = 512 := rfl

def tree0609_0611 : PackedTree := .join chunk0609 chunk0610

theorem size0609_0611 : tree0609_0611.count = 1024 := countPair chunk0609 chunk0610 512 512 size0609_0610 size0610_0611

def tree0608_0611 : PackedTree := .join chunk0608 tree0609_0611

theorem size0608_0611 : tree0608_0611.count = 1536 := countPair chunk0608 tree0609_0611 512 1024 size0608_0609 size0609_0611

def tree0605_0611 : PackedTree := .join tree0605_0608 tree0608_0611

theorem size0605_0611 : tree0605_0611.count = 3072 := countPair tree0605_0608 tree0608_0611 1536 1536 size0605_0608 size0608_0611

def tree0600_0611 : PackedTree := .join tree0600_0605 tree0605_0611

theorem size0600_0611 : tree0600_0611.count = 5632 := countPair tree0600_0605 tree0605_0611 2560 3072 size0600_0605 size0605_0611

theorem size0611_0612 : chunk0611.count = 512 := rfl

theorem size0612_0613 : chunk0612.count = 512 := rfl

def tree0611_0613 : PackedTree := .join chunk0611 chunk0612

theorem size0611_0613 : tree0611_0613.count = 1024 := countPair chunk0611 chunk0612 512 512 size0611_0612 size0612_0613

theorem size0613_0614 : chunk0613.count = 512 := rfl

theorem size0614_0615 : chunk0614.count = 512 := rfl

theorem size0615_0616 : chunk0615.count = 512 := rfl

def tree0614_0616 : PackedTree := .join chunk0614 chunk0615

theorem size0614_0616 : tree0614_0616.count = 1024 := countPair chunk0614 chunk0615 512 512 size0614_0615 size0615_0616

def tree0613_0616 : PackedTree := .join chunk0613 tree0614_0616

theorem size0613_0616 : tree0613_0616.count = 1536 := countPair chunk0613 tree0614_0616 512 1024 size0613_0614 size0614_0616

def tree0611_0616 : PackedTree := .join tree0611_0613 tree0613_0616

theorem size0611_0616 : tree0611_0616.count = 2560 := countPair tree0611_0613 tree0613_0616 1024 1536 size0611_0613 size0613_0616

theorem size0616_0617 : chunk0616.count = 512 := rfl

theorem size0617_0618 : chunk0617.count = 512 := rfl

theorem size0618_0619 : chunk0618.count = 512 := rfl

def tree0617_0619 : PackedTree := .join chunk0617 chunk0618

theorem size0617_0619 : tree0617_0619.count = 1024 := countPair chunk0617 chunk0618 512 512 size0617_0618 size0618_0619

def tree0616_0619 : PackedTree := .join chunk0616 tree0617_0619

theorem size0616_0619 : tree0616_0619.count = 1536 := countPair chunk0616 tree0617_0619 512 1024 size0616_0617 size0617_0619

theorem size0619_0620 : chunk0619.count = 512 := rfl

theorem size0620_0621 : chunk0620.count = 512 := rfl

theorem size0621_0622 : chunk0621.count = 512 := rfl

def tree0620_0622 : PackedTree := .join chunk0620 chunk0621

theorem size0620_0622 : tree0620_0622.count = 1024 := countPair chunk0620 chunk0621 512 512 size0620_0621 size0621_0622

def tree0619_0622 : PackedTree := .join chunk0619 tree0620_0622

theorem size0619_0622 : tree0619_0622.count = 1536 := countPair chunk0619 tree0620_0622 512 1024 size0619_0620 size0620_0622

def tree0616_0622 : PackedTree := .join tree0616_0619 tree0619_0622

theorem size0616_0622 : tree0616_0622.count = 3072 := countPair tree0616_0619 tree0619_0622 1536 1536 size0616_0619 size0619_0622

def tree0611_0622 : PackedTree := .join tree0611_0616 tree0616_0622

theorem size0611_0622 : tree0611_0622.count = 5632 := countPair tree0611_0616 tree0616_0622 2560 3072 size0611_0616 size0616_0622

def tree0600_0622 : PackedTree := .join tree0600_0611 tree0611_0622

theorem size0600_0622 : tree0600_0622.count = 11264 := countPair tree0600_0611 tree0611_0622 5632 5632 size0600_0611 size0611_0622

def tree0578_0622 : PackedTree := .join tree0578_0600 tree0600_0622

theorem size0578_0622 : tree0578_0622.count = 22528 := countPair tree0578_0600 tree0600_0622 11264 11264 size0578_0600 size0600_0622

def tree0535_0622 : PackedTree := .join tree0535_0578 tree0578_0622

theorem size0535_0622 : tree0535_0622.count = 44544 := countPair tree0535_0578 tree0578_0622 22016 22528 size0535_0578 size0578_0622

theorem size0622_0623 : chunk0622.count = 512 := rfl

theorem size0623_0624 : chunk0623.count = 512 := rfl

def tree0622_0624 : PackedTree := .join chunk0622 chunk0623

theorem size0622_0624 : tree0622_0624.count = 1024 := countPair chunk0622 chunk0623 512 512 size0622_0623 size0623_0624

theorem size0624_0625 : chunk0624.count = 512 := rfl

theorem size0625_0626 : chunk0625.count = 512 := rfl

theorem size0626_0627 : chunk0626.count = 512 := rfl

def tree0625_0627 : PackedTree := .join chunk0625 chunk0626

theorem size0625_0627 : tree0625_0627.count = 1024 := countPair chunk0625 chunk0626 512 512 size0625_0626 size0626_0627

def tree0624_0627 : PackedTree := .join chunk0624 tree0625_0627

theorem size0624_0627 : tree0624_0627.count = 1536 := countPair chunk0624 tree0625_0627 512 1024 size0624_0625 size0625_0627

def tree0622_0627 : PackedTree := .join tree0622_0624 tree0624_0627

theorem size0622_0627 : tree0622_0627.count = 2560 := countPair tree0622_0624 tree0624_0627 1024 1536 size0622_0624 size0624_0627

theorem size0627_0628 : chunk0627.count = 512 := rfl

theorem size0628_0629 : chunk0628.count = 512 := rfl

def tree0627_0629 : PackedTree := .join chunk0627 chunk0628

theorem size0627_0629 : tree0627_0629.count = 1024 := countPair chunk0627 chunk0628 512 512 size0627_0628 size0628_0629

theorem size0629_0630 : chunk0629.count = 512 := rfl

theorem size0630_0631 : chunk0630.count = 512 := rfl

theorem size0631_0632 : chunk0631.count = 512 := rfl

def tree0630_0632 : PackedTree := .join chunk0630 chunk0631

theorem size0630_0632 : tree0630_0632.count = 1024 := countPair chunk0630 chunk0631 512 512 size0630_0631 size0631_0632

def tree0629_0632 : PackedTree := .join chunk0629 tree0630_0632

theorem size0629_0632 : tree0629_0632.count = 1536 := countPair chunk0629 tree0630_0632 512 1024 size0629_0630 size0630_0632

def tree0627_0632 : PackedTree := .join tree0627_0629 tree0629_0632

theorem size0627_0632 : tree0627_0632.count = 2560 := countPair tree0627_0629 tree0629_0632 1024 1536 size0627_0629 size0629_0632

def tree0622_0632 : PackedTree := .join tree0622_0627 tree0627_0632

theorem size0622_0632 : tree0622_0632.count = 5120 := countPair tree0622_0627 tree0627_0632 2560 2560 size0622_0627 size0627_0632

theorem size0632_0633 : chunk0632.count = 512 := rfl

theorem size0633_0634 : chunk0633.count = 512 := rfl

def tree0632_0634 : PackedTree := .join chunk0632 chunk0633

theorem size0632_0634 : tree0632_0634.count = 1024 := countPair chunk0632 chunk0633 512 512 size0632_0633 size0633_0634

theorem size0634_0635 : chunk0634.count = 512 := rfl

theorem size0635_0636 : chunk0635.count = 512 := rfl

theorem size0636_0637 : chunk0636.count = 512 := rfl

def tree0635_0637 : PackedTree := .join chunk0635 chunk0636

theorem size0635_0637 : tree0635_0637.count = 1024 := countPair chunk0635 chunk0636 512 512 size0635_0636 size0636_0637

def tree0634_0637 : PackedTree := .join chunk0634 tree0635_0637

theorem size0634_0637 : tree0634_0637.count = 1536 := countPair chunk0634 tree0635_0637 512 1024 size0634_0635 size0635_0637

def tree0632_0637 : PackedTree := .join tree0632_0634 tree0634_0637

theorem size0632_0637 : tree0632_0637.count = 2560 := countPair tree0632_0634 tree0634_0637 1024 1536 size0632_0634 size0634_0637

theorem size0637_0638 : chunk0637.count = 512 := rfl

theorem size0638_0639 : chunk0638.count = 512 := rfl

theorem size0639_0640 : chunk0639.count = 512 := rfl

def tree0638_0640 : PackedTree := .join chunk0638 chunk0639

theorem size0638_0640 : tree0638_0640.count = 1024 := countPair chunk0638 chunk0639 512 512 size0638_0639 size0639_0640

def tree0637_0640 : PackedTree := .join chunk0637 tree0638_0640

theorem size0637_0640 : tree0637_0640.count = 1536 := countPair chunk0637 tree0638_0640 512 1024 size0637_0638 size0638_0640

theorem size0640_0641 : chunk0640.count = 512 := rfl

theorem size0641_0642 : chunk0641.count = 512 := rfl

theorem size0642_0643 : chunk0642.count = 512 := rfl

def tree0641_0643 : PackedTree := .join chunk0641 chunk0642

theorem size0641_0643 : tree0641_0643.count = 1024 := countPair chunk0641 chunk0642 512 512 size0641_0642 size0642_0643

def tree0640_0643 : PackedTree := .join chunk0640 tree0641_0643

theorem size0640_0643 : tree0640_0643.count = 1536 := countPair chunk0640 tree0641_0643 512 1024 size0640_0641 size0641_0643

def tree0637_0643 : PackedTree := .join tree0637_0640 tree0640_0643

theorem size0637_0643 : tree0637_0643.count = 3072 := countPair tree0637_0640 tree0640_0643 1536 1536 size0637_0640 size0640_0643

def tree0632_0643 : PackedTree := .join tree0632_0637 tree0637_0643

theorem size0632_0643 : tree0632_0643.count = 5632 := countPair tree0632_0637 tree0637_0643 2560 3072 size0632_0637 size0637_0643

def tree0622_0643 : PackedTree := .join tree0622_0632 tree0632_0643

theorem size0622_0643 : tree0622_0643.count = 10752 := countPair tree0622_0632 tree0632_0643 5120 5632 size0622_0632 size0632_0643

theorem size0643_0644 : chunk0643.count = 512 := rfl

theorem size0644_0645 : chunk0644.count = 512 := rfl

def tree0643_0645 : PackedTree := .join chunk0643 chunk0644

theorem size0643_0645 : tree0643_0645.count = 1024 := countPair chunk0643 chunk0644 512 512 size0643_0644 size0644_0645

theorem size0645_0646 : chunk0645.count = 512 := rfl

theorem size0646_0647 : chunk0646.count = 512 := rfl

theorem size0647_0648 : chunk0647.count = 512 := rfl

def tree0646_0648 : PackedTree := .join chunk0646 chunk0647

theorem size0646_0648 : tree0646_0648.count = 1024 := countPair chunk0646 chunk0647 512 512 size0646_0647 size0647_0648

def tree0645_0648 : PackedTree := .join chunk0645 tree0646_0648

theorem size0645_0648 : tree0645_0648.count = 1536 := countPair chunk0645 tree0646_0648 512 1024 size0645_0646 size0646_0648

def tree0643_0648 : PackedTree := .join tree0643_0645 tree0645_0648

theorem size0643_0648 : tree0643_0648.count = 2560 := countPair tree0643_0645 tree0645_0648 1024 1536 size0643_0645 size0645_0648

theorem size0648_0649 : chunk0648.count = 512 := rfl

theorem size0649_0650 : chunk0649.count = 512 := rfl

theorem size0650_0651 : chunk0650.count = 512 := rfl

def tree0649_0651 : PackedTree := .join chunk0649 chunk0650

theorem size0649_0651 : tree0649_0651.count = 1024 := countPair chunk0649 chunk0650 512 512 size0649_0650 size0650_0651

def tree0648_0651 : PackedTree := .join chunk0648 tree0649_0651

theorem size0648_0651 : tree0648_0651.count = 1536 := countPair chunk0648 tree0649_0651 512 1024 size0648_0649 size0649_0651

theorem size0651_0652 : chunk0651.count = 512 := rfl

theorem size0652_0653 : chunk0652.count = 512 := rfl

theorem size0653_0654 : chunk0653.count = 512 := rfl

def tree0652_0654 : PackedTree := .join chunk0652 chunk0653

theorem size0652_0654 : tree0652_0654.count = 1024 := countPair chunk0652 chunk0653 512 512 size0652_0653 size0653_0654

def tree0651_0654 : PackedTree := .join chunk0651 tree0652_0654

theorem size0651_0654 : tree0651_0654.count = 1536 := countPair chunk0651 tree0652_0654 512 1024 size0651_0652 size0652_0654

def tree0648_0654 : PackedTree := .join tree0648_0651 tree0651_0654

theorem size0648_0654 : tree0648_0654.count = 3072 := countPair tree0648_0651 tree0651_0654 1536 1536 size0648_0651 size0651_0654

def tree0643_0654 : PackedTree := .join tree0643_0648 tree0648_0654

theorem size0643_0654 : tree0643_0654.count = 5632 := countPair tree0643_0648 tree0648_0654 2560 3072 size0643_0648 size0648_0654

theorem size0654_0655 : chunk0654.count = 512 := rfl

theorem size0655_0656 : chunk0655.count = 512 := rfl

def tree0654_0656 : PackedTree := .join chunk0654 chunk0655

theorem size0654_0656 : tree0654_0656.count = 1024 := countPair chunk0654 chunk0655 512 512 size0654_0655 size0655_0656

theorem size0656_0657 : chunk0656.count = 512 := rfl

theorem size0657_0658 : chunk0657.count = 512 := rfl

theorem size0658_0659 : chunk0658.count = 512 := rfl

def tree0657_0659 : PackedTree := .join chunk0657 chunk0658

theorem size0657_0659 : tree0657_0659.count = 1024 := countPair chunk0657 chunk0658 512 512 size0657_0658 size0658_0659

def tree0656_0659 : PackedTree := .join chunk0656 tree0657_0659

theorem size0656_0659 : tree0656_0659.count = 1536 := countPair chunk0656 tree0657_0659 512 1024 size0656_0657 size0657_0659

def tree0654_0659 : PackedTree := .join tree0654_0656 tree0656_0659

theorem size0654_0659 : tree0654_0659.count = 2560 := countPair tree0654_0656 tree0656_0659 1024 1536 size0654_0656 size0656_0659

theorem size0659_0660 : chunk0659.count = 512 := rfl

theorem size0660_0661 : chunk0660.count = 512 := rfl

theorem size0661_0662 : chunk0661.count = 512 := rfl

def tree0660_0662 : PackedTree := .join chunk0660 chunk0661

theorem size0660_0662 : tree0660_0662.count = 1024 := countPair chunk0660 chunk0661 512 512 size0660_0661 size0661_0662

def tree0659_0662 : PackedTree := .join chunk0659 tree0660_0662

theorem size0659_0662 : tree0659_0662.count = 1536 := countPair chunk0659 tree0660_0662 512 1024 size0659_0660 size0660_0662

theorem size0662_0663 : chunk0662.count = 512 := rfl

theorem size0663_0664 : chunk0663.count = 512 := rfl

theorem size0664_0665 : chunk0664.count = 512 := rfl

def tree0663_0665 : PackedTree := .join chunk0663 chunk0664

theorem size0663_0665 : tree0663_0665.count = 1024 := countPair chunk0663 chunk0664 512 512 size0663_0664 size0664_0665

def tree0662_0665 : PackedTree := .join chunk0662 tree0663_0665

theorem size0662_0665 : tree0662_0665.count = 1536 := countPair chunk0662 tree0663_0665 512 1024 size0662_0663 size0663_0665

def tree0659_0665 : PackedTree := .join tree0659_0662 tree0662_0665

theorem size0659_0665 : tree0659_0665.count = 3072 := countPair tree0659_0662 tree0662_0665 1536 1536 size0659_0662 size0662_0665

def tree0654_0665 : PackedTree := .join tree0654_0659 tree0659_0665

theorem size0654_0665 : tree0654_0665.count = 5632 := countPair tree0654_0659 tree0659_0665 2560 3072 size0654_0659 size0659_0665

def tree0643_0665 : PackedTree := .join tree0643_0654 tree0654_0665

theorem size0643_0665 : tree0643_0665.count = 11264 := countPair tree0643_0654 tree0654_0665 5632 5632 size0643_0654 size0654_0665

def tree0622_0665 : PackedTree := .join tree0622_0643 tree0643_0665

theorem size0622_0665 : tree0622_0665.count = 22016 := countPair tree0622_0643 tree0643_0665 10752 11264 size0622_0643 size0643_0665

theorem size0665_0666 : chunk0665.count = 512 := rfl

theorem size0666_0667 : chunk0666.count = 512 := rfl

def tree0665_0667 : PackedTree := .join chunk0665 chunk0666

theorem size0665_0667 : tree0665_0667.count = 1024 := countPair chunk0665 chunk0666 512 512 size0665_0666 size0666_0667

theorem size0667_0668 : chunk0667.count = 512 := rfl

theorem size0668_0669 : chunk0668.count = 512 := rfl

theorem size0669_0670 : chunk0669.count = 512 := rfl

def tree0668_0670 : PackedTree := .join chunk0668 chunk0669

theorem size0668_0670 : tree0668_0670.count = 1024 := countPair chunk0668 chunk0669 512 512 size0668_0669 size0669_0670

def tree0667_0670 : PackedTree := .join chunk0667 tree0668_0670

theorem size0667_0670 : tree0667_0670.count = 1536 := countPair chunk0667 tree0668_0670 512 1024 size0667_0668 size0668_0670

def tree0665_0670 : PackedTree := .join tree0665_0667 tree0667_0670

theorem size0665_0670 : tree0665_0670.count = 2560 := countPair tree0665_0667 tree0667_0670 1024 1536 size0665_0667 size0667_0670

theorem size0670_0671 : chunk0670.count = 512 := rfl

theorem size0671_0672 : chunk0671.count = 512 := rfl

theorem size0672_0673 : chunk0672.count = 512 := rfl

def tree0671_0673 : PackedTree := .join chunk0671 chunk0672

theorem size0671_0673 : tree0671_0673.count = 1024 := countPair chunk0671 chunk0672 512 512 size0671_0672 size0672_0673

def tree0670_0673 : PackedTree := .join chunk0670 tree0671_0673

theorem size0670_0673 : tree0670_0673.count = 1536 := countPair chunk0670 tree0671_0673 512 1024 size0670_0671 size0671_0673

theorem size0673_0674 : chunk0673.count = 512 := rfl

theorem size0674_0675 : chunk0674.count = 512 := rfl

theorem size0675_0676 : chunk0675.count = 512 := rfl

def tree0674_0676 : PackedTree := .join chunk0674 chunk0675

theorem size0674_0676 : tree0674_0676.count = 1024 := countPair chunk0674 chunk0675 512 512 size0674_0675 size0675_0676

def tree0673_0676 : PackedTree := .join chunk0673 tree0674_0676

theorem size0673_0676 : tree0673_0676.count = 1536 := countPair chunk0673 tree0674_0676 512 1024 size0673_0674 size0674_0676

def tree0670_0676 : PackedTree := .join tree0670_0673 tree0673_0676

theorem size0670_0676 : tree0670_0676.count = 3072 := countPair tree0670_0673 tree0673_0676 1536 1536 size0670_0673 size0673_0676

def tree0665_0676 : PackedTree := .join tree0665_0670 tree0670_0676

theorem size0665_0676 : tree0665_0676.count = 5632 := countPair tree0665_0670 tree0670_0676 2560 3072 size0665_0670 size0670_0676

theorem size0676_0677 : chunk0676.count = 512 := rfl

theorem size0677_0678 : chunk0677.count = 512 := rfl

def tree0676_0678 : PackedTree := .join chunk0676 chunk0677

theorem size0676_0678 : tree0676_0678.count = 1024 := countPair chunk0676 chunk0677 512 512 size0676_0677 size0677_0678

theorem size0678_0679 : chunk0678.count = 512 := rfl

theorem size0679_0680 : chunk0679.count = 512 := rfl

theorem size0680_0681 : chunk0680.count = 512 := rfl

def tree0679_0681 : PackedTree := .join chunk0679 chunk0680

theorem size0679_0681 : tree0679_0681.count = 1024 := countPair chunk0679 chunk0680 512 512 size0679_0680 size0680_0681

def tree0678_0681 : PackedTree := .join chunk0678 tree0679_0681

theorem size0678_0681 : tree0678_0681.count = 1536 := countPair chunk0678 tree0679_0681 512 1024 size0678_0679 size0679_0681

def tree0676_0681 : PackedTree := .join tree0676_0678 tree0678_0681

theorem size0676_0681 : tree0676_0681.count = 2560 := countPair tree0676_0678 tree0678_0681 1024 1536 size0676_0678 size0678_0681

theorem size0681_0682 : chunk0681.count = 512 := rfl

theorem size0682_0683 : chunk0682.count = 512 := rfl

theorem size0683_0684 : chunk0683.count = 512 := rfl

def tree0682_0684 : PackedTree := .join chunk0682 chunk0683

theorem size0682_0684 : tree0682_0684.count = 1024 := countPair chunk0682 chunk0683 512 512 size0682_0683 size0683_0684

def tree0681_0684 : PackedTree := .join chunk0681 tree0682_0684

theorem size0681_0684 : tree0681_0684.count = 1536 := countPair chunk0681 tree0682_0684 512 1024 size0681_0682 size0682_0684

theorem size0684_0685 : chunk0684.count = 512 := rfl

theorem size0685_0686 : chunk0685.count = 512 := rfl

theorem size0686_0687 : chunk0686.count = 512 := rfl

def tree0685_0687 : PackedTree := .join chunk0685 chunk0686

theorem size0685_0687 : tree0685_0687.count = 1024 := countPair chunk0685 chunk0686 512 512 size0685_0686 size0686_0687

def tree0684_0687 : PackedTree := .join chunk0684 tree0685_0687

theorem size0684_0687 : tree0684_0687.count = 1536 := countPair chunk0684 tree0685_0687 512 1024 size0684_0685 size0685_0687

def tree0681_0687 : PackedTree := .join tree0681_0684 tree0684_0687

theorem size0681_0687 : tree0681_0687.count = 3072 := countPair tree0681_0684 tree0684_0687 1536 1536 size0681_0684 size0684_0687

def tree0676_0687 : PackedTree := .join tree0676_0681 tree0681_0687

theorem size0676_0687 : tree0676_0687.count = 5632 := countPair tree0676_0681 tree0681_0687 2560 3072 size0676_0681 size0681_0687

def tree0665_0687 : PackedTree := .join tree0665_0676 tree0676_0687

theorem size0665_0687 : tree0665_0687.count = 11264 := countPair tree0665_0676 tree0676_0687 5632 5632 size0665_0676 size0676_0687

theorem size0687_0688 : chunk0687.count = 512 := rfl

theorem size0688_0689 : chunk0688.count = 512 := rfl

def tree0687_0689 : PackedTree := .join chunk0687 chunk0688

theorem size0687_0689 : tree0687_0689.count = 1024 := countPair chunk0687 chunk0688 512 512 size0687_0688 size0688_0689

theorem size0689_0690 : chunk0689.count = 512 := rfl

theorem size0690_0691 : chunk0690.count = 512 := rfl

theorem size0691_0692 : chunk0691.count = 512 := rfl

def tree0690_0692 : PackedTree := .join chunk0690 chunk0691

theorem size0690_0692 : tree0690_0692.count = 1024 := countPair chunk0690 chunk0691 512 512 size0690_0691 size0691_0692

def tree0689_0692 : PackedTree := .join chunk0689 tree0690_0692

theorem size0689_0692 : tree0689_0692.count = 1536 := countPair chunk0689 tree0690_0692 512 1024 size0689_0690 size0690_0692

def tree0687_0692 : PackedTree := .join tree0687_0689 tree0689_0692

theorem size0687_0692 : tree0687_0692.count = 2560 := countPair tree0687_0689 tree0689_0692 1024 1536 size0687_0689 size0689_0692

theorem size0692_0693 : chunk0692.count = 512 := rfl

theorem size0693_0694 : chunk0693.count = 512 := rfl

theorem size0694_0695 : chunk0694.count = 512 := rfl

def tree0693_0695 : PackedTree := .join chunk0693 chunk0694

theorem size0693_0695 : tree0693_0695.count = 1024 := countPair chunk0693 chunk0694 512 512 size0693_0694 size0694_0695

def tree0692_0695 : PackedTree := .join chunk0692 tree0693_0695

theorem size0692_0695 : tree0692_0695.count = 1536 := countPair chunk0692 tree0693_0695 512 1024 size0692_0693 size0693_0695

theorem size0695_0696 : chunk0695.count = 512 := rfl

theorem size0696_0697 : chunk0696.count = 512 := rfl

theorem size0697_0698 : chunk0697.count = 512 := rfl

def tree0696_0698 : PackedTree := .join chunk0696 chunk0697

theorem size0696_0698 : tree0696_0698.count = 1024 := countPair chunk0696 chunk0697 512 512 size0696_0697 size0697_0698

def tree0695_0698 : PackedTree := .join chunk0695 tree0696_0698

theorem size0695_0698 : tree0695_0698.count = 1536 := countPair chunk0695 tree0696_0698 512 1024 size0695_0696 size0696_0698

def tree0692_0698 : PackedTree := .join tree0692_0695 tree0695_0698

theorem size0692_0698 : tree0692_0698.count = 3072 := countPair tree0692_0695 tree0695_0698 1536 1536 size0692_0695 size0695_0698

def tree0687_0698 : PackedTree := .join tree0687_0692 tree0692_0698

theorem size0687_0698 : tree0687_0698.count = 5632 := countPair tree0687_0692 tree0692_0698 2560 3072 size0687_0692 size0692_0698

theorem size0698_0699 : chunk0698.count = 512 := rfl

theorem size0699_0700 : chunk0699.count = 512 := rfl

def tree0698_0700 : PackedTree := .join chunk0698 chunk0699

theorem size0698_0700 : tree0698_0700.count = 1024 := countPair chunk0698 chunk0699 512 512 size0698_0699 size0699_0700

theorem size0700_0701 : chunk0700.count = 512 := rfl

theorem size0701_0702 : chunk0701.count = 512 := rfl

theorem size0702_0703 : chunk0702.count = 512 := rfl

def tree0701_0703 : PackedTree := .join chunk0701 chunk0702

theorem size0701_0703 : tree0701_0703.count = 1024 := countPair chunk0701 chunk0702 512 512 size0701_0702 size0702_0703

def tree0700_0703 : PackedTree := .join chunk0700 tree0701_0703

theorem size0700_0703 : tree0700_0703.count = 1536 := countPair chunk0700 tree0701_0703 512 1024 size0700_0701 size0701_0703

def tree0698_0703 : PackedTree := .join tree0698_0700 tree0700_0703

theorem size0698_0703 : tree0698_0703.count = 2560 := countPair tree0698_0700 tree0700_0703 1024 1536 size0698_0700 size0700_0703

theorem size0703_0704 : chunk0703.count = 512 := rfl

theorem size0704_0705 : chunk0704.count = 512 := rfl

theorem size0705_0706 : chunk0705.count = 512 := rfl

def tree0704_0706 : PackedTree := .join chunk0704 chunk0705

theorem size0704_0706 : tree0704_0706.count = 1024 := countPair chunk0704 chunk0705 512 512 size0704_0705 size0705_0706

def tree0703_0706 : PackedTree := .join chunk0703 tree0704_0706

theorem size0703_0706 : tree0703_0706.count = 1536 := countPair chunk0703 tree0704_0706 512 1024 size0703_0704 size0704_0706

theorem size0706_0707 : chunk0706.count = 512 := rfl

theorem size0707_0708 : chunk0707.count = 512 := rfl

theorem size0708_0709 : chunk0708.count = 512 := rfl

def tree0707_0709 : PackedTree := .join chunk0707 chunk0708

theorem size0707_0709 : tree0707_0709.count = 1024 := countPair chunk0707 chunk0708 512 512 size0707_0708 size0708_0709

def tree0706_0709 : PackedTree := .join chunk0706 tree0707_0709

theorem size0706_0709 : tree0706_0709.count = 1536 := countPair chunk0706 tree0707_0709 512 1024 size0706_0707 size0707_0709

def tree0703_0709 : PackedTree := .join tree0703_0706 tree0706_0709

theorem size0703_0709 : tree0703_0709.count = 3072 := countPair tree0703_0706 tree0706_0709 1536 1536 size0703_0706 size0706_0709

def tree0698_0709 : PackedTree := .join tree0698_0703 tree0703_0709

theorem size0698_0709 : tree0698_0709.count = 5632 := countPair tree0698_0703 tree0703_0709 2560 3072 size0698_0703 size0703_0709

def tree0687_0709 : PackedTree := .join tree0687_0698 tree0698_0709

theorem size0687_0709 : tree0687_0709.count = 11264 := countPair tree0687_0698 tree0698_0709 5632 5632 size0687_0698 size0698_0709

def tree0665_0709 : PackedTree := .join tree0665_0687 tree0687_0709

theorem size0665_0709 : tree0665_0709.count = 22528 := countPair tree0665_0687 tree0687_0709 11264 11264 size0665_0687 size0687_0709

def tree0622_0709 : PackedTree := .join tree0622_0665 tree0665_0709

theorem size0622_0709 : tree0622_0709.count = 44544 := countPair tree0622_0665 tree0665_0709 22016 22528 size0622_0665 size0665_0709

def tree0535_0709 : PackedTree := .join tree0535_0622 tree0622_0709

theorem size0535_0709 : tree0535_0709.count = 89088 := countPair tree0535_0622 tree0622_0709 44544 44544 size0535_0622 size0622_0709

def tree0362_0709 : PackedTree := .join tree0362_0535 tree0535_0709

theorem size0362_0709 : tree0362_0709.count = 177664 := countPair tree0362_0535 tree0535_0709 88576 89088 size0362_0535 size0535_0709

def tree0016_0709 : PackedTree := .join tree0016_0362 tree0362_0709

theorem size0016_0709 : tree0016_0709.count = 354816 := countPair tree0016_0362 tree0362_0709 177152 177664 size0016_0362 size0362_0709

theorem size0709_0710 : chunk0709.count = 512 := rfl

theorem size0710_0711 : chunk0710.count = 512 := rfl

def tree0709_0711 : PackedTree := .join chunk0709 chunk0710

theorem size0709_0711 : tree0709_0711.count = 1024 := countPair chunk0709 chunk0710 512 512 size0709_0710 size0710_0711

theorem size0711_0712 : chunk0711.count = 512 := rfl

theorem size0712_0713 : chunk0712.count = 512 := rfl

theorem size0713_0714 : chunk0713.count = 512 := rfl

def tree0712_0714 : PackedTree := .join chunk0712 chunk0713

theorem size0712_0714 : tree0712_0714.count = 1024 := countPair chunk0712 chunk0713 512 512 size0712_0713 size0713_0714

def tree0711_0714 : PackedTree := .join chunk0711 tree0712_0714

theorem size0711_0714 : tree0711_0714.count = 1536 := countPair chunk0711 tree0712_0714 512 1024 size0711_0712 size0712_0714

def tree0709_0714 : PackedTree := .join tree0709_0711 tree0711_0714

theorem size0709_0714 : tree0709_0714.count = 2560 := countPair tree0709_0711 tree0711_0714 1024 1536 size0709_0711 size0711_0714

theorem size0714_0715 : chunk0714.count = 512 := rfl

theorem size0715_0716 : chunk0715.count = 512 := rfl

def tree0714_0716 : PackedTree := .join chunk0714 chunk0715

theorem size0714_0716 : tree0714_0716.count = 1024 := countPair chunk0714 chunk0715 512 512 size0714_0715 size0715_0716

theorem size0716_0717 : chunk0716.count = 512 := rfl

theorem size0717_0718 : chunk0717.count = 512 := rfl

theorem size0718_0719 : chunk0718.count = 512 := rfl

def tree0717_0719 : PackedTree := .join chunk0717 chunk0718

theorem size0717_0719 : tree0717_0719.count = 1024 := countPair chunk0717 chunk0718 512 512 size0717_0718 size0718_0719

def tree0716_0719 : PackedTree := .join chunk0716 tree0717_0719

theorem size0716_0719 : tree0716_0719.count = 1536 := countPair chunk0716 tree0717_0719 512 1024 size0716_0717 size0717_0719

def tree0714_0719 : PackedTree := .join tree0714_0716 tree0716_0719

theorem size0714_0719 : tree0714_0719.count = 2560 := countPair tree0714_0716 tree0716_0719 1024 1536 size0714_0716 size0716_0719

def tree0709_0719 : PackedTree := .join tree0709_0714 tree0714_0719

theorem size0709_0719 : tree0709_0719.count = 5120 := countPair tree0709_0714 tree0714_0719 2560 2560 size0709_0714 size0714_0719

theorem size0719_0720 : chunk0719.count = 512 := rfl

theorem size0720_0721 : chunk0720.count = 512 := rfl

def tree0719_0721 : PackedTree := .join chunk0719 chunk0720

theorem size0719_0721 : tree0719_0721.count = 1024 := countPair chunk0719 chunk0720 512 512 size0719_0720 size0720_0721

theorem size0721_0722 : chunk0721.count = 512 := rfl

theorem size0722_0723 : chunk0722.count = 512 := rfl

theorem size0723_0724 : chunk0723.count = 512 := rfl

def tree0722_0724 : PackedTree := .join chunk0722 chunk0723

theorem size0722_0724 : tree0722_0724.count = 1024 := countPair chunk0722 chunk0723 512 512 size0722_0723 size0723_0724

def tree0721_0724 : PackedTree := .join chunk0721 tree0722_0724

theorem size0721_0724 : tree0721_0724.count = 1536 := countPair chunk0721 tree0722_0724 512 1024 size0721_0722 size0722_0724

def tree0719_0724 : PackedTree := .join tree0719_0721 tree0721_0724

theorem size0719_0724 : tree0719_0724.count = 2560 := countPair tree0719_0721 tree0721_0724 1024 1536 size0719_0721 size0721_0724

theorem size0724_0725 : chunk0724.count = 512 := rfl

theorem size0725_0726 : chunk0725.count = 512 := rfl

theorem size0726_0727 : chunk0726.count = 512 := rfl

def tree0725_0727 : PackedTree := .join chunk0725 chunk0726

theorem size0725_0727 : tree0725_0727.count = 1024 := countPair chunk0725 chunk0726 512 512 size0725_0726 size0726_0727

def tree0724_0727 : PackedTree := .join chunk0724 tree0725_0727

theorem size0724_0727 : tree0724_0727.count = 1536 := countPair chunk0724 tree0725_0727 512 1024 size0724_0725 size0725_0727

theorem size0727_0728 : chunk0727.count = 512 := rfl

theorem size0728_0729 : chunk0728.count = 512 := rfl

theorem size0729_0730 : chunk0729.count = 512 := rfl

def tree0728_0730 : PackedTree := .join chunk0728 chunk0729

theorem size0728_0730 : tree0728_0730.count = 1024 := countPair chunk0728 chunk0729 512 512 size0728_0729 size0729_0730

def tree0727_0730 : PackedTree := .join chunk0727 tree0728_0730

theorem size0727_0730 : tree0727_0730.count = 1536 := countPair chunk0727 tree0728_0730 512 1024 size0727_0728 size0728_0730

def tree0724_0730 : PackedTree := .join tree0724_0727 tree0727_0730

theorem size0724_0730 : tree0724_0730.count = 3072 := countPair tree0724_0727 tree0727_0730 1536 1536 size0724_0727 size0727_0730

def tree0719_0730 : PackedTree := .join tree0719_0724 tree0724_0730

theorem size0719_0730 : tree0719_0730.count = 5632 := countPair tree0719_0724 tree0724_0730 2560 3072 size0719_0724 size0724_0730

def tree0709_0730 : PackedTree := .join tree0709_0719 tree0719_0730

theorem size0709_0730 : tree0709_0730.count = 10752 := countPair tree0709_0719 tree0719_0730 5120 5632 size0709_0719 size0719_0730

theorem size0730_0731 : chunk0730.count = 512 := rfl

theorem size0731_0732 : chunk0731.count = 512 := rfl

def tree0730_0732 : PackedTree := .join chunk0730 chunk0731

theorem size0730_0732 : tree0730_0732.count = 1024 := countPair chunk0730 chunk0731 512 512 size0730_0731 size0731_0732

theorem size0732_0733 : chunk0732.count = 512 := rfl

theorem size0733_0734 : chunk0733.count = 512 := rfl

theorem size0734_0735 : chunk0734.count = 512 := rfl

def tree0733_0735 : PackedTree := .join chunk0733 chunk0734

theorem size0733_0735 : tree0733_0735.count = 1024 := countPair chunk0733 chunk0734 512 512 size0733_0734 size0734_0735

def tree0732_0735 : PackedTree := .join chunk0732 tree0733_0735

theorem size0732_0735 : tree0732_0735.count = 1536 := countPair chunk0732 tree0733_0735 512 1024 size0732_0733 size0733_0735

def tree0730_0735 : PackedTree := .join tree0730_0732 tree0732_0735

theorem size0730_0735 : tree0730_0735.count = 2560 := countPair tree0730_0732 tree0732_0735 1024 1536 size0730_0732 size0732_0735

theorem size0735_0736 : chunk0735.count = 512 := rfl

theorem size0736_0737 : chunk0736.count = 512 := rfl

theorem size0737_0738 : chunk0737.count = 512 := rfl

def tree0736_0738 : PackedTree := .join chunk0736 chunk0737

theorem size0736_0738 : tree0736_0738.count = 1024 := countPair chunk0736 chunk0737 512 512 size0736_0737 size0737_0738

def tree0735_0738 : PackedTree := .join chunk0735 tree0736_0738

theorem size0735_0738 : tree0735_0738.count = 1536 := countPair chunk0735 tree0736_0738 512 1024 size0735_0736 size0736_0738

theorem size0738_0739 : chunk0738.count = 512 := rfl

theorem size0739_0740 : chunk0739.count = 512 := rfl

theorem size0740_0741 : chunk0740.count = 512 := rfl

def tree0739_0741 : PackedTree := .join chunk0739 chunk0740

theorem size0739_0741 : tree0739_0741.count = 1024 := countPair chunk0739 chunk0740 512 512 size0739_0740 size0740_0741

def tree0738_0741 : PackedTree := .join chunk0738 tree0739_0741

theorem size0738_0741 : tree0738_0741.count = 1536 := countPair chunk0738 tree0739_0741 512 1024 size0738_0739 size0739_0741

def tree0735_0741 : PackedTree := .join tree0735_0738 tree0738_0741

theorem size0735_0741 : tree0735_0741.count = 3072 := countPair tree0735_0738 tree0738_0741 1536 1536 size0735_0738 size0738_0741

def tree0730_0741 : PackedTree := .join tree0730_0735 tree0735_0741

theorem size0730_0741 : tree0730_0741.count = 5632 := countPair tree0730_0735 tree0735_0741 2560 3072 size0730_0735 size0735_0741

theorem size0741_0742 : chunk0741.count = 512 := rfl

theorem size0742_0743 : chunk0742.count = 512 := rfl

def tree0741_0743 : PackedTree := .join chunk0741 chunk0742

theorem size0741_0743 : tree0741_0743.count = 1024 := countPair chunk0741 chunk0742 512 512 size0741_0742 size0742_0743

theorem size0743_0744 : chunk0743.count = 512 := rfl

theorem size0744_0745 : chunk0744.count = 512 := rfl

theorem size0745_0746 : chunk0745.count = 512 := rfl

def tree0744_0746 : PackedTree := .join chunk0744 chunk0745

theorem size0744_0746 : tree0744_0746.count = 1024 := countPair chunk0744 chunk0745 512 512 size0744_0745 size0745_0746

def tree0743_0746 : PackedTree := .join chunk0743 tree0744_0746

theorem size0743_0746 : tree0743_0746.count = 1536 := countPair chunk0743 tree0744_0746 512 1024 size0743_0744 size0744_0746

def tree0741_0746 : PackedTree := .join tree0741_0743 tree0743_0746

theorem size0741_0746 : tree0741_0746.count = 2560 := countPair tree0741_0743 tree0743_0746 1024 1536 size0741_0743 size0743_0746

theorem size0746_0747 : chunk0746.count = 512 := rfl

theorem size0747_0748 : chunk0747.count = 512 := rfl

theorem size0748_0749 : chunk0748.count = 512 := rfl

def tree0747_0749 : PackedTree := .join chunk0747 chunk0748

theorem size0747_0749 : tree0747_0749.count = 1024 := countPair chunk0747 chunk0748 512 512 size0747_0748 size0748_0749

def tree0746_0749 : PackedTree := .join chunk0746 tree0747_0749

theorem size0746_0749 : tree0746_0749.count = 1536 := countPair chunk0746 tree0747_0749 512 1024 size0746_0747 size0747_0749

theorem size0749_0750 : chunk0749.count = 512 := rfl

theorem size0750_0751 : chunk0750.count = 512 := rfl

theorem size0751_0752 : chunk0751.count = 512 := rfl

def tree0750_0752 : PackedTree := .join chunk0750 chunk0751

theorem size0750_0752 : tree0750_0752.count = 1024 := countPair chunk0750 chunk0751 512 512 size0750_0751 size0751_0752

def tree0749_0752 : PackedTree := .join chunk0749 tree0750_0752

theorem size0749_0752 : tree0749_0752.count = 1536 := countPair chunk0749 tree0750_0752 512 1024 size0749_0750 size0750_0752

def tree0746_0752 : PackedTree := .join tree0746_0749 tree0749_0752

theorem size0746_0752 : tree0746_0752.count = 3072 := countPair tree0746_0749 tree0749_0752 1536 1536 size0746_0749 size0749_0752

def tree0741_0752 : PackedTree := .join tree0741_0746 tree0746_0752

theorem size0741_0752 : tree0741_0752.count = 5632 := countPair tree0741_0746 tree0746_0752 2560 3072 size0741_0746 size0746_0752

def tree0730_0752 : PackedTree := .join tree0730_0741 tree0741_0752

theorem size0730_0752 : tree0730_0752.count = 11264 := countPair tree0730_0741 tree0741_0752 5632 5632 size0730_0741 size0741_0752

def tree0709_0752 : PackedTree := .join tree0709_0730 tree0730_0752

theorem size0709_0752 : tree0709_0752.count = 22016 := countPair tree0709_0730 tree0730_0752 10752 11264 size0709_0730 size0730_0752

theorem size0752_0753 : chunk0752.count = 512 := rfl

theorem size0753_0754 : chunk0753.count = 512 := rfl

def tree0752_0754 : PackedTree := .join chunk0752 chunk0753

theorem size0752_0754 : tree0752_0754.count = 1024 := countPair chunk0752 chunk0753 512 512 size0752_0753 size0753_0754

theorem size0754_0755 : chunk0754.count = 512 := rfl

theorem size0755_0756 : chunk0755.count = 512 := rfl

theorem size0756_0757 : chunk0756.count = 512 := rfl

def tree0755_0757 : PackedTree := .join chunk0755 chunk0756

theorem size0755_0757 : tree0755_0757.count = 1024 := countPair chunk0755 chunk0756 512 512 size0755_0756 size0756_0757

def tree0754_0757 : PackedTree := .join chunk0754 tree0755_0757

theorem size0754_0757 : tree0754_0757.count = 1536 := countPair chunk0754 tree0755_0757 512 1024 size0754_0755 size0755_0757

def tree0752_0757 : PackedTree := .join tree0752_0754 tree0754_0757

theorem size0752_0757 : tree0752_0757.count = 2560 := countPair tree0752_0754 tree0754_0757 1024 1536 size0752_0754 size0754_0757

theorem size0757_0758 : chunk0757.count = 512 := rfl

theorem size0758_0759 : chunk0758.count = 512 := rfl

def tree0757_0759 : PackedTree := .join chunk0757 chunk0758

theorem size0757_0759 : tree0757_0759.count = 1024 := countPair chunk0757 chunk0758 512 512 size0757_0758 size0758_0759

theorem size0759_0760 : chunk0759.count = 512 := rfl

theorem size0760_0761 : chunk0760.count = 512 := rfl

theorem size0761_0762 : chunk0761.count = 512 := rfl

def tree0760_0762 : PackedTree := .join chunk0760 chunk0761

theorem size0760_0762 : tree0760_0762.count = 1024 := countPair chunk0760 chunk0761 512 512 size0760_0761 size0761_0762

def tree0759_0762 : PackedTree := .join chunk0759 tree0760_0762

theorem size0759_0762 : tree0759_0762.count = 1536 := countPair chunk0759 tree0760_0762 512 1024 size0759_0760 size0760_0762

def tree0757_0762 : PackedTree := .join tree0757_0759 tree0759_0762

theorem size0757_0762 : tree0757_0762.count = 2560 := countPair tree0757_0759 tree0759_0762 1024 1536 size0757_0759 size0759_0762

def tree0752_0762 : PackedTree := .join tree0752_0757 tree0757_0762

theorem size0752_0762 : tree0752_0762.count = 5120 := countPair tree0752_0757 tree0757_0762 2560 2560 size0752_0757 size0757_0762

theorem size0762_0763 : chunk0762.count = 512 := rfl

theorem size0763_0764 : chunk0763.count = 512 := rfl

def tree0762_0764 : PackedTree := .join chunk0762 chunk0763

theorem size0762_0764 : tree0762_0764.count = 1024 := countPair chunk0762 chunk0763 512 512 size0762_0763 size0763_0764

theorem size0764_0765 : chunk0764.count = 512 := rfl

theorem size0765_0766 : chunk0765.count = 512 := rfl

theorem size0766_0767 : chunk0766.count = 512 := rfl

def tree0765_0767 : PackedTree := .join chunk0765 chunk0766

theorem size0765_0767 : tree0765_0767.count = 1024 := countPair chunk0765 chunk0766 512 512 size0765_0766 size0766_0767

def tree0764_0767 : PackedTree := .join chunk0764 tree0765_0767

theorem size0764_0767 : tree0764_0767.count = 1536 := countPair chunk0764 tree0765_0767 512 1024 size0764_0765 size0765_0767

def tree0762_0767 : PackedTree := .join tree0762_0764 tree0764_0767

theorem size0762_0767 : tree0762_0767.count = 2560 := countPair tree0762_0764 tree0764_0767 1024 1536 size0762_0764 size0764_0767

theorem size0767_0768 : chunk0767.count = 512 := rfl

theorem size0768_0769 : chunk0768.count = 512 := rfl

theorem size0769_0770 : chunk0769.count = 512 := rfl

def tree0768_0770 : PackedTree := .join chunk0768 chunk0769

theorem size0768_0770 : tree0768_0770.count = 1024 := countPair chunk0768 chunk0769 512 512 size0768_0769 size0769_0770

def tree0767_0770 : PackedTree := .join chunk0767 tree0768_0770

theorem size0767_0770 : tree0767_0770.count = 1536 := countPair chunk0767 tree0768_0770 512 1024 size0767_0768 size0768_0770

theorem size0770_0771 : chunk0770.count = 512 := rfl

theorem size0771_0772 : chunk0771.count = 512 := rfl

theorem size0772_0773 : chunk0772.count = 512 := rfl

def tree0771_0773 : PackedTree := .join chunk0771 chunk0772

theorem size0771_0773 : tree0771_0773.count = 1024 := countPair chunk0771 chunk0772 512 512 size0771_0772 size0772_0773

def tree0770_0773 : PackedTree := .join chunk0770 tree0771_0773

theorem size0770_0773 : tree0770_0773.count = 1536 := countPair chunk0770 tree0771_0773 512 1024 size0770_0771 size0771_0773

def tree0767_0773 : PackedTree := .join tree0767_0770 tree0770_0773

theorem size0767_0773 : tree0767_0773.count = 3072 := countPair tree0767_0770 tree0770_0773 1536 1536 size0767_0770 size0770_0773

def tree0762_0773 : PackedTree := .join tree0762_0767 tree0767_0773

theorem size0762_0773 : tree0762_0773.count = 5632 := countPair tree0762_0767 tree0767_0773 2560 3072 size0762_0767 size0767_0773

def tree0752_0773 : PackedTree := .join tree0752_0762 tree0762_0773

theorem size0752_0773 : tree0752_0773.count = 10752 := countPair tree0752_0762 tree0762_0773 5120 5632 size0752_0762 size0762_0773

theorem size0773_0774 : chunk0773.count = 512 := rfl

theorem size0774_0775 : chunk0774.count = 512 := rfl

def tree0773_0775 : PackedTree := .join chunk0773 chunk0774

theorem size0773_0775 : tree0773_0775.count = 1024 := countPair chunk0773 chunk0774 512 512 size0773_0774 size0774_0775

theorem size0775_0776 : chunk0775.count = 512 := rfl

theorem size0776_0777 : chunk0776.count = 512 := rfl

theorem size0777_0778 : chunk0777.count = 512 := rfl

def tree0776_0778 : PackedTree := .join chunk0776 chunk0777

theorem size0776_0778 : tree0776_0778.count = 1024 := countPair chunk0776 chunk0777 512 512 size0776_0777 size0777_0778

def tree0775_0778 : PackedTree := .join chunk0775 tree0776_0778

theorem size0775_0778 : tree0775_0778.count = 1536 := countPair chunk0775 tree0776_0778 512 1024 size0775_0776 size0776_0778

def tree0773_0778 : PackedTree := .join tree0773_0775 tree0775_0778

theorem size0773_0778 : tree0773_0778.count = 2560 := countPair tree0773_0775 tree0775_0778 1024 1536 size0773_0775 size0775_0778

theorem size0778_0779 : chunk0778.count = 512 := rfl

theorem size0779_0780 : chunk0779.count = 512 := rfl

theorem size0780_0781 : chunk0780.count = 512 := rfl

def tree0779_0781 : PackedTree := .join chunk0779 chunk0780

theorem size0779_0781 : tree0779_0781.count = 1024 := countPair chunk0779 chunk0780 512 512 size0779_0780 size0780_0781

def tree0778_0781 : PackedTree := .join chunk0778 tree0779_0781

theorem size0778_0781 : tree0778_0781.count = 1536 := countPair chunk0778 tree0779_0781 512 1024 size0778_0779 size0779_0781

theorem size0781_0782 : chunk0781.count = 512 := rfl

theorem size0782_0783 : chunk0782.count = 512 := rfl

theorem size0783_0784 : chunk0783.count = 512 := rfl

def tree0782_0784 : PackedTree := .join chunk0782 chunk0783

theorem size0782_0784 : tree0782_0784.count = 1024 := countPair chunk0782 chunk0783 512 512 size0782_0783 size0783_0784

def tree0781_0784 : PackedTree := .join chunk0781 tree0782_0784

theorem size0781_0784 : tree0781_0784.count = 1536 := countPair chunk0781 tree0782_0784 512 1024 size0781_0782 size0782_0784

def tree0778_0784 : PackedTree := .join tree0778_0781 tree0781_0784

theorem size0778_0784 : tree0778_0784.count = 3072 := countPair tree0778_0781 tree0781_0784 1536 1536 size0778_0781 size0781_0784

def tree0773_0784 : PackedTree := .join tree0773_0778 tree0778_0784

theorem size0773_0784 : tree0773_0784.count = 5632 := countPair tree0773_0778 tree0778_0784 2560 3072 size0773_0778 size0778_0784

theorem size0784_0785 : chunk0784.count = 512 := rfl

theorem size0785_0786 : chunk0785.count = 512 := rfl

def tree0784_0786 : PackedTree := .join chunk0784 chunk0785

theorem size0784_0786 : tree0784_0786.count = 1024 := countPair chunk0784 chunk0785 512 512 size0784_0785 size0785_0786

theorem size0786_0787 : chunk0786.count = 512 := rfl

theorem size0787_0788 : chunk0787.count = 512 := rfl

theorem size0788_0789 : chunk0788.count = 512 := rfl

def tree0787_0789 : PackedTree := .join chunk0787 chunk0788

theorem size0787_0789 : tree0787_0789.count = 1024 := countPair chunk0787 chunk0788 512 512 size0787_0788 size0788_0789

def tree0786_0789 : PackedTree := .join chunk0786 tree0787_0789

theorem size0786_0789 : tree0786_0789.count = 1536 := countPair chunk0786 tree0787_0789 512 1024 size0786_0787 size0787_0789

def tree0784_0789 : PackedTree := .join tree0784_0786 tree0786_0789

theorem size0784_0789 : tree0784_0789.count = 2560 := countPair tree0784_0786 tree0786_0789 1024 1536 size0784_0786 size0786_0789

theorem size0789_0790 : chunk0789.count = 512 := rfl

theorem size0790_0791 : chunk0790.count = 512 := rfl

theorem size0791_0792 : chunk0791.count = 512 := rfl

def tree0790_0792 : PackedTree := .join chunk0790 chunk0791

theorem size0790_0792 : tree0790_0792.count = 1024 := countPair chunk0790 chunk0791 512 512 size0790_0791 size0791_0792

def tree0789_0792 : PackedTree := .join chunk0789 tree0790_0792

theorem size0789_0792 : tree0789_0792.count = 1536 := countPair chunk0789 tree0790_0792 512 1024 size0789_0790 size0790_0792

theorem size0792_0793 : chunk0792.count = 512 := rfl

theorem size0793_0794 : chunk0793.count = 512 := rfl

theorem size0794_0795 : chunk0794.count = 512 := rfl

def tree0793_0795 : PackedTree := .join chunk0793 chunk0794

theorem size0793_0795 : tree0793_0795.count = 1024 := countPair chunk0793 chunk0794 512 512 size0793_0794 size0794_0795

def tree0792_0795 : PackedTree := .join chunk0792 tree0793_0795

theorem size0792_0795 : tree0792_0795.count = 1536 := countPair chunk0792 tree0793_0795 512 1024 size0792_0793 size0793_0795

def tree0789_0795 : PackedTree := .join tree0789_0792 tree0792_0795

theorem size0789_0795 : tree0789_0795.count = 3072 := countPair tree0789_0792 tree0792_0795 1536 1536 size0789_0792 size0792_0795

def tree0784_0795 : PackedTree := .join tree0784_0789 tree0789_0795

theorem size0784_0795 : tree0784_0795.count = 5632 := countPair tree0784_0789 tree0789_0795 2560 3072 size0784_0789 size0789_0795

def tree0773_0795 : PackedTree := .join tree0773_0784 tree0784_0795

theorem size0773_0795 : tree0773_0795.count = 11264 := countPair tree0773_0784 tree0784_0795 5632 5632 size0773_0784 size0784_0795

def tree0752_0795 : PackedTree := .join tree0752_0773 tree0773_0795

theorem size0752_0795 : tree0752_0795.count = 22016 := countPair tree0752_0773 tree0773_0795 10752 11264 size0752_0773 size0773_0795

def tree0709_0795 : PackedTree := .join tree0709_0752 tree0752_0795

theorem size0709_0795 : tree0709_0795.count = 44032 := countPair tree0709_0752 tree0752_0795 22016 22016 size0709_0752 size0752_0795

theorem size0795_0796 : chunk0795.count = 512 := rfl

theorem size0796_0797 : chunk0796.count = 512 := rfl

def tree0795_0797 : PackedTree := .join chunk0795 chunk0796

theorem size0795_0797 : tree0795_0797.count = 1024 := countPair chunk0795 chunk0796 512 512 size0795_0796 size0796_0797

theorem size0797_0798 : chunk0797.count = 512 := rfl

theorem size0798_0799 : chunk0798.count = 512 := rfl

theorem size0799_0800 : chunk0799.count = 512 := rfl

def tree0798_0800 : PackedTree := .join chunk0798 chunk0799

theorem size0798_0800 : tree0798_0800.count = 1024 := countPair chunk0798 chunk0799 512 512 size0798_0799 size0799_0800

def tree0797_0800 : PackedTree := .join chunk0797 tree0798_0800

theorem size0797_0800 : tree0797_0800.count = 1536 := countPair chunk0797 tree0798_0800 512 1024 size0797_0798 size0798_0800

def tree0795_0800 : PackedTree := .join tree0795_0797 tree0797_0800

theorem size0795_0800 : tree0795_0800.count = 2560 := countPair tree0795_0797 tree0797_0800 1024 1536 size0795_0797 size0797_0800

theorem size0800_0801 : chunk0800.count = 512 := rfl

theorem size0801_0802 : chunk0801.count = 512 := rfl

def tree0800_0802 : PackedTree := .join chunk0800 chunk0801

theorem size0800_0802 : tree0800_0802.count = 1024 := countPair chunk0800 chunk0801 512 512 size0800_0801 size0801_0802

theorem size0802_0803 : chunk0802.count = 512 := rfl

theorem size0803_0804 : chunk0803.count = 512 := rfl

theorem size0804_0805 : chunk0804.count = 512 := rfl

def tree0803_0805 : PackedTree := .join chunk0803 chunk0804

theorem size0803_0805 : tree0803_0805.count = 1024 := countPair chunk0803 chunk0804 512 512 size0803_0804 size0804_0805

def tree0802_0805 : PackedTree := .join chunk0802 tree0803_0805

theorem size0802_0805 : tree0802_0805.count = 1536 := countPair chunk0802 tree0803_0805 512 1024 size0802_0803 size0803_0805

def tree0800_0805 : PackedTree := .join tree0800_0802 tree0802_0805

theorem size0800_0805 : tree0800_0805.count = 2560 := countPair tree0800_0802 tree0802_0805 1024 1536 size0800_0802 size0802_0805

def tree0795_0805 : PackedTree := .join tree0795_0800 tree0800_0805

theorem size0795_0805 : tree0795_0805.count = 5120 := countPair tree0795_0800 tree0800_0805 2560 2560 size0795_0800 size0800_0805

theorem size0805_0806 : chunk0805.count = 512 := rfl

theorem size0806_0807 : chunk0806.count = 512 := rfl

def tree0805_0807 : PackedTree := .join chunk0805 chunk0806

theorem size0805_0807 : tree0805_0807.count = 1024 := countPair chunk0805 chunk0806 512 512 size0805_0806 size0806_0807

theorem size0807_0808 : chunk0807.count = 512 := rfl

theorem size0808_0809 : chunk0808.count = 512 := rfl

theorem size0809_0810 : chunk0809.count = 512 := rfl

def tree0808_0810 : PackedTree := .join chunk0808 chunk0809

theorem size0808_0810 : tree0808_0810.count = 1024 := countPair chunk0808 chunk0809 512 512 size0808_0809 size0809_0810

def tree0807_0810 : PackedTree := .join chunk0807 tree0808_0810

theorem size0807_0810 : tree0807_0810.count = 1536 := countPair chunk0807 tree0808_0810 512 1024 size0807_0808 size0808_0810

def tree0805_0810 : PackedTree := .join tree0805_0807 tree0807_0810

theorem size0805_0810 : tree0805_0810.count = 2560 := countPair tree0805_0807 tree0807_0810 1024 1536 size0805_0807 size0807_0810

theorem size0810_0811 : chunk0810.count = 512 := rfl

theorem size0811_0812 : chunk0811.count = 512 := rfl

theorem size0812_0813 : chunk0812.count = 512 := rfl

def tree0811_0813 : PackedTree := .join chunk0811 chunk0812

theorem size0811_0813 : tree0811_0813.count = 1024 := countPair chunk0811 chunk0812 512 512 size0811_0812 size0812_0813

def tree0810_0813 : PackedTree := .join chunk0810 tree0811_0813

theorem size0810_0813 : tree0810_0813.count = 1536 := countPair chunk0810 tree0811_0813 512 1024 size0810_0811 size0811_0813

theorem size0813_0814 : chunk0813.count = 512 := rfl

theorem size0814_0815 : chunk0814.count = 512 := rfl

theorem size0815_0816 : chunk0815.count = 512 := rfl

def tree0814_0816 : PackedTree := .join chunk0814 chunk0815

theorem size0814_0816 : tree0814_0816.count = 1024 := countPair chunk0814 chunk0815 512 512 size0814_0815 size0815_0816

def tree0813_0816 : PackedTree := .join chunk0813 tree0814_0816

theorem size0813_0816 : tree0813_0816.count = 1536 := countPair chunk0813 tree0814_0816 512 1024 size0813_0814 size0814_0816

def tree0810_0816 : PackedTree := .join tree0810_0813 tree0813_0816

theorem size0810_0816 : tree0810_0816.count = 3072 := countPair tree0810_0813 tree0813_0816 1536 1536 size0810_0813 size0813_0816

def tree0805_0816 : PackedTree := .join tree0805_0810 tree0810_0816

theorem size0805_0816 : tree0805_0816.count = 5632 := countPair tree0805_0810 tree0810_0816 2560 3072 size0805_0810 size0810_0816

def tree0795_0816 : PackedTree := .join tree0795_0805 tree0805_0816

theorem size0795_0816 : tree0795_0816.count = 10752 := countPair tree0795_0805 tree0805_0816 5120 5632 size0795_0805 size0805_0816

theorem size0816_0817 : chunk0816.count = 512 := rfl

theorem size0817_0818 : chunk0817.count = 512 := rfl

def tree0816_0818 : PackedTree := .join chunk0816 chunk0817

theorem size0816_0818 : tree0816_0818.count = 1024 := countPair chunk0816 chunk0817 512 512 size0816_0817 size0817_0818

theorem size0818_0819 : chunk0818.count = 512 := rfl

theorem size0819_0820 : chunk0819.count = 512 := rfl

theorem size0820_0821 : chunk0820.count = 512 := rfl

def tree0819_0821 : PackedTree := .join chunk0819 chunk0820

theorem size0819_0821 : tree0819_0821.count = 1024 := countPair chunk0819 chunk0820 512 512 size0819_0820 size0820_0821

def tree0818_0821 : PackedTree := .join chunk0818 tree0819_0821

theorem size0818_0821 : tree0818_0821.count = 1536 := countPair chunk0818 tree0819_0821 512 1024 size0818_0819 size0819_0821

def tree0816_0821 : PackedTree := .join tree0816_0818 tree0818_0821

theorem size0816_0821 : tree0816_0821.count = 2560 := countPair tree0816_0818 tree0818_0821 1024 1536 size0816_0818 size0818_0821

theorem size0821_0822 : chunk0821.count = 512 := rfl

theorem size0822_0823 : chunk0822.count = 512 := rfl

theorem size0823_0824 : chunk0823.count = 512 := rfl

def tree0822_0824 : PackedTree := .join chunk0822 chunk0823

theorem size0822_0824 : tree0822_0824.count = 1024 := countPair chunk0822 chunk0823 512 512 size0822_0823 size0823_0824

def tree0821_0824 : PackedTree := .join chunk0821 tree0822_0824

theorem size0821_0824 : tree0821_0824.count = 1536 := countPair chunk0821 tree0822_0824 512 1024 size0821_0822 size0822_0824

theorem size0824_0825 : chunk0824.count = 512 := rfl

theorem size0825_0826 : chunk0825.count = 512 := rfl

theorem size0826_0827 : chunk0826.count = 512 := rfl

def tree0825_0827 : PackedTree := .join chunk0825 chunk0826

theorem size0825_0827 : tree0825_0827.count = 1024 := countPair chunk0825 chunk0826 512 512 size0825_0826 size0826_0827

def tree0824_0827 : PackedTree := .join chunk0824 tree0825_0827

theorem size0824_0827 : tree0824_0827.count = 1536 := countPair chunk0824 tree0825_0827 512 1024 size0824_0825 size0825_0827

def tree0821_0827 : PackedTree := .join tree0821_0824 tree0824_0827

theorem size0821_0827 : tree0821_0827.count = 3072 := countPair tree0821_0824 tree0824_0827 1536 1536 size0821_0824 size0824_0827

def tree0816_0827 : PackedTree := .join tree0816_0821 tree0821_0827

theorem size0816_0827 : tree0816_0827.count = 5632 := countPair tree0816_0821 tree0821_0827 2560 3072 size0816_0821 size0821_0827

theorem size0827_0828 : chunk0827.count = 512 := rfl

theorem size0828_0829 : chunk0828.count = 512 := rfl

def tree0827_0829 : PackedTree := .join chunk0827 chunk0828

theorem size0827_0829 : tree0827_0829.count = 1024 := countPair chunk0827 chunk0828 512 512 size0827_0828 size0828_0829

theorem size0829_0830 : chunk0829.count = 512 := rfl

theorem size0830_0831 : chunk0830.count = 512 := rfl

theorem size0831_0832 : chunk0831.count = 512 := rfl

def tree0830_0832 : PackedTree := .join chunk0830 chunk0831

theorem size0830_0832 : tree0830_0832.count = 1024 := countPair chunk0830 chunk0831 512 512 size0830_0831 size0831_0832

def tree0829_0832 : PackedTree := .join chunk0829 tree0830_0832

theorem size0829_0832 : tree0829_0832.count = 1536 := countPair chunk0829 tree0830_0832 512 1024 size0829_0830 size0830_0832

def tree0827_0832 : PackedTree := .join tree0827_0829 tree0829_0832

theorem size0827_0832 : tree0827_0832.count = 2560 := countPair tree0827_0829 tree0829_0832 1024 1536 size0827_0829 size0829_0832

theorem size0832_0833 : chunk0832.count = 512 := rfl

theorem size0833_0834 : chunk0833.count = 512 := rfl

theorem size0834_0835 : chunk0834.count = 512 := rfl

def tree0833_0835 : PackedTree := .join chunk0833 chunk0834

theorem size0833_0835 : tree0833_0835.count = 1024 := countPair chunk0833 chunk0834 512 512 size0833_0834 size0834_0835

def tree0832_0835 : PackedTree := .join chunk0832 tree0833_0835

theorem size0832_0835 : tree0832_0835.count = 1536 := countPair chunk0832 tree0833_0835 512 1024 size0832_0833 size0833_0835

theorem size0835_0836 : chunk0835.count = 512 := rfl

theorem size0836_0837 : chunk0836.count = 512 := rfl

theorem size0837_0838 : chunk0837.count = 512 := rfl

def tree0836_0838 : PackedTree := .join chunk0836 chunk0837

theorem size0836_0838 : tree0836_0838.count = 1024 := countPair chunk0836 chunk0837 512 512 size0836_0837 size0837_0838

def tree0835_0838 : PackedTree := .join chunk0835 tree0836_0838

theorem size0835_0838 : tree0835_0838.count = 1536 := countPair chunk0835 tree0836_0838 512 1024 size0835_0836 size0836_0838

def tree0832_0838 : PackedTree := .join tree0832_0835 tree0835_0838

theorem size0832_0838 : tree0832_0838.count = 3072 := countPair tree0832_0835 tree0835_0838 1536 1536 size0832_0835 size0835_0838

def tree0827_0838 : PackedTree := .join tree0827_0832 tree0832_0838

theorem size0827_0838 : tree0827_0838.count = 5632 := countPair tree0827_0832 tree0832_0838 2560 3072 size0827_0832 size0832_0838

def tree0816_0838 : PackedTree := .join tree0816_0827 tree0827_0838

theorem size0816_0838 : tree0816_0838.count = 11264 := countPair tree0816_0827 tree0827_0838 5632 5632 size0816_0827 size0827_0838

def tree0795_0838 : PackedTree := .join tree0795_0816 tree0816_0838

theorem size0795_0838 : tree0795_0838.count = 22016 := countPair tree0795_0816 tree0816_0838 10752 11264 size0795_0816 size0816_0838

theorem size0838_0839 : chunk0838.count = 512 := rfl

theorem size0839_0840 : chunk0839.count = 512 := rfl

def tree0838_0840 : PackedTree := .join chunk0838 chunk0839

theorem size0838_0840 : tree0838_0840.count = 1024 := countPair chunk0838 chunk0839 512 512 size0838_0839 size0839_0840

theorem size0840_0841 : chunk0840.count = 512 := rfl

theorem size0841_0842 : chunk0841.count = 512 := rfl

theorem size0842_0843 : chunk0842.count = 512 := rfl

def tree0841_0843 : PackedTree := .join chunk0841 chunk0842

theorem size0841_0843 : tree0841_0843.count = 1024 := countPair chunk0841 chunk0842 512 512 size0841_0842 size0842_0843

def tree0840_0843 : PackedTree := .join chunk0840 tree0841_0843

theorem size0840_0843 : tree0840_0843.count = 1536 := countPair chunk0840 tree0841_0843 512 1024 size0840_0841 size0841_0843

def tree0838_0843 : PackedTree := .join tree0838_0840 tree0840_0843

theorem size0838_0843 : tree0838_0843.count = 2560 := countPair tree0838_0840 tree0840_0843 1024 1536 size0838_0840 size0840_0843

theorem size0843_0844 : chunk0843.count = 512 := rfl

theorem size0844_0845 : chunk0844.count = 512 := rfl

theorem size0845_0846 : chunk0845.count = 512 := rfl

def tree0844_0846 : PackedTree := .join chunk0844 chunk0845

theorem size0844_0846 : tree0844_0846.count = 1024 := countPair chunk0844 chunk0845 512 512 size0844_0845 size0845_0846

def tree0843_0846 : PackedTree := .join chunk0843 tree0844_0846

theorem size0843_0846 : tree0843_0846.count = 1536 := countPair chunk0843 tree0844_0846 512 1024 size0843_0844 size0844_0846

theorem size0846_0847 : chunk0846.count = 512 := rfl

theorem size0847_0848 : chunk0847.count = 512 := rfl

theorem size0848_0849 : chunk0848.count = 512 := rfl

def tree0847_0849 : PackedTree := .join chunk0847 chunk0848

theorem size0847_0849 : tree0847_0849.count = 1024 := countPair chunk0847 chunk0848 512 512 size0847_0848 size0848_0849

def tree0846_0849 : PackedTree := .join chunk0846 tree0847_0849

theorem size0846_0849 : tree0846_0849.count = 1536 := countPair chunk0846 tree0847_0849 512 1024 size0846_0847 size0847_0849

def tree0843_0849 : PackedTree := .join tree0843_0846 tree0846_0849

theorem size0843_0849 : tree0843_0849.count = 3072 := countPair tree0843_0846 tree0846_0849 1536 1536 size0843_0846 size0846_0849

def tree0838_0849 : PackedTree := .join tree0838_0843 tree0843_0849

theorem size0838_0849 : tree0838_0849.count = 5632 := countPair tree0838_0843 tree0843_0849 2560 3072 size0838_0843 size0843_0849

theorem size0849_0850 : chunk0849.count = 512 := rfl

theorem size0850_0851 : chunk0850.count = 512 := rfl

def tree0849_0851 : PackedTree := .join chunk0849 chunk0850

theorem size0849_0851 : tree0849_0851.count = 1024 := countPair chunk0849 chunk0850 512 512 size0849_0850 size0850_0851

theorem size0851_0852 : chunk0851.count = 512 := rfl

theorem size0852_0853 : chunk0852.count = 512 := rfl

theorem size0853_0854 : chunk0853.count = 512 := rfl

def tree0852_0854 : PackedTree := .join chunk0852 chunk0853

theorem size0852_0854 : tree0852_0854.count = 1024 := countPair chunk0852 chunk0853 512 512 size0852_0853 size0853_0854

def tree0851_0854 : PackedTree := .join chunk0851 tree0852_0854

theorem size0851_0854 : tree0851_0854.count = 1536 := countPair chunk0851 tree0852_0854 512 1024 size0851_0852 size0852_0854

def tree0849_0854 : PackedTree := .join tree0849_0851 tree0851_0854

theorem size0849_0854 : tree0849_0854.count = 2560 := countPair tree0849_0851 tree0851_0854 1024 1536 size0849_0851 size0851_0854

theorem size0854_0855 : chunk0854.count = 512 := rfl

theorem size0855_0856 : chunk0855.count = 512 := rfl

theorem size0856_0857 : chunk0856.count = 512 := rfl

def tree0855_0857 : PackedTree := .join chunk0855 chunk0856

theorem size0855_0857 : tree0855_0857.count = 1024 := countPair chunk0855 chunk0856 512 512 size0855_0856 size0856_0857

def tree0854_0857 : PackedTree := .join chunk0854 tree0855_0857

theorem size0854_0857 : tree0854_0857.count = 1536 := countPair chunk0854 tree0855_0857 512 1024 size0854_0855 size0855_0857

theorem size0857_0858 : chunk0857.count = 512 := rfl

theorem size0858_0859 : chunk0858.count = 512 := rfl

theorem size0859_0860 : chunk0859.count = 512 := rfl

def tree0858_0860 : PackedTree := .join chunk0858 chunk0859

theorem size0858_0860 : tree0858_0860.count = 1024 := countPair chunk0858 chunk0859 512 512 size0858_0859 size0859_0860

def tree0857_0860 : PackedTree := .join chunk0857 tree0858_0860

theorem size0857_0860 : tree0857_0860.count = 1536 := countPair chunk0857 tree0858_0860 512 1024 size0857_0858 size0858_0860

def tree0854_0860 : PackedTree := .join tree0854_0857 tree0857_0860

theorem size0854_0860 : tree0854_0860.count = 3072 := countPair tree0854_0857 tree0857_0860 1536 1536 size0854_0857 size0857_0860

def tree0849_0860 : PackedTree := .join tree0849_0854 tree0854_0860

theorem size0849_0860 : tree0849_0860.count = 5632 := countPair tree0849_0854 tree0854_0860 2560 3072 size0849_0854 size0854_0860

def tree0838_0860 : PackedTree := .join tree0838_0849 tree0849_0860

theorem size0838_0860 : tree0838_0860.count = 11264 := countPair tree0838_0849 tree0849_0860 5632 5632 size0838_0849 size0849_0860

theorem size0860_0861 : chunk0860.count = 512 := rfl

theorem size0861_0862 : chunk0861.count = 512 := rfl

def tree0860_0862 : PackedTree := .join chunk0860 chunk0861

theorem size0860_0862 : tree0860_0862.count = 1024 := countPair chunk0860 chunk0861 512 512 size0860_0861 size0861_0862

theorem size0862_0863 : chunk0862.count = 512 := rfl

theorem size0863_0864 : chunk0863.count = 512 := rfl

theorem size0864_0865 : chunk0864.count = 512 := rfl

def tree0863_0865 : PackedTree := .join chunk0863 chunk0864

theorem size0863_0865 : tree0863_0865.count = 1024 := countPair chunk0863 chunk0864 512 512 size0863_0864 size0864_0865

def tree0862_0865 : PackedTree := .join chunk0862 tree0863_0865

theorem size0862_0865 : tree0862_0865.count = 1536 := countPair chunk0862 tree0863_0865 512 1024 size0862_0863 size0863_0865

def tree0860_0865 : PackedTree := .join tree0860_0862 tree0862_0865

theorem size0860_0865 : tree0860_0865.count = 2560 := countPair tree0860_0862 tree0862_0865 1024 1536 size0860_0862 size0862_0865

theorem size0865_0866 : chunk0865.count = 512 := rfl

theorem size0866_0867 : chunk0866.count = 512 := rfl

theorem size0867_0868 : chunk0867.count = 512 := rfl

def tree0866_0868 : PackedTree := .join chunk0866 chunk0867

theorem size0866_0868 : tree0866_0868.count = 1024 := countPair chunk0866 chunk0867 512 512 size0866_0867 size0867_0868

def tree0865_0868 : PackedTree := .join chunk0865 tree0866_0868

theorem size0865_0868 : tree0865_0868.count = 1536 := countPair chunk0865 tree0866_0868 512 1024 size0865_0866 size0866_0868

theorem size0868_0869 : chunk0868.count = 512 := rfl

theorem size0869_0870 : chunk0869.count = 512 := rfl

theorem size0870_0871 : chunk0870.count = 512 := rfl

def tree0869_0871 : PackedTree := .join chunk0869 chunk0870

theorem size0869_0871 : tree0869_0871.count = 1024 := countPair chunk0869 chunk0870 512 512 size0869_0870 size0870_0871

def tree0868_0871 : PackedTree := .join chunk0868 tree0869_0871

theorem size0868_0871 : tree0868_0871.count = 1536 := countPair chunk0868 tree0869_0871 512 1024 size0868_0869 size0869_0871

def tree0865_0871 : PackedTree := .join tree0865_0868 tree0868_0871

theorem size0865_0871 : tree0865_0871.count = 3072 := countPair tree0865_0868 tree0868_0871 1536 1536 size0865_0868 size0868_0871

def tree0860_0871 : PackedTree := .join tree0860_0865 tree0865_0871

theorem size0860_0871 : tree0860_0871.count = 5632 := countPair tree0860_0865 tree0865_0871 2560 3072 size0860_0865 size0865_0871

theorem size0871_0872 : chunk0871.count = 512 := rfl

theorem size0872_0873 : chunk0872.count = 512 := rfl

def tree0871_0873 : PackedTree := .join chunk0871 chunk0872

theorem size0871_0873 : tree0871_0873.count = 1024 := countPair chunk0871 chunk0872 512 512 size0871_0872 size0872_0873

theorem size0873_0874 : chunk0873.count = 512 := rfl

theorem size0874_0875 : chunk0874.count = 512 := rfl

theorem size0875_0876 : chunk0875.count = 512 := rfl

def tree0874_0876 : PackedTree := .join chunk0874 chunk0875

theorem size0874_0876 : tree0874_0876.count = 1024 := countPair chunk0874 chunk0875 512 512 size0874_0875 size0875_0876

def tree0873_0876 : PackedTree := .join chunk0873 tree0874_0876

theorem size0873_0876 : tree0873_0876.count = 1536 := countPair chunk0873 tree0874_0876 512 1024 size0873_0874 size0874_0876

def tree0871_0876 : PackedTree := .join tree0871_0873 tree0873_0876

theorem size0871_0876 : tree0871_0876.count = 2560 := countPair tree0871_0873 tree0873_0876 1024 1536 size0871_0873 size0873_0876

theorem size0876_0877 : chunk0876.count = 512 := rfl

theorem size0877_0878 : chunk0877.count = 512 := rfl

theorem size0878_0879 : chunk0878.count = 512 := rfl

def tree0877_0879 : PackedTree := .join chunk0877 chunk0878

theorem size0877_0879 : tree0877_0879.count = 1024 := countPair chunk0877 chunk0878 512 512 size0877_0878 size0878_0879

def tree0876_0879 : PackedTree := .join chunk0876 tree0877_0879

theorem size0876_0879 : tree0876_0879.count = 1536 := countPair chunk0876 tree0877_0879 512 1024 size0876_0877 size0877_0879

theorem size0879_0880 : chunk0879.count = 512 := rfl

theorem size0880_0881 : chunk0880.count = 512 := rfl

theorem size0881_0882 : chunk0881.count = 512 := rfl

def tree0880_0882 : PackedTree := .join chunk0880 chunk0881

theorem size0880_0882 : tree0880_0882.count = 1024 := countPair chunk0880 chunk0881 512 512 size0880_0881 size0881_0882

def tree0879_0882 : PackedTree := .join chunk0879 tree0880_0882

theorem size0879_0882 : tree0879_0882.count = 1536 := countPair chunk0879 tree0880_0882 512 1024 size0879_0880 size0880_0882

def tree0876_0882 : PackedTree := .join tree0876_0879 tree0879_0882

theorem size0876_0882 : tree0876_0882.count = 3072 := countPair tree0876_0879 tree0879_0882 1536 1536 size0876_0879 size0879_0882

def tree0871_0882 : PackedTree := .join tree0871_0876 tree0876_0882

theorem size0871_0882 : tree0871_0882.count = 5632 := countPair tree0871_0876 tree0876_0882 2560 3072 size0871_0876 size0876_0882

def tree0860_0882 : PackedTree := .join tree0860_0871 tree0871_0882

theorem size0860_0882 : tree0860_0882.count = 11264 := countPair tree0860_0871 tree0871_0882 5632 5632 size0860_0871 size0871_0882

def tree0838_0882 : PackedTree := .join tree0838_0860 tree0860_0882

theorem size0838_0882 : tree0838_0882.count = 22528 := countPair tree0838_0860 tree0860_0882 11264 11264 size0838_0860 size0860_0882

def tree0795_0882 : PackedTree := .join tree0795_0838 tree0838_0882

theorem size0795_0882 : tree0795_0882.count = 44544 := countPair tree0795_0838 tree0838_0882 22016 22528 size0795_0838 size0838_0882

def tree0709_0882 : PackedTree := .join tree0709_0795 tree0795_0882

theorem size0709_0882 : tree0709_0882.count = 88576 := countPair tree0709_0795 tree0795_0882 44032 44544 size0709_0795 size0795_0882

theorem size0882_0883 : chunk0882.count = 512 := rfl

theorem size0883_0884 : chunk0883.count = 512 := rfl

def tree0882_0884 : PackedTree := .join chunk0882 chunk0883

theorem size0882_0884 : tree0882_0884.count = 1024 := countPair chunk0882 chunk0883 512 512 size0882_0883 size0883_0884

theorem size0884_0885 : chunk0884.count = 512 := rfl

theorem size0885_0886 : chunk0885.count = 512 := rfl

theorem size0886_0887 : chunk0886.count = 512 := rfl

def tree0885_0887 : PackedTree := .join chunk0885 chunk0886

theorem size0885_0887 : tree0885_0887.count = 1024 := countPair chunk0885 chunk0886 512 512 size0885_0886 size0886_0887

def tree0884_0887 : PackedTree := .join chunk0884 tree0885_0887

theorem size0884_0887 : tree0884_0887.count = 1536 := countPair chunk0884 tree0885_0887 512 1024 size0884_0885 size0885_0887

def tree0882_0887 : PackedTree := .join tree0882_0884 tree0884_0887

theorem size0882_0887 : tree0882_0887.count = 2560 := countPair tree0882_0884 tree0884_0887 1024 1536 size0882_0884 size0884_0887

theorem size0887_0888 : chunk0887.count = 512 := rfl

theorem size0888_0889 : chunk0888.count = 512 := rfl

def tree0887_0889 : PackedTree := .join chunk0887 chunk0888

theorem size0887_0889 : tree0887_0889.count = 1024 := countPair chunk0887 chunk0888 512 512 size0887_0888 size0888_0889

theorem size0889_0890 : chunk0889.count = 512 := rfl

theorem size0890_0891 : chunk0890.count = 512 := rfl

theorem size0891_0892 : chunk0891.count = 512 := rfl

def tree0890_0892 : PackedTree := .join chunk0890 chunk0891

theorem size0890_0892 : tree0890_0892.count = 1024 := countPair chunk0890 chunk0891 512 512 size0890_0891 size0891_0892

def tree0889_0892 : PackedTree := .join chunk0889 tree0890_0892

theorem size0889_0892 : tree0889_0892.count = 1536 := countPair chunk0889 tree0890_0892 512 1024 size0889_0890 size0890_0892

def tree0887_0892 : PackedTree := .join tree0887_0889 tree0889_0892

theorem size0887_0892 : tree0887_0892.count = 2560 := countPair tree0887_0889 tree0889_0892 1024 1536 size0887_0889 size0889_0892

def tree0882_0892 : PackedTree := .join tree0882_0887 tree0887_0892

theorem size0882_0892 : tree0882_0892.count = 5120 := countPair tree0882_0887 tree0887_0892 2560 2560 size0882_0887 size0887_0892

theorem size0892_0893 : chunk0892.count = 512 := rfl

theorem size0893_0894 : chunk0893.count = 512 := rfl

def tree0892_0894 : PackedTree := .join chunk0892 chunk0893

theorem size0892_0894 : tree0892_0894.count = 1024 := countPair chunk0892 chunk0893 512 512 size0892_0893 size0893_0894

theorem size0894_0895 : chunk0894.count = 512 := rfl

theorem size0895_0896 : chunk0895.count = 512 := rfl

theorem size0896_0897 : chunk0896.count = 512 := rfl

def tree0895_0897 : PackedTree := .join chunk0895 chunk0896

theorem size0895_0897 : tree0895_0897.count = 1024 := countPair chunk0895 chunk0896 512 512 size0895_0896 size0896_0897

def tree0894_0897 : PackedTree := .join chunk0894 tree0895_0897

theorem size0894_0897 : tree0894_0897.count = 1536 := countPair chunk0894 tree0895_0897 512 1024 size0894_0895 size0895_0897

def tree0892_0897 : PackedTree := .join tree0892_0894 tree0894_0897

theorem size0892_0897 : tree0892_0897.count = 2560 := countPair tree0892_0894 tree0894_0897 1024 1536 size0892_0894 size0894_0897

theorem size0897_0898 : chunk0897.count = 512 := rfl

theorem size0898_0899 : chunk0898.count = 512 := rfl

theorem size0899_0900 : chunk0899.count = 512 := rfl

def tree0898_0900 : PackedTree := .join chunk0898 chunk0899

theorem size0898_0900 : tree0898_0900.count = 1024 := countPair chunk0898 chunk0899 512 512 size0898_0899 size0899_0900

def tree0897_0900 : PackedTree := .join chunk0897 tree0898_0900

theorem size0897_0900 : tree0897_0900.count = 1536 := countPair chunk0897 tree0898_0900 512 1024 size0897_0898 size0898_0900

theorem size0900_0901 : chunk0900.count = 512 := rfl

theorem size0901_0902 : chunk0901.count = 512 := rfl

theorem size0902_0903 : chunk0902.count = 512 := rfl

def tree0901_0903 : PackedTree := .join chunk0901 chunk0902

theorem size0901_0903 : tree0901_0903.count = 1024 := countPair chunk0901 chunk0902 512 512 size0901_0902 size0902_0903

def tree0900_0903 : PackedTree := .join chunk0900 tree0901_0903

theorem size0900_0903 : tree0900_0903.count = 1536 := countPair chunk0900 tree0901_0903 512 1024 size0900_0901 size0901_0903

def tree0897_0903 : PackedTree := .join tree0897_0900 tree0900_0903

theorem size0897_0903 : tree0897_0903.count = 3072 := countPair tree0897_0900 tree0900_0903 1536 1536 size0897_0900 size0900_0903

def tree0892_0903 : PackedTree := .join tree0892_0897 tree0897_0903

theorem size0892_0903 : tree0892_0903.count = 5632 := countPair tree0892_0897 tree0897_0903 2560 3072 size0892_0897 size0897_0903

def tree0882_0903 : PackedTree := .join tree0882_0892 tree0892_0903

theorem size0882_0903 : tree0882_0903.count = 10752 := countPair tree0882_0892 tree0892_0903 5120 5632 size0882_0892 size0892_0903

theorem size0903_0904 : chunk0903.count = 512 := rfl

theorem size0904_0905 : chunk0904.count = 512 := rfl

def tree0903_0905 : PackedTree := .join chunk0903 chunk0904

theorem size0903_0905 : tree0903_0905.count = 1024 := countPair chunk0903 chunk0904 512 512 size0903_0904 size0904_0905

theorem size0905_0906 : chunk0905.count = 512 := rfl

theorem size0906_0907 : chunk0906.count = 512 := rfl

theorem size0907_0908 : chunk0907.count = 512 := rfl

def tree0906_0908 : PackedTree := .join chunk0906 chunk0907

theorem size0906_0908 : tree0906_0908.count = 1024 := countPair chunk0906 chunk0907 512 512 size0906_0907 size0907_0908

def tree0905_0908 : PackedTree := .join chunk0905 tree0906_0908

theorem size0905_0908 : tree0905_0908.count = 1536 := countPair chunk0905 tree0906_0908 512 1024 size0905_0906 size0906_0908

def tree0903_0908 : PackedTree := .join tree0903_0905 tree0905_0908

theorem size0903_0908 : tree0903_0908.count = 2560 := countPair tree0903_0905 tree0905_0908 1024 1536 size0903_0905 size0905_0908

theorem size0908_0909 : chunk0908.count = 512 := rfl

theorem size0909_0910 : chunk0909.count = 512 := rfl

theorem size0910_0911 : chunk0910.count = 512 := rfl

def tree0909_0911 : PackedTree := .join chunk0909 chunk0910

theorem size0909_0911 : tree0909_0911.count = 1024 := countPair chunk0909 chunk0910 512 512 size0909_0910 size0910_0911

def tree0908_0911 : PackedTree := .join chunk0908 tree0909_0911

theorem size0908_0911 : tree0908_0911.count = 1536 := countPair chunk0908 tree0909_0911 512 1024 size0908_0909 size0909_0911

theorem size0911_0912 : chunk0911.count = 512 := rfl

theorem size0912_0913 : chunk0912.count = 512 := rfl

theorem size0913_0914 : chunk0913.count = 512 := rfl

def tree0912_0914 : PackedTree := .join chunk0912 chunk0913

theorem size0912_0914 : tree0912_0914.count = 1024 := countPair chunk0912 chunk0913 512 512 size0912_0913 size0913_0914

def tree0911_0914 : PackedTree := .join chunk0911 tree0912_0914

theorem size0911_0914 : tree0911_0914.count = 1536 := countPair chunk0911 tree0912_0914 512 1024 size0911_0912 size0912_0914

def tree0908_0914 : PackedTree := .join tree0908_0911 tree0911_0914

theorem size0908_0914 : tree0908_0914.count = 3072 := countPair tree0908_0911 tree0911_0914 1536 1536 size0908_0911 size0911_0914

def tree0903_0914 : PackedTree := .join tree0903_0908 tree0908_0914

theorem size0903_0914 : tree0903_0914.count = 5632 := countPair tree0903_0908 tree0908_0914 2560 3072 size0903_0908 size0908_0914

theorem size0914_0915 : chunk0914.count = 512 := rfl

theorem size0915_0916 : chunk0915.count = 512 := rfl

def tree0914_0916 : PackedTree := .join chunk0914 chunk0915

theorem size0914_0916 : tree0914_0916.count = 1024 := countPair chunk0914 chunk0915 512 512 size0914_0915 size0915_0916

theorem size0916_0917 : chunk0916.count = 512 := rfl

theorem size0917_0918 : chunk0917.count = 512 := rfl

theorem size0918_0919 : chunk0918.count = 512 := rfl

def tree0917_0919 : PackedTree := .join chunk0917 chunk0918

theorem size0917_0919 : tree0917_0919.count = 1024 := countPair chunk0917 chunk0918 512 512 size0917_0918 size0918_0919

def tree0916_0919 : PackedTree := .join chunk0916 tree0917_0919

theorem size0916_0919 : tree0916_0919.count = 1536 := countPair chunk0916 tree0917_0919 512 1024 size0916_0917 size0917_0919

def tree0914_0919 : PackedTree := .join tree0914_0916 tree0916_0919

theorem size0914_0919 : tree0914_0919.count = 2560 := countPair tree0914_0916 tree0916_0919 1024 1536 size0914_0916 size0916_0919

theorem size0919_0920 : chunk0919.count = 512 := rfl

theorem size0920_0921 : chunk0920.count = 512 := rfl

theorem size0921_0922 : chunk0921.count = 512 := rfl

def tree0920_0922 : PackedTree := .join chunk0920 chunk0921

theorem size0920_0922 : tree0920_0922.count = 1024 := countPair chunk0920 chunk0921 512 512 size0920_0921 size0921_0922

def tree0919_0922 : PackedTree := .join chunk0919 tree0920_0922

theorem size0919_0922 : tree0919_0922.count = 1536 := countPair chunk0919 tree0920_0922 512 1024 size0919_0920 size0920_0922

theorem size0922_0923 : chunk0922.count = 512 := rfl

theorem size0923_0924 : chunk0923.count = 512 := rfl

theorem size0924_0925 : chunk0924.count = 512 := rfl

def tree0923_0925 : PackedTree := .join chunk0923 chunk0924

theorem size0923_0925 : tree0923_0925.count = 1024 := countPair chunk0923 chunk0924 512 512 size0923_0924 size0924_0925

def tree0922_0925 : PackedTree := .join chunk0922 tree0923_0925

theorem size0922_0925 : tree0922_0925.count = 1536 := countPair chunk0922 tree0923_0925 512 1024 size0922_0923 size0923_0925

def tree0919_0925 : PackedTree := .join tree0919_0922 tree0922_0925

theorem size0919_0925 : tree0919_0925.count = 3072 := countPair tree0919_0922 tree0922_0925 1536 1536 size0919_0922 size0922_0925

def tree0914_0925 : PackedTree := .join tree0914_0919 tree0919_0925

theorem size0914_0925 : tree0914_0925.count = 5632 := countPair tree0914_0919 tree0919_0925 2560 3072 size0914_0919 size0919_0925

def tree0903_0925 : PackedTree := .join tree0903_0914 tree0914_0925

theorem size0903_0925 : tree0903_0925.count = 11264 := countPair tree0903_0914 tree0914_0925 5632 5632 size0903_0914 size0914_0925

def tree0882_0925 : PackedTree := .join tree0882_0903 tree0903_0925

theorem size0882_0925 : tree0882_0925.count = 22016 := countPair tree0882_0903 tree0903_0925 10752 11264 size0882_0903 size0903_0925

theorem size0925_0926 : chunk0925.count = 512 := rfl

theorem size0926_0927 : chunk0926.count = 512 := rfl

def tree0925_0927 : PackedTree := .join chunk0925 chunk0926

theorem size0925_0927 : tree0925_0927.count = 1024 := countPair chunk0925 chunk0926 512 512 size0925_0926 size0926_0927

theorem size0927_0928 : chunk0927.count = 512 := rfl

theorem size0928_0929 : chunk0928.count = 512 := rfl

theorem size0929_0930 : chunk0929.count = 512 := rfl

def tree0928_0930 : PackedTree := .join chunk0928 chunk0929

theorem size0928_0930 : tree0928_0930.count = 1024 := countPair chunk0928 chunk0929 512 512 size0928_0929 size0929_0930

def tree0927_0930 : PackedTree := .join chunk0927 tree0928_0930

theorem size0927_0930 : tree0927_0930.count = 1536 := countPair chunk0927 tree0928_0930 512 1024 size0927_0928 size0928_0930

def tree0925_0930 : PackedTree := .join tree0925_0927 tree0927_0930

theorem size0925_0930 : tree0925_0930.count = 2560 := countPair tree0925_0927 tree0927_0930 1024 1536 size0925_0927 size0927_0930

theorem size0930_0931 : chunk0930.count = 512 := rfl

theorem size0931_0932 : chunk0931.count = 512 := rfl

def tree0930_0932 : PackedTree := .join chunk0930 chunk0931

theorem size0930_0932 : tree0930_0932.count = 1024 := countPair chunk0930 chunk0931 512 512 size0930_0931 size0931_0932

theorem size0932_0933 : chunk0932.count = 512 := rfl

theorem size0933_0934 : chunk0933.count = 512 := rfl

theorem size0934_0935 : chunk0934.count = 512 := rfl

def tree0933_0935 : PackedTree := .join chunk0933 chunk0934

theorem size0933_0935 : tree0933_0935.count = 1024 := countPair chunk0933 chunk0934 512 512 size0933_0934 size0934_0935

def tree0932_0935 : PackedTree := .join chunk0932 tree0933_0935

theorem size0932_0935 : tree0932_0935.count = 1536 := countPair chunk0932 tree0933_0935 512 1024 size0932_0933 size0933_0935

def tree0930_0935 : PackedTree := .join tree0930_0932 tree0932_0935

theorem size0930_0935 : tree0930_0935.count = 2560 := countPair tree0930_0932 tree0932_0935 1024 1536 size0930_0932 size0932_0935

def tree0925_0935 : PackedTree := .join tree0925_0930 tree0930_0935

theorem size0925_0935 : tree0925_0935.count = 5120 := countPair tree0925_0930 tree0930_0935 2560 2560 size0925_0930 size0930_0935

theorem size0935_0936 : chunk0935.count = 512 := rfl

theorem size0936_0937 : chunk0936.count = 512 := rfl

def tree0935_0937 : PackedTree := .join chunk0935 chunk0936

theorem size0935_0937 : tree0935_0937.count = 1024 := countPair chunk0935 chunk0936 512 512 size0935_0936 size0936_0937

theorem size0937_0938 : chunk0937.count = 512 := rfl

theorem size0938_0939 : chunk0938.count = 512 := rfl

theorem size0939_0940 : chunk0939.count = 512 := rfl

def tree0938_0940 : PackedTree := .join chunk0938 chunk0939

theorem size0938_0940 : tree0938_0940.count = 1024 := countPair chunk0938 chunk0939 512 512 size0938_0939 size0939_0940

def tree0937_0940 : PackedTree := .join chunk0937 tree0938_0940

theorem size0937_0940 : tree0937_0940.count = 1536 := countPair chunk0937 tree0938_0940 512 1024 size0937_0938 size0938_0940

def tree0935_0940 : PackedTree := .join tree0935_0937 tree0937_0940

theorem size0935_0940 : tree0935_0940.count = 2560 := countPair tree0935_0937 tree0937_0940 1024 1536 size0935_0937 size0937_0940

theorem size0940_0941 : chunk0940.count = 512 := rfl

theorem size0941_0942 : chunk0941.count = 512 := rfl

theorem size0942_0943 : chunk0942.count = 512 := rfl

def tree0941_0943 : PackedTree := .join chunk0941 chunk0942

theorem size0941_0943 : tree0941_0943.count = 1024 := countPair chunk0941 chunk0942 512 512 size0941_0942 size0942_0943

def tree0940_0943 : PackedTree := .join chunk0940 tree0941_0943

theorem size0940_0943 : tree0940_0943.count = 1536 := countPair chunk0940 tree0941_0943 512 1024 size0940_0941 size0941_0943

theorem size0943_0944 : chunk0943.count = 512 := rfl

theorem size0944_0945 : chunk0944.count = 512 := rfl

theorem size0945_0946 : chunk0945.count = 512 := rfl

def tree0944_0946 : PackedTree := .join chunk0944 chunk0945

theorem size0944_0946 : tree0944_0946.count = 1024 := countPair chunk0944 chunk0945 512 512 size0944_0945 size0945_0946

def tree0943_0946 : PackedTree := .join chunk0943 tree0944_0946

theorem size0943_0946 : tree0943_0946.count = 1536 := countPair chunk0943 tree0944_0946 512 1024 size0943_0944 size0944_0946

def tree0940_0946 : PackedTree := .join tree0940_0943 tree0943_0946

theorem size0940_0946 : tree0940_0946.count = 3072 := countPair tree0940_0943 tree0943_0946 1536 1536 size0940_0943 size0943_0946

def tree0935_0946 : PackedTree := .join tree0935_0940 tree0940_0946

theorem size0935_0946 : tree0935_0946.count = 5632 := countPair tree0935_0940 tree0940_0946 2560 3072 size0935_0940 size0940_0946

def tree0925_0946 : PackedTree := .join tree0925_0935 tree0935_0946

theorem size0925_0946 : tree0925_0946.count = 10752 := countPair tree0925_0935 tree0935_0946 5120 5632 size0925_0935 size0935_0946

theorem size0946_0947 : chunk0946.count = 512 := rfl

theorem size0947_0948 : chunk0947.count = 512 := rfl

def tree0946_0948 : PackedTree := .join chunk0946 chunk0947

theorem size0946_0948 : tree0946_0948.count = 1024 := countPair chunk0946 chunk0947 512 512 size0946_0947 size0947_0948

theorem size0948_0949 : chunk0948.count = 512 := rfl

theorem size0949_0950 : chunk0949.count = 512 := rfl

theorem size0950_0951 : chunk0950.count = 512 := rfl

def tree0949_0951 : PackedTree := .join chunk0949 chunk0950

theorem size0949_0951 : tree0949_0951.count = 1024 := countPair chunk0949 chunk0950 512 512 size0949_0950 size0950_0951

def tree0948_0951 : PackedTree := .join chunk0948 tree0949_0951

theorem size0948_0951 : tree0948_0951.count = 1536 := countPair chunk0948 tree0949_0951 512 1024 size0948_0949 size0949_0951

def tree0946_0951 : PackedTree := .join tree0946_0948 tree0948_0951

theorem size0946_0951 : tree0946_0951.count = 2560 := countPair tree0946_0948 tree0948_0951 1024 1536 size0946_0948 size0948_0951

theorem size0951_0952 : chunk0951.count = 512 := rfl

theorem size0952_0953 : chunk0952.count = 512 := rfl

theorem size0953_0954 : chunk0953.count = 512 := rfl

def tree0952_0954 : PackedTree := .join chunk0952 chunk0953

theorem size0952_0954 : tree0952_0954.count = 1024 := countPair chunk0952 chunk0953 512 512 size0952_0953 size0953_0954

def tree0951_0954 : PackedTree := .join chunk0951 tree0952_0954

theorem size0951_0954 : tree0951_0954.count = 1536 := countPair chunk0951 tree0952_0954 512 1024 size0951_0952 size0952_0954

theorem size0954_0955 : chunk0954.count = 512 := rfl

theorem size0955_0956 : chunk0955.count = 512 := rfl

theorem size0956_0957 : chunk0956.count = 512 := rfl

def tree0955_0957 : PackedTree := .join chunk0955 chunk0956

theorem size0955_0957 : tree0955_0957.count = 1024 := countPair chunk0955 chunk0956 512 512 size0955_0956 size0956_0957

def tree0954_0957 : PackedTree := .join chunk0954 tree0955_0957

theorem size0954_0957 : tree0954_0957.count = 1536 := countPair chunk0954 tree0955_0957 512 1024 size0954_0955 size0955_0957

def tree0951_0957 : PackedTree := .join tree0951_0954 tree0954_0957

theorem size0951_0957 : tree0951_0957.count = 3072 := countPair tree0951_0954 tree0954_0957 1536 1536 size0951_0954 size0954_0957

def tree0946_0957 : PackedTree := .join tree0946_0951 tree0951_0957

theorem size0946_0957 : tree0946_0957.count = 5632 := countPair tree0946_0951 tree0951_0957 2560 3072 size0946_0951 size0951_0957

theorem size0957_0958 : chunk0957.count = 512 := rfl

theorem size0958_0959 : chunk0958.count = 512 := rfl

def tree0957_0959 : PackedTree := .join chunk0957 chunk0958

theorem size0957_0959 : tree0957_0959.count = 1024 := countPair chunk0957 chunk0958 512 512 size0957_0958 size0958_0959

theorem size0959_0960 : chunk0959.count = 512 := rfl

theorem size0960_0961 : chunk0960.count = 512 := rfl

theorem size0961_0962 : chunk0961.count = 512 := rfl

def tree0960_0962 : PackedTree := .join chunk0960 chunk0961

theorem size0960_0962 : tree0960_0962.count = 1024 := countPair chunk0960 chunk0961 512 512 size0960_0961 size0961_0962

def tree0959_0962 : PackedTree := .join chunk0959 tree0960_0962

theorem size0959_0962 : tree0959_0962.count = 1536 := countPair chunk0959 tree0960_0962 512 1024 size0959_0960 size0960_0962

def tree0957_0962 : PackedTree := .join tree0957_0959 tree0959_0962

theorem size0957_0962 : tree0957_0962.count = 2560 := countPair tree0957_0959 tree0959_0962 1024 1536 size0957_0959 size0959_0962

theorem size0962_0963 : chunk0962.count = 512 := rfl

theorem size0963_0964 : chunk0963.count = 512 := rfl

theorem size0964_0965 : chunk0964.count = 512 := rfl

def tree0963_0965 : PackedTree := .join chunk0963 chunk0964

theorem size0963_0965 : tree0963_0965.count = 1024 := countPair chunk0963 chunk0964 512 512 size0963_0964 size0964_0965

def tree0962_0965 : PackedTree := .join chunk0962 tree0963_0965

theorem size0962_0965 : tree0962_0965.count = 1536 := countPair chunk0962 tree0963_0965 512 1024 size0962_0963 size0963_0965

theorem size0965_0966 : chunk0965.count = 512 := rfl

theorem size0966_0967 : chunk0966.count = 512 := rfl

theorem size0967_0968 : chunk0967.count = 512 := rfl

def tree0966_0968 : PackedTree := .join chunk0966 chunk0967

theorem size0966_0968 : tree0966_0968.count = 1024 := countPair chunk0966 chunk0967 512 512 size0966_0967 size0967_0968

def tree0965_0968 : PackedTree := .join chunk0965 tree0966_0968

theorem size0965_0968 : tree0965_0968.count = 1536 := countPair chunk0965 tree0966_0968 512 1024 size0965_0966 size0966_0968

def tree0962_0968 : PackedTree := .join tree0962_0965 tree0965_0968

theorem size0962_0968 : tree0962_0968.count = 3072 := countPair tree0962_0965 tree0965_0968 1536 1536 size0962_0965 size0965_0968

def tree0957_0968 : PackedTree := .join tree0957_0962 tree0962_0968

theorem size0957_0968 : tree0957_0968.count = 5632 := countPair tree0957_0962 tree0962_0968 2560 3072 size0957_0962 size0962_0968

def tree0946_0968 : PackedTree := .join tree0946_0957 tree0957_0968

theorem size0946_0968 : tree0946_0968.count = 11264 := countPair tree0946_0957 tree0957_0968 5632 5632 size0946_0957 size0957_0968

def tree0925_0968 : PackedTree := .join tree0925_0946 tree0946_0968

theorem size0925_0968 : tree0925_0968.count = 22016 := countPair tree0925_0946 tree0946_0968 10752 11264 size0925_0946 size0946_0968

def tree0882_0968 : PackedTree := .join tree0882_0925 tree0925_0968

theorem size0882_0968 : tree0882_0968.count = 44032 := countPair tree0882_0925 tree0925_0968 22016 22016 size0882_0925 size0925_0968

theorem size0968_0969 : chunk0968.count = 512 := rfl

theorem size0969_0970 : chunk0969.count = 512 := rfl

def tree0968_0970 : PackedTree := .join chunk0968 chunk0969

theorem size0968_0970 : tree0968_0970.count = 1024 := countPair chunk0968 chunk0969 512 512 size0968_0969 size0969_0970

theorem size0970_0971 : chunk0970.count = 512 := rfl

theorem size0971_0972 : chunk0971.count = 512 := rfl

theorem size0972_0973 : chunk0972.count = 512 := rfl

def tree0971_0973 : PackedTree := .join chunk0971 chunk0972

theorem size0971_0973 : tree0971_0973.count = 1024 := countPair chunk0971 chunk0972 512 512 size0971_0972 size0972_0973

def tree0970_0973 : PackedTree := .join chunk0970 tree0971_0973

theorem size0970_0973 : tree0970_0973.count = 1536 := countPair chunk0970 tree0971_0973 512 1024 size0970_0971 size0971_0973

def tree0968_0973 : PackedTree := .join tree0968_0970 tree0970_0973

theorem size0968_0973 : tree0968_0973.count = 2560 := countPair tree0968_0970 tree0970_0973 1024 1536 size0968_0970 size0970_0973

theorem size0973_0974 : chunk0973.count = 512 := rfl

theorem size0974_0975 : chunk0974.count = 512 := rfl

def tree0973_0975 : PackedTree := .join chunk0973 chunk0974

theorem size0973_0975 : tree0973_0975.count = 1024 := countPair chunk0973 chunk0974 512 512 size0973_0974 size0974_0975

theorem size0975_0976 : chunk0975.count = 512 := rfl

theorem size0976_0977 : chunk0976.count = 512 := rfl

theorem size0977_0978 : chunk0977.count = 512 := rfl

def tree0976_0978 : PackedTree := .join chunk0976 chunk0977

theorem size0976_0978 : tree0976_0978.count = 1024 := countPair chunk0976 chunk0977 512 512 size0976_0977 size0977_0978

def tree0975_0978 : PackedTree := .join chunk0975 tree0976_0978

theorem size0975_0978 : tree0975_0978.count = 1536 := countPair chunk0975 tree0976_0978 512 1024 size0975_0976 size0976_0978

def tree0973_0978 : PackedTree := .join tree0973_0975 tree0975_0978

theorem size0973_0978 : tree0973_0978.count = 2560 := countPair tree0973_0975 tree0975_0978 1024 1536 size0973_0975 size0975_0978

def tree0968_0978 : PackedTree := .join tree0968_0973 tree0973_0978

theorem size0968_0978 : tree0968_0978.count = 5120 := countPair tree0968_0973 tree0973_0978 2560 2560 size0968_0973 size0973_0978

theorem size0978_0979 : chunk0978.count = 512 := rfl

theorem size0979_0980 : chunk0979.count = 512 := rfl

def tree0978_0980 : PackedTree := .join chunk0978 chunk0979

theorem size0978_0980 : tree0978_0980.count = 1024 := countPair chunk0978 chunk0979 512 512 size0978_0979 size0979_0980

theorem size0980_0981 : chunk0980.count = 512 := rfl

theorem size0981_0982 : chunk0981.count = 512 := rfl

theorem size0982_0983 : chunk0982.count = 512 := rfl

def tree0981_0983 : PackedTree := .join chunk0981 chunk0982

theorem size0981_0983 : tree0981_0983.count = 1024 := countPair chunk0981 chunk0982 512 512 size0981_0982 size0982_0983

def tree0980_0983 : PackedTree := .join chunk0980 tree0981_0983

theorem size0980_0983 : tree0980_0983.count = 1536 := countPair chunk0980 tree0981_0983 512 1024 size0980_0981 size0981_0983

def tree0978_0983 : PackedTree := .join tree0978_0980 tree0980_0983

theorem size0978_0983 : tree0978_0983.count = 2560 := countPair tree0978_0980 tree0980_0983 1024 1536 size0978_0980 size0980_0983

theorem size0983_0984 : chunk0983.count = 512 := rfl

theorem size0984_0985 : chunk0984.count = 512 := rfl

theorem size0985_0986 : chunk0985.count = 512 := rfl

def tree0984_0986 : PackedTree := .join chunk0984 chunk0985

theorem size0984_0986 : tree0984_0986.count = 1024 := countPair chunk0984 chunk0985 512 512 size0984_0985 size0985_0986

def tree0983_0986 : PackedTree := .join chunk0983 tree0984_0986

theorem size0983_0986 : tree0983_0986.count = 1536 := countPair chunk0983 tree0984_0986 512 1024 size0983_0984 size0984_0986

theorem size0986_0987 : chunk0986.count = 512 := rfl

theorem size0987_0988 : chunk0987.count = 512 := rfl

theorem size0988_0989 : chunk0988.count = 512 := rfl

def tree0987_0989 : PackedTree := .join chunk0987 chunk0988

theorem size0987_0989 : tree0987_0989.count = 1024 := countPair chunk0987 chunk0988 512 512 size0987_0988 size0988_0989

def tree0986_0989 : PackedTree := .join chunk0986 tree0987_0989

theorem size0986_0989 : tree0986_0989.count = 1536 := countPair chunk0986 tree0987_0989 512 1024 size0986_0987 size0987_0989

def tree0983_0989 : PackedTree := .join tree0983_0986 tree0986_0989

theorem size0983_0989 : tree0983_0989.count = 3072 := countPair tree0983_0986 tree0986_0989 1536 1536 size0983_0986 size0986_0989

def tree0978_0989 : PackedTree := .join tree0978_0983 tree0983_0989

theorem size0978_0989 : tree0978_0989.count = 5632 := countPair tree0978_0983 tree0983_0989 2560 3072 size0978_0983 size0983_0989

def tree0968_0989 : PackedTree := .join tree0968_0978 tree0978_0989

theorem size0968_0989 : tree0968_0989.count = 10752 := countPair tree0968_0978 tree0978_0989 5120 5632 size0968_0978 size0978_0989

theorem size0989_0990 : chunk0989.count = 512 := rfl

theorem size0990_0991 : chunk0990.count = 512 := rfl

def tree0989_0991 : PackedTree := .join chunk0989 chunk0990

theorem size0989_0991 : tree0989_0991.count = 1024 := countPair chunk0989 chunk0990 512 512 size0989_0990 size0990_0991

theorem size0991_0992 : chunk0991.count = 512 := rfl

theorem size0992_0993 : chunk0992.count = 512 := rfl

theorem size0993_0994 : chunk0993.count = 512 := rfl

def tree0992_0994 : PackedTree := .join chunk0992 chunk0993

theorem size0992_0994 : tree0992_0994.count = 1024 := countPair chunk0992 chunk0993 512 512 size0992_0993 size0993_0994

def tree0991_0994 : PackedTree := .join chunk0991 tree0992_0994

theorem size0991_0994 : tree0991_0994.count = 1536 := countPair chunk0991 tree0992_0994 512 1024 size0991_0992 size0992_0994

def tree0989_0994 : PackedTree := .join tree0989_0991 tree0991_0994

theorem size0989_0994 : tree0989_0994.count = 2560 := countPair tree0989_0991 tree0991_0994 1024 1536 size0989_0991 size0991_0994

theorem size0994_0995 : chunk0994.count = 512 := rfl

theorem size0995_0996 : chunk0995.count = 512 := rfl

theorem size0996_0997 : chunk0996.count = 512 := rfl

def tree0995_0997 : PackedTree := .join chunk0995 chunk0996

theorem size0995_0997 : tree0995_0997.count = 1024 := countPair chunk0995 chunk0996 512 512 size0995_0996 size0996_0997

def tree0994_0997 : PackedTree := .join chunk0994 tree0995_0997

theorem size0994_0997 : tree0994_0997.count = 1536 := countPair chunk0994 tree0995_0997 512 1024 size0994_0995 size0995_0997

theorem size0997_0998 : chunk0997.count = 512 := rfl

theorem size0998_0999 : chunk0998.count = 512 := rfl

theorem size0999_1000 : chunk0999.count = 512 := rfl

def tree0998_1000 : PackedTree := .join chunk0998 chunk0999

theorem size0998_1000 : tree0998_1000.count = 1024 := countPair chunk0998 chunk0999 512 512 size0998_0999 size0999_1000

def tree0997_1000 : PackedTree := .join chunk0997 tree0998_1000

theorem size0997_1000 : tree0997_1000.count = 1536 := countPair chunk0997 tree0998_1000 512 1024 size0997_0998 size0998_1000

def tree0994_1000 : PackedTree := .join tree0994_0997 tree0997_1000

theorem size0994_1000 : tree0994_1000.count = 3072 := countPair tree0994_0997 tree0997_1000 1536 1536 size0994_0997 size0997_1000

def tree0989_1000 : PackedTree := .join tree0989_0994 tree0994_1000

theorem size0989_1000 : tree0989_1000.count = 5632 := countPair tree0989_0994 tree0994_1000 2560 3072 size0989_0994 size0994_1000

theorem size1000_1001 : chunk1000.count = 512 := rfl

theorem size1001_1002 : chunk1001.count = 512 := rfl

def tree1000_1002 : PackedTree := .join chunk1000 chunk1001

theorem size1000_1002 : tree1000_1002.count = 1024 := countPair chunk1000 chunk1001 512 512 size1000_1001 size1001_1002

theorem size1002_1003 : chunk1002.count = 512 := rfl

theorem size1003_1004 : chunk1003.count = 512 := rfl

theorem size1004_1005 : chunk1004.count = 512 := rfl

def tree1003_1005 : PackedTree := .join chunk1003 chunk1004

theorem size1003_1005 : tree1003_1005.count = 1024 := countPair chunk1003 chunk1004 512 512 size1003_1004 size1004_1005

def tree1002_1005 : PackedTree := .join chunk1002 tree1003_1005

theorem size1002_1005 : tree1002_1005.count = 1536 := countPair chunk1002 tree1003_1005 512 1024 size1002_1003 size1003_1005

def tree1000_1005 : PackedTree := .join tree1000_1002 tree1002_1005

theorem size1000_1005 : tree1000_1005.count = 2560 := countPair tree1000_1002 tree1002_1005 1024 1536 size1000_1002 size1002_1005

theorem size1005_1006 : chunk1005.count = 512 := rfl

end ZiminF37.Lower
