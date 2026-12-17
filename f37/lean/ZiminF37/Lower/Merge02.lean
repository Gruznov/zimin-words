import ZiminF37.Lower.Merge01

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem span0518_0520 : coveredStarts anchor 1024 265216 (witness.drop 265216) = true :=
  join 265216 512 512 range0518 range0519

theorem span0520_0522 : coveredStarts anchor 1024 266240 (witness.drop 266240) = true :=
  join 266240 512 512 range0520 range0521

theorem span0518_0522 : coveredStarts anchor 2048 265216 (witness.drop 265216) = true :=
  join 265216 1024 1024 span0518_0520 span0520_0522

theorem span0515_0522 : coveredStarts anchor 3584 263680 (witness.drop 263680) = true :=
  join 263680 1536 2048 span0515_0518 span0518_0522

theorem span0523_0525 : coveredStarts anchor 1024 267776 (witness.drop 267776) = true :=
  join 267776 512 512 range0523 range0524

theorem span0522_0525 : coveredStarts anchor 1536 267264 (witness.drop 267264) = true :=
  join 267264 512 1024 range0522 span0523_0525

theorem span0525_0527 : coveredStarts anchor 1024 268800 (witness.drop 268800) = true :=
  join 268800 512 512 range0525 range0526

theorem span0527_0529 : coveredStarts anchor 1024 269824 (witness.drop 269824) = true :=
  join 269824 512 512 range0527 range0528

theorem span0525_0529 : coveredStarts anchor 2048 268800 (witness.drop 268800) = true :=
  join 268800 1024 1024 span0525_0527 span0527_0529

theorem span0522_0529 : coveredStarts anchor 3584 267264 (witness.drop 267264) = true :=
  join 267264 1536 2048 span0522_0525 span0525_0529

theorem span0515_0529 : coveredStarts anchor 7168 263680 (witness.drop 263680) = true :=
  join 263680 3584 3584 span0515_0522 span0522_0529

theorem span0502_0529 : coveredStarts anchor 13824 257024 (witness.drop 257024) = true :=
  join 257024 6656 7168 span0502_0515 span0515_0529

theorem span0476_0529 : coveredStarts anchor 27136 243712 (witness.drop 243712) = true :=
  join 243712 13312 13824 span0476_0502 span0502_0529

theorem span0423_0529 : coveredStarts anchor 54272 216576 (witness.drop 216576) = true :=
  join 216576 27136 27136 span0423_0476 span0476_0529

theorem span0530_0532 : coveredStarts anchor 1024 271360 (witness.drop 271360) = true :=
  join 271360 512 512 range0530 range0531

theorem span0529_0532 : coveredStarts anchor 1536 270848 (witness.drop 270848) = true :=
  join 270848 512 1024 range0529 span0530_0532

theorem span0533_0535 : coveredStarts anchor 1024 272896 (witness.drop 272896) = true :=
  join 272896 512 512 range0533 range0534

theorem span0532_0535 : coveredStarts anchor 1536 272384 (witness.drop 272384) = true :=
  join 272384 512 1024 range0532 span0533_0535

theorem span0529_0535 : coveredStarts anchor 3072 270848 (witness.drop 270848) = true :=
  join 270848 1536 1536 span0529_0532 span0532_0535

theorem span0536_0538 : coveredStarts anchor 1024 274432 (witness.drop 274432) = true :=
  join 274432 512 512 range0536 range0537

theorem span0535_0538 : coveredStarts anchor 1536 273920 (witness.drop 273920) = true :=
  join 273920 512 1024 range0535 span0536_0538

theorem span0538_0540 : coveredStarts anchor 1024 275456 (witness.drop 275456) = true :=
  join 275456 512 512 range0538 range0539

theorem span0540_0542 : coveredStarts anchor 1024 276480 (witness.drop 276480) = true :=
  join 276480 512 512 range0540 range0541

theorem span0538_0542 : coveredStarts anchor 2048 275456 (witness.drop 275456) = true :=
  join 275456 1024 1024 span0538_0540 span0540_0542

theorem span0535_0542 : coveredStarts anchor 3584 273920 (witness.drop 273920) = true :=
  join 273920 1536 2048 span0535_0538 span0538_0542

theorem span0529_0542 : coveredStarts anchor 6656 270848 (witness.drop 270848) = true :=
  join 270848 3072 3584 span0529_0535 span0535_0542

theorem span0543_0545 : coveredStarts anchor 1024 278016 (witness.drop 278016) = true :=
  join 278016 512 512 range0543 range0544

theorem span0542_0545 : coveredStarts anchor 1536 277504 (witness.drop 277504) = true :=
  join 277504 512 1024 range0542 span0543_0545

theorem span0546_0548 : coveredStarts anchor 1024 279552 (witness.drop 279552) = true :=
  join 279552 512 512 range0546 range0547

theorem span0545_0548 : coveredStarts anchor 1536 279040 (witness.drop 279040) = true :=
  join 279040 512 1024 range0545 span0546_0548

theorem span0542_0548 : coveredStarts anchor 3072 277504 (witness.drop 277504) = true :=
  join 277504 1536 1536 span0542_0545 span0545_0548

