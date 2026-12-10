import ZiminF34.Data

namespace ZiminF34

/-- A concrete function assigning a candidate left endpoint to each block. -/
inductive AnchorTree where
  | empty
  | node (key position : Nat) (left right : AnchorTree)

def AnchorTree.lookup (code : Nat) : AnchorTree → Nat
  | .empty => 0
  | .node k p l r => if code < k then l.lookup code else if k < code then r.lookup code else p

-- Generated from the ASCII bytes by tools/gen_anchors.py.
def anchors : AnchorTree :=
  (.node 18108 907
  (.node 4188 920
    (.node 1212 898
      (.node 390 115
        (.node 280 941
          (.node 106 18
            (.node 85 231
              (.node 72 688
                (.node 68 785 (.node 64 716 .empty .empty) .empty)
                (.node 81 278 (.node 76 957 .empty .empty) .empty))
              (.node 98 307
                (.node 93 1076 (.node 89 580 .empty .empty) .empty)
                (.node 102 388 .empty .empty)))
            (.node 127 130
              (.node 119 725
                (.node 115 393 (.node 110 768 .empty .empty) .empty)
                (.node 123 790 .empty .empty))
              (.node 268 956
                (.node 264 687 (.node 260 784 .empty .empty) .empty)
                (.node 276 829 .empty .empty))))
          (.node 337 277
            (.node 312 211
              (.node 296 65
                (.node 292 1022 (.node 284 364 .empty .empty) .empty)
                (.node 308 37 (.node 300 378 .empty .empty) .empty))
              (.node 329 167
                (.node 321 762 (.node 316 464 .empty .empty) .empty)
                (.node 333 564 .empty .empty)))
            (.node 365 996
              (.node 353 342
                (.node 349 1075 (.node 345 579 .empty .empty) .empty)
                (.node 361 550 .empty .empty))
              (.node 381 693
                (.node 377 658 (.node 369 532 .empty .empty) .empty)
                (.node 386 730 .empty .empty)))))
        (.node 503 724
          (.node 451 422
            (.node 422 387
              (.node 406 891
                (.node 402 639 (.node 398 213 .empty .empty) .empty)
                (.node 418 306 (.node 414 657 .empty .empty) .empty))
              (.node 438 320
                (.node 434 835 (.node 430 767 .empty .empty) .empty)
                (.node 446 1046 .empty .empty)))
            (.node 475 408
              (.node 467 865
                (.node 459 897 (.node 455 793 .empty .empty) .empty)
                (.node 471 71 .empty .empty))
              (.node 491 809
                (.node 487 659 (.node 483 212 .empty .empty) .empty)
                (.node 499 392 .empty .empty))))
          (.node 1116 921
            (.node 1068 377
              (.node 1048 940
                (.node 1044 828 (.node 507 789 .empty .empty) .empty)
                (.node 1064 64 (.node 1060 1021 .empty .empty) .empty))
              (.node 1084 463
                (.node 1080 210 (.node 1076 36 .empty .empty) .empty)
                (.node 1112 974 .empty .empty)))
            (.node 1172 168
              (.node 1144 344
                (.node 1132 931 (.node 1128 1052 .empty .empty) .empty)
                (.node 1148 601 .empty .empty))
              (.node 1196 833
                (.node 1188 637 (.node 1180 368 .empty .empty) .empty)
                (.node 1204 41 .empty .empty))))))
      (.node 1650 647
        (.node 1421 322
          (.node 1337 554
            (.node 1272 877
              (.node 1252 201
                (.node 1240 324 (.node 1236 191 .empty .empty) .empty)
                (.node 1268 3 (.node 1256 95 .empty .empty) .empty))
              (.node 1321 640
                (.node 1293 189 (.node 1289 1020 .empty .empty) .empty)
                (.node 1325 1000 .empty .empty)))
            (.node 1385 549
              (.node 1353 166
                (.node 1345 761 (.node 1341 1010 .empty .empty) .empty)
                (.node 1357 563 .empty .empty))
              (.node 1405 692
                (.node 1393 531 (.node 1389 995 .empty .empty) .empty)
                (.node 1409 976 .empty .empty))))
          (.node 1542 1050
            (.node 1481 508
              (.node 1457 986
                (.node 1453 440 (.node 1441 450 .empty .empty) .empty)
                (.node 1473 923 (.node 1469 847 .empty .empty) .empty))
              (.node 1521 674
                (.node 1513 498 (.node 1505 345 .empty .empty) .empty)
                (.node 1529 293 .empty .empty)))
            (.node 1598 256
              (.node 1566 343
                (.node 1558 452 (.node 1550 93 .empty .empty) .empty)
                (.node 1590 323 .empty .empty))
              (.node 1618 165
                (.node 1614 220 (.node 1602 1023 .empty .empty) .empty)
                (.node 1630 496 .empty .empty)))))
        (.node 1835 836
          (.node 1734 119
            (.node 1694 656
              (.node 1670 114
                (.node 1666 729 (.node 1662 266 .empty .empty) .empty)
                (.node 1686 890 (.node 1682 638 .empty .empty) .empty))
              (.node 1726 1045
                (.node 1718 319 (.node 1714 834 .empty .empty) .empty)
                (.node 1730 379 .empty .empty)))
            (.node 1799 599
              (.node 1778 895
                (.node 1750 442 (.node 1746 310 .empty .empty) .empty)
                (.node 1782 734 .empty .empty))
              (.node 1819 412
                (.node 1815 676 (.node 1803 376 .empty .empty) .empty)
                (.node 1831 666 .empty .empty))))
          (.node 1955 254
            (.node 1899 736
              (.node 1875 1008
                (.node 1867 855 (.node 1859 5 .empty .empty) .empty)
                (.node 1891 321 (.node 1883 845 .empty .empty) .empty))
              (.node 1939 869
                (.node 1927 346 (.node 1923 879 .empty .empty) .empty)
                (.node 1943 295 .empty .empty)))
            (.node 2003 864
              (.node 1991 792
                (.node 1987 421 (.node 1959 264 .empty .empty) .empty)
                (.node 1995 896 .empty .empty))
              (.node 2027 808
                (.node 2011 407 (.node 2007 70 .empty .empty) .empty)
                (.node 4184 973 .empty .empty)))))))
    (.node 6414 203
      (.node 5309 856
        (.node 4700 510
          (.node 4340 2
            (.node 4268 832
              (.node 4220 600
                (.node 4204 930 (.node 4200 1051 .empty .empty) .empty)
                (.node 4260 636 (.node 4252 367 .empty .empty) .empty))
              (.node 4324 200
                (.node 4308 190 (.node 4276 40 .empty .empty) .empty)
                (.node 4328 94 .empty .empty)))
            (.node 4476 677
              (.node 4460 984
                (.node 4456 453 (.node 4344 881 .empty .empty) .empty)
                (.node 4472 1062 .empty .empty))
              (.node 4584 773
                (.node 4540 413 (.node 4524 116 .empty .empty) .empty)
                (.node 4600 794 .empty .empty))))
          (.node 5028 217
            (.node 4820 1001
              (.node 4764 645
                (.node 4756 468 (.node 4732 667 .empty .empty) .empty)
                (.node 4796 625 (.node 4788 308 .empty .empty) .empty))
              (.node 4968 25
                (.node 4952 945 (.node 4852 857 .empty .empty) .empty)
                (.node 5012 555 .empty .empty)))
            (.node 5161 472
              (.node 5092 867
                (.node 5080 333 (.node 5076 1011 .empty .empty) .empty)
                (.node 5096 252 .empty .empty))
              (.node 5181 6
                (.node 5177 199 (.node 5165 39 .empty .empty) .empty)
                (.node 5293 312 .empty .empty)))))
        (.node 5773 568
          (.node 5553 985
            (.node 5433 553
              (.node 5385 1019
                (.node 5369 866 (.node 5353 221 .empty .empty) .empty)
                (.node 5421 999 (.node 5389 188 .empty .empty) .empty))
              (.node 5537 449
                (.node 5505 975 (.node 5437 1009 .empty .empty) .empty)
                (.node 5549 439 .empty .empty)))
            (.node 5617 678
              (.node 5577 507
                (.node 5569 922 (.node 5565 846 .empty .empty) .empty)
                (.node 5609 497 .empty .empty))
              (.node 5693 428
                (.node 5645 942 (.node 5625 292 .empty .empty) .empty)
                (.node 5761 1053 .empty .empty))))
          (.node 6113 281
            (.node 5929 648
              (.node 5825 932
                (.node 5821 737 (.node 5809 117 .empty .empty) .empty)
                (.node 5897 365 (.node 5873 409 .empty .empty) .empty))
              (.node 6081 597
                (.node 6049 106 (.node 6017 1064 .empty .empty) .empty)
                (.node 6089 664 .empty .empty)))
            (.node 6206 880
              (.node 6174 771
                (.node 6166 977 (.node 6121 267 .empty .empty) .empty)
                (.node 6198 23 .empty .empty))
              (.node 6358 570
                (.node 6270 351 (.node 6238 103 .empty .empty) .empty)
                (.node 6390 399 .empty .empty))))))
      (.node 7523 426
        (.node 6902 733
          (.node 6718 255
            (.node 6594 369
              (.node 6478 552
                (.node 6466 470 (.node 6462 870 .empty .empty) .empty)
                (.node 6526 296 (.node 6514 506 .empty .empty) .empty))
              (.node 6670 92
                (.node 6662 1049 (.node 6642 663 .empty .empty) .empty)
                (.node 6678 451 .empty .empty)))
            (.node 6782 265
              (.node 6750 495
                (.node 6738 164 (.node 6734 219 .empty .empty) .empty)
                (.node 6770 646 .empty .empty))
              (.node 6870 441
                (.node 6866 309 (.node 6854 118 .empty .empty) .empty)
                (.node 6898 894 .empty .empty))))
          (.node 7207 366
            (.node 7110 410
              (.node 6978 42
                (.node 6934 987 (.node 6918 933 .empty .empty) .empty)
                (.node 7106 627 (.node 6994 997 .empty .empty) .empty))
              (.node 7191 919
                (.node 7126 843 (.node 7122 853 .empty .empty) .empty)
                (.node 7195 929 .empty .empty)))
            (.node 7335 649
              (.node 7275 120
                (.node 7259 988 (.node 7211 623 .empty .empty) .empty)
                (.node 7319 509 .empty .empty))
              (.node 7491 192
                (.node 7467 311 (.node 7435 38 .empty .empty) .empty)
                (.node 7499 998 .empty .empty)))))
        (.node 8043 735
          (.node 7827 218
            (.node 7703 283
              (.node 7559 341
                (.node 7555 329 (.node 7531 438 .empty .empty) .empty)
                (.node 7687 797 (.node 7587 396 .empty .empty) .empty))
              (.node 7811 91
                (.node 7763 556 (.node 7747 202 .empty .empty) .empty)
                (.node 7815 355 .empty .empty)))
            (.node 7975 665
              (.node 7959 675
                (.node 7943 598 (.node 7831 499 .empty .empty) .empty)
                (.node 7963 411 .empty .empty))
              (.node 8019 1012
                (.node 8011 854 (.node 8003 4 .empty .empty) .empty)
                (.node 8027 844 .empty .empty))))
          (.node 17084 624
            (.node 16748 983
              (.node 8087 294
                (.node 8083 868 (.node 8067 878 .empty .empty) .empty)
                (.node 8103 263 (.node 8099 253 .empty .empty) .empty))
              (.node 16888 799
                (.node 16872 772 (.node 16760 1061 .empty .empty) .empty)
                (.node 17044 467 .empty .empty)))
            (.node 17836 960
              (.node 17368 332
                (.node 17256 24 (.node 17240 944 .empty .empty) .empty)
                (.node 17384 251 .empty .empty))
              (.node 17896 104
                (.node 17876 1074 (.node 17852 815 .empty .empty) .empty)
                (.node 17912 279 .empty .empty))))))))
  (.node 110342 909
    (.node 30103 578
      (.node 24481 353
        (.node 21481 139
          (.node 20312 424
            (.node 19160 318
              (.node 19036 521
                (.node 18812 587 (.node 18408 352 .empty .empty) .empty)
                (.node 19156 1030 (.node 19068 611 .empty .empty) .empty))
              (.node 19816 565
                (.node 19412 1081 (.node 19188 51 .empty .empty) .empty)
                (.node 20116 155 .empty .empty)))
            (.node 20653 1028
              (.node 20388 238
                (.node 20372 177 (.node 20328 394 .empty .empty) .empty)
                (.node 20412 788 .empty .empty))
              (.node 20729 175
                (.node 20713 153 (.node 20669 1079 .empty .empty) .empty)
                (.node 21181 748 .empty .empty))))
          (.node 23053 27
            (.node 22401 1063
              (.node 22029 947
                (.node 21561 198 (.node 21545 471 .empty .empty) .empty)
                (.node 22157 567 (.node 22077 427 .empty .empty) .empty))
              (.node 22497 280
                (.node 22465 596 (.node 22433 105 .empty .empty) .empty)
                (.node 22589 330 .empty .empty)))
            (.node 23593 518
              (.node 23281 536
                (.node 23233 962 (.node 23101 397 .empty .empty) .empty)
                (.node 23489 817 .empty .empty))
              (.node 24361 484
                (.node 24329 583 (.node 24193 774 .empty .empty) .empty)
                (.node 24449 795 .empty .empty)))))
        (.node 26958 551
          (.node 26050 516
            (.node 25026 363
              (.node 24790 943
                (.node 24702 798 (.node 24670 1060 .empty .empty) .empty)
                (.node 24958 284 (.node 24822 331 .empty .empty) .empty))
              (.node 25870 151
                (.node 25662 242 (.node 25558 429 .empty .empty) .empty)
                (.node 25918 137 .empty .empty)))
            (.node 26718 102
              (.node 26654 770
                (.node 26562 613 (.node 26098 482 .empty .empty) .empty)
                (.node 26678 22 .empty .empty))
              (.node 26870 398
                (.node 26838 569 (.node 26750 356 .empty .empty) .empty)
                (.node 26946 469 .empty .empty))))
          (.node 28763 813
            (.node 28422 903
              (.node 27606 842
                (.node 27586 626 (.node 26994 505 .empty .empty) .empty)
                (.node 27970 1032 (.node 27670 964 .empty .empty) .empty))
              (.node 28498 744
                (.node 28482 53 (.node 28438 538 .empty .empty) .empty)
                (.node 28542 723 .empty .empty)))
            (.node 29335 486
              (.node 28839 609
                (.node 28823 585 (.node 28779 905 .empty .empty) .empty)
                (.node 29035 533 .empty .empty))
              (.node 29995 746
                (.node 29963 1077 (.node 29739 48 .empty .empty) .empty)
                (.node 30083 946 .empty .empty))))))
      (.node 76776 1044
        (.node 66988 959
          (.node 31787 622
            (.node 31255 101
              (.node 30743 1065
                (.node 30339 26 (.node 30115 566 .empty .empty) .empty)
                (.node 31239 769 (.node 31043 179 .empty .empty) .empty))
              (.node 31315 135
                (.node 31299 240 (.node 31275 305 .empty .empty) .empty)
                (.node 31767 918 .empty .empty)))
            (.node 32163 395
              (.node 32131 334
                (.node 32107 437 (.node 32099 425 .empty .empty) .empty)
                (.node 32135 340 .empty .empty))
              (.node 32387 90
                (.node 32279 282 (.node 32263 796 .empty .empty) .empty)
                (.node 32391 354 .empty .empty))))
          (.node 69464 423
            (.node 68220 610
              (.node 67260 906
                (.node 67028 1073 (.node 67004 814 .empty .empty) .empty)
                (.node 68188 520 (.node 67964 586 .empty .empty) .empty))
              (.node 68564 1080
                (.node 68340 50 (.node 68308 1029 .empty .empty) .empty)
                (.node 69268 154 .empty .empty)))
            (.node 71356 534
              (.node 69564 787
                (.node 69540 237 (.node 69524 176 .empty .empty) .empty)
                (.node 71316 548 .empty .empty))
              (.node 76156 480
                (.node 71656 79 (.node 71380 994 .empty .empty) .empty)
                (.node 76756 749 .empty .empty)))))
        (.node 97321 607
          (.node 87017 138
            (.node 86189 1034
              (.node 81556 140
                (.node 81340 406 (.node 81256 701 .empty .empty) .empty)
                (.node 82921 236 (.node 82621 49 .empty .empty) .empty))
              (.node 86265 174
                (.node 86249 152 (.node 86205 1078 .empty .empty) .empty)
                (.node 86717 747 .empty .empty)))
            (.node 89865 582
              (.node 89025 816
                (.node 88817 535 (.node 88769 961 .empty .empty) .empty)
                (.node 89129 517 .empty .empty))
              (.node 92221 697
                (.node 90305 954 (.node 89897 483 .empty .empty) .empty)
                (.node 93121 908 .empty .empty))))
          (.node 106590 1059
            (.node 99286 699
              (.node 98686 77
                (.node 98306 715 (.node 97921 73 .empty .empty) .empty)
                (.node 99266 462 (.node 99138 35 .empty .empty) .empty))
              (.node 104214 530
                (.node 103638 562 (.node 103486 173 .empty .empty) .empty)
                (.node 104386 581 .empty .empty)))
            (.node 107970 522
              (.node 107790 150
                (.node 107582 241 (.node 106946 362 .empty .empty) .empty)
                (.node 107838 136 .empty .empty))
              (.node 109590 963
                (.node 108482 612 (.node 108018 481 .empty .empty) .empty)
                (.node 109890 1031 .empty .empty)))))))
    (.node 1588606 67
      (.node 352449 953
        (.node 127067 812
          (.node 115051 958
            (.node 113790 791
              (.node 110418 743
                (.node 110402 52 (.node 110358 537 .empty .empty) .empty)
                (.node 113686 811 (.node 110462 722 .empty .empty) .empty))
              (.node 113986 1082
                (.node 113982 863 (.node 113910 391 .empty .empty) .empty)
                (.node 114686 129 .empty .empty)))
            (.node 124951 75
              (.node 119851 1033
                (.node 115351 519 (.node 115075 939 .empty .empty) .empty)
                (.node 120451 695 .empty .empty))
              (.node 125251 149
                (.node 125035 113 (.node 124971 728 .empty .empty) .empty)
                (.node 125291 889 .empty .empty))))
          (.node 129603 239
            (.node 128043 54
              (.node 127143 608
                (.node 127127 584 (.node 127083 904 .empty .empty) .empty)
                (.node 127639 485 (.node 127339 539 .empty .empty) .empty))
              (.node 129347 178
                (.node 128299 745 (.node 128267 1083 .empty .empty) .empty)
                (.node 129579 304 .empty .empty)))
            (.node 277864 700
              (.node 272764 479
                (.node 268264 78 (.node 129619 134 .empty .empty) .empty)
                (.node 273384 1043 .empty .empty))
              (.node 304828 386
                (.node 294588 806 (.node 285416 764 .empty .empty) .empty)
                (.node 345065 235 .empty .empty)))))
        (.node 475779 62
          (.node 426366 76
            (.node 389249 684
              (.node 372353 766
                (.node 360065 72 (.node 354365 696 .empty .empty) .empty)
                (.node 375869 419 (.node 372541 389 .empty .empty) .empty))
              (.node 414078 276
                (.node 396310 955 (.node 394302 783 .empty .empty) .empty)
                (.node 425986 714 .empty .empty)))
            (.node 441366 810
              (.node 426966 698
                (.node 426946 461 (.node 426818 34 .empty .empty) .empty)
                (.node 431894 529 .empty .empty))
              (.node 460823 686
                (.node 442366 128 (.node 441590 390 .empty .empty) .empty)
                (.node 461419 384 .empty .empty))))
          (.node 1146216 691
            (.node 518467 148
              (.node 513667 694
                (.node 501015 274 (.node 499779 781 .empty .empty) .empty)
                (.node 518187 727 (.node 518167 74 .empty .empty) .empty))
              (.node 1081020 805
                (.node 1071848 763 (.node 518507 888 .empty .empty) .empty)
                (.node 1091260 385 .empty .empty)))
            (.node 1420929 765
              (.node 1321021 63
                (.node 1300456 69 (.node 1268092 577 .empty .empty) .empty)
                (.node 1326833 786 .empty .empty))
              (.node 1567681 807
                (.node 1566893 303 (.node 1437825 683 .empty .empty) .empty)
                (.node 1578966 689 .empty .empty))))))
      (.node 131508867 14
        (.node 8131627 826
          (.node 2073879 273
            (.node 1840171 827
              (.node 1818946 825
                (.node 1724798 275 (.node 1705022 782 .empty .empty) .empty)
                (.node 1823766 758 (.node 1819606 420 .empty .empty) .empty))
              (.node 2033687 685
                (.node 1917291 760 (.node 1858131 547 .empty .empty) .empty)
                (.node 2048643 61 .empty .empty)))
            (.node 5761197 302
              (.node 4913128 721
                (.node 4446184 68 (.node 4291944 690 .empty .empty) .empty)
                (.node 5150036 227 .empty .empty))
              (.node 6831486 66
                (.node 6315330 1072 (.node 5941773 17 .empty .empty) .empty)
                (.node 7066646 757 .empty .empty))))
          (.node 26563646 230
            (.node 21151361 1042
              (.node 17496040 720
                (.node 8208747 759 (.node 8149587 546 .empty .empty) .empty)
                (.node 20879036 887 (.node 20802216 13 .empty .empty) .empty))
              (.node 23855081 127
                (.node 23608361 460 (.node 22718989 16 .empty .empty) .empty)
                (.node 25068221 726 .empty .empty)))
            (.node 78093948 655
              (.node 71133864 12
                (.node 32068931 228 (.node 30845571 15 .empty .empty) .empty)
                (.node 71210684 886 .empty .empty))
              (.node 90717225 459
                (.node 88260225 1041 (.node 84818153 209 .empty .empty) .empty)
                (.node 110449726 229 .empty .empty)))))
        (.node 29342645570 1007
          (.node 8208861507 163
            (.node 1889838247 635
              (.node 1186987668 126
                (.node 493355051 711 (.node 377488061 713 .empty .empty) .empty)
                (.node 1546398761 375 (.node 1451229885 712 .empty .empty) .empty))
              (.node 6103485377 893
                (.node 5413974717 831 (.node 2103967787 710 .empty .empty) .empty)
                (.node 7854105643 1018 .empty .empty)))
            (.node 22593843901 830
              (.node 20121900788 841
                (.node 19963411036 494 (.node 8332289191 634 .empty .empty) .empty)
                (.node 22516040681 876 .empty .empty))
              (.node 27125888270 187
                (.node 25670091681 89 (.node 23283354561 892 .empty .empty) .empty)
                (.node 27856410562 673 .empty .empty))))
          (.node 109456590786 595
            (.node 85206609256 436
              (.node 33623909419 1017
                (.node 30157135963 972 (.node 29802370822 917 .empty .empty) .empty)
                (.node 80491801556 732 (.node 75134638056 291 .empty .empty) .empty))
              (.node 94389568417 88
                (.node 86948946921 250 (.node 85529886356 262 .empty .empty) .empty)
                (.node 104103625686 1 .empty .empty)))
            (.node 447701009366 0
              (.node 131023792151 1048
                (.node 126304786051 448 (.node 115701716742 916 .empty .empty) .empty)
                (.node 286650231764 731 .empty .empty))
              (.node 1935221015191 466
                (.node 1632821754921 621 (.node 543340652567 1047 .empty .empty) .empty)
                (.node 8532290781847 465 .empty .empty)))))))))

def anchor (block : List Letter) : Nat :=
  anchors.lookup (block.foldl (fun k x => 4 * k + x.val) 1)

end ZiminF34