theorem span0549_0551 : coveredStarts anchor 1024 281088 (witness.drop 281088) = true :=
  join 281088 512 512 range0549 range0550

theorem span0548_0551 : coveredStarts anchor 1536 280576 (witness.drop 280576) = true :=
  join 280576 512 1024 range0548 span0549_0551

theorem span0551_0553 : coveredStarts anchor 1024 282112 (witness.drop 282112) = true :=
  join 282112 512 512 range0551 range0552

theorem span0553_0555 : coveredStarts anchor 1024 283136 (witness.drop 283136) = true :=
  join 283136 512 512 range0553 range0554

theorem span0551_0555 : coveredStarts anchor 2048 282112 (witness.drop 282112) = true :=
  join 282112 1024 1024 span0551_0553 span0553_0555

theorem span0548_0555 : coveredStarts anchor 3584 280576 (witness.drop 280576) = true :=
  join 280576 1536 2048 span0548_0551 span0551_0555

theorem span0542_0555 : coveredStarts anchor 6656 277504 (witness.drop 277504) = true :=
  join 277504 3072 3584 span0542_0548 span0548_0555

theorem span0529_0555 : coveredStarts anchor 13312 270848 (witness.drop 270848) = true :=
  join 270848 6656 6656 span0529_0542 span0542_0555

theorem span0556_0558 : coveredStarts anchor 1024 284672 (witness.drop 284672) = true :=
  join 284672 512 512 range0556 range0557

theorem span0555_0558 : coveredStarts anchor 1536 284160 (witness.drop 284160) = true :=
  join 284160 512 1024 range0555 span0556_0558

theorem span0559_0561 : coveredStarts anchor 1024 286208 (witness.drop 286208) = true :=
  join 286208 512 512 range0559 range0560

theorem span0558_0561 : coveredStarts anchor 1536 285696 (witness.drop 285696) = true :=
  join 285696 512 1024 range0558 span0559_0561

theorem span0555_0561 : coveredStarts anchor 3072 284160 (witness.drop 284160) = true :=
  join 284160 1536 1536 span0555_0558 span0558_0561

theorem span0562_0564 : coveredStarts anchor 1024 287744 (witness.drop 287744) = true :=
  join 287744 512 512 range0562 range0563

theorem span0561_0564 : coveredStarts anchor 1536 287232 (witness.drop 287232) = true :=
  join 287232 512 1024 range0561 span0562_0564

theorem span0564_0566 : coveredStarts anchor 1024 288768 (witness.drop 288768) = true :=
  join 288768 512 512 range0564 range0565

theorem span0566_0568 : coveredStarts anchor 1024 289792 (witness.drop 289792) = true :=
  join 289792 512 512 range0566 range0567

theorem span0564_0568 : coveredStarts anchor 2048 288768 (witness.drop 288768) = true :=
  join 288768 1024 1024 span0564_0566 span0566_0568

theorem span0561_0568 : coveredStarts anchor 3584 287232 (witness.drop 287232) = true :=
  join 287232 1536 2048 span0561_0564 span0564_0568

theorem span0555_0568 : coveredStarts anchor 6656 284160 (witness.drop 284160) = true :=
  join 284160 3072 3584 span0555_0561 span0561_0568

theorem span0569_0571 : coveredStarts anchor 1024 291328 (witness.drop 291328) = true :=
  join 291328 512 512 range0569 range0570

theorem span0568_0571 : coveredStarts anchor 1536 290816 (witness.drop 290816) = true :=
  join 290816 512 1024 range0568 span0569_0571

theorem span0571_0573 : coveredStarts anchor 1024 292352 (witness.drop 292352) = true :=
  join 292352 512 512 range0571 range0572

theorem span0573_0575 : coveredStarts anchor 1024 293376 (witness.drop 293376) = true :=
  join 293376 512 512 range0573 range0574

theorem span0571_0575 : coveredStarts anchor 2048 292352 (witness.drop 292352) = true :=
  join 292352 1024 1024 span0571_0573 span0573_0575

theorem span0568_0575 : coveredStarts anchor 3584 290816 (witness.drop 290816) = true :=
  join 290816 1536 2048 span0568_0571 span0571_0575

theorem span0576_0578 : coveredStarts anchor 1024 294912 (witness.drop 294912) = true :=
  join 294912 512 512 range0576 range0577

theorem span0575_0578 : coveredStarts anchor 1536 294400 (witness.drop 294400) = true :=
  join 294400 512 1024 range0575 span0576_0578

theorem span0578_0580 : coveredStarts anchor 1024 295936 (witness.drop 295936) = true :=
  join 295936 512 512 range0578 range0579

theorem span0580_0582 : coveredStarts anchor 1024 296960 (witness.drop 296960) = true :=
  join 296960 512 512 range0580 range0581

theorem span0578_0582 : coveredStarts anchor 2048 295936 (witness.drop 295936) = true :=
  join 295936 1024 1024 span0578_0580 span0580_0582

theorem span0575_0582 : coveredStarts anchor 3584 294400 (witness.drop 294400) = true :=
  join 294400 1536 2048 span0575_0578 span0578_0582

theorem span0568_0582 : coveredStarts anchor 7168 290816 (witness.drop 290816) = true :=
  join 290816 3584 3584 span0568_0575 span0575_0582

theorem span0555_0582 : coveredStarts anchor 13824 284160 (witness.drop 284160) = true :=
  join 284160 6656 7168 span0555_0568 span0568_0582

theorem span0529_0582 : coveredStarts anchor 27136 270848 (witness.drop 270848) = true :=
  join 270848 13312 13824 span0529_0555 span0555_0582

theorem span0583_0585 : coveredStarts anchor 1024 298496 (witness.drop 298496) = true :=
  join 298496 512 512 range0583 range0584

theorem span0582_0585 : coveredStarts anchor 1536 297984 (witness.drop 297984) = true :=
  join 297984 512 1024 range0582 span0583_0585

theorem span0586_0588 : coveredStarts anchor 1024 300032 (witness.drop 300032) = true :=
  join 300032 512 512 range0586 range0587

theorem span0585_0588 : coveredStarts anchor 1536 299520 (witness.drop 299520) = true :=
  join 299520 512 1024 range0585 span0586_0588

theorem span0582_0588 : coveredStarts anchor 3072 297984 (witness.drop 297984) = true :=
  join 297984 1536 1536 span0582_0585 span0585_0588

theorem span0589_0591 : coveredStarts anchor 1024 301568 (witness.drop 301568) = true :=
  join 301568 512 512 range0589 range0590

theorem span0588_0591 : coveredStarts anchor 1536 301056 (witness.drop 301056) = true :=
  join 301056 512 1024 range0588 span0589_0591

theorem span0591_0593 : coveredStarts anchor 1024 302592 (witness.drop 302592) = true :=
  join 302592 512 512 range0591 range0592

theorem span0593_0595 : coveredStarts anchor 1024 303616 (witness.drop 303616) = true :=
  join 303616 512 512 range0593 range0594

theorem span0591_0595 : coveredStarts anchor 2048 302592 (witness.drop 302592) = true :=
  join 302592 1024 1024 span0591_0593 span0593_0595

theorem span0588_0595 : coveredStarts anchor 3584 301056 (witness.drop 301056) = true :=
  join 301056 1536 2048 span0588_0591 span0591_0595

theorem span0582_0595 : coveredStarts anchor 6656 297984 (witness.drop 297984) = true :=
  join 297984 3072 3584 span0582_0588 span0588_0595

theorem span0596_0598 : coveredStarts anchor 1024 305152 (witness.drop 305152) = true :=
  join 305152 512 512 range0596 range0597

theorem span0595_0598 : coveredStarts anchor 1536 304640 (witness.drop 304640) = true :=
  join 304640 512 1024 range0595 span0596_0598

theorem span0599_0601 : coveredStarts anchor 1024 306688 (witness.drop 306688) = true :=
  join 306688 512 512 range0599 range0600

theorem span0598_0601 : coveredStarts anchor 1536 306176 (witness.drop 306176) = true :=
  join 306176 512 1024 range0598 span0599_0601

theorem span0595_0601 : coveredStarts anchor 3072 304640 (witness.drop 304640) = true :=
  join 304640 1536 1536 span0595_0598 span0598_0601

theorem span0602_0604 : coveredStarts anchor 1024 308224 (witness.drop 308224) = true :=
  join 308224 512 512 range0602 range0603

theorem span0601_0604 : coveredStarts anchor 1536 307712 (witness.drop 307712) = true :=
  join 307712 512 1024 range0601 span0602_0604

theorem span0604_0606 : coveredStarts anchor 1024 309248 (witness.drop 309248) = true :=
  join 309248 512 512 range0604 range0605

theorem span0606_0608 : coveredStarts anchor 1024 310272 (witness.drop 310272) = true :=
  join 310272 512 512 range0606 range0607

theorem span0604_0608 : coveredStarts anchor 2048 309248 (witness.drop 309248) = true :=
  join 309248 1024 1024 span0604_0606 span0606_0608

theorem span0601_0608 : coveredStarts anchor 3584 307712 (witness.drop 307712) = true :=
  join 307712 1536 2048 span0601_0604 span0604_0608

theorem span0595_0608 : coveredStarts anchor 6656 304640 (witness.drop 304640) = true :=
  join 304640 3072 3584 span0595_0601 span0601_0608

theorem span0582_0608 : coveredStarts anchor 13312 297984 (witness.drop 297984) = true :=
  join 297984 6656 6656 span0582_0595 span0595_0608

theorem span0609_0611 : coveredStarts anchor 1024 311808 (witness.drop 311808) = true :=
  join 311808 512 512 range0609 range0610

theorem span0608_0611 : coveredStarts anchor 1536 311296 (witness.drop 311296) = true :=
  join 311296 512 1024 range0608 span0609_0611

theorem span0612_0614 : coveredStarts anchor 1024 313344 (witness.drop 313344) = true :=
  join 313344 512 512 range0612 range0613

theorem span0611_0614 : coveredStarts anchor 1536 312832 (witness.drop 312832) = true :=
  join 312832 512 1024 range0611 span0612_0614

theorem span0608_0614 : coveredStarts anchor 3072 311296 (witness.drop 311296) = true :=
  join 311296 1536 1536 span0608_0611 span0611_0614

theorem span0615_0617 : coveredStarts anchor 1024 314880 (witness.drop 314880) = true :=
  join 314880 512 512 range0615 range0616

theorem span0614_0617 : coveredStarts anchor 1536 314368 (witness.drop 314368) = true :=
  join 314368 512 1024 range0614 span0615_0617

theorem span0617_0619 : coveredStarts anchor 1024 315904 (witness.drop 315904) = true :=
  join 315904 512 512 range0617 range0618

theorem span0619_0621 : coveredStarts anchor 1024 316928 (witness.drop 316928) = true :=
  join 316928 512 512 range0619 range0620

theorem span0617_0621 : coveredStarts anchor 2048 315904 (witness.drop 315904) = true :=
  join 315904 1024 1024 span0617_0619 span0619_0621

theorem span0614_0621 : coveredStarts anchor 3584 314368 (witness.drop 314368) = true :=
  join 314368 1536 2048 span0614_0617 span0617_0621

theorem span0608_0621 : coveredStarts anchor 6656 311296 (witness.drop 311296) = true :=
  join 311296 3072 3584 span0608_0614 span0614_0621

theorem span0622_0624 : coveredStarts anchor 1024 318464 (witness.drop 318464) = true :=
  join 318464 512 512 range0622 range0623

theorem span0621_0624 : coveredStarts anchor 1536 317952 (witness.drop 317952) = true :=
  join 317952 512 1024 range0621 span0622_0624

theorem span0624_0626 : coveredStarts anchor 1024 319488 (witness.drop 319488) = true :=
  join 319488 512 512 range0624 range0625

theorem span0626_0628 : coveredStarts anchor 1024 320512 (witness.drop 320512) = true :=
  join 320512 512 512 range0626 range0627

theorem span0624_0628 : coveredStarts anchor 2048 319488 (witness.drop 319488) = true :=
  join 319488 1024 1024 span0624_0626 span0626_0628

theorem span0621_0628 : coveredStarts anchor 3584 317952 (witness.drop 317952) = true :=
  join 317952 1536 2048 span0621_0624 span0624_0628

theorem span0629_0631 : coveredStarts anchor 1024 322048 (witness.drop 322048) = true :=
  join 322048 512 512 range0629 range0630

theorem span0628_0631 : coveredStarts anchor 1536 321536 (witness.drop 321536) = true :=
  join 321536 512 1024 range0628 span0629_0631

theorem span0631_0633 : coveredStarts anchor 1024 323072 (witness.drop 323072) = true :=
  join 323072 512 512 range0631 range0632

theorem span0633_0635 : coveredStarts anchor 1024 324096 (witness.drop 324096) = true :=
  join 324096 512 512 range0633 range0634

theorem span0631_0635 : coveredStarts anchor 2048 323072 (witness.drop 323072) = true :=
  join 323072 1024 1024 span0631_0633 span0633_0635

theorem span0628_0635 : coveredStarts anchor 3584 321536 (witness.drop 321536) = true :=
  join 321536 1536 2048 span0628_0631 span0631_0635

theorem span0621_0635 : coveredStarts anchor 7168 317952 (witness.drop 317952) = true :=
  join 317952 3584 3584 span0621_0628 span0628_0635

theorem span0608_0635 : coveredStarts anchor 13824 311296 (witness.drop 311296) = true :=
  join 311296 6656 7168 span0608_0621 span0621_0635

theorem span0582_0635 : coveredStarts anchor 27136 297984 (witness.drop 297984) = true :=
  join 297984 13312 13824 span0582_0608 span0608_0635

theorem span0529_0635 : coveredStarts anchor 54272 270848 (witness.drop 270848) = true :=
  join 270848 27136 27136 span0529_0582 span0582_0635

theorem span0423_0635 : coveredStarts anchor 108544 216576 (witness.drop 216576) = true :=
  join 216576 54272 54272 span0423_0529 span0529_0635

theorem span0636_0638 : coveredStarts anchor 1024 325632 (witness.drop 325632) = true :=
  join 325632 512 512 range0636 range0637

theorem span0635_0638 : coveredStarts anchor 1536 325120 (witness.drop 325120) = true :=
  join 325120 512 1024 range0635 span0636_0638

theorem span0639_0641 : coveredStarts anchor 1024 327168 (witness.drop 327168) = true :=
  join 327168 512 512 range0639 range0640

theorem span0638_0641 : coveredStarts anchor 1536 326656 (witness.drop 326656) = true :=
  join 326656 512 1024 range0638 span0639_0641

theorem span0635_0641 : coveredStarts anchor 3072 325120 (witness.drop 325120) = true :=
  join 325120 1536 1536 span0635_0638 span0638_0641

theorem span0642_0644 : coveredStarts anchor 1024 328704 (witness.drop 328704) = true :=
  join 328704 512 512 range0642 range0643

theorem span0641_0644 : coveredStarts anchor 1536 328192 (witness.drop 328192) = true :=
  join 328192 512 1024 range0641 span0642_0644

theorem span0644_0646 : coveredStarts anchor 1024 329728 (witness.drop 329728) = true :=
  join 329728 512 512 range0644 range0645

theorem span0646_0648 : coveredStarts anchor 1024 330752 (witness.drop 330752) = true :=
  join 330752 512 512 range0646 range0647

theorem span0644_0648 : coveredStarts anchor 2048 329728 (witness.drop 329728) = true :=
  join 329728 1024 1024 span0644_0646 span0646_0648

theorem span0641_0648 : coveredStarts anchor 3584 328192 (witness.drop 328192) = true :=
  join 328192 1536 2048 span0641_0644 span0644_0648

theorem span0635_0648 : coveredStarts anchor 6656 325120 (witness.drop 325120) = true :=
  join 325120 3072 3584 span0635_0641 span0641_0648

theorem span0649_0651 : coveredStarts anchor 1024 332288 (witness.drop 332288) = true :=
  join 332288 512 512 range0649 range0650

theorem span0648_0651 : coveredStarts anchor 1536 331776 (witness.drop 331776) = true :=
  join 331776 512 1024 range0648 span0649_0651

theorem span0652_0654 : coveredStarts anchor 1024 333824 (witness.drop 333824) = true :=
  join 333824 512 512 range0652 range0653

theorem span0651_0654 : coveredStarts anchor 1536 333312 (witness.drop 333312) = true :=
  join 333312 512 1024 range0651 span0652_0654

theorem span0648_0654 : coveredStarts anchor 3072 331776 (witness.drop 331776) = true :=
  join 331776 1536 1536 span0648_0651 span0651_0654

theorem span0655_0657 : coveredStarts anchor 1024 335360 (witness.drop 335360) = true :=
  join 335360 512 512 range0655 range0656

theorem span0654_0657 : coveredStarts anchor 1536 334848 (witness.drop 334848) = true :=
  join 334848 512 1024 range0654 span0655_0657

theorem span0657_0659 : coveredStarts anchor 1024 336384 (witness.drop 336384) = true :=
  join 336384 512 512 range0657 range0658

theorem span0659_0661 : coveredStarts anchor 1024 337408 (witness.drop 337408) = true :=
  join 337408 512 512 range0659 range0660

theorem span0657_0661 : coveredStarts anchor 2048 336384 (witness.drop 336384) = true :=
  join 336384 1024 1024 span0657_0659 span0659_0661

theorem span0654_0661 : coveredStarts anchor 3584 334848 (witness.drop 334848) = true :=
  join 334848 1536 2048 span0654_0657 span0657_0661

theorem span0648_0661 : coveredStarts anchor 6656 331776 (witness.drop 331776) = true :=
  join 331776 3072 3584 span0648_0654 span0654_0661

theorem span0635_0661 : coveredStarts anchor 13312 325120 (witness.drop 325120) = true :=
  join 325120 6656 6656 span0635_0648 span0648_0661

theorem span0662_0664 : coveredStarts anchor 1024 338944 (witness.drop 338944) = true :=
  join 338944 512 512 range0662 range0663

theorem span0661_0664 : coveredStarts anchor 1536 338432 (witness.drop 338432) = true :=
  join 338432 512 1024 range0661 span0662_0664

theorem span0665_0667 : coveredStarts anchor 1024 340480 (witness.drop 340480) = true :=
  join 340480 512 512 range0665 range0666

theorem span0664_0667 : coveredStarts anchor 1536 339968 (witness.drop 339968) = true :=
  join 339968 512 1024 range0664 span0665_0667

theorem span0661_0667 : coveredStarts anchor 3072 338432 (witness.drop 338432) = true :=
  join 338432 1536 1536 span0661_0664 span0664_0667

theorem span0668_0670 : coveredStarts anchor 1024 342016 (witness.drop 342016) = true :=
  join 342016 512 512 range0668 range0669

theorem span0667_0670 : coveredStarts anchor 1536 341504 (witness.drop 341504) = true :=
  join 341504 512 1024 range0667 span0668_0670

theorem span0670_0672 : coveredStarts anchor 1024 343040 (witness.drop 343040) = true :=
  join 343040 512 512 range0670 range0671

theorem span0672_0674 : coveredStarts anchor 1024 344064 (witness.drop 344064) = true :=
  join 344064 512 512 range0672 range0673

theorem span0670_0674 : coveredStarts anchor 2048 343040 (witness.drop 343040) = true :=
  join 343040 1024 1024 span0670_0672 span0672_0674

theorem span0667_0674 : coveredStarts anchor 3584 341504 (witness.drop 341504) = true :=
  join 341504 1536 2048 span0667_0670 span0670_0674

theorem span0661_0674 : coveredStarts anchor 6656 338432 (witness.drop 338432) = true :=
  join 338432 3072 3584 span0661_0667 span0667_0674

theorem span0675_0677 : coveredStarts anchor 1024 345600 (witness.drop 345600) = true :=
  join 345600 512 512 range0675 range0676

theorem span0674_0677 : coveredStarts anchor 1536 345088 (witness.drop 345088) = true :=
  join 345088 512 1024 range0674 span0675_0677

theorem span0677_0679 : coveredStarts anchor 1024 346624 (witness.drop 346624) = true :=
  join 346624 512 512 range0677 range0678

theorem span0679_0681 : coveredStarts anchor 1024 347648 (witness.drop 347648) = true :=
  join 347648 512 512 range0679 range0680

theorem span0677_0681 : coveredStarts anchor 2048 346624 (witness.drop 346624) = true :=
  join 346624 1024 1024 span0677_0679 span0679_0681

theorem span0674_0681 : coveredStarts anchor 3584 345088 (witness.drop 345088) = true :=
  join 345088 1536 2048 span0674_0677 span0677_0681

theorem span0682_0684 : coveredStarts anchor 1024 349184 (witness.drop 349184) = true :=
  join 349184 512 512 range0682 range0683

theorem span0681_0684 : coveredStarts anchor 1536 348672 (witness.drop 348672) = true :=
  join 348672 512 1024 range0681 span0682_0684

theorem span0684_0686 : coveredStarts anchor 1024 350208 (witness.drop 350208) = true :=
  join 350208 512 512 range0684 range0685

theorem span0686_0688 : coveredStarts anchor 1024 351232 (witness.drop 351232) = true :=
  join 351232 512 512 range0686 range0687

theorem span0684_0688 : coveredStarts anchor 2048 350208 (witness.drop 350208) = true :=
  join 350208 1024 1024 span0684_0686 span0686_0688

theorem span0681_0688 : coveredStarts anchor 3584 348672 (witness.drop 348672) = true :=
  join 348672 1536 2048 span0681_0684 span0684_0688

theorem span0674_0688 : coveredStarts anchor 7168 345088 (witness.drop 345088) = true :=
  join 345088 3584 3584 span0674_0681 span0681_0688

theorem span0661_0688 : coveredStarts anchor 13824 338432 (witness.drop 338432) = true :=
  join 338432 6656 7168 span0661_0674 span0674_0688

theorem span0635_0688 : coveredStarts anchor 27136 325120 (witness.drop 325120) = true :=
  join 325120 13312 13824 span0635_0661 span0661_0688

theorem span0689_0691 : coveredStarts anchor 1024 352768 (witness.drop 352768) = true :=
  join 352768 512 512 range0689 range0690

theorem span0688_0691 : coveredStarts anchor 1536 352256 (witness.drop 352256) = true :=
  join 352256 512 1024 range0688 span0689_0691

theorem span0692_0694 : coveredStarts anchor 1024 354304 (witness.drop 354304) = true :=
  join 354304 512 512 range0692 range0693

theorem span0691_0694 : coveredStarts anchor 1536 353792 (witness.drop 353792) = true :=
  join 353792 512 1024 range0691 span0692_0694

theorem span0688_0694 : coveredStarts anchor 3072 352256 (witness.drop 352256) = true :=
  join 352256 1536 1536 span0688_0691 span0691_0694

theorem span0695_0697 : coveredStarts anchor 1024 355840 (witness.drop 355840) = true :=
  join 355840 512 512 range0695 range0696

theorem span0694_0697 : coveredStarts anchor 1536 355328 (witness.drop 355328) = true :=
  join 355328 512 1024 range0694 span0695_0697

theorem span0697_0699 : coveredStarts anchor 1024 356864 (witness.drop 356864) = true :=
  join 356864 512 512 range0697 range0698

theorem span0699_0701 : coveredStarts anchor 1024 357888 (witness.drop 357888) = true :=
  join 357888 512 512 range0699 range0700

theorem span0697_0701 : coveredStarts anchor 2048 356864 (witness.drop 356864) = true :=
  join 356864 1024 1024 span0697_0699 span0699_0701

theorem span0694_0701 : coveredStarts anchor 3584 355328 (witness.drop 355328) = true :=
  join 355328 1536 2048 span0694_0697 span0697_0701

theorem span0688_0701 : coveredStarts anchor 6656 352256 (witness.drop 352256) = true :=
  join 352256 3072 3584 span0688_0694 span0694_0701

theorem span0702_0704 : coveredStarts anchor 1024 359424 (witness.drop 359424) = true :=
  join 359424 512 512 range0702 range0703

theorem span0701_0704 : coveredStarts anchor 1536 358912 (witness.drop 358912) = true :=
  join 358912 512 1024 range0701 span0702_0704

theorem span0705_0707 : coveredStarts anchor 1024 360960 (witness.drop 360960) = true :=
  join 360960 512 512 range0705 range0706

theorem span0704_0707 : coveredStarts anchor 1536 360448 (witness.drop 360448) = true :=
  join 360448 512 1024 range0704 span0705_0707

theorem span0701_0707 : coveredStarts anchor 3072 358912 (witness.drop 358912) = true :=
  join 358912 1536 1536 span0701_0704 span0704_0707

theorem span0708_0710 : coveredStarts anchor 1024 362496 (witness.drop 362496) = true :=
  join 362496 512 512 range0708 range0709

theorem span0707_0710 : coveredStarts anchor 1536 361984 (witness.drop 361984) = true :=
  join 361984 512 1024 range0707 span0708_0710

theorem span0710_0712 : coveredStarts anchor 1024 363520 (witness.drop 363520) = true :=
  join 363520 512 512 range0710 range0711

theorem span0712_0714 : coveredStarts anchor 1024 364544 (witness.drop 364544) = true :=
  join 364544 512 512 range0712 range0713

theorem span0710_0714 : coveredStarts anchor 2048 363520 (witness.drop 363520) = true :=
  join 363520 1024 1024 span0710_0712 span0712_0714

theorem span0707_0714 : coveredStarts anchor 3584 361984 (witness.drop 361984) = true :=
  join 361984 1536 2048 span0707_0710 span0710_0714

theorem span0701_0714 : coveredStarts anchor 6656 358912 (witness.drop 358912) = true :=
  join 358912 3072 3584 span0701_0707 span0707_0714

theorem span0688_0714 : coveredStarts anchor 13312 352256 (witness.drop 352256) = true :=
  join 352256 6656 6656 span0688_0701 span0701_0714

theorem span0715_0717 : coveredStarts anchor 1024 366080 (witness.drop 366080) = true :=
  join 366080 512 512 range0715 range0716

theorem span0714_0717 : coveredStarts anchor 1536 365568 (witness.drop 365568) = true :=
  join 365568 512 1024 range0714 span0715_0717

theorem span0718_0720 : coveredStarts anchor 1024 367616 (witness.drop 367616) = true :=
  join 367616 512 512 range0718 range0719

theorem span0717_0720 : coveredStarts anchor 1536 367104 (witness.drop 367104) = true :=
  join 367104 512 1024 range0717 span0718_0720

theorem span0714_0720 : coveredStarts anchor 3072 365568 (witness.drop 365568) = true :=
  join 365568 1536 1536 span0714_0717 span0717_0720

theorem span0721_0723 : coveredStarts anchor 1024 369152 (witness.drop 369152) = true :=
  join 369152 512 512 range0721 range0722

theorem span0720_0723 : coveredStarts anchor 1536 368640 (witness.drop 368640) = true :=
  join 368640 512 1024 range0720 span0721_0723

theorem span0723_0725 : coveredStarts anchor 1024 370176 (witness.drop 370176) = true :=
  join 370176 512 512 range0723 range0724

theorem span0725_0727 : coveredStarts anchor 1024 371200 (witness.drop 371200) = true :=
  join 371200 512 512 range0725 range0726

theorem span0723_0727 : coveredStarts anchor 2048 370176 (witness.drop 370176) = true :=
  join 370176 1024 1024 span0723_0725 span0725_0727

theorem span0720_0727 : coveredStarts anchor 3584 368640 (witness.drop 368640) = true :=
  join 368640 1536 2048 span0720_0723 span0723_0727

theorem span0714_0727 : coveredStarts anchor 6656 365568 (witness.drop 365568) = true :=
  join 365568 3072 3584 span0714_0720 span0720_0727

theorem span0728_0730 : coveredStarts anchor 1024 372736 (witness.drop 372736) = true :=
  join 372736 512 512 range0728 range0729

theorem span0727_0730 : coveredStarts anchor 1536 372224 (witness.drop 372224) = true :=
  join 372224 512 1024 range0727 span0728_0730

theorem span0730_0732 : coveredStarts anchor 1024 373760 (witness.drop 373760) = true :=
  join 373760 512 512 range0730 range0731

theorem span0732_0734 : coveredStarts anchor 1024 374784 (witness.drop 374784) = true :=
  join 374784 512 512 range0732 range0733

theorem span0730_0734 : coveredStarts anchor 2048 373760 (witness.drop 373760) = true :=
  join 373760 1024 1024 span0730_0732 span0732_0734

theorem span0727_0734 : coveredStarts anchor 3584 372224 (witness.drop 372224) = true :=
  join 372224 1536 2048 span0727_0730 span0730_0734

theorem span0735_0737 : coveredStarts anchor 1024 376320 (witness.drop 376320) = true :=
  join 376320 512 512 range0735 range0736

theorem span0734_0737 : coveredStarts anchor 1536 375808 (witness.drop 375808) = true :=
  join 375808 512 1024 range0734 span0735_0737

theorem span0737_0739 : coveredStarts anchor 1024 377344 (witness.drop 377344) = true :=
  join 377344 512 512 range0737 range0738

theorem span0739_0741 : coveredStarts anchor 1024 378368 (witness.drop 378368) = true :=
  join 378368 512 512 range0739 range0740

theorem span0737_0741 : coveredStarts anchor 2048 377344 (witness.drop 377344) = true :=
  join 377344 1024 1024 span0737_0739 span0739_0741

theorem span0734_0741 : coveredStarts anchor 3584 375808 (witness.drop 375808) = true :=
  join 375808 1536 2048 span0734_0737 span0737_0741

theorem span0727_0741 : coveredStarts anchor 7168 372224 (witness.drop 372224) = true :=
  join 372224 3584 3584 span0727_0734 span0734_0741

theorem span0714_0741 : coveredStarts anchor 13824 365568 (witness.drop 365568) = true :=
  join 365568 6656 7168 span0714_0727 span0727_0741

theorem span0688_0741 : coveredStarts anchor 27136 352256 (witness.drop 352256) = true :=
  join 352256 13312 13824 span0688_0714 span0714_0741

theorem span0635_0741 : coveredStarts anchor 54272 325120 (witness.drop 325120) = true :=
  join 325120 27136 27136 span0635_0688 span0688_0741

theorem span0742_0744 : coveredStarts anchor 1024 379904 (witness.drop 379904) = true :=
  join 379904 512 512 range0742 range0743

theorem span0741_0744 : coveredStarts anchor 1536 379392 (witness.drop 379392) = true :=
  join 379392 512 1024 range0741 span0742_0744

theorem span0745_0747 : coveredStarts anchor 1024 381440 (witness.drop 381440) = true :=
  join 381440 512 512 range0745 range0746

theorem span0744_0747 : coveredStarts anchor 1536 380928 (witness.drop 380928) = true :=
  join 380928 512 1024 range0744 span0745_0747

theorem span0741_0747 : coveredStarts anchor 3072 379392 (witness.drop 379392) = true :=
  join 379392 1536 1536 span0741_0744 span0744_0747

theorem span0748_0750 : coveredStarts anchor 1024 382976 (witness.drop 382976) = true :=
  join 382976 512 512 range0748 range0749

theorem span0747_0750 : coveredStarts anchor 1536 382464 (witness.drop 382464) = true :=
  join 382464 512 1024 range0747 span0748_0750

theorem span0750_0752 : coveredStarts anchor 1024 384000 (witness.drop 384000) = true :=
  join 384000 512 512 range0750 range0751

theorem span0752_0754 : coveredStarts anchor 1024 385024 (witness.drop 385024) = true :=
  join 385024 512 512 range0752 range0753

theorem span0750_0754 : coveredStarts anchor 2048 384000 (witness.drop 384000) = true :=
  join 384000 1024 1024 span0750_0752 span0752_0754

theorem span0747_0754 : coveredStarts anchor 3584 382464 (witness.drop 382464) = true :=
  join 382464 1536 2048 span0747_0750 span0750_0754

theorem span0741_0754 : coveredStarts anchor 6656 379392 (witness.drop 379392) = true :=
  join 379392 3072 3584 span0741_0747 span0747_0754

theorem span0755_0757 : coveredStarts anchor 1024 386560 (witness.drop 386560) = true :=
  join 386560 512 512 range0755 range0756

theorem span0754_0757 : coveredStarts anchor 1536 386048 (witness.drop 386048) = true :=
  join 386048 512 1024 range0754 span0755_0757

theorem span0758_0760 : coveredStarts anchor 1024 388096 (witness.drop 388096) = true :=
  join 388096 512 512 range0758 range0759

theorem span0757_0760 : coveredStarts anchor 1536 387584 (witness.drop 387584) = true :=
  join 387584 512 1024 range0757 span0758_0760

theorem span0754_0760 : coveredStarts anchor 3072 386048 (witness.drop 386048) = true :=
  join 386048 1536 1536 span0754_0757 span0757_0760

theorem span0761_0763 : coveredStarts anchor 1024 389632 (witness.drop 389632) = true :=
  join 389632 512 512 range0761 range0762

theorem span0760_0763 : coveredStarts anchor 1536 389120 (witness.drop 389120) = true :=
  join 389120 512 1024 range0760 span0761_0763

theorem span0763_0765 : coveredStarts anchor 1024 390656 (witness.drop 390656) = true :=
  join 390656 512 512 range0763 range0764

theorem span0765_0767 : coveredStarts anchor 1024 391680 (witness.drop 391680) = true :=
  join 391680 512 512 range0765 range0766

theorem span0763_0767 : coveredStarts anchor 2048 390656 (witness.drop 390656) = true :=
  join 390656 1024 1024 span0763_0765 span0765_0767

theorem span0760_0767 : coveredStarts anchor 3584 389120 (witness.drop 389120) = true :=
  join 389120 1536 2048 span0760_0763 span0763_0767

theorem span0754_0767 : coveredStarts anchor 6656 386048 (witness.drop 386048) = true :=
  join 386048 3072 3584 span0754_0760 span0760_0767

theorem span0741_0767 : coveredStarts anchor 13312 379392 (witness.drop 379392) = true :=
  join 379392 6656 6656 span0741_0754 span0754_0767

theorem span0768_0770 : coveredStarts anchor 1024 393216 (witness.drop 393216) = true :=
  join 393216 512 512 range0768 range0769

theorem span0767_0770 : coveredStarts anchor 1536 392704 (witness.drop 392704) = true :=
  join 392704 512 1024 range0767 span0768_0770

theorem span0771_0773 : coveredStarts anchor 1024 394752 (witness.drop 394752) = true :=
  join 394752 512 512 range0771 range0772

theorem span0770_0773 : coveredStarts anchor 1536 394240 (witness.drop 394240) = true :=
  join 394240 512 1024 range0770 span0771_0773

theorem span0767_0773 : coveredStarts anchor 3072 392704 (witness.drop 392704) = true :=
  join 392704 1536 1536 span0767_0770 span0770_0773

theorem span0774_0776 : coveredStarts anchor 1024 396288 (witness.drop 396288) = true :=
  join 396288 512 512 range0774 range0775

end ZiminF37.Lower
