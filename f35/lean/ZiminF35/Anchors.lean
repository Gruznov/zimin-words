import ZiminF35.Data

namespace ZiminF35

inductive AnchorTree where
  | empty
  | node (key position : Nat) (left right : AnchorTree)

def AnchorTree.lookup (code : Nat) : AnchorTree → Nat
  | .empty => 0
  | .node k p l r => if code < k then l.lookup code else if k < code then r.lookup code else p

-- Generated from the accepted ASCII bytes by tools/anchors.py.
private def branch187 : AnchorTree :=
  (.node 187 10410 (.node 156 10572 (.node 140 885 (.node 130 3608 (.node 125 10600 .empty .empty) (.node 135 5381 .empty .empty)) (.node 151 8482 (.node 145 6351 .empty .empty) .empty)) (.node 171 1646 (.node 166 2087 (.node 161 10476 .empty .empty) .empty) (.node 182 4641 (.node 177 2064 .empty .empty) .empty))) (.node 223 8505 (.node 208 5809 (.node 197 5802 (.node 192 6344 .empty .empty) (.node 203 3984 .empty .empty)) (.node 218 10544 (.node 213 3615 .empty .empty) .empty)) (.node 239 3991 (.node 234 892 (.node 229 4634 .empty .empty) .empty) (.node 249 10516 (.node 244 10469 .empty .empty) .empty))))

private def branch710 : AnchorTree :=
  (.node 710 10036 (.node 670 10068 (.node 655 10437 (.node 640 884 (.node 635 5380 .empty .empty) (.node 645 6350 .empty .empty)) (.node 665 5615 (.node 660 156 .empty .empty) .empty)) (.node 690 2286 (.node 685 10507 (.node 680 294 .empty .empty) .empty) (.node 705 5847 (.node 695 5647 .empty .empty) .empty))) (.node 745 10535 (.node 730 2392 (.node 720 188 (.node 715 10563 .empty .empty) .empty) (.node 740 124 (.node 735 5583 .empty .empty) .empty)) (.node 766 4355 (.node 761 8066 (.node 751 10619 .empty .empty) .empty) (.node 776 8481 (.node 771 6984 .empty .empty) .empty))))

private def branch630 : AnchorTree :=
  (.node 630 3607 branch187 branch710)

private def branch866 : AnchorTree :=
  (.node 866 7919 (.node 826 9892 (.node 811 7 (.node 796 1645 (.node 791 2086 .empty .empty) (.node 801 8184 .empty .empty)) (.node 821 9691 (.node 816 7016 .empty .empty) .empty)) (.node 846 8098 (.node 841 10453 (.node 836 6837 .empty .empty) .empty) (.node 861 4323 (.node 851 7102 .empty .empty) .empty))) (.node 902 7273 (.node 882 6103 (.node 877 10461 (.node 871 10421 .empty .empty) .empty) (.node 897 9417 (.node 892 728 .empty .empty) .empty)) (.node 922 760 (.node 917 4901 (.node 907 10591 .empty .empty) .empty) (.node 932 4640 (.node 927 2063 .empty .empty) .empty))))

private def branch1023 : AnchorTree :=
  (.node 1023 9472 (.node 982 696 (.node 967 10527 (.node 952 846 (.node 947 5801 .empty .empty) (.node 957 9385 .empty .empty)) (.node 977 5102 (.node 972 7203 .empty .empty) .empty)) (.node 1003 10483 (.node 997 10445 (.node 992 6071 .empty .empty) .empty) (.node 1013 1716 (.node 1008 2948 .empty .empty) .empty))) (.node 1058 4777 (.node 1038 9504 (.node 1033 10499 (.node 1028 3066 .empty .empty) .empty) (.node 1053 10324 (.node 1048 10123 .empty .empty) .empty)) (.node 1078 3983 (.node 1073 2980 (.node 1063 10429 .empty .empty) .empty) (.node 1088 3614 (.node 1083 5808 .empty .empty) .empty))))

private def branch942 : AnchorTree :=
  (.node 942 6343 branch866 branch1023)

private def branch786 : AnchorTree :=
  (.node 786 10475 branch630 branch942)

private def branch1179 : AnchorTree :=
  (.node 1179 1873 (.node 1139 1771 (.node 1123 10611 (.node 1108 1684 (.node 1103 9590 .empty .empty) (.node 1113 2916 .empty .empty)) (.node 1134 3336 (.node 1129 10583 .empty .empty) .empty)) (.node 1159 10555 (.node 1154 3569 (.node 1144 1130 .empty .empty) .empty) (.node 1169 1803 (.node 1164 1277 .empty .empty) .empty))) (.node 1214 3304 (.node 1194 3483 (.node 1189 10491 (.node 1184 1098 .empty .empty) .empty) (.node 1209 2185 (.node 1204 1363 .empty .empty) .empty)) (.node 1234 891 (.node 1229 4633 (.node 1219 10401 .empty .empty) .empty) (.node 1244 10468 (.node 1239 3990 .empty .empty) .empty))))

private def branch3235 : AnchorTree :=
  (.node 3235 5582 (.node 3195 5646 (.node 3180 293 (.node 3165 5614 (.node 3160 155 .empty .empty) (.node 3170 10067 .empty .empty)) (.node 3190 2285 (.node 3185 10506 .empty .empty) .empty)) (.node 3215 10562 (.node 3210 10035 (.node 3205 5846 .empty .empty) .empty) (.node 3230 2391 (.node 3220 187 .empty .empty) .empty))) (.node 3310 220 (.node 3285 91 (.node 3245 10534 (.node 3240 123 .empty .empty) .empty) (.node 3295 10003 (.node 3290 5550 .empty .empty) .empty)) (.node 3335 8234 (.node 3320 7152 (.node 3315 3422 .empty .empty) .empty) (.node 3345 7142 (.node 3340 5679 .empty .empty) .empty))))

private def branch3155 : AnchorTree :=
  (.node 3155 10436 branch1179 branch3235)

private def branch3490 : AnchorTree :=
  (.node 3490 10186 (.node 3440 2359 (.node 3415 10196 (.node 3370 2318 (.node 3365 3432 .empty .empty) (.node 3405 406 .empty .empty)) (.node 3430 453 (.node 3420 2248 .empty .empty) .empty)) (.node 3465 2424 (.node 3455 7982 (.node 3445 5814 .empty .empty) .empty) (.node 3480 7992 (.node 3470 10072 .empty .empty) .empty))) (.node 3560 2584 (.node 3535 1216 (.node 3530 5959 (.node 3495 5879 .empty .empty) .empty) (.node 3555 9764 (.node 3545 9640 .empty .empty) .empty)) (.node 3585 2471 (.node 3580 8734 (.node 3570 9630 .empty .empty) .empty) (.node 3605 9754 (.node 3595 261 .empty .empty) .empty))))

private def branch3740 : AnchorTree :=
  (.node 3740 373 (.node 3690 4850 (.node 3665 4840 (.node 3655 2504 (.node 3620 326 .empty .empty) (.node 3660 4974 .empty .empty)) (.node 3685 8767 (.node 3680 6900 .empty .empty) .empty)) (.node 3715 486 (.node 3710 4964 (.node 3705 6910 .empty .empty) .empty) (.node 3735 5926 (.node 3730 2551 .empty .empty) .empty))) (.node 3821 9800 (.node 3771 6804 (.node 3766 4290 (.node 3761 7886 .empty .empty) .empty) (.node 3816 7923 (.node 3811 8130 .empty .empty) .empty)) (.node 3846 9695 (.node 3841 9838 (.node 3836 6946 .empty .empty) .empty) (.node 3866 8028 (.node 3861 6841 .empty .empty) .empty))))

private def branch3610 : AnchorTree :=
  (.node 3610 1226 branch3490 branch3740)

private def branch3360 : AnchorTree :=
  (.node 3360 8224 branch3155 branch3610)

private def branch1098 : AnchorTree :=
  (.node 1098 8504 branch786 branch3360)

private def branch3976 : AnchorTree :=
  (.node 3976 7101 (.node 3941 7015 (.node 3896 6983 (.node 3886 8065 (.node 3876 10618 .empty .empty) (.node 3891 4354 .empty .empty)) (.node 3936 6 (.node 3926 8183 .empty .empty) .empty)) (.node 3961 6836 (.node 3951 9891 (.node 3946 9690 .empty .empty) .empty) (.node 3971 8097 (.node 3966 10452 .empty .empty) .empty))) (.node 4051 7628 (.node 4001 7505 (.node 3991 7918 (.node 3986 4322 .empty .empty) (.node 3996 10420 .empty .empty)) (.node 4021 1203 (.node 4016 9653 .empty .empty) .empty)) (.node 4076 7106 (.node 4071 9859 (.node 4066 7069 .empty .empty) .empty) (.node 4096 1193 (.node 4091 6181 .empty .empty) .empty))))

private def branch4236 : AnchorTree :=
  (.node 4236 4817 (.node 4186 6543 (.node 4136 4827 (.node 4121 9924 (.node 4116 4359 .empty .empty) (.node 4126 3859 .empty .empty)) (.node 4176 8293 (.node 4146 4987 .empty .empty) .empty)) (.node 4211 6304 (.node 4201 3996 (.node 4196 4997 .empty .empty) .empty) (.node 4226 8188 (.node 4221 8151 .empty .empty) .empty))) (.node 4311 4029 (.node 4261 10209 (.node 4251 6337 (.node 4246 8331 .empty .empty) .empty) (.node 4301 3386 (.node 4266 2235 .empty .empty) .empty)) (.node 4336 10219 (.node 4326 3376 (.node 4316 2225 .empty .empty) .empty) (.node 4351 6510 (.node 4341 7661 .empty .empty) .empty))))

private def branch4101 : AnchorTree :=
  (.node 4101 6143 branch3976 branch4236)

private def branch4497 : AnchorTree :=
  (.node 4497 5048 (.node 4422 8280 (.node 4397 9352 (.node 4382 6038 (.node 4366 7472 .empty .empty) (.node 4392 663 .empty .empty)) (.node 4417 5010 (.node 4407 7235 .empty .empty) .empty)) (.node 4472 8270 (.node 4467 792 (.node 4457 1157 .empty .empty) .empty) (.node 4492 4905 (.node 4482 1147 .empty .empty) .empty))) (.node 4547 813 (.node 4522 4863 (.node 4517 6887 (.node 4502 7381 .empty .empty) .empty) (.node 4542 5069 (.node 4527 8442 .empty .empty) .empty)) (.node 4597 9421 (.node 4592 5134 (.node 4577 10140 .empty .empty) .empty) (.node 4617 6877 (.node 4602 10150 .empty .empty) .empty))))

private def branch4727 : AnchorTree :=
  (.node 4727 5101 (.node 4667 4900 (.node 4647 9416 (.node 4632 6102 (.node 4627 10460 .empty .empty) (.node 4642 727 .empty .empty)) (.node 4657 10590 (.node 4652 7272 .empty .empty) .empty)) (.node 4707 9384 (.node 4702 845 (.node 4672 759 .empty .empty) .empty) (.node 4722 7202 (.node 4717 10526 .empty .empty) .empty))) (.node 4772 3409 (.node 4747 10444 (.node 4742 6070 (.node 4732 695 .empty .empty) .empty) (.node 4757 7165 (.node 4752 968 .empty .empty) .empty)) (.node 4797 3399 (.node 4782 9127 (.node 4777 2212 .empty .empty) .empty) (.node 4832 8938 (.node 4827 565 .empty .empty) .empty))))

private def branch4622 : AnchorTree :=
  (.node 4622 878 branch4497 branch4727)

private def branch4361 : AnchorTree :=
  (.node 4361 3826 branch4101 branch4622)

private def branch4977 : AnchorTree :=
  (.node 4977 9094 (.node 4902 7936 (.node 4877 8971 (.node 4857 6107 (.node 4852 2202 .empty .empty) (.node 4872 7305 .empty .empty)) (.node 4892 9777 (.node 4882 9617 .empty .empty) .empty)) (.node 4952 7946 (.node 4917 9787 (.node 4907 598 .empty .empty) .empty) (.node 4967 8475 (.node 4957 9607 .empty .empty) .empty))) (.node 5033 3012 (.node 5008 2883 (.node 4992 7348 (.node 4982 935 .empty .empty) .empty) (.node 5023 4744 (.node 5013 1651 .empty .empty) .empty)) (.node 5058 9434 (.node 5048 10232 (.node 5038 3363 .empty .empty) .empty) (.node 5073 10127 (.node 5063 10270 .empty .empty) .empty))))

private def branch5238 : AnchorTree :=
  (.node 5238 1720 (.node 5163 9557 (.node 5138 10085 (.node 5123 9536 (.node 5113 3353 .empty .empty) (.node 5128 3174 .empty .empty)) (.node 5153 2669 (.node 5148 7969 .empty .empty) .empty)) (.node 5188 4433 (.node 5178 9594 (.node 5173 10291 .empty .empty) .empty) (.node 5228 4395 (.node 5198 7959 .empty .empty) .empty))) (.node 5283 4679 (.node 5258 4951 (.node 5253 1639 (.node 5248 10356 .empty .empty) .empty) (.node 5278 9708 (.node 5273 6923 .empty .empty) .empty)) (.node 5308 4556 (.node 5303 8846 (.node 5298 6933 .empty .empty) .empty) (.node 5353 9718 (.node 5323 3033 .empty .empty) .empty))))

private def branch5108 : AnchorTree :=
  (.node 5108 4781 branch4977 branch5238)

private def branch5448 : AnchorTree :=
  (.node 5448 2979 (.node 5408 10498 (.node 5388 1715 (.node 5378 10482 (.node 5373 3098 .empty .empty) (.node 5383 2947 .empty .empty)) (.node 5403 3065 (.node 5398 9471 .empty .empty) .empty)) (.node 5428 10323 (.node 5423 10122 (.node 5413 9503 .empty .empty) .empty) (.node 5438 10428 (.node 5433 4776 .empty .empty) .empty))) (.node 5508 8247 (.node 5488 2915 (.node 5483 1683 (.node 5478 9589 .empty .empty) .empty) (.node 5503 4589 (.node 5498 10610 .empty .empty) .empty)) (.node 5533 8879 (.node 5528 1180 (.node 5513 7129 .empty .empty) .empty) (.node 5553 1170 (.node 5538 7119 .empty .empty) .empty))))

private def branch5694 : AnchorTree :=
  (.node 5694 6120 (.node 5644 1065 (.node 5613 3141 (.node 5603 4646 (.node 5563 2702 .empty .empty) (.node 5608 1606 .empty .empty)) (.node 5639 2152 (.node 5634 3271 .empty .empty) .empty)) (.node 5669 6130 (.node 5664 4372 (.node 5659 3515 .empty .empty) .empty) (.node 5689 1835 (.node 5684 2189 .empty .empty) .empty))) (.node 5769 1239 (.node 5719 1309 (.node 5714 4382 (.node 5709 1733 .empty .empty) .empty) (.node 5764 9741 (.node 5754 3691 .empty .empty) .empty)) (.node 5794 1840 (.node 5789 1330 (.node 5779 3734 .empty .empty) .empty) (.node 5814 1395 (.node 5804 4918 .empty .empty) .empty))))

private def branch5558 : AnchorTree :=
  (.node 5558 8257 branch5448 branch5694)

private def branch5358 : AnchorTree :=
  (.node 5358 4941 branch5108 branch5558)

private def branch4847 : AnchorTree :=
  (.node 4847 7240 branch4361 branch5358)

private def branch3871 : AnchorTree :=
  (.node 3871 7048 branch1098 branch4847)

private def branch5954 : AnchorTree :=
  (.node 5954 4794 (.node 5904 4804 (.node 5879 1981 (.node 5839 9731 (.node 5829 4928 .empty .empty) (.node 5844 1905 .empty .empty)) (.node 5894 8211 (.node 5884 3445 .empty .empty) .empty)) (.node 5929 2024 (.node 5919 8201 (.node 5909 1547 .empty .empty) .empty) (.node 5944 3536 (.node 5934 1438 .empty .empty) .empty))) (.node 6034 2057 (.node 6009 10173 (.node 5969 3601 (.node 5959 3340 .empty .empty) (.node 6004 1471 .empty .empty)) (.node 6029 6854 (.node 6014 8005 .empty .empty) .empty)) (.node 6059 10163 (.node 6054 6864 (.node 6039 8015 .empty .empty) .empty) (.node 6079 1514 (.node 6064 3767 .empty .empty) .empty))))

private def branch6194 : AnchorTree :=
  (.node 6194 3482 (.node 6159 10554 (.node 6139 1770 (.node 6129 10582 (.node 6089 3658 .empty .empty) (.node 6134 3335 .empty .empty)) (.node 6154 3568 (.node 6144 1129 .empty .empty) .empty)) (.node 6179 1872 (.node 6169 1802 (.node 6164 1276 .empty .empty) .empty) (.node 6189 10490 (.node 6184 1097 .empty .empty) .empty))) (.node 15790 5549 (.node 6214 3303 (.node 6209 2184 (.node 6204 1362 .empty .empty) .empty) (.node 15785 90 (.node 6219 10400 .empty .empty) .empty)) (.node 15815 3421 (.node 15810 219 (.node 15795 10002 .empty .empty) .empty) (.node 15835 8233 (.node 15820 7151 .empty .empty) .empty))))

private def branch6084 : AnchorTree :=
  (.node 6084 1948 branch5954 branch6194)

private def branch15970 : AnchorTree :=
  (.node 15970 10071 (.node 15920 2247 (.node 15870 2317 (.node 15860 8223 (.node 15845 7141 .empty .empty) (.node 15865 3431 .empty .empty)) (.node 15915 10195 (.node 15905 405 .empty .empty) .empty)) (.node 15945 5813 (.node 15940 2358 (.node 15930 452 .empty .empty) .empty) (.node 15965 2423 (.node 15955 7981 .empty .empty) .empty))) (.node 16045 9639 (.node 15995 5878 (.node 15990 10185 (.node 15980 7991 .empty .empty) .empty) (.node 16035 1215 (.node 16030 5958 .empty .empty) .empty)) (.node 16070 9629 (.node 16060 2583 (.node 16055 9763 .empty .empty) .empty) (.node 16085 2470 (.node 16080 8733 .empty .empty) .empty))))

private def branch16230 : AnchorTree :=
  (.node 16230 2550 (.node 16180 6899 (.node 16155 2503 (.node 16110 1225 (.node 16105 9753 .empty .empty) (.node 16120 325 .empty .empty)) (.node 16165 4839 (.node 16160 4973 .empty .empty) .empty)) (.node 16205 6909 (.node 16190 4849 (.node 16185 8766 .empty .empty) .empty) (.node 16215 485 (.node 16210 4963 .empty .empty) .empty))) (.node 16460 8291 (.node 16435 331 (.node 16240 372 (.node 16235 5925 .empty .empty) .empty) (.node 16445 6141 (.node 16440 7104 .empty .empty) .empty)) (.node 16485 3384 (.node 16470 8186 (.node 16465 5884 .empty .empty) .empty) (.node 16495 2429 (.node 16490 3374 .empty .empty) .empty))))

private def branch16095 : AnchorTree :=
  (.node 16095 260 branch15970 branch16230)

private def branch15840 : AnchorTree :=
  (.node 15840 5678 branch6084 branch16095)

private def branch16815 : AnchorTree :=
  (.node 16815 2290 (.node 16695 5651 (.node 16615 128 (.node 16590 3364 (.node 16570 9619 .empty .empty) (.node 16595 192 .empty .empty)) (.node 16685 5011 (.node 16620 4373 .empty .empty) .empty)) (.node 16735 5587 (.node 16720 8244 (.node 16710 4953 .empty .empty) .empty) (.node 16810 8281 (.node 16745 6131 .empty .empty) .empty))) (.node 17045 10206 (.node 16860 3442 (.node 16840 10233 (.node 16835 10040 .empty .empty) .empty) (.node 17040 4829 (.node 16865 10175 .empty .empty) .empty)) (.node 17115 378 (.node 17095 266 (.node 17090 9435 .empty .empty) .empty) (.node 17155 10393 (.node 17120 2190 .empty .empty) .empty))))

private def branch17370 : AnchorTree :=
  (.node 17370 6121 (.node 17245 8692 (.node 17220 2200 (.node 17205 2210 (.node 17170 10148 .empty .empty) (.node 17215 2509 .empty .empty)) (.node 17240 7944 (.node 17230 7934 .empty .empty) .empty)) (.node 17330 10082 (.node 17295 2258 (.node 17280 7924 .empty .empty) .empty) (.node 17355 2396 (.node 17345 7131 .empty .empty) .empty))) (.node 17490 8002 (.node 17455 5851 (.node 17415 5619 (.node 17405 9801 .empty .empty) .empty) (.node 17480 9743 (.node 17465 10128 .empty .empty) .empty)) (.node 17685 1158 (.node 17670 2237 (.node 17660 9650 .empty .empty) .empty) (.node 17735 5931 (.node 17695 5819 .empty .empty) .empty))))

private def branch17165 : AnchorTree :=
  (.node 17165 10138 branch16815 branch17370)

private def branch17980 : AnchorTree :=
  (.node 17980 1178 (.node 17905 5466 (.node 17820 9774 (.node 17795 10008 (.node 17780 6947 .empty .empty) (.node 17805 6889 .empty .empty)) (.node 17870 4383 (.node 17855 2556 .empty .empty) .empty)) (.node 17930 9706 (.node 17920 4393 (.node 17910 9592 .empty .empty) .empty) (.node 17945 9716 (.node 17935 9961 .empty .empty) .empty))) (.node 18060 8271 (.node 18030 9696 (.node 17995 411 (.node 17985 1168 .empty .empty) .empty) (.node 18055 298 (.node 18035 160 .empty .empty) .empty)) (.node 18285 1205 (.node 18110 8213 (.node 18105 1236 .empty .empty) .empty) (.node 18310 1148 (.node 18290 4984 .empty .empty) .empty))))

private def branch18580 : AnchorTree :=
  (.node 18580 7971 (.node 18455 8739 (.node 18415 5555 (.node 18340 4782 (.node 18335 2476 .empty .empty) (.node 18405 6842 .empty .empty)) (.node 18440 3411 (.node 18430 4860 .empty .empty) .empty)) (.node 18535 96 (.node 18530 8029 (.node 18465 3354 .empty .empty) .empty) (.node 18560 4906 (.node 18555 458 .empty .empty) .empty))) (.node 18685 5508 (.node 18660 4916 (.node 18655 2589 (.node 18585 6920 .empty .empty) .empty) (.node 18680 4802 (.node 18665 4926 .empty .empty) .empty)) (.node 18710 6862 (.node 18705 6852 (.node 18690 4792 .empty .empty) .empty) (.node 18811 7450 (.node 18715 49 .empty .empty) .empty))))

private def branch18315 : AnchorTree :=
  (.node 18315 2364 branch17980 branch18580)

private def branch17745 : AnchorTree :=
  (.node 17745 1734 branch17165 branch18315)

private def branch16565 : AnchorTree :=
  (.node 16565 7162 branch15840 branch17745)

private def branch19121 : AnchorTree :=
  (.node 19121 9742 (.node 18871 6282 (.node 18846 9752 (.node 18836 9762 (.node 18821 7990 .empty .empty) (.node 18841 3804 .empty .empty)) (.node 18866 6908 (.node 18861 6898 .empty .empty) .empty)) (.node 19091 10086 (.node 19071 7933 (.node 19066 2214 .empty .empty) .empty) (.node 19116 8038 (.node 19096 8102 .empty .empty) .empty))) (.node 19246 1240 (.node 19211 9705 (.node 19196 9810 (.node 19186 6888 .empty .empty) .empty) (.node 19236 4327 (.node 19221 1182 .empty .empty) .empty)) (.node 19336 6956 (.node 19316 7020 (.node 19311 4864 .empty .empty) .empty) (.node 19361 4806 (.node 19341 7970 .empty .empty) .empty))))

private def branch19626 : AnchorTree :=
  (.node 19626 7504 (.node 19461 6945 (.node 19436 8129 (.node 19391 4289 (.node 19386 7885 .empty .empty) (.node 19396 6803 .empty .empty)) (.node 19446 9799 (.node 19441 7922 .empty .empty) .empty)) (.node 19486 6840 (.node 19471 9694 (.node 19466 9837 .empty .empty) .empty) (.node 19496 7047 (.node 19491 8027 .empty .empty) .empty))) (.node 19701 7105 (.node 19676 7627 (.node 19646 1202 (.node 19641 9652 .empty .empty) .empty) (.node 19696 9858 (.node 19691 7068 .empty .empty) .empty)) (.node 19726 6142 (.node 19721 1192 (.node 19716 6180 .empty .empty) .empty) (.node 19746 9923 (.node 19741 4358 .empty .empty) .empty))))

private def branch19366 : AnchorTree :=
  (.node 19366 6851 branch19121 branch19626)

private def branch19886 : AnchorTree :=
  (.node 19886 10208 (.node 19836 6303 (.node 19811 6542 (.node 19771 4986 (.node 19761 4826 .empty .empty) (.node 19801 8292 .empty .empty)) (.node 19826 3995 (.node 19821 4996 .empty .empty) .empty)) (.node 19861 4816 (.node 19851 8187 (.node 19846 8150 .empty .empty) .empty) (.node 19876 6336 (.node 19871 8330 .empty .empty) .empty))) (.node 19961 10218 (.node 19936 4028 (.node 19926 3385 (.node 19891 2234 .empty .empty) .empty) (.node 19951 3375 (.node 19941 2224 .empty .empty) .empty)) (.node 19986 3825 (.node 19976 6509 (.node 19966 7660 .empty .empty) .empty) (.node 20016 1213 (.node 19991 7471 .empty .empty) .empty))))

private def branch20371 : AnchorTree :=
  (.node 20371 3960 (.node 20271 1145 (.node 20121 4919 (.node 20096 8156 (.node 20091 9595 .empty .empty) (.node 20116 7477 .empty .empty)) (.node 20266 1155 (.node 20251 7762 .empty .empty) .empty)) (.node 20346 6105 (.node 20341 6488 (.node 20326 7163 .empty .empty) .empty) (.node 20366 9605 (.node 20351 9615 .empty .empty) .empty))) (.node 20496 1135 (.node 20451 3365 (.node 20396 6988 (.node 20376 3423 .empty .empty) .empty) (.node 20476 6153 (.node 20471 7116 .empty .empty) .empty)) (.node 20576 9896 (.node 20516 9663 (.node 20501 7153 .empty .empty) .empty) (.node 20601 4369 (.node 20591 7960 .empty .empty) .empty))))

private def branch20021 : AnchorTree :=
  (.node 20021 4976 branch19886 branch20371)

private def branch19751 : AnchorTree :=
  (.node 19751 3858 branch19366 branch20021)

private def branch21001 : AnchorTree :=
  (.node 21001 4130 (.node 20876 8235 (.node 20696 9864 (.node 20646 4837 (.node 20636 10198 .empty .empty) (.node 20686 10141 .empty .empty)) (.node 20746 4929 (.node 20736 3831 .empty .empty) .empty)) (.node 20946 9789 (.node 20926 5007 (.node 20896 6809 .empty .empty) .empty) (.node 20996 9732 (.node 20976 6515 .empty .empty) .empty))) (.node 21101 8245 (.node 21051 4949 (.node 21021 4779 (.node 21011 9432 .empty .empty) .empty) (.node 21071 4939 (.node 21061 6782 .empty .empty) .empty)) (.node 21126 7143 (.node 21121 7606 (.node 21111 8255 .empty .empty) .empty) (.node 21176 8303 (.node 21136 8070 .empty .empty) .empty))))

private def branch21576 : AnchorTree :=
  (.node 21576 4001 (.node 21336 6309 (.node 21266 9642 (.node 21236 8198 (.node 21226 6132 .empty .empty) (.node 21261 2245 .empty .empty)) (.node 21316 7074 (.node 21311 10151 .empty .empty) .empty)) (.node 21516 4295 (.node 21501 8225 (.node 21341 4396 .empty .empty) .empty) (.node 21566 3396 (.node 21551 8282 .empty .empty) .empty))) (.node 21701 10229 (.node 21636 7891 (.node 21626 3433 (.node 21591 1721 .empty .empty) .empty) (.node 21686 6878 (.node 21676 7633 .empty .empty) .empty)) (.node 21761 2187 (.node 21751 6644 (.node 21711 6935 .empty .empty) .empty) (.node 21801 3443 (.node 21766 1731 .empty .empty) .empty))))

private def branch21186 : AnchorTree :=
  (.node 21186 9422 branch21001 branch21576)

private def branch21997 : AnchorTree :=
  (.node 21997 8916 (.node 21922 8222 (.node 21841 7864 (.node 21826 10171 (.node 21816 3338 .empty .empty) (.node 21836 10161 .empty .empty)) (.node 21917 8232 (.node 21907 7326 .empty .empty) .empty)) (.node 21972 1224 (.node 21967 913 (.node 21957 1214 .empty .empty) .empty) (.node 21992 4962 (.node 21982 4972 .empty .empty) .empty))) (.node 22122 3446 (.node 22092 4952 (.node 22047 3388 (.node 22042 8290 .empty .empty) .empty) (.node 22117 6075 (.node 22097 7207 .empty .empty) .empty)) (.node 22332 9596 (.node 22297 764 (.node 22282 9654 .empty .empty) .empty) (.node 22357 700 (.node 22347 1167 .empty .empty) .empty))))

private def branch22627 : AnchorTree :=
  (.node 22627 8606 (.node 22517 9766 (.node 22467 6924 (.node 22417 5020 (.node 22407 1204 .empty .empty) (.node 22457 9389 .empty .empty)) (.node 22492 6866 (.node 22482 4915 .empty .empty) .empty)) (.node 22597 7245 (.node 22592 9709 (.node 22522 6897 .empty .empty) .empty) (.node 22622 4805 (.node 22617 7353 .empty .empty) .empty))) (.node 22727 10207 (.node 22702 4825 (.node 22647 6839 (.node 22642 6944 .empty .empty) .empty) (.node 22722 4815 (.node 22717 9072 .empty .empty) .empty)) (.node 22877 10197 (.node 22747 543 (.node 22742 10217 .empty .empty) .empty) (.node 22952 9431 (.node 22897 4873 .empty .empty) .empty))))

private def branch22372 : AnchorTree :=
  (.node 22372 8212 branch21997 branch22627)

private def branch21811 : AnchorTree :=
  (.node 21811 4268 branch21186 branch22372)

private def branch20616 : AnchorTree :=
  (.node 20616 8017 branch19751 branch21811)

private def branch18816 : AnchorTree :=
  (.node 18816 7980 branch16565 branch20616)

private def branch5819 : AnchorTree :=
  (.node 5819 1134 branch3871 branch18816)

private def branch23167 : AnchorTree :=
  (.node 23167 5009 (.node 23102 2191 (.node 23017 732 (.node 22997 8202 (.node 22977 5106 .empty .empty) (.node 23002 2249 .empty .empty)) (.node 23092 6934 (.node 23077 850 .empty .empty) .empty)) (.node 23142 662 (.node 23132 6037 (.node 23117 10160 .empty .empty) .empty) (.node 23157 7234 (.node 23147 9351 .empty .empty) .empty))) (.node 23247 5047 (.node 23222 8269 (.node 23207 1156 (.node 23172 8279 .empty .empty) (.node 23217 791 .empty .empty)) (.node 23242 4904 (.node 23232 1146 .empty .empty) .empty)) (.node 23272 4862 (.node 23267 6886 (.node 23252 7380 .empty .empty) .empty) (.node 23292 5068 (.node 23277 8441 .empty .empty) .empty))))

private def branch23577 : AnchorTree :=
  (.node 23577 564 (.node 23502 967 (.node 23352 10149 (.node 23342 5133 (.node 23327 10139 .empty .empty) (.node 23347 9420 .empty .empty)) (.node 23372 877 (.node 23367 6876 .empty .empty) .empty)) (.node 23527 2211 (.node 23522 3408 (.node 23507 7164 .empty .empty) .empty) (.node 23547 3398 (.node 23532 9126 .empty .empty) .empty))) (.node 23627 8970 (.node 23602 2201 (.node 23597 7239 (.node 23582 8937 .empty .empty) .empty) (.node 23622 7304 (.node 23607 6106 .empty .empty) .empty)) (.node 23652 7935 (.node 23642 9776 (.node 23632 9616 .empty .empty) .empty) (.node 23667 9786 (.node 23657 597 .empty .empty) .empty))))

private def branch23297 : AnchorTree :=
  (.node 23297 812 branch23167 branch23577)

private def branch23897 : AnchorTree :=
  (.node 23897 9357 (.node 23772 4852 (.node 23732 934 (.node 23717 8474 (.node 23707 9606 .empty .empty) (.node 23727 9093 .empty .empty)) (.node 23757 3419 (.node 23742 7347 .empty .empty) .empty)) (.node 23857 940 (.node 23797 818 (.node 23782 7107 .empty .empty) .empty) (.node 23877 7983 (.node 23872 4795 .empty .empty) .empty))) (.node 24132 3361 (.node 23977 9099 (.node 23922 2222 (.node 23902 7925 .empty .empty) .empty) (.node 24127 619 (.node 23997 3341 .empty .empty) .empty)) (.node 24157 9330 (.node 24152 10083 (.node 24147 3351 .empty .empty) .empty) (.node 24227 7127 (.node 24172 1718 .empty .empty) .empty))))

private def branch24467 : AnchorTree :=
  (.node 24467 9719 (.node 24357 1136 (.node 24277 7277 (.node 24252 10073 (.node 24247 8420 .empty .empty) (.node 24257 7175 .empty .empty)) (.node 24352 6117 (.node 24282 1194 .empty .empty) .empty)) (.node 24407 6144 (.node 24392 9627 (.node 24382 7154 .empty .empty) .empty) (.node 24457 8943 (.node 24417 5074 .empty .empty) .empty))) (.node 24592 4942 (.node 24527 9797 (.node 24517 668 (.node 24502 7993 .empty .empty) .empty) (.node 24577 570 (.node 24542 4999 .empty .empty) .empty)) (.node 24777 8447 (.node 24757 6043 (.node 24752 10187 .empty .empty) .empty) (.node 24827 10129 (.node 24782 4360 .empty .empty) .empty))))

private def branch24232 : AnchorTree :=
  (.node 24232 7117 branch23897 branch24467)

private def branch23702 : AnchorTree :=
  (.node 23702 7945 branch23297 branch24232)

private def branch25058 : AnchorTree :=
  (.node 25058 10194 (.node 24952 8003 (.node 24902 9739 (.node 24882 4370 (.node 24877 9228 .empty .empty) (.node 24892 4380 .empty .empty)) (.node 24917 9729 (.node 24907 641 .empty .empty) .empty)) (.node 25033 3119 (.node 24967 6016 (.node 24957 8013 .empty .empty) .empty) (.node 25048 3430 (.node 25038 3420 .empty .empty) .empty))) (.node 25163 7108 (.node 25108 4838 (.node 25073 10184 (.node 25063 1584 .empty .empty) .empty) (.node 25123 4534 (.node 25113 4848 .empty .empty) .empty)) (.node 25198 2984 (.node 25188 7166 (.node 25173 3373 .empty .empty) .empty) (.node 25248 10174 (.node 25238 2920 .empty .empty) .empty))))

private def branch25648 : AnchorTree :=
  (.node 25648 6912 (.node 25538 9508 (.node 25358 1688 (.node 25308 10137 (.node 25298 10242 .empty .empty) (.node 25323 7948 .empty .empty)) (.node 25533 4988 (.node 25373 8006 .empty .empty) .empty)) (.node 25608 4930 (.node 25563 3410 (.node 25558 9444 .empty .empty) .empty) (.node 25638 7979 (.node 25613 4791 .empty .empty) .empty))) (.node 25763 7921 (.node 25738 3146 (.node 25698 3038 (.node 25688 2213 .empty .empty) .empty) (.node 25753 2723 (.node 25748 6855 .empty .empty) .empty)) (.node 25813 4610 (.node 25803 9651 (.node 25773 8026 .empty .empty) .empty) (.node 25853 2233 (.node 25823 4357 .empty .empty) .empty))))

private def branch25283 : AnchorTree :=
  (.node 25283 4828 branch25058 branch25648)

private def branch26238 : AnchorTree :=
  (.node 26238 3342 (.node 25998 8016 (.node 25928 1159 (.node 25878 1217 (.node 25873 8824 .empty .empty) (.node 25898 9476 .empty .empty)) (.node 25978 4405 (.node 25948 9604 .empty .empty) .empty)) (.node 26178 10328 (.node 26138 10095 (.node 26128 9641 .empty .empty) .empty) (.node 26228 1730 (.node 26188 3400 .empty .empty) .empty))) (.node 26373 6865 (.node 26283 8294 (.node 26273 4961 (.node 26258 8236 .empty .empty) .empty) (.node 26358 1611 (.node 26298 10296 .empty .empty) .empty)) (.node 26403 6943 (.node 26398 4749 (.node 26378 9765 .empty .empty) .empty) (.node 26478 4651 (.node 26423 10221 .empty .empty) .empty))))

private def branch26783 : AnchorTree :=
  (.node 26783 4998 (.node 26603 9775 (.node 26528 6885 (.node 26508 5008 (.node 26503 5255 .empty .empty) (.node 26523 4903 .empty .empty)) (.node 26548 6875 (.node 26533 4722 .empty .empty) .empty)) (.node 26753 9631 (.node 26623 2647 (.node 26608 9785 .empty .empty) .empty) (.node 26778 3070 (.node 26758 2952 .empty .empty) .empty))) (.node 26908 3011 (.node 26883 2882 (.node 26858 9728 (.node 26853 4384 .empty .empty) .empty) (.node 26898 4743 (.node 26888 1650 .empty .empty) .empty)) (.node 26933 9433 (.node 26923 10231 (.node 26913 3362 .empty .empty) .empty) (.node 26948 10126 (.node 26938 10269 .empty .empty) .empty))))

private def branch26498 : AnchorTree :=
  (.node 26498 10164 branch26238 branch26783)

private def branch25863 : AnchorTree :=
  (.node 25863 2223 branch25283 branch26498)

private def branch24832 : AnchorTree :=
  (.node 24832 7956 branch23702 branch25863)

private def branch27113 : AnchorTree :=
  (.node 27113 1719 (.node 27038 9556 (.node 27013 10084 (.node 26998 9535 (.node 26988 3352 .empty .empty) (.node 27003 3173 .empty .empty)) (.node 27028 2668 (.node 27023 7968 .empty .empty) .empty)) (.node 27063 4432 (.node 27053 9593 (.node 27048 10290 .empty .empty) .empty) (.node 27103 4394 (.node 27073 7958 .empty .empty) .empty))) (.node 27158 4678 (.node 27133 4950 (.node 27128 1638 (.node 27123 10355 .empty .empty) .empty) (.node 27153 9707 (.node 27148 6922 .empty .empty) .empty)) (.node 27183 4555 (.node 27178 8845 (.node 27173 6932 .empty .empty) .empty) (.node 27228 9717 (.node 27198 3032 .empty .empty) .empty))))

private def branch27488 : AnchorTree :=
  (.node 27488 3140 (.node 27413 7118 (.node 27388 7128 (.node 27378 4588 (.node 27248 3097 .empty .empty) (.node 27383 8246 .empty .empty)) (.node 27408 8878 (.node 27403 1179 .empty .empty) .empty)) (.node 27438 2701 (.node 27433 8256 (.node 27428 1169 .empty .empty) .empty) (.node 27483 1605 (.node 27478 4645 .empty .empty) .empty))) (.node 27563 2203 (.node 27533 8189 (.node 27513 10074 (.node 27508 7139 .empty .empty) .empty) (.node 27558 4561 (.node 27538 9562 .empty .empty) .empty)) (.node 27653 9697 (.node 27638 1656 (.node 27628 9755 .empty .empty) .empty) (.node 27678 8851 (.node 27663 1190 .empty .empty) .empty))))

private def branch27233 : AnchorTree :=
  (.node 27233 4940 branch27113 branch27488)

private def branch28053 : AnchorTree :=
  (.node 28053 8209 (.node 28003 4700 (.node 27783 4818 (.node 27758 2888 (.node 27753 1227 .empty .empty) (.node 27778 2674 .empty .empty)) (.node 27808 9423 (.node 27803 8267 .empty .empty) .empty)) (.node 28028 1237 (.node 28013 6118 (.node 28008 6128 .empty .empty) .empty) (.node 28038 1132 (.node 28033 5357 .empty .empty) .empty))) (.node 28184 2246 (.node 28159 3636 (.node 28063 2861 (.node 28058 8199 .empty .empty) .empty) (.node 28169 7140 (.node 28164 7150 .empty .empty) .empty)) (.node 28209 9638 (.node 28194 10070 (.node 28189 1926 .empty .empty) .empty) (.node 28219 1416 (.node 28214 9628 .empty .empty) .empty))))

private def branch28539 : AnchorTree :=
  (.node 28539 1281 (.node 28419 1807 (.node 28339 3308 (.node 28314 9618 (.node 28294 8190 .empty .empty) (.node 28319 3487 .empty .empty)) (.node 28409 10210 (.node 28344 8248 .empty .empty) .empty)) (.node 28459 1743 (.node 28444 2199 (.node 28434 10152 .empty .empty) .empty) (.node 28534 2236 (.node 28469 7130 .empty .empty) .empty))) (.node 28769 9751 (.node 28584 4392 (.node 28564 9778 (.node 28559 1102 .empty .empty) .empty) (.node 28764 7994 (.node 28589 9720 .empty .empty) .empty)) (.node 28839 3663 (.node 28819 3541 (.node 28814 7937 .empty .empty) .empty) (.node 28879 3227 (.node 28844 1181 .empty .empty) .empty))))

private def branch28289 : AnchorTree :=
  (.node 28289 6140 branch28053 branch28539)

private def branch27688 : AnchorTree :=
  (.node 27688 6108 branch27233 branch28289)

private def branch29094 : AnchorTree :=
  (.node 29094 7120 (.node 28969 2002 (.node 28944 1191 (.node 28929 1201 (.node 28894 9693 .empty .empty) (.node 28939 1492 .empty .empty)) (.node 28964 4995 (.node 28954 4985 .empty .empty) .empty)) (.node 29054 1144 (.node 29019 1249 (.node 29004 4975 .empty .empty) .empty) (.node 29079 1367 (.node 29069 6109 .empty .empty) .empty))) (.node 29214 4938 (.node 29179 1877 (.node 29139 1775 (.node 29129 4841 .empty .empty) .empty) (.node 29204 4783 (.node 29189 9788 .empty .empty) .empty)) (.node 29409 3387 (.node 29394 1228 (.node 29384 8221 .empty .empty) .empty) (.node 29459 1953 (.node 29419 1845 .empty .empty) .empty))))

private def branch29704 : AnchorTree :=
  (.node 29704 3407 (.node 29629 2108 (.node 29544 4814 (.node 29519 1070 (.node 29504 6901 .empty .empty) (.node 29529 6843 .empty .empty)) (.node 29594 8258 (.node 29579 1519 .empty .empty) .empty)) (.node 29654 4861 (.node 29644 8268 (.node 29634 8278 .empty .empty) .empty) (.node 29669 9419 (.node 29659 1043 .empty .empty) .empty))) (.node 29784 2226 (.node 29754 4851 (.node 29719 3712 (.node 29709 3397 .empty .empty) .empty) (.node 29779 3573 (.node 29759 3455 .empty .empty) .empty)) (.node 30009 3434 (.node 29834 1722 (.node 29829 3350 .empty .empty) .empty) (.node 30034 3377 (.node 30014 10183 .empty .empty) .empty))))

private def branch29469 : AnchorTree :=
  (.node 29469 1171 branch29094 branch29704)

private def branch30304 : AnchorTree :=
  (.node 30304 4907 (.node 30179 2029 (.node 30139 2157 (.node 30064 7947 (.node 30059 1443 .empty .empty) (.node 30129 6911 .empty .empty)) (.node 30164 4361 (.node 30154 8025 .empty .empty) .empty)) (.node 30259 3276 (.node 30254 4965 (.node 30189 9608 .empty .empty) .empty) (.node 30284 10220 (.node 30279 3739 .empty .empty) .empty))) (.node 30409 2130 (.node 30384 10230 (.node 30379 1021 (.node 30309 6874 .empty .empty) .empty) (.node 30404 7967 (.node 30389 10125 .empty .empty) .empty)) (.node 30434 6931 (.node 30429 6921 (.node 30414 7957 .empty .empty) .empty) (.node 30634 3270 (.node 30439 3249 .empty .empty) .empty))))

private def branch30769 : AnchorTree :=
  (.node 30769 1238 (.node 30694 6119 (.node 30669 6129 (.node 30659 3514 (.node 30644 1064 .empty .empty) (.node 30664 4371 .empty .empty)) (.node 30689 1834 (.node 30684 2188 .empty .empty) .empty)) (.node 30719 1308 (.node 30714 4381 (.node 30709 1732 .empty .empty) .empty) (.node 30764 9740 (.node 30754 3690 .empty .empty) .empty))) (.node 30819 1133 (.node 30794 1839 (.node 30789 1329 (.node 30779 3733 .empty .empty) .empty) (.node 30814 1394 (.node 30804 4917 .empty .empty) .empty)) (.node 30844 1904 (.node 30839 9730 (.node 30829 4927 .empty .empty) .empty) (.node 30884 3444 (.node 30879 1980 .empty .empty) .empty))))

private def branch30639 : AnchorTree :=
  (.node 30639 2151 branch30304 branch30769)

private def branch30039 : AnchorTree :=
  (.node 30039 1335 branch29469 branch30639)

private def branch28889 : AnchorTree :=
  (.node 28889 9798 branch27688 branch30039)

private def branch26983 : AnchorTree :=
  (.node 26983 4780 branch24832 branch28889)

private def branch31029 : AnchorTree :=
  (.node 31029 6853 (.node 30954 4793 (.node 30929 2023 (.node 30909 1546 (.node 30904 4803 .empty .empty) (.node 30919 8200 .empty .empty)) (.node 30944 3535 (.node 30934 1437 .empty .empty) .empty)) (.node 31004 1470 (.node 30969 3600 (.node 30959 3339 .empty .empty) .empty) (.node 31014 8004 (.node 31009 10172 .empty .empty) .empty))) (.node 31084 1947 (.node 31059 10162 (.node 31039 8014 (.node 31034 2056 .empty .empty) (.node 31054 6863 .empty .empty)) (.node 31079 1513 (.node 31064 3766 .empty .empty) .empty)) (.node 78965 5883 (.node 78935 330 (.node 31089 3657 .empty .empty) .empty) (.node 79065 7161 (.node 78995 2428 .empty .empty) .empty))))

private def branch79745 : AnchorTree :=
  (.node 79745 8691 (.node 79360 3441 (.node 79235 5586 (.node 79195 5650 (.node 79115 127 .empty .empty) (.node 79220 8243 .empty .empty)) (.node 79335 10039 (.node 79315 2289 .empty .empty) .empty)) (.node 79615 377 (.node 79595 265 (.node 79545 10205 .empty .empty) .empty) (.node 79715 2508 (.node 79655 10392 .empty .empty) .empty))) (.node 79990 8001 (.node 79855 2395 (.node 79830 10081 (.node 79795 2257 .empty .empty) .empty) (.node 79955 5850 (.node 79915 5618 .empty .empty) .empty)) (.node 80235 5930 (.node 80195 5818 (.node 80160 9649 .empty .empty) .empty) (.node 80320 9773 (.node 80295 10007 .empty .empty) .empty))))

private def branch79095 : AnchorTree :=
  (.node 79095 191 branch31029 branch79745)

private def branch81035 : AnchorTree :=
  (.node 81035 95 (.node 80790 4983 (.node 80535 159 (.node 80435 9960 (.node 80405 5465 .empty .empty) (.node 80495 410 .empty .empty)) (.node 80605 1235 (.node 80555 297 .empty .empty) .empty)) (.node 80915 5554 (.node 80835 2475 (.node 80815 2363 .empty .empty) .empty) (.node 80955 8738 (.node 80930 4859 .empty .empty) .empty))) (.node 82190 3944 (.node 81155 2588 (.node 81085 6919 (.node 81055 457 .empty .empty) .empty) (.node 81215 48 (.node 81185 5507 .empty .empty) .empty)) (.node 82220 6151 (.node 82215 4202 (.node 82195 6472 .empty .empty) .empty) (.node 82245 6716 (.node 82240 9894 .empty .empty) .empty))))

private def branch82845 : AnchorTree :=
  (.node 82845 7172 (.node 82440 3999 (.node 82360 8301 (.node 82335 7590 (.node 82320 6513 .empty .empty) (.node 82345 6766 .empty .empty)) (.node 82435 7576 (.node 82370 6422 .empty .empty) .empty)) (.node 82485 7848 (.node 82465 3930 (.node 82460 7631 .empty .empty) .empty) (.node 82840 4522 (.node 82490 4252 .empty .empty) .empty))) (.node 83115 1337 (.node 82970 9564 (.node 82870 9152 (.node 82865 6040 .empty .empty) .empty) (.node 83090 2985 (.node 82995 3488 .empty .empty) .empty)) (.node 83560 8904 (.node 83495 3309 (.node 83445 5076 .empty .empty) .empty) (.node 83610 2885 (.node 83570 2949 .empty .empty) .empty))))

private def branch82310 : AnchorTree :=
  (.node 82310 7834 branch81035 branch82845)

private def branch80355 : AnchorTree :=
  (.node 80355 2555 branch79095 branch82310)

private def branch85240 : AnchorTree :=
  (.node 85240 7888 (.node 84310 5438 (.node 84090 2921 (.node 83735 1847 (.node 83685 7208 .empty .empty) (.node 84065 820 .empty .empty)) (.node 84210 10298 (.node 84185 6076 .empty .empty) .empty)) (.node 84340 1572 (.node 84335 3273 (.node 84315 3452 .empty .empty) .empty) (.node 85220 8067 (.node 85215 4054 .empty .empty) .empty))) (.node 85790 527 (.node 85495 1808 (.node 85470 4563 (.node 85245 6568 .empty .empty) .empty) (.node 85615 1445 (.node 85590 10243 .empty .empty) .empty)) (.node 85845 5104 (.node 85840 5750 (.node 85795 9056 .empty .empty) .empty) (.node 85870 9300 (.node 85865 848 .empty .empty) .empty))))

private def branch86420 : AnchorTree :=
  (.node 86420 7076 (.node 86165 568 (.node 86105 7275 (.node 86080 8404 (.node 86045 9097 .empty .empty) (.node 86095 9314 .empty .empty)) (.node 86155 8354 (.node 86120 9042 .empty .empty) .empty)) (.node 86215 10379 (.node 86205 8445 (.node 86185 5800 .empty .empty) .empty) (.node 86240 5684 (.node 86230 6000 .empty .empty) .empty))) (.node 86780 8103 (.node 86670 10092 (.node 86655 6270 (.node 86495 1744 .empty .empty) .empty) (.node 86745 6408 (.node 86730 1653 .empty .empty) .empty)) (.node 87090 1689 (.node 87040 9866 (.node 86855 3543 .empty .empty) .empty) (.node 87330 3040 (.node 87280 8039 .empty .empty) .empty))))

private def branch86030 : AnchorTree :=
  (.node 86030 8678 branch85240 branch86420)

private def branch88995 : AnchorTree :=
  (.node 88995 1103 (.node 88370 9286 (.node 88310 7686 (.node 87455 2154 (.node 87415 1772 .empty .empty) (.node 87465 3916 .empty .empty)) (.node 88360 4292 (.node 88320 9660 .empty .empty) .empty)) (.node 88685 765 (.node 88495 1282 (.node 88445 8945 .empty .empty) .empty) (.node 88920 6311 (.node 88735 1955 .empty .empty) .empty))) (.node 89355 3665 (.node 89105 665 (.node 89045 729 (.node 89030 8530 .empty .empty) .empty) (.node 89280 9811 (.node 89120 6702 .empty .empty) .empty)) (.node 89560 5327 (.node 89545 9180 (.node 89535 8808 .empty .empty) .empty) (.node 89590 5807 (.node 89570 4403 .empty .empty) .empty))))

private def branch89985 : AnchorTree :=
  (.node 89985 5341 (.node 89745 9166 (.node 89680 2631 (.node 89655 2795 (.node 89620 6582 .empty .empty) (.node 89670 4649 .empty .empty)) (.node 89730 3068 (.node 89695 6596 .empty .empty) .empty)) (.node 89930 2672 (.node 89910 8849 (.node 89905 9947 .empty .empty) .empty) (.node 89980 2845 (.node 89935 5452 .empty .empty) .empty))) (.node 90535 1246 (.node 90280 4328 (.node 90185 701 (.node 90160 8158 .empty .empty) .empty) (.node 90530 7438 (.node 90305 7247 .empty .empty) .empty)) (.node 91435 5313 (.node 90560 7562 (.node 90555 1067 .empty .empty) .empty) (.node 91460 6806 (.node 91440 6985 .empty .empty) .empty))))

private def branch89610 : AnchorTree :=
  (.node 89610 10326 branch88995 branch89985)

private def branch87405 : AnchorTree :=
  (.node 87405 3792 branch86030 branch89610)

private def branch83620 : AnchorTree :=
  (.node 83620 9028 branch80355 branch87405)

private def branch92660 : AnchorTree :=
  (.node 92660 7479 (.node 92155 2781 (.node 91710 1613 (.node 91590 9509 (.node 91565 942 .empty .empty) (.node 91685 5021 .empty .empty)) (.node 92090 9445 (.node 92040 3833 .empty .empty) .empty)) (.node 92215 4188 (.node 92205 9354 (.node 92165 4870 .empty .empty) .empty) (.node 92330 3148 (.node 92280 7021 .empty .empty) .empty))) (.node 92930 4746 (.node 92805 7355 (.node 92780 6957 (.node 92685 9390 .empty .empty) .empty) (.node 92910 9473 (.node 92905 8664 .empty .empty) .empty)) (.node 93290 4470 (.node 93285 5207 (.node 92935 7820 .empty .empty) .empty) (.node 93315 1365 (.node 93310 7700 .empty .empty) .empty))))

private def branch93585 : AnchorTree :=
  (.node 93585 7714 (.node 93465 4456 (.node 93430 6218 (.node 93405 8544 (.node 93340 4068 .empty .empty) (.node 93415 1517 .empty .empty)) (.node 93455 3571 (.node 93440 4082 .empty .empty) .empty)) (.node 93555 3737 (.node 93535 2027 (.node 93530 6204 .empty .empty) .empty) (.node 93580 8558 (.node 93560 5157 .empty .empty) .empty))) (.node 94121 3790 (.node 94091 6268 (.node 94071 8352 (.node 94066 8676 .empty .empty) .empty) (.node 94116 5849 (.node 94096 2394 .empty .empty) .empty)) (.node 94211 2793 (.node 94196 2554 (.node 94186 8528 .empty .empty) .empty) (.node 94236 296 (.node 94221 9945 .empty .empty) .empty))))

private def branch93335 : AnchorTree :=
  (.node 93335 1875 branch92660 branch93585)

private def branch95496 : AnchorTree :=
  (.node 95496 3542 (.node 94366 6202 (.node 94336 456 (.node 94311 2779 (.node 94251 6349 .empty .empty) (.node 94316 8737 .empty .empty)) (.node 94361 8542 (.node 94341 8662 .empty .empty) .empty)) (.node 95366 8444 (.node 95346 7274 (.node 95341 9254 .empty .empty) .empty) (.node 95471 1658 (.node 95371 5704 .empty .empty) .empty))) (.node 96071 3067 (.node 95946 670 (.node 95616 2159 (.node 95591 3039 .empty .empty) .empty) (.node 96061 6616 (.node 95996 3664 .empty .empty) .empty)) (.node 96186 7246 (.node 96121 5281 (.node 96111 2671 .empty .empty) .empty) (.node 96566 9359 (.node 96236 1072 .empty .empty) .empty))))

private def branch97321 : AnchorTree :=
  (.node 97321 9809 (.node 96936 7449 (.node 96816 3570 (.node 96711 4751 (.node 96686 7354 .empty .empty) (.node 96811 4102 .empty .empty)) (.node 96841 7734 (.node 96836 3736 .empty .empty) .empty)) (.node 97196 7932 (.node 96996 6281 (.node 96966 3803 .empty .empty) .empty) (.node 97241 8037 (.node 97221 8101 .empty .empty) .empty))) (.node 98141 1212 (.node 97441 7019 (.node 97361 4326 (.node 97336 9704 .empty .empty) .empty) (.node 97491 6850 (.node 97461 6955 .empty .empty) .empty)) (.node 98376 7761 (.node 98241 7476 (.node 98221 8155 .empty .empty) .empty) (.node 98496 3959 (.node 98466 6487 .empty .empty) .empty))))

private def branch96591 : AnchorTree :=
  (.node 96591 3147 branch95496 branch97321)

private def branch94246 : AnchorTree :=
  (.node 94246 7436 branch93335 branch96591)

private def branch99186 : AnchorTree :=
  (.node 99186 6781 (.node 98821 9863 (.node 98701 9895 (.node 98601 6152 (.node 98596 7115 .empty .empty) (.node 98641 9662 .empty .empty)) (.node 98771 4836 (.node 98726 4368 .empty .empty) .empty)) (.node 99051 5006 (.node 99021 6808 (.node 98861 3830 .empty .empty) .empty) (.node 99126 4129 (.node 99101 6514 .empty .empty) .empty))) (.node 99441 7073 (.node 99301 8302 (.node 99261 8069 (.node 99246 7605 .empty .empty) .empty) (.node 99386 2244 (.node 99361 8197 .empty .empty) .empty)) (.node 99691 3395 (.node 99641 4294 (.node 99461 6308 .empty .empty) .empty) (.node 99761 7890 (.node 99701 4000 .empty .empty) .empty))))

private def branch101266 : AnchorTree :=
  (.node 101266 7682 (.node 100116 93 (.node 99966 7863 (.node 99876 6643 (.node 99826 10228 .empty .empty) (.node 99936 4267 .empty .empty)) (.node 100096 157 (.node 100091 8812 .empty .empty) .empty)) (.node 100496 1250 (.node 100471 8853 (.node 100121 5211 .empty .empty) .empty) (.node 100616 2031 (.node 100591 9477 .empty .empty) .empty))) (.node 101626 3946 (.node 101346 698 (.node 101341 9198 (.node 101271 5309 .empty .empty) .empty) (.node 101371 4488 (.node 101366 9387 .empty .empty) .empty)) (.node 101701 6372 (.node 101686 6342 (.node 101646 938 .empty .empty) .empty) (.node 101726 7173 (.node 101721 4502 .empty .empty) .empty))))

private def branch99801 : AnchorTree :=
  (.node 99801 7632 branch99186 branch101266)

private def branch102376 : AnchorTree :=
  (.node 102376 193 (.node 101896 2366 (.node 101841 7748 (.node 101766 8941 (.node 101751 6474 .empty .empty) (.node 101826 6041 .empty .empty)) (.node 101866 9212 (.node 101851 3880 .empty .empty) .empty)) (.node 102271 9505 (.node 102251 4204 (.node 101996 1368 .empty .empty) .empty) (.node 102371 7422 (.node 102351 9559 .empty .empty) .empty))) (.node 103001 6718 (.node 102591 4406 (.node 102516 5821 (.node 102476 3489 .empty .empty) .empty) (.node 102951 2986 (.node 102876 129 .empty .empty) .empty)) (.node 103091 8648 (.node 103076 1332 (.node 103016 1278 .empty .empty) .empty) (.node 103196 5616 (.node 103186 531 .empty .empty) .empty))))

private def branch104976 : AnchorTree :=
  (.node 104976 3310 (.node 104496 1878 (.node 103686 4874 (.node 103446 572 (.node 103246 4474 .empty .empty) (.node 103496 1776 .empty .empty)) (.node 104396 2478 (.node 103736 1521 .empty .empty) .empty)) (.node 104726 5071 (.node 104646 5017 (.node 104626 7836 .empty .empty) .empty) (.node 104876 5652 (.node 104746 3215 .empty .empty) .empty))) (.node 105111 9442 (.node 105061 8994 (.node 105021 5732 (.node 105011 4050 .empty .empty) .empty) (.node 105091 3982 (.node 105071 1686 .empty .empty) .empty)) (.node 105271 1609 (.node 105251 7592 (.node 105121 5225 .empty .empty) .empty) (.node 105321 5239 (.node 105301 6666 .empty .empty) .empty))))

private def branch103236 : AnchorTree :=
  (.node 103236 5552 branch102376 branch104976)

private def branch101746 : AnchorTree :=
  (.node 101746 5295 branch99801 branch103236)

private def branch98521 : AnchorTree :=
  (.node 98521 6987 branch94246 branch101746)

private def branch91465 : AnchorTree :=
  (.node 91465 5736 branch83620 branch98521)

private def branch30894 : AnchorTree :=
  (.node 30894 8210 branch26983 branch91465)

private def branch22972 : AnchorTree :=
  (.node 22972 8259 branch5819 branch30894)

private def branch106136 : AnchorTree :=
  (.node 106136 1804 (.node 105611 9008 (.node 105551 2886 (.node 105501 6768 (.node 105371 5718 .empty .empty) (.node 105511 4559 .empty .empty)) (.node 105601 7526 (.node 105561 4116 .empty .empty) .empty)) (.node 105876 5588 (.node 105686 5107 (.node 105636 268 .empty .empty) .empty) (.node 106126 6424 (.node 105926 7209 .empty .empty) .empty))) (.node 106566 9101 (.node 106316 2255 (.node 106186 2765 (.node 106176 1842 .empty .empty) (.node 106311 9060 .empty .empty)) (.node 106341 9184 (.node 106336 10005 .empty .empty) .empty)) (.node 106711 4653 (.node 106686 733 (.node 106591 10096 .empty .empty) .empty) (.node 107591 10329 (.node 107516 5933 .empty .empty) .empty))))

private def branch108561 : AnchorTree :=
  (.node 108561 8594 (.node 108186 851 (.node 107876 2291 (.node 107826 815 (.node 107766 761 .empty .empty) (.node 107841 6254 .empty .empty)) (.node 108136 380 (.node 107951 2922 .empty .empty) .empty)) (.node 108501 3932 (.node 108426 6077 (.node 108376 10041 .empty .empty) .empty) (.node 108551 10293 (.node 108511 10239 .empty .empty) .empty))) (.node 108841 5404 (.node 108811 991 (.node 108766 9282 (.node 108761 6564 .empty .empty) .empty) (.node 108836 1100 (.node 108816 1741 .empty .empty) .empty)) (.node 109051 4152 (.node 109016 1951 (.node 109001 7850 .empty .empty) .empty) (.node 109076 3453 (.node 109066 5418 .empty .empty) .empty))))

private def branch107751 : AnchorTree :=
  (.node 107751 7578 branch106136 branch108561)

private def branch109622 : AnchorTree :=
  (.node 109622 5436 (.node 109211 1005 (.node 109176 3274 (.node 109126 4254 (.node 109121 3989 .empty .empty) (.node 109136 1441 .empty .empty)) (.node 109201 7784 (.node 109186 6630 .empty .empty) .empty)) (.node 109592 8902 (.node 109547 7574 (.node 109542 7832 .empty .empty) .empty) (.node 109617 10038 (.node 109597 5585 .empty .empty) .empty))) (.node 109857 158 (.node 109797 5929 (.node 109782 7684 (.node 109752 883 .empty .empty) .empty) (.node 109847 5450 (.node 109832 5325 .empty .empty) .empty)) (.node 109917 2474 (.node 109907 5311 (.node 109872 7560 .empty .empty) .empty) (.node 109967 7818 (.node 109957 94 .empty .empty) .empty))))

private def branch111672 : AnchorTree :=
  (.node 111672 10325 (.node 110497 1846 (.node 110242 7630 (.node 110217 6670 (.node 109992 5155 .empty .empty) (.node 110222 8300 .empty .empty)) (.node 110472 2890 (.node 110247 4156 .empty .empty) .empty)) (.node 111422 4297 (.node 110617 3278 (.node 110592 10297 .empty .empty) .empty) (.node 111657 9200 (.node 111497 1954 .empty .empty) .empty))) (.node 112092 1612 (.node 111782 8157 (.node 111747 2749 (.node 111732 8848 .empty .empty) .empty) (.node 112042 6811 (.node 111857 1251 .empty .empty) .empty)) (.node 112407 4490 (.node 112332 9478 (.node 112282 7478 .empty .empty) .empty) (.node 112457 2026 (.node 112417 1874 .empty .empty) .empty))))

private def branch109982 : AnchorTree :=
  (.node 109982 7698 branch109622 branch111672)

private def branch109091 : AnchorTree :=
  (.node 109091 9268 branch107751 branch109982)

private def branch113222 : AnchorTree :=
  (.node 113222 4325 (.node 113092 4750 (.node 112622 6222 (.node 112597 295 (.node 112592 2635 .empty .empty) (.node 112617 455 .empty .empty)) (.node 112997 1071 (.node 112972 2676 .empty .empty) .empty)) (.node 113147 2777 (.node 113142 8526 (.node 113117 3741 .empty .empty) .empty) (.node 113217 6614 (.node 113157 8480 .empty .empty) .empty))) (.node 113597 4114 (.node 113502 529 (.node 113247 4100 (.node 113242 6954 .empty .empty) .empty) (.node 113577 8992 (.node 113522 3829 .empty .empty) .empty)) (.node 113627 9058 (.node 113622 2763 (.node 113602 8068 .empty .empty) .empty) (.node 113702 7889 (.node 113642 6307 .empty .empty) .empty))))

private def branch115377 : AnchorTree :=
  (.node 115377 379 (.node 114852 4558 (.node 114497 1520 (.node 113742 6628 (.node 113727 989 .empty .empty) (.node 114397 5557 .empty .empty)) (.node 114772 9441 (.node 114752 5752 .empty .empty) .empty)) (.node 114977 1809 (.node 114877 267 (.node 114872 7546 .empty .empty) .empty) (.node 115092 4652 (.node 115017 10010 .empty .empty) .empty))) (.node 115657 7325 (.node 115517 1099 (.node 115502 9302 (.node 115452 10244 .empty .empty) .empty) (.node 115592 7804 (.node 115577 1440 .empty .empty) .empty)) (.node 115792 8289 (.node 115747 8915 (.node 115717 912 .empty .empty) .empty) (.node 115867 6074 (.node 115847 7206 .empty .empty) .empty))))

private def branch113717 : AnchorTree :=
  (.node 113717 8592 branch113222 branch115377)

private def branch116702 : AnchorTree :=
  (.node 116702 9430 (.node 116347 7244 (.node 116207 9388 (.node 116107 699 (.node 116097 1166 .empty .empty) (.node 116167 5019 .empty .empty)) (.node 116272 6896 (.node 116232 4914 .empty .empty) .empty)) (.node 116467 9071 (.node 116377 8605 (.node 116367 7352 .empty .empty) .empty) (.node 116647 4872 (.node 116497 542 .empty .empty) .empty))) (.node 117547 817 (.node 116827 849 (.node 116767 731 (.node 116727 5105 .empty .empty) .empty) (.node 117507 3418 (.node 116867 10159 .empty .empty) .empty)) (.node 117672 2221 (.node 117647 9356 (.node 117607 939 .empty .empty) .empty) (.node 117877 618 (.node 117727 9098 .empty .empty) .empty))))

private def branch118582 : AnchorTree :=
  (.node 118582 7955 (.node 118207 8942 (.node 118102 6116 (.node 118007 7174 (.node 117997 8419 .empty .empty) (.node 118027 7276 .empty .empty)) (.node 118167 5073 (.node 118142 9626 .empty .empty) .empty)) (.node 118327 569 (.node 118277 9796 (.node 118267 667 .empty .empty) .empty) (.node 118527 8446 (.node 118507 6042 .empty .empty) .empty))) (.node 118857 2361 (.node 118717 6015 (.node 118657 640 (.node 118627 9227 .empty .empty) .empty) (.node 118797 2287 (.node 118782 3948 .empty .empty) .empty)) (.node 118997 3456 (.node 118922 4003 (.node 118872 4086 .empty .empty) .empty) (.node 119357 1369 (.node 119282 6989 .empty .empty) .empty))))

private def branch117907 : AnchorTree :=
  (.node 117907 9329 branch116702 branch118582)

private def branch116047 : AnchorTree :=
  (.node 116047 763 branch113717 branch117907)

private def branch112467 : AnchorTree :=
  (.node 112467 8578 branch109091 branch116047)

private def branch120747 : AnchorTree :=
  (.node 120747 6236 (.node 119977 1745 (.node 119602 7071 (.node 119502 8680 (.node 119497 3574 .empty .empty) (.node 119522 7017 .empty .empty)) (.node 119877 2259 (.node 119622 5422 .empty .empty) .empty)) (.node 120657 6374 (.node 120647 4184 (.node 120632 4518 .empty .empty) .empty) (.node 120732 9506 (.node 120672 2918 .empty .empty) .empty))) (.node 120872 4170 (.node 120777 9250 (.node 120772 3144 (.node 120752 8406 .empty .empty) .empty) (.node 120852 10093 (.node 120797 6250 .empty .empty) .empty)) (.node 121152 1654 (.node 121132 9560 (.node 121127 9316 .empty .empty) .empty) (.node 121217 8503 (.node 121157 4504 .empty .empty) .empty))))

private def branch121967 : AnchorTree :=
  (.node 121967 6600 (.node 121757 3484 (.node 121377 2397 (.node 121257 194 (.node 121232 6388 .empty .empty) (.node 121282 6154 .empty .empty)) (.node 121752 9044 (.node 121402 8104 .empty .empty) .empty)) (.node 121907 6476 (.node 121782 5297 (.node 121777 3538 .empty .empty) .empty) (.node 121957 5816 (.node 121917 5648 .empty .empty) .empty))) (.node 122592 3071 (.node 122282 9664 (.node 122092 2953 (.node 122042 6517 .empty .empty) .empty) (.node 122517 2558 (.node 122332 4407 .empty .empty) .empty)) (.node 122702 9861 (.node 122642 9807 (.node 122627 8356 .empty .empty) .empty) (.node 122877 5620 (.node 122717 5243 .empty .empty) .empty))))

private def branch121227 : AnchorTree :=
  (.node 121227 7402 branch120747 branch121967)

private def branch124457 : AnchorTree :=
  (.node 124457 1279 (.node 124152 3035 (.node 123902 8040 (.node 123782 9897 (.node 123757 130 .empty .empty) (.node 123877 5852 .empty .empty)) (.node 124132 2981 (.node 124127 10381 .empty .empty) .empty)) (.node 124392 6698 (.node 124382 9148 (.node 124157 7750 .empty .empty) .empty) (.node 124417 3306 (.node 124407 3882 .empty .empty) .empty))) (.node 124577 1773 (.node 124517 3661 (.node 124502 6002 (.node 124467 3197 .empty .empty) .empty) (.node 124542 3211 (.node 124527 5700 .empty .empty) .empty)) (.node 124752 5686 (.node 124622 890 (.node 124592 6684 .empty .empty) .empty) (.node 124777 2155 (.node 124757 1333 .empty .empty) .empty))))

private def branch125323 : AnchorTree :=
  (.node 125323 10377 (.node 125238 2288 (.node 125173 3928 (.node 124832 3896 (.node 124827 8628 .empty .empty) (.node 125163 4200 .empty .empty)) (.node 125198 126 (.node 125188 4520 .empty .empty) .empty)) (.node 125283 4052 (.node 125253 5379 (.node 125248 1570 .empty .empty) .empty) (.node 125308 5748 (.node 125298 376 .empty .empty) .empty))) (.node 125563 4186 (.node 125533 5734 (.node 125373 3914 (.node 125358 5617 .empty .empty) .empty) (.node 125558 5553 (.node 125538 2362 .empty .empty) .empty)) (.node 125813 6376 (.node 125613 4454 (.node 125608 4066 .empty .empty) .empty) (.node 125863 3998 (.node 125823 9893 .empty .empty) .empty))))

private def branch124782 : AnchorTree :=
  (.node 124782 9214 branch124457 branch125323)

private def branch122952 : AnchorTree :=
  (.node 122952 1690 branch121227 branch124782)

private def branch127663 : AnchorTree :=
  (.node 127663 6990 (.node 126533 8996 (.node 126238 3457 (.node 125998 1336 (.node 125948 6045 .empty .empty) (.node 126188 819 .empty .empty)) (.node 126498 1444 (.node 126423 7893 .empty .empty) .empty)) (.node 126623 8632 (.node 126608 567 (.node 126548 847 .empty .empty) .empty) (.node 126858 1777 (.node 126783 9865 .empty .empty) .empty))) (.node 128058 1516 (.node 127808 4875 (.node 127783 3832 (.node 127688 941 .empty .empty) .empty) (.node 128038 1364 (.node 128033 5227 .empty .empty) .empty)) (.node 128198 5848 (.node 128188 8408 (.node 128063 6238 .empty .empty) .empty) (.node 128248 8562 (.node 128238 8736 .empty .empty) .empty))))

private def branch129073 : AnchorTree :=
  (.node 129073 7746 (.node 128823 8036 (.node 128763 6266 (.node 128688 9358 (.node 128498 2158 .empty .empty) (.node 128738 3575 .empty .empty)) (.node 128813 9252 (.node 128773 8660 .empty .empty) .empty)) (.node 129003 8810 (.node 128873 7732 (.node 128863 7018 .empty .empty) .empty) (.node 129053 9196 (.node 129023 7475 .empty .empty) .empty))) (.node 129303 4293 (.node 129253 9182 (.node 129123 8646 (.node 129103 9661 .empty .empty) .empty) (.node 129283 1644 (.node 129263 7072 .empty .empty) .empty)) (.node 129363 9266 (.node 129353 5402 (.node 129313 6252 .empty .empty) .empty) (.node 129498 2030 (.node 129398 98 .empty .empty) .empty))))

private def branch128448 : AnchorTree :=
  (.node 128448 8449 branch127663 branch129073)

private def branch131188 : AnchorTree :=
  (.node 131188 4172 (.node 130688 9100 (.node 129878 5820 (.node 129728 8940 (.node 129648 9386 .empty .empty) (.node 129748 3900 .empty .empty)) (.node 130638 2260 (.node 129978 1283 .empty .empty) .empty)) (.node 131128 6584 (.node 130928 766 (.node 130878 5932 .empty .empty) .empty) (.node 131178 1950 (.node 131138 1740 .empty .empty) .empty))) (.node 131498 3277 (.node 131358 2473 (.node 131298 10037 (.node 131283 7594 .empty .empty) .empty) (.node 131423 7635 (.node 131373 7718 .empty .empty) .empty)) (.node 131898 460 (.node 131858 1879 (.node 131783 6810 .empty .empty) .empty) (.node 132003 2797 (.node 131998 3740 .empty .empty) .empty))))

private def branch132653 : AnchorTree :=
  (.node 132653 6612 (.node 132533 6668 (.node 132478 1104 (.node 132123 1009 (.node 132103 6306 .empty .empty) (.node 132378 10009 .empty .empty)) (.node 132523 7816 (.node 132508 8900 .empty .empty) .empty)) (.node 132623 8576 (.node 132608 5018 (.node 132548 6073 .empty .empty) .empty) (.node 132648 7351 (.node 132628 2633 .empty .empty) .empty))) (.node 133008 5072 (.node 132728 730 (.node 132688 4639 (.node 132673 8590 .empty .empty) .empty) (.node 133003 6598 (.node 132748 7802 .empty .empty) .empty)) (.node 133103 3195 (.node 133033 5241 (.node 133028 666 .empty .empty) .empty) (.node 133758 5653 (.node 133108 6682 .empty .empty) .empty))))

private def branch132023 : AnchorTree :=
  (.node 132023 6953 branch131188 branch132653)

private def branch129628 : AnchorTree :=
  (.node 129628 5329 branch128448 branch132023)

private def branch125873 : AnchorTree :=
  (.node 125873 7788 branch122952 branch129628)

private def branch119397 : AnchorTree :=
  (.node 119397 8741 branch112467 branch125873)

private def branch134673 : AnchorTree :=
  (.node 134673 10241 (.node 134408 3118 (.node 134258 3305 (.node 133903 9812 (.node 133878 2557 .empty .empty) (.node 134253 9168 .empty .empty)) (.node 134283 5720 (.node 134278 3660 .empty .empty) .empty)) (.node 134548 3372 (.node 134498 4533 (.node 134438 1583 .empty .empty) .empty) (.node 134613 2919 (.node 134573 2983 .empty .empty) .empty))) (.node 135073 3037 (.node 134933 9443 (.node 134733 1687 (.node 134683 10136 .empty .empty) (.node 134913 9507 .empty .empty)) (.node 135013 7978 (.node 134988 4790 .empty .empty) .empty)) (.node 135188 4609 (.node 135128 2722 (.node 135113 3145 .empty .empty) .empty) (.node 135273 9475 (.node 135248 8823 .empty .empty) .empty))))

private def branch135998 : AnchorTree :=
  (.node 135998 2646 (.node 135733 1610 (.node 135603 1729 (.node 135513 10094 (.node 135353 4404 .empty .empty) (.node 135553 10327 .empty .empty)) (.node 135673 10295 (.node 135648 4960 .empty .empty) .empty)) (.node 135853 4650 (.node 135778 6942 (.node 135773 4748 .empty .empty) .empty) (.node 135908 4721 (.node 135878 5254 .empty .empty) .empty))) (.node 136933 4560 (.node 136233 9727 (.node 136153 3069 (.node 136133 2951 .empty .empty) .empty) (.node 136913 9561 (.node 136883 7138 .empty .empty) .empty)) (.node 137053 8850 (.node 137038 1189 (.node 137013 1655 .empty .empty) .empty) (.node 137153 2673 (.node 137133 2887 .empty .empty) .empty))))

private def branch135323 : AnchorTree :=
  (.node 135323 9603 branch134673 branch135998)

private def branch138188 : AnchorTree :=
  (.node 138188 7278 (.node 137563 9318 (.node 137533 6770 (.node 137408 5356 (.node 137378 4699 .empty .empty) (.node 137438 2860 .empty .empty)) (.node 137558 263 (.node 137538 189 .empty .empty) .empty)) (.node 137783 8071 (.node 137688 7176 (.node 137663 6155 .empty .empty) .empty) (.node 138138 2398 (.node 137808 5108 .empty .empty) .empty))) (.node 138428 702 (.node 138303 8153 (.node 138263 8099 (.node 138253 9949 .empty .empty) .empty) (.node 138378 161 (.node 138313 4506 .empty .empty) .empty)) (.node 138878 299 (.node 138783 8304 (.node 138758 5589 .empty .empty) .empty) (.node 139003 5454 (.node 138903 4329 .empty .empty) .empty))))

private def branch140163 : AnchorTree :=
  (.node 140163 7418 (.node 140058 1805 (.node 140013 6404 (.node 139033 4118 (.node 139028 7242 .empty .empty) (.node 140008 9024 .empty .empty)) (.node 140038 3485 (.node 140033 7528 .empty .empty) .empty)) (.node 140128 2847 (.node 140123 4632 (.node 140063 7404 .empty .empty) .empty) (.node 140153 5277 (.node 140138 3539 .empty .empty) .empty))) (.node 140283 9010 (.node 140253 5343 (.node 140188 6390 (.node 140178 1247 .empty .empty) .empty) (.node 140278 1068 (.node 140258 1843 .empty .empty) .empty)) (.node 140754 3606 (.node 140308 7542 (.node 140303 2745 .empty .empty) .empty) (.node 140794 6420 (.node 140789 6714 .empty .empty) .empty))))

private def branch139008 : AnchorTree :=
  (.node 139008 7204 branch138188 branch140163)

private def branch137178 : AnchorTree :=
  (.node 137178 8266 branch135323 branch139008)

private def branch141064 : AnchorTree :=
  (.node 141064 6700 (.node 140944 9040 (.node 140909 6566 (.node 140839 5649 (.node 140819 190 .empty .empty) (.node 140844 9026 .empty .empty)) (.node 140934 9298 (.node 140919 264 .empty .empty) .empty)) (.node 141034 9284 (.node 140969 6406 (.node 140959 2256 .empty .empty) .empty) (.node 141059 10006 (.node 141039 5817 .empty .empty) .empty))) (.node 141469 7530 (.node 141439 3884 (.node 141089 9164 (.node 141084 6580 .empty .empty) .empty) (.node 141464 6512 (.node 141444 6150 .empty .empty) .empty)) (.node 141689 5075 (.node 141594 9563 (.node 141569 7177 .empty .empty) .empty) (.node 142044 8072 (.node 141714 2954 .empty .empty) .empty))))

private def branch142934 : AnchorTree :=
  (.node 142934 4648 (.node 142664 9665 (.node 142219 7406 (.node 142169 5103 (.node 142159 993 .empty .empty) (.node 142209 9096 .empty .empty)) (.node 142334 10097 (.node 142284 7075 .empty .empty) .empty)) (.node 142809 734 (.node 142784 6310 (.node 142689 8944 .empty .empty) .empty) (.node 142914 4402 (.node 142909 5406 .empty .empty) .empty))) (.node 144069 7279 (.node 143819 2393 (.node 143814 6004 (.node 142939 3199 .empty .empty) .empty) (.node 143844 2849 (.node 143839 2553 .empty .empty) .empty)) (.node 144214 3072 (.node 144189 669 (.node 144094 1657 .empty .empty) .empty) (.node 144394 7434 (.node 144389 3788 .empty .empty) .empty))))

private def branch142094 : AnchorTree :=
  (.node 142094 4562 branch141064 branch142934)

private def branch144804 : AnchorTree :=
  (.node 144804 6807 (.node 144694 5293 (.node 144629 5209 (.node 144464 9808 (.node 144444 8100 .empty .empty) (.node 144469 5279 .empty .empty)) (.node 144679 4486 (.node 144644 8154 .empty .empty) .empty)) (.node 144754 4472 (.node 144719 7420 (.node 144704 6986 .empty .empty) .empty) (.node 144784 2085 (.node 144764 9862 .empty .empty) .empty))) (.node 145254 7702 (.node 144839 5716 (.node 144829 5223 (.node 144814 3213 .empty .empty) .empty) (.node 145094 8852 (.node 145019 162 .empty .empty) .empty)) (.node 145344 6392 (.node 145329 937 (.node 145269 697 .empty .empty) .empty) (.node 145454 9510 (.node 145379 2365 .empty .empty) .empty))))

private def branch147094 : AnchorTree :=
  (.node 147094 2889 (.node 146064 6686 (.node 146004 4070 (.node 145879 2477 (.node 145689 571 .empty .empty) (.node 145929 5022 .empty .empty)) (.node 146054 1608 (.node 146014 1685 .empty .empty) .empty)) (.node 146959 5928 (.node 146919 5584 (.node 146909 7852 .empty .empty) .empty) (.node 147044 8305 (.node 146969 5345 .empty .empty) .empty))) (.node 147644 4324 (.node 147519 300 (.node 147334 10330 (.node 147284 4296 .empty .empty) .empty) (.node 147629 8546 (.node 147594 2675 .empty .empty) .empty)) (.node 147879 5556 (.node 147719 9012 (.node 147704 3828 .empty .empty) .empty) (.node 148134 5434 (.node 147954 9446 .empty .empty) .empty))))

private def branch145639 : AnchorTree :=
  (.node 145639 5621 branch144804 branch147094)

private def branch144439 : AnchorTree :=
  (.node 144439 5702 branch142094 branch145639)

private def branch140814 : AnchorTree :=
  (.node 140814 9150 branch137178 branch144439)

private def branch148509 : AnchorTree :=
  (.node 148509 816 (.node 148269 7243 (.node 148209 762 (.node 148169 7205 (.node 148159 4154 .empty .empty) (.node 148189 2062 .empty .empty)) (.node 148254 6220 (.node 148219 2747 .empty .empty) .empty)) (.node 148329 4871 (.node 148294 2761 (.node 148279 4098 .empty .empty) .empty) (.node 148504 4084 (.node 148344 7544 .empty .empty) .empty))) (.node 148784 4002 (.node 148579 6234 (.node 148534 5420 (.node 148529 9355 .empty .empty) .empty) (.node 148759 2292 (.node 148584 4168 .empty .empty) .empty)) (.node 149129 4458 (.node 148904 7022 (.node 148879 8740 .empty .empty) .empty) (.node 149154 3143 (.node 149134 2917 .empty .empty) .empty))))

private def branch150804 : AnchorTree :=
  (.node 150804 7474 (.node 150284 7892 (.node 150064 5688 (.node 150039 125 (.node 150034 4256 .empty .empty) (.node 150059 375 .empty .empty)) (.node 150189 6044 (.node 150164 9898 .empty .empty) .empty)) (.node 150689 8448 (.node 150639 5853 (.node 150309 852 .empty .empty) .empty) (.node 150764 8035 (.node 150754 6206 .empty .empty) .empty))) (.node 151379 459 (.node 150929 9391 (.node 150879 97 (.node 150814 9216 .empty .empty) .empty) (.node 151284 7634 (.node 151259 10042 .empty .empty) .empty)) (.node 151509 6072 (.node 151504 5159 (.node 151404 6958 .empty .empty) .empty) (.node 151534 6632 (.node 151529 7350 .empty .empty) .empty))))

private def branch149159 : AnchorTree :=
  (.node 149159 9270 branch148509 branch150804)

private def branch152134 : AnchorTree :=
  (.node 152134 10294 (.node 152014 3036 (.node 151934 10240 (.node 151909 7786 (.node 151889 3912 .empty .empty) (.node 151914 2982 .empty .empty)) (.node 152004 8560 (.node 151939 8630 .empty .empty) .empty)) (.node 152054 9474 (.node 152039 8644 (.node 152029 7730 .empty .empty) .empty) (.node 152129 7716 (.node 152064 3898 .empty .empty) .empty))) (.node 153159 3635 (.node 152179 8574 (.node 152159 1007 (.node 152154 4747 .empty .empty) .empty) (.node 152219 3613 (.node 152184 7800 .empty .empty) .empty)) (.node 153289 6139 (.node 153219 1415 (.node 153189 1925 .empty .empty) .empty) (.node 153339 3307 (.node 153319 3486 .empty .empty) .empty))))

private def branch154054 : AnchorTree :=
  (.node 154054 1143 (.node 153819 3540 (.node 153559 1101 (.node 153459 1742 (.node 153444 2198 .empty .empty) (.node 153539 1280 .empty .empty)) (.node 153769 9750 (.node 153584 4391 .empty .empty) .empty)) (.node 153939 1491 (.node 153879 3226 (.node 153839 3662 .empty .empty) .empty) (.node 154019 1248 (.node 153969 2001 .empty .empty) .empty))) (.node 154419 1844 (.node 154179 1876 (.node 154139 1774 (.node 154079 1366 .empty .empty) .empty) (.node 154384 8220 (.node 154214 4937 .empty .empty) .empty)) (.node 154544 4813 (.node 154519 1069 (.node 154459 1952 .empty .empty) .empty) (.node 154629 2107 (.node 154579 1518 .empty .empty) .empty))))

private def branch153419 : AnchorTree :=
  (.node 153419 1806 branch152134 branch154054)

private def branch151884 : AnchorTree :=
  (.node 151884 1568 branch149159 branch153419)

private def branch155309 : AnchorTree :=
  (.node 155309 6873 (.node 155059 1442 (.node 154829 3349 (.node 154759 3454 (.node 154719 3711 .empty .empty) (.node 154779 3572 .empty .empty)) (.node 155039 1334 (.node 155014 10182 .empty .empty) .empty)) (.node 155179 2028 (.node 155154 8024 (.node 155139 2156 .empty .empty) .empty) (.node 155279 3738 (.node 155259 3275 .empty .empty) .empty))) (.node 394715 4201 (.node 155439 3248 (.node 155409 2129 (.node 155379 1020 .empty .empty) .empty) (.node 394695 6471 (.node 394690 3943 .empty .empty) .empty)) (.node 394835 7589 (.node 394810 7833 (.node 394745 6715 .empty .empty) .empty) (.node 394870 6421 (.node 394845 6765 .empty .empty) .empty))))

private def branch397715 : AnchorTree :=
  (.node 397715 4053 (.node 396060 8903 (.node 395340 4521 (.node 394985 7847 (.node 394965 3929 .empty .empty) (.node 394990 4251 .empty .empty)) (.node 395370 9151 (.node 395365 6039 .empty .empty) .empty)) (.node 396810 5437 (.node 396120 9027 (.node 396110 2884 .empty .empty) .empty) (.node 396840 1571 (.node 396835 3272 .empty .empty) .empty))) (.node 398370 9299 (.node 398290 526 (.node 397745 6567 (.node 397740 7887 .empty .empty) .empty) (.node 398340 5749 (.node 398295 9055 .empty .empty) .empty)) (.node 398595 9313 (.node 398580 8403 (.node 398530 8677 .empty .empty) .empty) (.node 398655 8353 (.node 398620 9041 .empty .empty) .empty))))

private def branch394935 : AnchorTree :=
  (.node 394935 7575 branch155309 branch397715)

private def branch401530 : AnchorTree :=
  (.node 401530 8529 (.node 399905 3791 (.node 399155 6269 (.node 398730 5999 (.node 398715 10378 .empty .empty) (.node 398740 5683 .empty .empty)) (.node 399245 6407 (.node 399230 1652 .empty .empty) .empty)) (.node 400810 7685 (.node 399965 3915 (.node 399955 2153 .empty .empty) .empty) (.node 400870 9285 (.node 400860 4291 .empty .empty) .empty))) (.node 402090 5806 (.node 402035 8807 (.node 401620 6701 (.node 401605 664 .empty .empty) .empty) (.node 402060 5326 (.node 402045 9179 .empty .empty) .empty)) (.node 402180 2630 (.node 402155 2794 (.node 402120 6581 .empty .empty) .empty) (.node 402245 9165 (.node 402195 6595 .empty .empty) .empty))))

private def branch405405 : AnchorTree :=
  (.node 405405 8663 (.node 403935 5312 (.node 403030 7437 (.node 402480 2844 (.node 402435 5451 .empty .empty) (.node 402485 5340 .empty .empty)) (.node 403060 7561 (.node 403055 1066 .empty .empty) .empty)) (.node 404655 2780 (.node 403965 5735 (.node 403960 6805 .empty .empty) .empty) (.node 404715 4187 (.node 404705 9353 .empty .empty) .empty))) (.node 405840 4067 (.node 405785 5206 (.node 405435 7819 (.node 405430 4745 .empty .empty) .empty) (.node 405810 7699 (.node 405790 4469 .empty .empty) .empty)) (.node 405940 4081 (.node 405930 6217 (.node 405905 8543 .empty .empty) .empty) (.node 406030 6203 (.node 405965 4455 .empty .empty) .empty))))

private def branch402405 : AnchorTree :=
  (.node 402405 9946 branch401530 branch405405)

private def branch398685 : AnchorTree :=
  (.node 398685 5799 branch394935 branch402405)

private def branch154659 : AnchorTree :=
  (.node 154659 1042 branch151884 branch398685)

private def branch148144 : AnchorTree :=
  (.node 148144 7558 branch140814 branch154659)

private def branch133783 : AnchorTree :=
  (.node 133783 6516 branch119397 branch148144)

private def branch411620 : AnchorTree :=
  (.node 411620 6750 (.node 410995 3878 (.node 410965 6370 (.node 406085 7713 (.node 406080 8557 .empty .empty) (.node 410905 5 .empty .empty)) (.node 410990 3862 (.node 410970 6354 .empty .empty) .empty)) (.node 411215 75 (.node 411120 6456 (.node 411095 9577 .empty .empty) .empty) (.node 411570 5089 (.node 411240 1350 .empty .empty) .empty))) (.node 412190 833 (.node 411745 7524 (.node 411695 6648 (.node 411685 6664 .empty .empty) (.node 411735 7508 .empty .empty)) (.node 411860 1860 (.node 411810 5534 .empty .empty) .empty)) (.node 412335 10311 (.node 412310 9987 (.node 412215 4236 .empty .empty) .empty) (.node 412440 4134 (.node 412435 4150 .empty .empty) .empty))))

private def branch418685 : AnchorTree :=
  (.node 418685 7312 (.node 415590 3105 (.node 414340 6052 (.node 414220 204 (.node 412465 7782 .empty .empty) (.node 414245 7184 .empty .empty)) (.node 414870 3622 (.node 414365 140 .empty .empty) .empty)) (.node 417870 2961 (.node 417820 5663 (.node 417245 3257 .empty .empty) .empty) (.node 418110 5599 (.node 418060 2897 .empty .empty) .empty))) (.node 421710 10052 (.node 421565 2302 (.node 421060 6024 (.node 420340 2869 .empty .empty) .empty) (.node 421685 3285 (.node 421590 3464 .empty .empty) .empty)) (.node 426215 7900 (.node 426120 8079 (.node 426095 278 .empty .empty) .empty) (.node 427370 1912 (.node 426240 390 .empty .empty) .empty))))

private def branch412460 : AnchorTree :=
  (.node 412460 7766 branch411620 branch418685)

private def branch430480 : AnchorTree :=
  (.node 430480 7384 (.node 429340 511 (.node 428995 987 (.node 428970 8974 (.node 428965 8990 .empty .empty) (.node 428990 971 .empty .empty)) (.node 429245 437 (.node 429220 4576 .empty .empty) .empty)) (.node 430245 2343 (.node 430170 7089 (.node 429365 1458 .empty .empty) .empty) (.node 430420 9232 (.node 430405 9248 .empty .empty) .empty))) (.node 431030 5984 (.node 430605 3556 (.node 430530 8388 (.node 430495 7400 .empty .empty) .empty) (.node 430840 5784 (.node 430790 9879 .empty .empty) .empty)) (.node 431165 623 (.node 431155 5698 (.node 431080 3053 .empty .empty) .empty) (.node 431215 8626 (.node 431205 8610 .empty .empty) .empty))))

private def branch441620 : AnchorTree :=
  (.node 441620 9672 (.node 436655 7872 (.node 433730 2408 (.node 433370 10104 (.node 433295 2270 .empty .empty) (.node 433655 1665 .empty .empty)) (.node 435215 5365 (.node 434280 8338 .empty .empty) .empty)) (.node 437280 2166 (.node 437090 1784 (.node 437040 5631 .empty .empty) .empty) (.node 441570 5831 (.node 437330 5863 .empty .empty) .empty))) (.node 445170 10020 (.node 442245 1402 (.node 441860 5943 (.node 441810 4304 .empty .empty) .empty) (.node 444620 1051 (.node 443685 899 .empty .empty) .empty)) (.node 445605 2568 (.node 445530 677 (.node 445245 741 .empty .empty) .empty) (.node 447685 9194 (.node 446780 9931 .empty .empty) .empty))))

private def branch432120 : AnchorTree :=
  (.node 432120 2138 branch430480 branch441620)

private def branch428090 : AnchorTree :=
  (.node 428090 10363 branch412460 branch432120)

private def branch448655 : AnchorTree :=
  (.node 448655 2615 (.node 448295 6324 (.node 447870 8718 (.node 447745 5400 (.node 447735 5384 .empty .empty) (.node 447820 8958 .empty .empty)) (.node 448110 1968 (.node 448060 8792 .empty .empty) .empty)) (.node 448420 4704 (.node 448405 6610 (.node 448370 2455 .empty .empty) .empty) (.node 448495 3193 (.node 448480 3177 .empty .empty) .empty))) (.node 449905 5275 (.node 449560 245 (.node 449535 8171 (.node 448730 3678 .empty .empty) .empty) (.node 449680 7260 (.node 449655 2829 .empty .empty) .empty)) (.node 449935 2743 (.node 449930 2727 (.node 449910 5259 .empty .empty) .empty) (.node 451530 4276 (.node 450810 649 .empty .empty) .empty))))

private def branch461030 : AnchorTree :=
  (.node 461030 9366 (.node 457335 2488 (.node 457190 2376 (.node 452780 1079 (.node 452685 1258 .empty .empty) (.node 452805 310 .empty .empty)) (.node 457310 6818 (.node 457215 6997 .empty .empty) .empty)) (.node 460215 4730 (.node 458560 5141 (.node 457840 4440 .empty .empty) .empty) (.node 460840 4882 (.node 460790 5567 .empty .empty) .empty))) (.node 464560 9485 (.node 463310 9338 (.node 461655 6188 (.node 461080 8751 .empty .empty) .empty) (.node 464535 108 (.node 464030 6790 .empty .empty) .empty)) (.node 466435 4484 (.node 464680 470 (.node 464655 4758 .empty .empty) .empty) (.node 466460 1984 (.node 466440 1474 .empty .empty) .empty))))

private def branch452660 : AnchorTree :=
  (.node 452660 172 branch448655 branch461030)

private def branch467660 : AnchorTree :=
  (.node 467660 7492 (.node 467155 4096 (.node 466710 1626 (.node 466590 2535 (.node 466565 955 .empty .empty) (.node 466685 5191 .empty .empty)) (.node 467090 5910 (.node 467040 3846 .empty .empty) .empty)) (.node 467215 6232 (.node 467205 3694 (.node 467165 1025 .empty .empty) .empty) (.node 467330 3161 (.node 467280 5492 .empty .empty) .empty))) (.node 467930 3231 (.node 467805 7368 (.node 467780 33 (.node 467685 357 .empty .empty) .empty) (.node 467910 2112 (.node 467905 7728 .empty .empty) .empty)) (.node 470341 8402 (.node 467995 10399 (.node 467935 8572 .empty .empty) .empty) (.node 470366 5982 (.node 470346 8386 .empty .empty) .empty))))

private def branch471566 : AnchorTree :=
  (.node 471566 9372 (.node 471061 2629 (.node 470616 2172 (.node 470496 8336 (.node 470471 1671 .empty .empty) (.node 470591 7870 .empty .empty)) (.node 470996 9929 (.node 470946 683 .empty .empty) .empty)) (.node 471121 2843 (.node 471111 2827 (.node 471071 2613 .empty .empty) .empty) (.node 471236 1085 (.node 471186 4274 .empty .empty) .empty))) (.node 471816 5490 (.node 471711 4764 (.node 471686 6788 (.node 471591 6186 .empty .empty) .empty) (.node 471811 6216 (.node 471751 10533 .empty .empty) .empty)) (.node 476721 8114 (.node 471841 8556 (.node 471836 31 .empty .empty) .empty) (.node 476841 8456 (.node 476746 7286 .empty .empty) .empty))))

private def branch470371 : AnchorTree :=
  (.node 470371 5998 branch467660 branch471566)

private def branch466465 : AnchorTree :=
  (.node 466465 5221 branch452660 branch470371)

private def branch447695 : AnchorTree :=
  (.node 447695 4592 branch428090 branch466465)

private def branch484186 : AnchorTree :=
  (.node 484186 3748 (.node 480611 4339 (.node 480321 9822 (.node 478091 2655 (.node 477371 3720 .empty .empty) (.node 479746 3774 .empty .empty)) (.node 480561 2683 (.node 480371 3079 .empty .empty) .empty)) (.node 483561 8512 (.node 482841 2709 (.node 481186 8428 .empty .empty) .empty) (.node 484091 3582 (.node 484066 7032 .empty .empty) .empty))) (.node 484811 8527 (.node 484696 8351 (.node 484691 8675 (.node 484211 6968 .empty .empty) .empty) (.node 484746 3789 (.node 484716 6267 .empty .empty) .empty)) (.node 484871 7435 (.node 484846 9944 (.node 484836 2792 .empty .empty) .empty) (.node 484936 2778 (.node 484876 6348 .empty .empty) .empty))))

private def branch490741 : AnchorTree :=
  (.node 490741 92 (.node 486736 2670 (.node 485991 8443 (.node 484991 6201 (.node 484986 8541 .empty .empty) (.node 485966 9253 .empty .empty)) (.node 486686 6615 (.node 485996 5703 .empty .empty) .empty)) (.node 487461 3735 (.node 487436 4101 (.node 486746 5280 .empty .empty) .empty) (.node 490716 8811 (.node 487466 7733 .empty .empty) .empty))) (.node 492251 3945 (.node 491896 5308 (.node 491891 7681 (.node 490746 5210 .empty .empty) .empty) (.node 491996 4487 (.node 491966 9197 .empty .empty) .empty)) (.node 492346 4501 (.node 492326 6371 (.node 492311 6341 .empty .empty) .empty) (.node 492376 6473 (.node 492371 5294 .empty .empty) .empty))))

private def branch484966 : AnchorTree :=
  (.node 484966 8661 branch484186 branch490741)

private def branch495351 : AnchorTree :=
  (.node 495351 5070 (.node 493701 1331 (.node 492976 9558 (.node 492491 9211 (.node 492476 3879 .empty .empty) (.node 492876 4203 .empty .empty)) (.node 493626 6717 (.node 492996 7421 .empty .empty) .empty)) (.node 493861 5551 (.node 493811 530 (.node 493716 8647 .empty .empty) .empty) (.node 495251 7835 (.node 493871 4473 .empty .empty) .empty))) (.node 495746 5224 (.node 495646 5731 (.node 495636 4049 (.node 495371 3214 .empty .empty) .empty) (.node 495716 3981 (.node 495686 8993 .empty .empty) .empty)) (.node 495946 5238 (.node 495926 6665 (.node 495876 7591 .empty .empty) .empty) (.node 496126 6767 (.node 495996 5717 .empty .empty) .empty))))

private def branch499176 : AnchorTree :=
  (.node 499176 10292 (.node 496961 10004 (.node 496801 1841 (.node 496236 9007 (.node 496226 7525 .empty .empty) (.node 496751 6423 .empty .empty)) (.node 496936 9059 (.node 496811 2764 .empty .empty) .empty)) (.node 498451 814 (.node 498376 7577 (.node 496966 9183 .empty .empty) .empty) (.node 499126 3931 (.node 498466 6253 .empty .empty) .empty))) (.node 499626 7849 (.node 499391 9281 (.node 499386 6563 (.node 499186 8593 .empty .empty) .empty) (.node 499466 5403 (.node 499436 990 .empty .empty) .empty)) (.node 499716 9267 (.node 499691 5417 (.node 499676 4151 .empty .empty) .empty) (.node 499751 4253 (.node 499746 3988 .empty .empty) .empty))))

private def branch496186 : AnchorTree :=
  (.node 496186 4115 branch495351 branch499176)

private def branch492466 : AnchorTree :=
  (.node 492466 7747 branch484966 branch496186)

private def branch506686 : AnchorTree :=
  (.node 506686 726 (.node 502371 1316 (.node 500496 169 (.node 499836 1004 (.node 499826 7783 .empty .empty) (.node 500471 8168 .empty .empty)) (.node 500616 7489 (.node 500591 105 .empty .empty) .empty)) (.node 506346 645 (.node 506341 5323 (.node 503091 9543 .empty .empty) .empty) (.node 506371 7696 (.node 506366 9334 .empty .empty) .empty))) (.node 508146 2379 (.node 506811 9415 (.node 506746 7612 (.node 506721 8866 .empty .empty) .empty) (.node 506866 2044 (.node 506841 7666 .empty .empty) .empty)) (.node 508521 601 (.node 508501 4516 (.node 508246 7053 .empty .empty) .empty) (.node 508601 8485 (.node 508561 10525 .empty .empty) .empty))))

private def branch511371 : AnchorTree :=
  (.node 511371 9517 (.node 509251 9146 (.node 508841 9843 (.node 508726 3502 (.node 508626 6356 .empty .empty) (.node 508766 5834 .empty .empty)) (.node 509201 2999 (.node 509126 3864 .empty .empty) .empty)) (.node 509341 3894 (.node 509326 7330 (.node 509266 9130 .empty .empty) .empty) (.node 511271 7000 (.node 509496 1478 .empty .empty) .empty))) (.node 515016 9675 (.node 512376 6458 (.node 511851 6165 (.node 511751 9571 .empty .empty) .empty) (.node 514751 77 (.node 512591 4596 .empty .empty) .empty)) (.node 515451 9908 (.node 515376 1344 (.node 515091 1290 .empty .empty) .empty) (.node 515996 5628 (.node 515946 9876 .empty .empty) .empty))))

private def branch508621 : AnchorTree :=
  (.node 508621 6386 branch506686 branch511371)

private def branch525121 : AnchorTree :=
  (.node 525121 4064 (.node 523626 5083 (.node 521996 1988 (.node 517246 2071 (.node 516236 3843 .empty .empty) (.node 518686 5055 .empty .empty)) (.node 523246 5029 (.node 523146 6821 .empty .empty) .empty)) (.node 525061 5746 (.node 524876 6752 (.node 523726 6527 .empty .empty) .empty) (.node 525111 4726 (.node 525071 5361 .empty .empty) .empty))) (.node 525611 1534 (.node 525371 3966 (.node 525341 1714 (.node 525321 585 .empty .empty) .empty) (.node 525591 9470 (.node 525561 4034 .empty .empty) .empty)) (.node 526501 8898 (.node 526371 6288 (.node 526271 2491 .empty .empty) .empty) (.node 526601 3015 (.node 526521 8882 .empty .empty) .empty))))

private def branch530636 : AnchorTree :=
  (.node 530636 8082 (.node 528001 9022 (.node 527561 8135 (.node 526851 3323 (.node 526751 6650 .empty .empty) (.node 527511 281 .empty .empty)) (.node 527801 7222 (.node 527751 7510 .empty .empty) .empty)) (.node 528061 7540 (.node 528051 3123 (.node 528011 4682 .empty .empty) .empty) (.node 529626 5536 (.node 528186 8978 .empty .empty) .empty))) (.node 531686 10017 (.node 530926 8315 (.node 530876 1854 (.node 530686 1816 .empty .empty) .empty) (.node 531591 2267 (.node 531566 7086 .empty .empty) .empty)) (.node 533561 799 (.node 532841 10277 (.node 531711 6321 .empty .empty) .empty) (.node 538766 4307 (.node 537591 5388 .empty .empty) .empty))))

private def branch526621 : AnchorTree :=
  (.node 526621 6680 branch525121 branch530636)

private def branch516186 : AnchorTree :=
  (.node 516186 5564 branch508621 branch526621)

private def branch499811 : AnchorTree :=
  (.node 499811 6629 branch492466 branch516186)

private def branch476866 : AnchorTree :=
  (.node 476866 8050 branch447695 branch499811)

private def branch543841 : AnchorTree :=
  (.node 543841 6578 (.node 542561 10251 (.node 540686 975 (.node 539201 4013 (.node 539126 827 .empty .empty) (.node 539751 4238 .empty .empty)) (.node 542511 7903 (.node 542126 9989 .empty .empty) .empty)) (.node 543811 9296 (.node 542801 7645 (.node 542751 10305 .empty .empty) .empty) (.node 543836 1047 (.node 543816 2134 .empty .empty) .empty))) (.node 545016 5946 (.node 544186 6548 (.node 544091 6494 (.node 544066 9114 .empty .empty) (.node 544121 1769 .empty .empty)) (.node 544246 1128 (.node 544211 4666 .empty .empty) .empty)) (.node 545266 2090 (.node 545251 5432 (.node 545091 3810 .empty .empty) .empty) (.node 545341 4166 (.node 545326 3518 .empty .empty) .empty))))

private def branch547747 : AnchorTree :=
  (.node 547747 7846 (.node 546011 1550 (.node 545876 7768 (.node 545636 393 (.node 545451 2935 .empty .empty) (.node 545686 7456 .empty .empty)) (.node 546001 1566 (.node 545926 6090 .empty .empty) .empty)) (.node 547717 7588 (.node 546061 7798 (.node 546051 3640 .empty .empty) .empty) (.node 547742 9985 (.node 547722 5532 .empty .empty) .empty))) (.node 548117 3291 (.node 547997 7310 (.node 547972 2903 (.node 547877 5613 .empty .empty) .empty) (.node 548092 6022 (.node 548002 10066 .empty .empty) .empty)) (.node 549127 10561 (.node 548997 897 (.node 548922 4310 .empty .empty) .empty) (.node 549172 8790 (.node 549157 8806 .empty .empty) .empty))))

private def branch545376 : AnchorTree :=
  (.node 545376 4136 branch543841 branch547747)

private def branch551122 : AnchorTree :=
  (.node 551122 8312 (.node 549832 9491 (.node 549542 6824 (.node 549282 647 (.node 549247 5339 .empty .empty) (.node 549357 1264 .empty .empty)) (.node 549782 9336 (.node 549592 5139 .empty .empty) .empty)) (.node 549957 355 (.node 549917 5189 (.node 549907 5205 .empty .empty) .empty) (.node 551097 7219 (.node 549967 7712 .empty .empty) .empty))) (.node 558297 776 (.node 552372 2010 (.node 551242 6087 (.node 551217 7642 .empty .empty) .empty) (.node 557122 2094 (.node 553092 8832 .empty .empty) .empty)) (.node 558732 712 (.node 558657 8860 (.node 558372 10337 .empty .empty) .empty) (.node 560217 8886 (.node 559282 7614 .empty .empty) .empty))))

private def branch565722 : AnchorTree :=
  (.node 565722 4272 (.node 563092 467 (.node 562332 9401 (.node 562092 1886 (.node 562042 5032 .empty .empty) (.node 562282 2038 .empty .empty)) (.node 562997 307 (.node 562972 7257 .empty .empty) .empty)) (.node 565592 4542 (.node 564872 1424 (.node 563117 7365 .empty .empty) .empty) (.node 565717 2791 (.node 565657 10617 .empty .empty) .empty))) (.node 566157 6982 (.node 566032 4353 (.node 565747 8540 (.node 565742 6786 .empty .empty) .empty) (.node 566122 8426 (.node 566097 2689 .empty .empty) .empty)) (.node 567522 5570 (.node 566242 3754 (.node 566217 8510 .empty .empty) .empty) (.node 567877 4048 (.node 567622 5053 .empty .empty) .empty))))

private def branch561657 : AnchorTree :=
  (.node 561657 7668 branch551122 branch565722)

private def branch549232 : AnchorTree :=
  (.node 549232 243 branch545376 branch561657)

private def branch571997 : AnchorTree :=
  (.node 571997 1029 (.node 568502 973 (.node 568102 1822 (.node 567997 9006 (.node 567977 8133 .empty .empty) (.node 568002 8976 .empty .empty)) (.node 568217 797 (.node 568142 10023 .empty .empty) .empty)) (.node 568642 6546 (.node 568627 6562 (.node 568577 10257 .empty .empty) .empty) (.node 568717 1003 (.node 568702 7454 .empty .empty) .empty))) (.node 575092 4708 (.node 574252 4570 (.node 573872 9453 (.node 573772 4885 .empty .empty) .empty) (.node 574877 439 (.node 574352 5118 .empty .empty) .empty)) (.node 577592 1111 (.node 577517 744 (.node 577252 513 .empty .empty) .empty) (.node 577952 862 (.node 577877 1452 .empty .empty) .empty))))

private def branch578967 : AnchorTree :=
  (.node 578967 6669 (.node 578597 5449 (.node 578502 882 (.node 578342 8901 (.node 578297 7573 .empty .empty) (.node 578372 5435 .empty .empty)) (.node 578582 5324 (.node 578532 7683 .empty .empty) .empty)) (.node 578717 7817 (.node 578657 5310 (.node 578622 7559 .empty .empty) .empty) (.node 578742 5154 (.node 578732 7697 .empty .empty) .empty))) (.node 581157 4489 (.node 580407 9199 (.node 578997 4155 (.node 578992 7629 .empty .empty) .empty) (.node 580497 2748 (.node 580482 8847 .empty .empty) .empty)) (.node 581342 2634 (.node 581217 8577 (.node 581207 2025 .empty .empty) .empty) (.node 581372 6221 (.node 581367 454 .empty .empty) .empty))))

private def branch578292 : AnchorTree :=
  (.node 578292 7831 branch571997 branch578967)

private def branch583502 : AnchorTree :=
  (.node 583502 5751 (.node 582347 4113 (.node 581997 4099 (.node 581907 8479 (.node 581897 2776 .empty .empty) (.node 581967 6613 .empty .empty)) (.node 582327 8991 (.node 582252 528 .empty .empty) .empty)) (.node 582467 8591 (.node 582377 9057 (.node 582372 2762 .empty .empty) .empty) (.node 582492 6627 (.node 582477 988 .empty .empty) .empty))) (.node 587532 3947 (.node 584252 9301 (.node 583622 7545 (.node 583602 4557 .empty .empty) .empty) (.node 584342 7803 (.node 584327 1439 .empty .empty) .empty)) (.node 588252 8679 (.node 587622 4085 (.node 587607 2360 .empty .empty) .empty) (.node 588372 5421 (.node 588352 7070 .empty .empty) .empty))))

private def branch590502 : AnchorTree :=
  (.node 590502 9043 (.node 589622 4169 (.node 589502 8405 (.node 589407 6373 (.node 589397 4183 .empty .empty) (.node 589497 6235 .empty .empty)) (.node 589547 6249 (.node 589527 9249 .empty .empty) .empty)) (.node 589967 8502 (.node 589907 4503 (.node 589877 9315 .empty .empty) .empty) (.node 589982 6387 (.node 589977 7401 .empty .empty) .empty))) (.node 591377 8355 (.node 590657 6475 (.node 590532 5296 (.node 590527 3537 .empty .empty) .empty) (.node 590717 6599 (.node 590707 5815 .empty .empty) .empty)) (.node 592877 10380 (.node 591467 5242 (.node 591452 9860 .empty .empty) .empty) (.node 592907 7749 (.node 592902 3034 .empty .empty) .empty))))

private def branch589382 : AnchorTree :=
  (.node 589382 4517 branch583502 branch590502)

private def branch581892 : AnchorTree :=
  (.node 581892 8525 branch578292 branch589382)

private def branch567897 : AnchorTree :=
  (.node 567897 4032 branch549232 branch581892)

private def branch593922 : AnchorTree :=
  (.node 593922 830 (.node 593342 6683 (.node 593252 6001 (.node 593157 3881 (.node 593142 6697 .empty .empty) (.node 593217 3196 .empty .empty)) (.node 593292 3210 (.node 593277 5699 .empty .empty) .empty)) (.node 593532 9213 (.node 593502 5685 (.node 593372 889 .empty .empty) .empty) (.node 593582 3895 (.node 593577 8627 .empty .empty) .empty))) (.node 596997 3698 (.node 594357 952 (.node 594282 2373 (.node 593997 2299 .empty .empty) .empty) (.node 596782 7055 (.node 594622 3522 .empty .empty) .empty)) (.node 598002 7083 (.node 597622 7029 (.node 597522 9369 .empty .empty) .empty) (.node 599877 2345 (.node 598102 9111 .empty .empty) .empty))))

private def branch603977 : AnchorTree :=
  (.node 603977 10273 (.node 603657 603 (.node 603297 4016 (.node 603232 4436 (.node 603172 2865 .empty .empty) (.node 603247 4452 .empty .empty)) (.node 603372 549 (.node 603342 2946 .empty .empty) .empty)) (.node 603872 8922 (.node 603772 8754 (.node 603732 1382 .empty .empty) .empty) (.node 603897 2705 (.node 603877 6264 .empty .empty) .empty))) (.node 605752 7386 (.node 604352 1758 (.node 604252 9234 (.node 603997 9264 .empty .empty) .empty) (.node 605657 8487 (.node 605632 207 .empty .empty) .empty)) (.node 606132 4614 (.node 606127 6402 (.node 605777 8117 .empty .empty) .empty) (.node 606157 7416 (.node 606152 1588 .empty .empty) .empty))))

private def branch603157 : AnchorTree :=
  (.node 603157 4198 branch593922 branch603977)

private def branch612592 : AnchorTree :=
  (.node 612592 3181 (.node 609542 5086 (.node 608782 3496 (.node 607002 8390 (.node 606282 6358 .empty .empty) (.node 608757 7187 .empty .empty)) (.node 608902 7289 (.node 608877 3550 .empty .empty) .empty)) (.node 609832 8955 (.node 609782 5828 (.node 609592 5660 .empty .empty) .empty) (.node 611657 9845 (.node 610217 3019 .empty .empty) .empty))) (.node 618782 3866 (.node 613502 9873 (.node 613217 9819 (.node 613142 680 .empty .empty) .empty) (.node 614752 5786 (.node 613577 582 .empty .empty) .empty)) (.node 620657 2993 (.node 620632 6055 (.node 619502 5986 .empty .empty) .empty) (.node 620777 8459 (.node 620752 3047 .empty .empty) .empty))))

private def branch622702 : AnchorTree :=
  (.node 622702 2067 (.node 622282 9132 (.node 622042 6530 (.node 621957 1398 (.node 621917 3253 .empty .empty) (.node 621967 9162 .empty .empty)) (.node 622122 3334 (.node 622092 9078 .empty .empty) .empty)) (.node 622592 919 (.node 622517 2571 (.node 622332 4420 .empty .empty) .empty) (.node 622642 3770 (.node 622627 3786 .empty .empty) .empty))) (.node 623782 7332 (.node 622877 625 (.node 622747 10553 (.node 622717 5714 .empty .empty) .empty) (.node 623757 143 (.node 622952 1703 .empty .empty) .empty)) (.node 624127 3910 (.node 623902 8053 (.node 623877 8612 .empty .empty) .empty) (.node 624152 1930 (.node 624132 1496 .empty .empty) .empty))))

private def branch621907 : AnchorTree :=
  (.node 621907 6712 branch612592 branch622702)

private def branch606217 : AnchorTree :=
  (.node 606217 10609 branch603157 branch621907)

private def branch626548 : AnchorTree :=
  (.node 626548 509 (.node 625998 3103 (.node 625873 4250 (.node 625823 73 (.node 625813 3942 .empty .empty) (.node 625863 4234 .empty .empty)) (.node 625948 6058 (.node 625878 154 .empty .empty) .empty)) (.node 626423 7906 (.node 626238 3470 (.node 626188 2867 .empty .empty) .empty) (.node 626533 525 (.node 626498 10361 .empty .empty) .empty))) (.node 627688 4438 (.node 626783 5363 (.node 626623 5682 (.node 626608 5782 .empty .empty) .empty) (.node 627663 7003 (.node 626858 1790 .empty .empty) .empty)) (.node 628033 4468 (.node 627808 4888 (.node 627783 4728 .empty .empty) .empty) (.node 628058 5908 (.node 628038 2533 .empty .empty) .empty))))

private def branch638313 : AnchorTree :=
  (.node 638313 605 (.node 632123 1554 (.node 629363 2932 (.node 629123 9905 (.node 629073 2996 .empty .empty) (.node 629313 4010 .empty .empty)) (.node 631188 551 (.node 629748 1500 .empty .empty) .empty)) (.node 633033 579 (.node 632748 859 (.node 632673 10254 .empty .empty) .empty) (.node 634283 3968 (.node 633108 1700 .empty .empty) .empty))) (.node 640948 3050 (.node 640188 1376 (.node 640163 9520 (.node 639033 4036 .empty .empty) .empty) (.node 640308 9456 (.node 640283 1528 .empty .empty) .empty)) (.node 641238 3158 (.node 641188 8748 (.node 640998 5860 .empty .empty) .empty) (.node 643688 8924 (.node 642248 1934 .empty .empty) .empty))))

private def branch628063 : AnchorTree :=
  (.node 628063 4080 branch626548 branch638313)

private def branch645353 : AnchorTree :=
  (.node 645353 9841 (.node 644313 2707 (.node 644033 8064 (.node 643863 6184 (.node 643823 7868 .empty .empty) (.node 643873 6200 .empty .empty)) (.node 644123 2653 (.node 644073 8462 .empty .empty) .empty)) (.node 645123 9541 (.node 645023 111 (.node 644363 3588 .empty .empty) .empty) (.node 645273 7664 (.node 645253 7680 .empty .empty) .empty))) (.node 646503 5386 (.node 645603 1296 (.node 645503 4594 (.node 645373 9210 .empty .empty) .empty) (.node 646313 10275 (.node 646263 2273 .empty .empty) .empty)) (.node 646763 6492 (.node 646753 9280 (.node 646553 779 .empty .empty) .empty) (.node 646813 5416 (.node 646803 3808 .empty .empty) .empty))))

private def branch656498 : AnchorTree :=
  (.node 656498 10049 (.node 654628 8794 (.node 648728 4417 (.node 648248 9398 (.node 648148 9488 .empty .empty) (.node 648628 8952 .empty .empty)) (.node 653188 9236 (.node 649878 8720 .empty .empty) .empty)) (.node 655878 1962 (.node 655688 1752 (.node 655638 10107 .empty .empty) .empty) (.node 656423 10308 (.node 655928 10340 .empty .empty) .empty))) (.node 660023 4761 (.node 657123 3644 (.node 656858 1623 (.node 656783 2485 .empty .empty) .empty) (.node 659498 3235 (.node 659283 6290 .empty .empty) .empty)) (.node 660603 4663 (.node 660503 6318 (.node 660123 6965 .empty .empty) .empty) (.node 662533 7830 (.node 662378 2457 .empty .empty) .empty))))

private def branch646998 : AnchorTree :=
  (.node 646998 2116 branch645353 branch656498)

private def branch643813 : AnchorTree :=
  (.node 643813 8674 branch628063 branch646998)

private def branch624157 : AnchorTree :=
  (.node 624157 8642 branch606217 branch643813)

private def branch593132 : AnchorTree :=
  (.node 593132 9147 branch567897 branch624157)

private def branch538841 : AnchorTree :=
  (.node 538841 773 branch476866 branch593132)

private def branch406060 : AnchorTree :=
  (.node 406060 5156 branch133783 branch538841)

private def branch105351 : AnchorTree :=
  (.node 105351 2950 branch22972 branch406060)

private def branch663353 : AnchorTree :=
  (.node 663353 795 (.node 663108 1892 (.node 662688 6101 (.node 662623 5153 (.node 662608 5137 .empty .empty) (.node 662673 7648 .empty .empty)) (.node 663033 8884 (.node 662748 8830 .empty .empty) .empty)) (.node 663253 8524 (.node 663248 4540 (.node 663148 473 .empty .empty) .empty) (.node 663313 10589 (.node 663273 8508 .empty .empty) .empty))) (.node 665153 9825 (.node 665008 5666 (.node 663628 4706 (.node 663373 6626 .empty .empty) (.node 663728 1117 .empty .empty)) (.node 665128 3179 (.node 665033 3017 .empty .empty) .empty)) (.node 665528 917 (.node 665508 9076 (.node 665503 6696 .empty .empty) .empty) (.node 668783 6652 (.node 665533 3209 .empty .empty) .empty))))

private def branch672248 : AnchorTree :=
  (.node 672248 3913 (.node 672063 4519 (.node 671403 3082 (.node 671283 3317 (.node 671258 2964 .empty .empty) (.node 671378 3672 .empty .empty)) (.node 672048 3927 (.node 672038 4199 .empty .empty) .empty)) (.node 672158 4051 (.node 672128 5378 (.node 672123 1569 .empty .empty) .empty) (.node 672198 10376 (.node 672183 5747 .empty .empty) .empty))) (.node 672738 3997 (.node 672483 4065 (.node 672438 4185 (.node 672408 5733 .empty .empty) .empty) (.node 672688 6375 (.node 672488 4453 .empty .empty) .empty)) (.node 673483 566 (.node 673408 8995 (.node 672748 7787 .empty .empty) .empty) (.node 674908 5226 (.node 673498 8631 .empty .empty) .empty))))

private def branch669503 : AnchorTree :=
  (.node 669503 2617 branch663353 branch672248)

private def branch676128 : AnchorTree :=
  (.node 676128 9181 (.node 675688 9251 (.node 675123 8561 (.node 675063 8407 (.node 674938 6237 .empty .empty) (.node 675113 8735 .empty .empty)) (.node 675648 8659 (.node 675638 6265 .empty .empty) .empty)) (.node 675928 9195 (.node 675878 8809 (.node 675748 7731 .empty .empty) .empty) (.node 675998 8645 (.node 675948 7745 .empty .empty) .empty))) (.node 676603 8939 (.node 676228 5401 (.node 676188 6251 (.node 676158 1643 .empty .empty) .empty) (.node 676503 5328 (.node 676238 9265 .empty .empty) .empty)) (.node 678053 1949 (.node 678003 6583 (.node 676623 3899 .empty .empty) .empty) (.node 678158 7593 (.node 678063 4171 .empty .empty) .empty))))

private def branch679623 : AnchorTree :=
  (.node 679623 7801 (.node 679408 6667 (.node 678998 1008 (.node 678878 2796 (.node 678248 7717 .empty .empty) (.node 678978 6305 .empty .empty)) (.node 679398 7815 (.node 679383 8899 .empty .empty) .empty)) (.node 679528 6611 (.node 679503 2632 (.node 679498 8575 .empty .empty) .empty) (.node 679563 4638 (.node 679548 8589 .empty .empty) .empty))) (.node 681153 3659 (.node 679978 3194 (.node 679908 5240 (.node 679878 6597 .empty .empty) .empty) (.node 681128 9167 (.node 679983 6681 .empty .empty) .empty)) (.node 684433 262 (.node 684408 6769 (.node 681158 5719 .empty .empty) .empty) (.node 685128 9948 (.node 684438 9317 .empty .empty) .empty))))

private def branch678233 : AnchorTree :=
  (.node 678233 2472 branch676128 branch679623)

private def branch674933 : AnchorTree :=
  (.node 674933 1515 branch669503 branch678233)

private def branch687063 : AnchorTree :=
  (.node 687063 6389 (.node 686908 7527 (.node 685908 4117 (.node 685878 5453 (.node 685188 4505 .empty .empty) (.node 685903 7241 .empty .empty)) (.node 686888 6403 (.node 686883 9023 .empty .empty) .empty)) (.node 687003 2846 (.node 686998 4631 (.node 686938 7403 .empty .empty) .empty) (.node 687038 7417 (.node 687028 5276 .empty .empty) .empty))) (.node 687688 201 (.node 687178 2744 (.node 687158 9009 (.node 687128 5342 .empty .empty) .empty) (.node 687663 9574 (.node 687183 7541 .empty .empty) .empty)) (.node 688313 8489 (.node 687808 4573 (.node 687783 275 .empty .empty) .empty) (.node 690688 7388 (.node 689033 8137 .empty .empty) .empty))))

private def branch700058 : AnchorTree :=
  (.node 700058 1908 (.node 695008 2900 (.node 692128 247 (.node 691503 8165 (.node 691313 8111 .empty .empty) (.node 691553 8863 .empty .empty)) (.node 694503 2831 (.node 693783 7512 .empty .empty) .empty)) (.node 695153 2686 (.node 695128 7254 (.node 695033 7216 .empty .empty) .empty) (.node 700038 3618 (.node 700033 6418 .empty .empty) .empty))) (.node 700308 5121 (.node 700163 6168 (.node 700123 10581 (.node 700063 9038 .empty .empty) .empty) (.node 700283 4684 (.node 700188 4616 .empty .empty) .empty)) (.node 700753 7432 (.node 700688 1590 (.node 700638 2411 .empty .empty) .empty) (.node 700803 1312 (.node 700763 3716 .empty .empty) .empty))))

private def branch691263 : AnchorTree :=
  (.node 691263 1668 branch687063 branch700058)

private def branch703964 : AnchorTree :=
  (.node 703964 6748 (.node 701503 7556 (.node 701283 3125 (.node 700928 715 (.node 700878 5261 .empty .empty) (.node 701258 5602 .empty .empty)) (.node 701403 4342 (.node 701378 2729 .empty .empty) .empty)) (.node 701533 2759 (.node 701528 1420 (.node 701508 2006 .empty .empty) .empty) (.node 703944 6454 (.node 703939 6470 .empty .empty) .empty))) (.node 704544 8085 (.node 704094 3620 (.node 704069 7190 (.node 703969 6764 .empty .empty) .empty) (.node 704214 2967 (.node 704189 3255 .empty .empty) .empty)) (.node 704669 435 (.node 704659 9054 (.node 704594 1910 .empty .empty) .empty) (.node 704719 9312 (.node 704709 2341 .empty .empty) .empty))))

private def branch707339 : AnchorTree :=
  (.node 707339 3320 (.node 705414 8716 (.node 705284 1049 (.node 705164 9678 (.node 704834 10110 .empty .empty) (.node 705189 1400 .empty .empty)) (.node 705409 9178 (.node 705309 747 .empty .empty) .empty)) (.node 707194 3499 (.node 705439 6594 (.node 705434 2453 .empty .empty) .empty) (.node 707314 6524 (.node 707219 6162 .empty .empty) .empty))) (.node 711034 9108 (.node 710219 4686 (.node 708564 9080 (.node 707844 4618 .empty .empty) .empty) (.node 710844 5115 (.node 710794 1819 .empty .empty) .empty)) (.node 713314 9134 (.node 711659 6496 (.node 711084 1755 .empty .empty) .empty) (.node 714539 1293 (.node 714034 6550 .empty .empty) .empty))))

private def branch704784 : AnchorTree :=
  (.node 704784 2136 branch703964 branch707339)

private def branch700813 : AnchorTree :=
  (.node 700813 5291 branch691263 branch704784)

private def branch685178 : AnchorTree :=
  (.node 685178 8152 branch674933 branch700813)

private def branch722194 : AnchorTree :=
  (.node 722194 7292 (.node 720344 1592 (.node 719094 2405 (.node 714684 1114 (.node 714659 4660 .empty .empty) (.node 719069 3553 .empty .empty)) (.node 719214 3675 (.node 719189 2565 .empty .empty) .empty)) (.node 721944 8334 (.node 721939 8350 (.node 721064 921 .empty .empty) .empty) (.node 721969 9943 (.node 721964 9927 .empty .empty) .empty))) (.node 723394 7610 (.node 723144 175 (.node 722314 3772 (.node 722219 3718 .empty .empty) (.node 722339 3085 .empty .empty)) (.node 723379 5307 (.node 723219 1314 .empty .empty) .empty)) (.node 723504 1476 (.node 723469 4500 (.node 723454 7051 .empty .empty) .empty) (.node 723764 5634 (.node 723579 9523 .empty .empty) .empty))))

private def branch728189 : AnchorTree :=
  (.node 728189 627 (.node 725094 5263 (.node 724139 3964 (.node 724054 5035 (.node 724004 1986 .empty .empty) (.node 724129 5730 .empty .empty)) (.node 724189 5237 (.node 724179 6286 .empty .empty) .empty)) (.node 726629 949 (.node 726344 709 (.node 726269 1261 .empty .empty) .empty) (.node 727254 2537 (.node 726704 1379 .empty .empty) .empty))) (.node 734544 1857 (.node 730064 1697 (.node 730014 1787 (.node 729629 5193 .empty .empty) .empty) (.node 730304 1889 (.node 730254 1620 .empty .empty) .empty)) (.node 734834 1965 (.node 734784 5940 (.node 734594 5596 .empty .empty) .empty) (.node 736659 3812 (.node 735219 3127 .empty .empty) .empty))))

private def branch723814 : AnchorTree :=
  (.node 723814 2069 branch722194 branch728189)

private def branch741084 : AnchorTree :=
  (.node 741084 10343 (.node 740669 7308 (.node 738579 1531 (.node 738219 4336 (.node 738144 1082 .empty .empty) (.node 738504 3840 .empty .empty)) (.node 740659 7572 (.node 739754 5912 .empty .empty) .empty)) (.node 740794 8318 (.node 740719 5448 (.node 740709 895 .empty .empty) .empty) (.node 741034 2092 (.node 740844 2008 .empty .empty) .empty))) (.node 741469 4112 (.node 741379 2775 (.node 741344 1422 (.node 741269 313 .empty .empty) .empty) (.node 741454 5051 (.node 741394 8424 .empty .empty) .empty)) (.node 742509 2305 (.node 741704 9459 (.node 741629 1027 .empty .empty) .empty) (.node 742629 3696 (.node 742534 3520 .empty .empty) .empty))))

private def branch750284 : AnchorTree :=
  (.node 750284 387 (.node 745634 3467 (.node 742909 6248 (.node 742884 547 (.node 742879 4182 .empty .empty) (.node 742904 8920 .empty .empty)) (.node 744504 5494 (.node 743784 4138 .empty .empty) .empty)) (.node 745779 3585 (.node 745754 3155 (.node 745659 2929 .empty .empty) .empty) (.node 750189 137 (.node 750164 1347 .empty .empty) .empty))) (.node 753814 8047 (.node 751534 7458 (.node 750814 7334 (.node 750309 1455 .empty .empty) .empty) (.node 753764 2169 (.node 753189 8614 .empty .empty) .empty)) (.node 754629 359 (.node 754054 2041 (.node 754004 7486 .empty .empty) .empty) (.node 757004 35 (.node 756284 7770 .empty .empty) .empty))))

private def branch742654 : AnchorTree :=
  (.node 742654 7035 branch741084 branch750284)

private def branch737594 : AnchorTree :=
  (.node 737594 2731 branch723814 branch742654)

private def branch760064 : AnchorTree :=
  (.node 760064 1932 (.node 759439 10375 (.node 759409 3926 (.node 757629 7362 (.node 757534 6084 .empty .empty) (.node 757654 3751 .empty .empty)) (.node 759434 10359 (.node 759414 3101 .empty .empty) .empty)) (.node 759659 1552 (.node 759564 1498 (.node 759539 9911 .empty .empty) .empty) (.node 760014 5866 (.node 759684 865 .empty .empty) .empty))) (.node 760304 9404 (.node 760179 9539 (.node 760139 2651 (.node 760129 8658 .empty .empty) .empty) (.node 760254 2114 (.node 760189 7744 .empty .empty) .empty)) (.node 760754 3233 (.node 760659 3642 (.node 760634 10055 .empty .empty) .empty) (.node 760879 7814 (.node 760779 6971 .empty .empty) .empty))))

private def branch766064 : AnchorTree :=
  (.node 766064 6699 (.node 765844 9025 (.node 765789 6713 (.node 760909 8588 (.node 760904 4538 .empty .empty) (.node 765754 3605 .empty .empty)) (.node 765814 9149 (.node 765794 6419 .empty .empty) .empty)) (.node 765944 9039 (.node 765934 9297 (.node 765909 6565 .empty .empty) .empty) (.node 766034 9283 (.node 765969 6405 .empty .empty) .empty))) (.node 767159 992 (.node 766439 3883 (.node 766089 9163 (.node 766084 6579 .empty .empty) .empty) (.node 766469 7529 (.node 766464 6511 .empty .empty) .empty)) (.node 767909 5405 (.node 767219 7405 (.node 767209 9095 .empty .empty) .empty) (.node 767939 3198 (.node 767934 4647 .empty .empty) .empty))))

private def branch760884 : AnchorTree :=
  (.node 760884 8828 branch760064 branch766064)

private def branch769814 : AnchorTree :=
  (.node 769814 3212 (.node 769629 5208 (.node 769394 7433 (.node 768844 2848 (.node 768839 2552 .empty .empty) (.node 769389 3787 .empty .empty)) (.node 769469 5278 (.node 769439 5701 .empty .empty) .empty)) (.node 769719 7419 (.node 769694 5292 (.node 769679 4485 .empty .empty) .empty) (.node 769784 2084 (.node 769754 4471 .empty .empty) .empty))) (.node 771004 4069 (.node 770254 7701 (.node 769839 5715 (.node 769829 5222 .empty .empty) .empty) (.node 770344 6391 (.node 770329 936 .empty .empty) .empty)) (.node 771909 7851 (.node 771064 6685 (.node 771054 1607 .empty .empty) .empty) (.node 771969 5344 (.node 771959 5927 .empty .empty) .empty))))

private def branch773534 : AnchorTree :=
  (.node 773534 5419 (.node 773219 2746 (.node 773144 7557 (.node 772719 9011 (.node 772704 3827 .empty .empty) (.node 773134 5433 .empty .empty)) (.node 773189 2061 (.node 773159 4153 .empty .empty) .empty)) (.node 773294 2760 (.node 773279 4097 (.node 773254 6219 .empty .empty) .empty) (.node 773504 4083 (.node 773344 7543 .empty .empty) .empty))) (.node 775034 4255 (.node 774129 4457 (.node 773584 4167 (.node 773579 6233 .empty .empty) .empty) (.node 774159 9269 (.node 774154 3142 .empty .empty) .empty)) (.node 775754 6205 (.node 775064 5687 (.node 775059 374 .empty .empty) .empty) (.node 775814 9215 (.node 775804 7473 .empty .empty) .empty))))

private def branch772629 : AnchorTree :=
  (.node 772629 8545 branch769814 branch773534)

private def branch768814 : AnchorTree :=
  (.node 768814 6003 branch760884 branch772629)

private def branch757509 : AnchorTree :=
  (.node 757509 3288 branch737594 branch768814)

private def branch714564 : AnchorTree :=
  (.node 714564 4414 branch685178 branch757509)

private def branch777179 : AnchorTree :=
  (.node 777179 8573 (.node 777004 8559 (.node 776889 3911 (.node 776534 6631 (.node 776529 7349 .empty .empty) (.node 776884 1567 .empty .empty)) (.node 776939 8629 (.node 776909 7785 .empty .empty) .empty)) (.node 777064 3897 (.node 777039 8643 (.node 777029 7729 .empty .empty) .empty) (.node 777159 1006 (.node 777129 7715 .empty .empty) .empty))) (.node 1973495 3877 (.node 1973465 6369 (.node 777219 3612 (.node 777184 7799 .empty .empty) (.node 1973405 4 .empty .empty)) (.node 1973490 3861 (.node 1973470 6353 .empty .empty) .empty)) (.node 1973715 74 (.node 1973620 6455 (.node 1973595 9576 .empty .empty) .empty) (.node 1974070 5088 (.node 1973740 1349 .empty .empty) .empty))))

private def branch1974960 : AnchorTree :=
  (.node 1974960 7765 (.node 1974690 832 (.node 1974245 7523 (.node 1974195 6647 (.node 1974185 6663 .empty .empty) (.node 1974235 7507 .empty .empty)) (.node 1974360 1859 (.node 1974310 5533 .empty .empty) .empty)) (.node 1974835 10310 (.node 1974810 9986 (.node 1974715 4235 .empty .empty) .empty) (.node 1974940 4133 (.node 1974935 4149 .empty .empty) .empty))) (.node 1977370 3621 (.node 1976745 7191 (.node 1976720 203 (.node 1974965 7781 .empty .empty) .empty) (.node 1976865 139 (.node 1976840 6059 .empty .empty) .empty)) (.node 1980320 5662 (.node 1979745 3256 (.node 1978090 3104 .empty .empty) .empty) (.node 1980560 2904 (.node 1980370 2968 .empty .empty) .empty))))

private def branch1974120 : AnchorTree :=
  (.node 1974120 6749 branch777179 branch1974960)

private def branch1990590 : AnchorTree :=
  (.node 1990590 10362 (.node 1984210 10051 (.node 1984065 2301 (.node 1982840 2868 (.node 1981185 7311 .empty .empty) (.node 1983560 6023 .empty .empty)) (.node 1984185 3292 (.node 1984090 3471 .empty .empty) .empty)) (.node 1988715 7907 (.node 1988620 8086 (.node 1988595 277 .empty .empty) .empty) (.node 1989870 1911 (.node 1988740 389 .empty .empty) .empty))) (.node 1991745 436 (.node 1991490 970 (.node 1991470 8973 (.node 1991465 8989 .empty .empty) .empty) (.node 1991720 4575 (.node 1991495 986 .empty .empty) .empty)) (.node 1992670 7088 (.node 1991865 1457 (.node 1991840 510 .empty .empty) .empty) (.node 1992905 9247 (.node 1992745 2342 .empty .empty) .empty))))

private def branch1994620 : AnchorTree :=
  (.node 1994620 2137 (.node 1993530 5983 (.node 1993105 3555 (.node 1992995 7399 (.node 1992980 7383 .empty .empty) (.node 1993030 8387 .empty .empty)) (.node 1993340 5783 (.node 1993290 9878 .empty .empty) .empty)) (.node 1993665 622 (.node 1993655 5697 (.node 1993580 3052 .empty .empty) .empty) (.node 1993715 8625 (.node 1993705 8609 .empty .empty) .empty))) (.node 1997715 5364 (.node 1996155 1672 (.node 1995870 10111 (.node 1995795 2269 .empty .empty) .empty) (.node 1996780 8337 (.node 1996230 2407 .empty .empty) .empty)) (.node 1999590 1791 (.node 1999540 5630 (.node 1999155 7871 .empty .empty) .empty) (.node 1999830 5862 (.node 1999780 2173 .empty .empty) .empty))))

private def branch1992920 : AnchorTree :=
  (.node 1992920 9231 branch1990590 branch1994620)

private def branch1980610 : AnchorTree :=
  (.node 1980610 5598 branch1974120 branch1992920)

private def branch2010195 : AnchorTree :=
  (.node 2010195 4591 (.node 2007670 10019 (.node 2004745 1401 (.node 2004310 4311 (.node 2004120 9679 .empty .empty) (.node 2004360 5942 .empty .empty)) (.node 2007120 1050 (.node 2006185 898 .empty .empty) .empty)) (.node 2008105 2567 (.node 2008030 684 (.node 2007745 748 .empty .empty) .empty) (.node 2010185 9193 (.node 2009280 9930 .empty .empty) .empty))) (.node 2010610 1967 (.node 2010320 8957 (.node 2010245 5399 (.node 2010235 5383 .empty .empty) .empty) (.node 2010560 8791 (.node 2010370 8717 .empty .empty) .empty)) (.node 2010905 6609 (.node 2010870 2454 (.node 2010795 6323 .empty .empty) .empty) (.node 2010980 3176 (.node 2010920 4703 .empty .empty) .empty))))

private def branch2015160 : AnchorTree :=
  (.node 2015160 171 (.node 2012405 5274 (.node 2012060 244 (.node 2011230 3677 (.node 2011155 2614 .empty .empty) (.node 2012035 8170 .empty .empty)) (.node 2012180 7259 (.node 2012155 2828 .empty .empty) .empty)) (.node 2012435 2742 (.node 2012430 2726 (.node 2012410 5258 .empty .empty) .empty) (.node 2014030 4275 (.node 2013310 648 .empty .empty) .empty))) (.node 2019810 6825 (.node 2015305 309 (.node 2015280 1086 (.node 2015185 1265 .empty .empty) .empty) (.node 2019715 7004 (.node 2019690 2375 .empty .empty) .empty)) (.node 2021060 5140 (.node 2020340 4439 (.node 2019835 2487 .empty .empty) .empty) (.node 2023290 5566 (.node 2022715 4729 .empty .empty) .empty))))

private def branch2010995 : AnchorTree :=
  (.node 2010995 3192 branch2010195 branch2015160)

private def branch2028965 : AnchorTree :=
  (.node 2028965 5220 (.node 2027060 9492 (.node 2025810 9337 (.node 2023580 8750 (.node 2023530 9373 .empty .empty) (.node 2024155 6187 .empty .empty)) (.node 2027035 107 (.node 2026530 6789 .empty .empty) .empty)) (.node 2028935 4483 (.node 2027180 469 (.node 2027155 4765 .empty .empty) .empty) (.node 2028960 1983 (.node 2028940 1473 .empty .empty) .empty))) (.node 2029590 5909 (.node 2029185 5190 (.node 2029090 2534 (.node 2029065 954 .empty .empty) .empty) (.node 2029540 3845 (.node 2029210 1625 .empty .empty) .empty)) (.node 2029705 3693 (.node 2029665 1024 (.node 2029655 4095 .empty .empty) .empty) (.node 2029780 5491 (.node 2029715 6231 .empty .empty) .empty))))

private def branch2054990 : AnchorTree :=
  (.node 2054990 7328 (.node 2030430 3230 (.node 2030305 7367 (.node 2030185 356 (.node 2030160 7491 .empty .empty) (.node 2030280 32 .empty .empty)) (.node 2030410 2111 (.node 2030405 7727 .empty .empty) .empty)) (.node 2054845 8483 (.node 2030495 10398 (.node 2030435 8571 .empty .empty) .empty) (.node 2054965 2997 (.node 2054870 3500 .empty .empty) .empty))) (.node 2058445 3013 (.node 2056155 9922 (.node 2055495 6163 (.node 2055405 6179 .empty .empty) .empty) (.node 2057870 6525 (.node 2056215 9906 .empty .empty) .empty)) (.node 2058735 3121 (.node 2058685 7220 (.node 2058495 3321 .empty .empty) .empty) (.node 2059310 8313 (.node 2059280 8329 .empty .empty) .empty))))

private def branch2029830 : AnchorTree :=
  (.node 2029830 3160 branch2028965 branch2054990)

private def branch2023340 : AnchorTree :=
  (.node 2023340 4889 branch2010995 branch2029830)

private def branch2004070 : AnchorTree :=
  (.node 2004070 5830 branch1980610 branch2023340)

private def branch2090560 : AnchorTree :=
  (.node 2090560 2011 (.node 2071185 7200 (.node 2062310 6088 (.node 2062190 3516 (.node 2061685 7643 .empty .empty) (.node 2062215 2933 .empty .empty)) (.node 2071120 4619 (.node 2062335 3638 .empty .empty) .empty)) (.node 2089120 9081 (.node 2071840 1501 (.node 2071685 6068 .empty .empty) .empty) (.node 2090340 2913 (.node 2089340 2977 .empty .empty) .empty))) (.node 2130530 8095 (.node 2108495 3301 (.node 2107995 3480 (.node 2107840 552 .empty .empty) .empty) (.node 2130495 4687 (.node 2108560 8833 .empty .empty) .empty)) (.node 2144845 8131 (.node 2131215 1555 (.node 2131030 7916 .empty .empty) .empty) (.node 2144965 10255 (.node 2144870 1820 .empty .empty) .empty))))

private def branch2155405 : AnchorTree :=
  (.node 2155405 8457 (.node 2152120 1756 (.node 2146840 860 (.node 2146120 5116 (.node 2146060 5132 .empty .empty) (.node 2146810 876 .empty .empty)) (.node 2152045 10271 (.node 2150870 9109 .empty .empty) .empty)) (.node 2153030 7287 (.node 2152480 1586 (.node 2152405 8115 .empty .empty) .empty) (.node 2153965 580 (.node 2153060 7303 .empty .empty) .empty))) (.node 2166840 10120 (.node 2156030 8051 (.node 2155840 1701 (.node 2155790 2065 .empty .empty) .empty) (.node 2166495 6497 (.node 2156080 1928 .empty .empty) .empty)) (.node 2185215 3969 (.node 2168655 3721 (.node 2168340 1681 .empty .empty) .empty) (.node 2186495 2182 (.node 2185495 1800 .empty .empty) .empty))))

private def branch2144990 : AnchorTree :=
  (.node 2144990 7452 branch2090560 branch2155405)

private def branch2239090 : AnchorTree :=
  (.node 2239090 4431 (.node 2227685 693 (.node 2209310 2095 (.node 2208030 9688 (.node 2207870 9135 .empty .empty) (.node 2209030 4320 .empty .empty)) (.node 2226185 757 (.node 2225870 6551 .empty .empty) .empty)) (.node 2238495 1294 (.node 2238445 9839 (.node 2228030 3775 .empty .empty) .empty) (.node 2238735 3806 (.node 2238685 777 .empty .empty) .empty))) (.node 2242120 1115 (.node 2240590 10354 (.node 2240560 10338 (.node 2239120 4415 .empty .empty) .empty) (.node 2242045 793 (.node 2241495 4661 .empty .empty) .empty)) (.node 2243655 3080 (.node 2242480 915 (.node 2242405 9823 .empty .empty) .empty) (.node 2247685 8861 (.node 2243715 3096 .empty .empty) .empty))))

private def branch2303965 : AnchorTree :=
  (.node 2303965 4037 (.node 2263995 1095 (.node 2249680 1418 (.node 2249560 713 (.node 2249535 1310 .empty .empty) (.node 2249655 4340 .empty .empty)) (.node 2263495 1274 (.node 2263310 7615 .empty .empty) .empty)) (.node 2286030 7013 (.node 2285965 606 (.node 2264030 8429 .empty .empty) .empty) (.node 2286685 8887 (.node 2286530 6834 .empty .empty) .empty))) (.node 2323340 4774 (.node 2305405 2710 (.node 2305185 9382 (.node 2304185 4898 .empty .empty) .empty) (.node 2322840 9501 (.node 2322685 7669 .empty .empty) .empty)) (.node 2332215 9521 (.node 2332190 7049 (.node 2323405 8513 .empty .empty) .empty) (.node 2332335 6284 (.node 2332310 5033 .empty .empty) .empty))))

private def branch2248405 : AnchorTree :=
  (.node 2248405 2684 branch2239090 branch2303965)

private def branch2186655 : AnchorTree :=
  (.node 2186655 2656 branch2144990 branch2248405)

private def branch2339535 : AnchorTree :=
  (.node 2339535 9537 (.node 2336030 7033 (.node 2335215 1529 (.node 2333560 1887 (.node 2332870 1393 .empty .empty) (.node 2333620 1903 .empty .empty)) (.node 2335840 9457 (.node 2335790 5049 .empty .empty) .empty)) (.node 2336745 3599 (.node 2336655 3583 (.node 2336080 8918 .empty .empty) .empty) (.node 2339030 3749 (.node 2338310 2039 .empty .empty) .empty))) (.node 2351841 3051 (.node 2339680 4536 (.node 2339655 6969 (.node 2339560 9402 .empty .empty) .empty) (.node 2351746 3554 (.node 2351721 7382 .empty .empty) .empty)) (.node 2352371 2406 (.node 2352251 2422 (.node 2351866 8608 .empty .empty) .empty) (.node 2353091 5861 (.node 2353001 5877 .empty .empty) .empty))))

private def branch2383621 : AnchorTree :=
  (.node 2383621 1593 (.node 2357841 8749 (.node 2355611 2725 (.node 2355371 3676 (.node 2355321 3175 .empty .empty) (.node 2355561 7258 .empty .empty)) (.node 2356186 308 (.node 2356126 324 .empty .empty) .empty)) (.node 2359091 3159 (.node 2359066 3692 (.node 2358561 468 .empty .empty) .empty) (.node 2359211 3229 (.node 2359186 7366 .empty .empty) .empty))) (.node 2423466 8401 (.node 2403061 1425 (.node 2401621 922 (.node 2384341 1935 .empty .empty) .empty) (.node 2421061 4543 (.node 2420341 8925 .empty .empty) .empty)) (.node 2423496 5997 (.node 2423491 5981 (.node 2423471 8385 .empty .empty) .empty) (.node 2423621 8335 (.node 2423596 1670 .empty .empty) .empty))))

private def branch2354746 : AnchorTree :=
  (.node 2354746 2566 branch2339535 branch2383621)

private def branch2424836 : AnchorTree :=
  (.node 2424836 4763 (.node 2424246 2842 (.node 2424186 2628 (.node 2424071 682 (.node 2423741 2171 .empty .empty) (.node 2424121 9928 .empty .empty)) (.node 2424236 2826 (.node 2424196 2612 .empty .empty) .empty)) (.node 2424691 9371 (.node 2424361 1084 (.node 2424311 4273 .empty .empty) .empty) (.node 2424811 6787 (.node 2424716 6185 .empty .empty) .empty))) (.node 2429846 8113 (.node 2424941 5489 (.node 2424936 6215 (.node 2424876 10532 .empty .empty) .empty) (.node 2424966 8555 (.node 2424961 30 .empty .empty) .empty)) (.node 2429991 8049 (.node 2429966 8463 (.node 2429871 7293 .empty .empty) .empty) (.node 2431216 2654 (.node 2430496 3719 .empty .empty) .empty))))

private def branch2453621 : AnchorTree :=
  (.node 2453621 176 (.node 2436686 8511 (.node 2433736 4338 (.node 2433496 3086 (.node 2433446 9821 .empty .empty) (.node 2433686 2690 .empty .empty)) (.node 2435966 2708 (.node 2434311 8427 .empty .empty) .empty)) (.node 2437311 3755 (.node 2437216 3589 (.node 2437191 7031 .empty .empty) .empty) (.node 2453596 8167 (.node 2437336 6967 .empty .empty) .empty))) (.node 2459471 644 (.node 2455496 1315 (.node 2453741 7488 (.node 2453716 112 .empty .empty) .empty) (.node 2459466 5322 (.node 2456216 9542 .empty .empty) .empty)) (.node 2459846 8865 (.node 2459496 7695 (.node 2459491 9333 .empty .empty) .empty) (.node 2459966 7665 (.node 2459871 7611 .empty .empty) .empty))))

private def branch2432871 : AnchorTree :=
  (.node 2432871 3773 branch2424836 branch2453621)

private def branch2423716 : AnchorTree :=
  (.node 2423716 7869 branch2354746 branch2432871)

private def branch2332840 : AnchorTree :=
  (.node 2332840 1377 branch2186655 branch2423716)

private def branch2060965 : AnchorTree :=
  (.node 2060965 4011 branch2004070 branch2332840)

private def branch776504 : AnchorTree :=
  (.node 776504 5158 branch714564 branch2060965)

private def branch2462326 : AnchorTree :=
  (.node 2462326 2998 (.node 2461746 6385 (.node 2461646 600 (.node 2461371 7052 (.node 2461271 2378 .empty .empty) (.node 2461626 4515 .empty .empty)) (.node 2461726 8484 (.node 2461686 10524 .empty .empty) .empty)) (.node 2461891 5833 (.node 2461851 3501 (.node 2461751 6355 .empty .empty) .empty) (.node 2462251 3863 (.node 2461966 9842 .empty .empty) .empty))) (.node 2464496 9524 (.node 2462466 3893 (.node 2462391 9129 (.node 2462376 9145 .empty .empty) (.node 2462451 7329 .empty .empty)) (.node 2464396 6999 (.node 2462621 1477 .empty .empty) .empty)) (.node 2465501 6457 (.node 2464976 6164 (.node 2464876 9578 .empty .empty) .empty) (.node 2467876 76 (.node 2465716 4595 .empty .empty) .empty))))

private def branch2476751 : AnchorTree :=
  (.node 2476751 5090 (.node 2469361 3842 (.node 2469071 9875 (.node 2468501 1351 (.node 2468216 1297 .empty .empty) (.node 2468576 9907 .empty .empty)) (.node 2469311 5571 (.node 2469121 5635 .empty .empty) .empty)) (.node 2475121 1987 (.node 2471811 5054 (.node 2470371 2070 .empty .empty) .empty) (.node 2476371 5036 (.node 2476271 6820 .empty .empty) .empty))) (.node 2478246 4063 (.node 2478186 5745 (.node 2478001 6751 (.node 2476851 6526 .empty .empty) .empty) (.node 2478236 4725 (.node 2478196 5360 .empty .empty) .empty)) (.node 2478686 4033 (.node 2478496 3965 (.node 2478446 584 .empty .empty) .empty) (.node 2479396 2490 (.node 2478736 1533 .empty .empty) .empty))))

private def branch2468141 : AnchorTree :=
  (.node 2468141 9674 branch2462326 branch2476751)

private def branch2481176 : AnchorTree :=
  (.node 2481176 3122 (.node 2480636 280 (.node 2479746 6679 (.node 2479646 8881 (.node 2479626 8897 .empty .empty) (.node 2479726 3014 .empty .empty)) (.node 2479976 3322 (.node 2479876 6649 .empty .empty) .empty)) (.node 2480926 7221 (.node 2480876 7509 (.node 2480686 8134 .empty .empty) .empty) (.node 2481136 4681 (.node 2481126 9021 .empty .empty) .empty))) (.node 2484001 1861 (.node 2482751 5535 (.node 2481311 8977 (.node 2481186 7539 .empty .empty) .empty) (.node 2483811 1823 (.node 2483761 8081 .empty .empty) .empty)) (.node 2484716 2274 (.node 2484691 7085 (.node 2484051 8314 .empty .empty) .empty) (.node 2484836 6320 (.node 2484811 10024 .empty .empty) .empty))))

private def branch2495926 : AnchorTree :=
  (.node 2495926 7644 (.node 2492876 4237 (.node 2491966 780 (.node 2490716 5387 (.node 2486686 798 .empty .empty) (.node 2491891 4306 .empty .empty)) (.node 2492326 4012 (.node 2492251 834 .empty .empty) .empty)) (.node 2495636 7902 (.node 2495251 9988 (.node 2493811 974 .empty .empty) .empty) (.node 2495876 10312 (.node 2495686 10258 .empty .empty) .empty))) (.node 2497216 6493 (.node 2496961 1046 (.node 2496941 2133 (.node 2496936 9295 .empty .empty) .empty) (.node 2497191 9113 (.node 2496966 6577 .empty .empty) .empty)) (.node 2498141 5945 (.node 2497336 4665 (.node 2497311 6547 .empty .empty) .empty) (.node 2498376 5431 (.node 2498216 3809 .empty .empty) .empty))))

private def branch2485966 : AnchorTree :=
  (.node 2485966 10276 branch2481176 branch2495926)

private def branch2479496 : AnchorTree :=
  (.node 2479496 6287 branch2468141 branch2485966)

private def branch2502371 : AnchorTree :=
  (.node 2502371 5264 (.node 2499001 7767 (.node 2498576 2934 (.node 2498466 4165 (.node 2498451 3517 .empty .empty) (.node 2498501 4135 .empty .empty)) (.node 2498811 7455 (.node 2498761 392 .empty .empty) .empty)) (.node 2499136 1549 (.node 2499126 1565 (.node 2499051 6089 .empty .empty) .empty) (.node 2499186 7797 (.node 2499176 3639 .empty .empty) .empty))) (.node 2531841 9489 (.node 2503091 2117 (.node 2502876 121 (.node 2502376 185 .empty .empty) .empty) (.node 2531746 1262 (.node 2531721 241 .empty .empty) .empty)) (.node 2534341 9399 (.node 2533621 710 (.node 2531866 353 .empty .empty) .empty) (.node 2540746 950 (.node 2540686 966 .empty .empty) .empty))))

private def branch2546626 : AnchorTree :=
  (.node 2546626 141 (.node 2543811 8969 (.node 2543101 4612 (.node 2543001 205 (.node 2542621 1380 .empty .empty) (.node 2543061 7238 .empty .empty)) (.node 2543626 7185 (.node 2543426 7201 .empty .empty) .empty)) (.node 2546001 6053 (.node 2545926 6069 (.node 2543841 8953 .empty .empty) .empty) (.node 2546341 4418 (.node 2546266 1396 .empty .empty) .empty))) (.node 2575091 8721 (.node 2556371 2538 (.node 2546701 1494 (.node 2546686 7346 .empty .empty) .empty) (.node 2559251 3623 (.node 2558841 9587 .empty .empty) .empty)) (.node 2579746 628 (.node 2577251 3106 (.node 2576996 1360 .empty .empty) .empty) (.node 2580876 5580 (.node 2579876 5644 .empty .empty) .empty))))

private def branch2542521 : AnchorTree :=
  (.node 2542521 4434 branch2502371 branch2546626)

private def branch2632621 : AnchorTree :=
  (.node 2632621 1890 (.node 2625611 5906 (.node 2625321 5780 (.node 2618186 5099 (.node 2615746 5194 .empty .empty) (.node 2618626 3258 .empty .empty)) (.node 2625561 4886 (.node 2625371 1788 .empty .empty) .empty)) (.node 2631341 1637 (.node 2628061 9454 (.node 2626621 1698 .empty .empty) .empty) (.node 2632521 5135 (.node 2631371 1621 .empty .empty) .empty))) (.node 2637561 4571 (.node 2633101 9074 (.node 2633091 3031 (.node 2633001 5664 .empty .empty) .empty) (.node 2634251 2962 (.node 2634201 2978 .empty .empty) .empty)) (.node 2639201 2914 (.node 2639001 2898 (.node 2637591 4587 .empty .empty) .empty) (.node 2640061 5119 (.node 2640011 1906 .empty .empty) .empty))))

private def branch2712561 : AnchorTree :=
  (.node 2712561 514 (.node 2657876 2283 (.node 2654496 1870 (.node 2640341 3139 (.node 2640301 2004 .empty .empty) (.node 2653186 440 .empty .empty)) (.node 2657841 9237 (.node 2654626 7313 .empty .empty) .empty)) (.node 2693841 8795 (.node 2658561 4709 (.node 2658376 10033 .empty .empty) .empty) (.node 2696001 2870 (.node 2695686 843 .empty .empty) .empty))) (.node 2719211 2451 (.node 2719066 2339 (.node 2714001 6025 (.node 2713841 10321 .empty .empty) .empty) (.node 2719186 745 (.node 2719091 10108 .empty .empty) .empty)) (.node 2725091 1963 (.node 2721061 1112 (.node 2720341 1753 .empty .empty) .empty) (.node 2726266 893 (.node 2725121 1979 .empty .empty) .empty))))

private def branch2640251 : AnchorTree :=
  (.node 2640251 5600 branch2632621 branch2712561)

private def branch2581186 : AnchorTree :=
  (.node 2581186 1030 branch2542521 branch2640251)

private def branch2498391 : AnchorTree :=
  (.node 2498391 2089 branch2479496 branch2581186)

private def branch2730301 : AnchorTree :=
  (.node 2730301 8826 (.node 2728246 1469 (.node 2727251 3465 (.node 2726701 545 (.node 2726626 2303 .empty .empty) (.node 2726746 3534 .empty .empty)) (.node 2728186 1453 (.node 2727476 3481 .empty .empty) .empty)) (.node 2730011 10357 (.node 2729976 3302 (.node 2729626 3286 .empty .empty) .empty) (.node 2730251 10053 (.node 2730061 863 .empty .empty) .empty))) (.node 2738742 7764 (.node 2738597 7506 (.node 2731126 10467 (.node 2730371 3656 .empty .empty) .empty) (.node 2738717 10309 (.node 2738622 1858 .empty .empty) .empty)) (.node 2744502 5957 (.node 2740592 10050 (.node 2739872 5597 .empty .empty) .empty) (.node 2745797 5382 (.node 2744622 5941 .empty .empty) .empty))))

private def branch2749782 : AnchorTree :=
  (.node 2749782 7490 (.node 2747717 2486 (.node 2746257 186 (.node 2746157 8169 (.node 2746127 259 .empty .empty) (.node 2746232 5257 .empty .empty)) (.node 2747627 2502 (.node 2746782 170 .empty .empty) .empty)) (.node 2749542 1982 (.node 2749157 106 (.node 2748757 122 .empty .empty) .empty) (.node 2749752 371 (.node 2749592 1624 .empty .empty) .empty))) (.node 2810217 6291 (.node 2756217 3645 (.node 2755497 3128 (.node 2749832 2110 .empty .empty) .empty) (.node 2793657 1317 (.node 2791497 3813 .empty .empty) .empty)) (.node 2815592 3236 (.node 2814872 2732 (.node 2811657 9544 .empty .empty) .empty) (.node 2828622 1083 (.node 2828597 2825 .empty .empty) .empty))))

private def branch2745872 : AnchorTree :=
  (.node 2745872 1966 branch2730301 branch2749782)

private def branch2840657 : AnchorTree :=
  (.node 2840657 6335 (.node 2839497 1532 (.node 2837532 3857 (.node 2830497 4337 (.node 2828742 29 .empty .empty) (.node 2831217 6966 .empty .empty)) (.node 2839397 4724 (.node 2837622 3841 .empty .empty) .empty)) (.node 2839977 4680 (.node 2839907 8149 (.node 2839877 279 .empty .empty) .empty) (.node 2840502 8080 (.node 2840152 8096 .empty .empty) .empty))) (.node 2843502 391 (.node 2842877 7901 (.node 2842652 7917 (.node 2840717 6319 .empty .empty) .empty) (.node 2843217 4664 (.node 2843142 1045 .empty .empty) .empty)) (.node 2868872 5913 (.node 2843577 1548 (.node 2843532 7470 .empty .empty) .empty) (.node 2887592 2458 (.node 2871752 1913 .empty .empty) .empty))))

private def branch2892922 : AnchorTree :=
  (.node 2892922 8789 (.node 2891842 6021 (.node 2891497 7845 (.node 2891472 5531 (.node 2891467 7587 .empty .empty) (.node 2891492 9984 .empty .empty)) (.node 2891747 7309 (.node 2891722 2902 .empty .empty) .empty)) (.node 2892747 896 (.node 2892672 4309 (.node 2891867 3290 .empty .empty) .empty) (.node 2892907 8805 (.node 2892877 10560 .empty .empty) .empty))) (.node 2893342 5138 (.node 2893032 646 (.node 2892997 5338 (.node 2892982 242 .empty .empty) .empty) (.node 2893292 6823 (.node 2893107 1263 .empty .empty) .empty)) (.node 2893657 5204 (.node 2893582 9490 (.node 2893532 9335 .empty .empty) .empty) (.node 2893707 354 (.node 2893667 5188 .empty .empty) .empty))))

private def branch2889752 : AnchorTree :=
  (.node 2889752 10364 branch2840657 branch2892922)

private def branch2828717 : AnchorTree :=
  (.node 2828717 4762 branch2745872 branch2889752)

private def branch2903967 : AnchorTree :=
  (.node 2903967 8885 (.node 2900872 2093 (.node 2894992 6086 (.node 2894872 8319 (.node 2894847 7218 .empty .empty) (.node 2894967 7649 .empty .empty)) (.node 2896842 8831 (.node 2896122 2009 .empty .empty) .empty)) (.node 2902407 8867 (.node 2902122 10344 (.node 2902047 775 .empty .empty) .empty) (.node 2903032 7613 (.node 2902482 711 .empty .empty) .empty))) (.node 2906722 7256 (.node 2905842 1893 (.node 2905792 5031 (.node 2905407 7667 .empty .empty) .empty) (.node 2906082 9400 (.node 2906032 2045 .empty .empty) .empty)) (.node 2906867 7364 (.node 2906842 474 (.node 2906747 314 .empty .empty) .empty) (.node 2909342 4541 (.node 2908622 1423 .empty .empty) .empty))))

private def branch2911727 : AnchorTree :=
  (.node 2911727 8132 (.node 2909967 8509 (.node 2909497 8539 (.node 2909472 4271 (.node 2909467 2790 .empty .empty) (.node 2909492 6785 .empty .empty)) (.node 2909872 8425 (.node 2909847 2688 .empty .empty) .empty)) (.node 2911372 5052 (.node 2911272 5569 (.node 2909992 3753 .empty .empty) .empty) (.node 2911647 4031 (.node 2911627 4047 .empty .empty) .empty))) (.node 2912252 972 (.node 2911852 1821 (.node 2911752 8975 (.node 2911747 9005 .empty .empty) .empty) (.node 2911967 796 (.node 2911892 10022 .empty .empty) .empty)) (.node 2912392 6545 (.node 2912377 6561 (.node 2912327 10256 .empty .empty) .empty) (.node 2912467 1002 (.node 2912452 7453 .empty .empty) .empty))))

private def branch2909407 : AnchorTree :=
  (.node 2909407 10616 branch2903967 branch2911727)

private def branch2937747 : AnchorTree :=
  (.node 2937747 2306 (.node 2921002 512 (.node 2918102 5117 (.node 2917622 9460 (.node 2917522 4884 .empty .empty) (.node 2918002 4577 .empty .empty)) (.node 2918842 4707 (.node 2918627 438 .empty .empty) .empty)) (.node 2921627 1459 (.node 2921342 1118 (.node 2921267 743 .empty .empty) .empty) (.node 2937672 829 (.node 2921702 861 .empty .empty) .empty))) (.node 2941272 9368 (.node 2938372 3521 (.node 2938107 951 (.node 2938032 2380 .empty .empty) .empty) (.node 2940747 3697 (.node 2940532 7054 .empty .empty) .empty)) (.node 2941852 9110 (.node 2941752 7090 (.node 2941372 7036 .empty .empty) .empty) (.node 2946907 4197 (.node 2943627 2344 .empty .empty) .empty))))

private def branch2948002 : AnchorTree :=
  (.node 2948002 9233 (.node 2947522 8753 (.node 2947122 548 (.node 2946997 4451 (.node 2946982 4435 .empty .empty) (.node 2947047 4015 .empty .empty)) (.node 2947482 1381 (.node 2947407 602 .empty .empty) .empty)) (.node 2947647 2704 (.node 2947627 6263 (.node 2947622 8921 .empty .empty) .empty) (.node 2947747 9263 (.node 2947727 10272 .empty .empty) .empty))) (.node 2949877 6401 (.node 2949407 8486 (.node 2949382 206 (.node 2948102 1757 .empty .empty) .empty) (.node 2949527 8116 (.node 2949502 7385 .empty .empty) .empty)) (.node 2949907 7415 (.node 2949902 1587 (.node 2949882 4613 .empty .empty) .empty) (.node 2950032 6357 (.node 2949967 10608 .empty .empty) .empty))))

private def branch2946922 : AnchorTree :=
  (.node 2946922 2864 branch2937747 branch2948002)

private def branch2915747 : AnchorTree :=
  (.node 2915747 1028 branch2909407 branch2946922)

private def branch2893717 : AnchorTree :=
  (.node 2893717 7711 branch2828717 branch2915747)

private def branch2726341 : AnchorTree :=
  (.node 2726341 10341 branch2498391 branch2893717)

private def branch2956967 : AnchorTree :=
  (.node 2956967 9826 (.node 2953532 5835 (.node 2952652 7288 (.node 2952532 3503 (.node 2952507 7186 .empty .empty) (.node 2952627 3557 .empty .empty)) (.node 2953342 5667 (.node 2953292 5085 .empty .empty) .empty)) (.node 2955407 9844 (.node 2953967 3018 (.node 2953582 8954 .empty .empty) .empty) (.node 2956892 679 (.node 2956342 3180 .empty .empty) .empty))) (.node 2964407 3000 (.node 2962532 3865 (.node 2957327 581 (.node 2957252 9880 .empty .empty) (.node 2958502 5785 .empty .empty)) (.node 2964382 6054 (.node 2963252 5985 .empty .empty) .empty)) (.node 2965657 6711 (.node 2964527 8458 (.node 2964502 3054 .empty .empty) .empty) (.node 2965707 1397 (.node 2965667 3252 .empty .empty) .empty))))

private def branch2966702 : AnchorTree :=
  (.node 2966702 1702 (.node 2966377 3785 (.node 2966082 4419 (.node 2965842 9077 (.node 2965792 6529 .empty .empty) (.node 2966032 9131 .empty .empty)) (.node 2966342 918 (.node 2966267 2570 .empty .empty) .empty)) (.node 2966467 5713 (.node 2966452 2066 (.node 2966392 3769 .empty .empty) .empty) (.node 2966627 624 (.node 2966497 10552 .empty .empty) .empty))) (.node 2967882 1495 (.node 2967627 8611 (.node 2967532 7331 (.node 2967507 142 .empty .empty) .empty) (.node 2967877 3909 (.node 2967652 8052 .empty .empty) .empty)) (.node 2969622 4139 (.node 2967907 8641 (.node 2967902 1929 .empty .empty) .empty) (.node 2971782 1479 (.node 2971377 2389 .empty .empty) .empty))))

private def branch2965717 : AnchorTree :=
  (.node 2965717 9161 branch2956967 branch2966702)

private def branch3019877 : AnchorTree :=
  (.node 3019877 2271 (.node 3016497 2930 (.node 3015872 3468 (.node 2990502 2139 (.node 2990032 7099 .empty .empty) (.node 3015797 4232 .empty .empty)) (.node 3016232 2531 (.node 3016157 7001 .empty .empty) .empty)) (.node 3018872 3156 (.node 3018842 3172 (.node 3018657 9518 .empty .empty) .empty) (.node 3019497 3586 (.node 3019397 6182 .empty .empty) .empty))) (.node 3028582 9588 (.node 3021702 10121 (.node 3019977 6490 (.node 3019967 10289 .empty .empty) .empty) (.node 3028157 9572 (.node 3021752 10105 .empty .empty) .empty)) (.node 3030632 3616 (.node 3029202 1682 (.node 3028877 1666 .empty .empty) .empty) (.node 3030717 4644 (.node 3030657 6166 .empty .empty) .empty))))

private def branch3103842 : AnchorTree :=
  (.node 3103842 3063 (.node 3048877 5844 (.node 3044497 3566 (.node 3030842 1604 (.node 3030777 3714 .empty .empty) (.node 3043782 6459 .empty .empty)) (.node 3047717 6653 (.node 3044502 8339 .empty .empty) .empty)) (.node 3067532 9889 (.node 3065717 2618 (.node 3049157 4597 .empty .empty) .empty) (.node 3103157 78 (.node 3067877 5366 .empty .empty) .empty))) (.node 3110217 3318 (.node 3109592 2965 (.node 3109542 6746 (.node 3103877 7873 .empty .empty) .empty) (.node 3109832 8714 (.node 3109782 9676 .empty .empty) .empty)) (.node 3112622 3689 (.node 3112592 3673 (.node 3111657 1291 .empty .empty) .empty) (.node 3113217 3083 (.node 3113142 9925 .empty .empty) .empty))))

private def branch3030752 : AnchorTree :=
  (.node 3030752 2409 branch3019877 branch3103842)

private def branch2987622 : AnchorTree :=
  (.node 2987622 5495 branch2965717 branch3030752)

private def branch3120777 : AnchorTree :=
  (.node 3120777 2649 (.node 3119502 2167 (.node 3114977 1801 (.node 3113622 1838 (.node 3113577 3962 .empty .empty) (.node 3114752 1785 .empty .empty)) (.node 3119357 1361 (.node 3118782 1345 .empty .empty) .empty)) (.node 3120657 9909 (.node 3120632 3099 (.node 3119977 2183 .empty .empty) .empty) (.node 3120752 5864 (.node 3120747 1512 .empty .empty) .empty))) (.node 3129748 138 (.node 3129123 1348 (.node 3129073 3860 (.node 3120872 1946 .empty .empty) .empty) (.node 3129363 4132 (.node 3129313 831 .empty .empty) .empty)) (.node 3132123 388 (.node 3132003 404 (.node 3131188 2300 .empty .empty) .empty) (.node 3132748 1456 (.node 3132673 969 .empty .empty) .empty))))

private def branch3140283 : AnchorTree :=
  (.node 3140283 3844 (.node 3138758 5581 (.node 3134283 5629 (.node 3133108 621 (.node 3133033 9877 .empty .empty) (.node 3133758 5645 .empty .empty)) (.node 3138313 2374 (.node 3138138 2390 .empty .empty) .empty)) (.node 3140163 1472 (.node 3140128 2549 (.node 3139033 5565 .empty .empty) .empty) (.node 3140253 5924 (.node 3140188 953 .empty .empty) .empty))) (.node 3200813 7056 (.node 3146813 3523 (.node 3145373 7335 (.node 3140308 1023 .empty .empty) .empty) (.node 3165533 2072 (.node 3163373 7459 .empty .empty) .empty)) (.node 3206188 3699 (.node 3204748 8615 (.node 3201533 5056 .empty .empty) .empty) (.node 3219123 2170 (.node 3219073 5980 .empty .empty) .empty))))

private def branch3133003 : AnchorTree :=
  (.node 3133003 5812 branch3120777 branch3140283)

private def branch3231313 : AnchorTree :=
  (.node 3231313 7084 (.node 3226373 2042 (.node 3225033 7503 (.node 3220373 8048 (.node 3219363 5488 .empty .empty) (.node 3221813 7030 .empty .empty)) (.node 3226273 9332 (.node 3225123 7487 .empty .empty) .empty)) (.node 3226853 9128 (.node 3226783 9857 (.node 3226753 5832 .empty .empty) .empty) (.node 3228003 9673 (.node 3227653 9689 .empty .empty) .empty))) (.node 3233813 9112 (.node 3232753 4305 (.node 3232653 4321 (.node 3231413 7100 .empty .empty) .empty) (.node 3233783 6508 (.node 3233763 2132 .empty .empty) .empty)) (.node 3234053 2088 (.node 3234033 3824 (.node 3234003 5944 .empty .empty) .empty) (.node 3243628 1403 (.node 3240748 360 .empty .empty) .empty))))

private def branch3315748 : AnchorTree :=
  (.node 3315748 7363 (.node 3312748 3289 (.node 3300123 36 (.node 3282123 7771 (.node 3279628 900 .empty .empty) (.node 3284283 1989 .empty .empty)) (.node 3312673 9983 (.node 3303003 1052 .empty .empty) .empty)) (.node 3313373 6085 (.node 3313108 5187 (.node 3313033 6822 .empty .empty) .empty) (.node 3315688 7379 (.node 3315533 5030 .empty .empty) .empty))) (.node 3318428 758 (.node 3316753 10021 (.node 3316373 3752 (.node 3316273 6784 .empty .empty) .empty) (.node 3316853 6544 (.node 3316813 811 .empty .empty) .empty)) (.node 3325308 5100 (.node 3325033 5084 (.node 3318628 742 .empty .empty) .empty) (.node 3325928 694 (.node 3325753 678 .empty .empty) .empty))))

private def branch3278188 : AnchorTree :=
  (.node 3278188 2346 branch3231313 branch3315748)

private def branch3219313 : AnchorTree :=
  (.node 3219313 9370 branch3133003 branch3278188)

private def branch3113502 : AnchorTree :=
  (.node 3113502 5632 branch2987622 branch3219313)

private def branch3360373 : AnchorTree :=
  (.node 3360373 3102 (.node 3357003 9932 (.node 3327653 3768 (.node 3327563 9092 (.node 3327533 6528 .empty .empty) (.node 3327628 2569 .empty .empty)) (.node 3356283 6753 (.node 3327688 933 .empty .empty) .empty)) (.node 3360238 4233 (.node 3360198 72 (.node 3360188 3941 .empty .empty) .empty) (.node 3360323 6057 (.node 3360248 4249 .empty .empty) .empty))) (.node 3360923 508 (.node 3360798 7905 (.node 3360613 3469 (.node 3360563 2866 .empty .empty) .empty) (.node 3360908 524 (.node 3360873 10360 .empty .empty) .empty)) (.node 3361158 5362 (.node 3360998 5681 (.node 3360983 5781 .empty .empty) .empty) (.node 3362038 7002 (.node 3361233 1789 .empty .empty) .empty))))

private def branch3366498 : AnchorTree :=
  (.node 3366498 1553 (.node 3363448 2995 (.node 3362413 2532 (.node 3362183 4887 (.node 3362158 4727 .empty .empty) (.node 3362408 4467 .empty .empty)) (.node 3362438 4079 (.node 3362433 5907 .empty .empty) .empty)) (.node 3363738 2931 (.node 3363688 4017 (.node 3363498 9912 .empty .empty) .empty) (.node 3365563 550 (.node 3364123 1499 .empty .empty) .empty))) (.node 3372688 604 (.node 3367408 586 (.node 3367123 866 (.node 3367048 10253 .empty .empty) .empty) (.node 3368658 3967 (.node 3367483 1699 .empty .empty) .empty)) (.node 3374563 1383 (.node 3374538 9519 (.node 3373408 4035 .empty .empty) .empty) (.node 3374683 9455 (.node 3374658 1535 .empty .empty) .empty))))

private def branch3362063 : AnchorTree :=
  (.node 3362063 4437 branch3360373 branch3366498)

private def branch3378738 : AnchorTree :=
  (.node 3378738 3587 (.node 3378198 7867 (.node 3376623 1933 (.node 3375563 8755 (.node 3375373 5867 .empty .empty) (.node 3375613 3157 .empty .empty)) (.node 3378188 8673 (.node 3378063 8923 .empty .empty) .empty)) (.node 3378448 8461 (.node 3378248 6199 (.node 3378238 6183 .empty .empty) .empty) (.node 3378688 2706 (.node 3378498 2652 .empty .empty) .empty))) (.node 3379748 9209 (.node 3379628 7679 (.node 3379498 9540 (.node 3379398 110 .empty .empty) .empty) (.node 3379728 9840 (.node 3379648 7663 .empty .empty) .empty)) (.node 3380638 2272 (.node 3379978 1295 (.node 3379878 4593 .empty .empty) .empty) (.node 3380878 5385 (.node 3380688 10274 .empty .empty) .empty))))

private def branch3390013 : AnchorTree :=
  (.node 3390013 10106 (.node 3382623 9405 (.node 3381188 5415 (.node 3381138 6491 (.node 3381128 9279 .empty .empty) (.node 3381178 3807 .empty .empty)) (.node 3382523 9487 (.node 3381373 2115 .empty .empty) .empty)) (.node 3384253 8719 (.node 3383103 4416 (.node 3383003 8959 .empty .empty) .empty) (.node 3389003 8793 (.node 3387563 9235 .empty .empty) .empty))) (.node 3391158 2492 (.node 3390303 10339 (.node 3390253 1969 (.node 3390063 1759 .empty .empty) .empty) (.node 3390873 10056 (.node 3390798 10307 .empty .empty) .empty)) (.node 3393658 6289 (.node 3391498 3643 (.node 3391233 1622 .empty .empty) .empty) (.node 3394398 4760 (.node 3393873 3234 .empty .empty) .empty))))

private def branch3380928 : AnchorTree :=
  (.node 3380928 778 branch3378738 branch3390013)

private def branch3375323 : AnchorTree :=
  (.node 3375323 3049 branch3362063 branch3380928)

private def branch3397623 : AnchorTree :=
  (.node 3397623 4539 (.node 3396998 5152 (.node 3396908 7829 (.node 3394978 4662 (.node 3394878 6325 .empty .empty) (.node 3396753 2456 .empty .empty)) (.node 3396983 5136 (.node 3396923 6019 .empty .empty) .empty)) (.node 3397408 8883 (.node 3397123 8829 (.node 3397048 7647 .empty .empty) .empty) (.node 3397523 472 (.node 3397483 1891 .empty .empty) .empty))) (.node 3398003 4705 (.node 3397688 10588 (.node 3397648 8507 (.node 3397628 8523 .empty .empty) .empty) (.node 3397748 6625 (.node 3397728 794 .empty .empty) .empty)) (.node 3399408 3016 (.node 3399383 5665 (.node 3398103 1116 .empty .empty) .empty) (.node 3399528 9824 (.node 3399503 3178 .empty .empty) .empty))))

private def branch3422183 : AnchorTree :=
  (.node 3422183 4572 (.node 3405658 3324 (.node 3403158 6651 (.node 3399903 916 (.node 3399883 9075 .empty .empty) (.node 3399908 3208 .empty .empty)) (.node 3405633 2963 (.node 3403878 2616 .empty .empty) .empty)) (.node 3422038 9573 (.node 3405778 3081 (.node 3405753 3679 .empty .empty) .empty) (.node 3422158 282 (.node 3422063 208 .empty .empty) .empty))) (.node 3425878 8172 (.node 3425063 7387 (.node 3423408 8136 (.node 3422688 8488 .empty .empty) .empty) (.node 3425688 8118 (.node 3425638 1667 .empty .empty) .empty)) (.node 3428158 7511 (.node 3426503 246 (.node 3425928 8862 .empty .empty) .empty) (.node 3429383 2899 (.node 3428878 2830 .empty .empty) .empty))))

private def branch3399878 : AnchorTree :=
  (.node 3399878 6695 branch3397623 branch3422183)

private def branch3435063 : AnchorTree :=
  (.node 3435063 1589 (.node 3434498 10580 (.node 3434413 3617 (.node 3429528 2685 (.node 3429503 7261 .empty .empty) (.node 3434408 6417 .empty .empty)) (.node 3434438 9037 (.node 3434433 1907 .empty .empty) .empty)) (.node 3434658 4683 (.node 3434563 4615 (.node 3434538 6167 .empty .empty) .empty) (.node 3435013 2410 (.node 3434683 5120 .empty .empty) .empty))) (.node 3435303 714 (.node 3435178 1311 (.node 3435138 3715 (.node 3435128 7431 .empty .empty) .empty) (.node 3435253 5260 (.node 3435188 5290 .empty .empty) .empty)) (.node 3435753 2728 (.node 3435658 3124 (.node 3435633 5601 .empty .empty) .empty) (.node 3435878 7555 (.node 3435778 4341 .empty .empty) .empty))))

private def branch3500188 : AnchorTree :=
  (.node 3500188 7188 (.node 3457533 8181 (.node 3438878 291 (.node 3435908 2758 (.node 3435903 1419 .empty .empty) (.node 3438313 6359 .empty .empty)) (.node 3456313 8391 (.node 3439033 8979 .empty .empty) .empty)) (.node 3475688 7270 (.node 3475033 5537 (.node 3457753 650 .empty .empty) .empty) (.node 3500163 6452 (.node 3475753 4277 .empty .empty) .empty))) (.node 3503738 3567 (.node 3500813 3497 (.node 3500308 433 (.node 3500283 8083 .empty .empty) .empty) (.node 3503188 3551 (.node 3501533 1817 .empty .empty) .empty)) (.node 3503873 3732 (.node 3503813 7290 (.node 3503763 8332 .empty .empty) .empty) (.node 3504053 7608 (.node 3504003 173 .empty .empty) .empty))))

private def branch3435883 : AnchorTree :=
  (.node 3435883 2005 branch3435063 branch3500188)

private def branch3429408 : AnchorTree :=
  (.node 3429408 7223 branch3399878 branch3435883)

private def branch3394498 : AnchorTree :=
  (.node 3394498 6972 branch3375323 branch3429408)

private def branch3327508 : AnchorTree :=
  (.node 3327508 3251 branch3113502 branch3394498)

private def branch2950752 : AnchorTree :=
  (.node 2950752 8389 branch2726341 branch3327508)

private def branch2459991 : AnchorTree :=
  (.node 2459991 2043 branch776504 branch2950752)

private def branch3519659 : AnchorTree :=
  (.node 3519659 10472 (.node 3507508 7306 (.node 3506858 1871 (.node 3504978 1275 (.node 3504628 1259 .empty .empty) (.node 3506283 1855 .empty .empty)) (.node 3507478 1096 (.node 3507003 1080 .empty .empty) .empty)) (.node 3507628 311 (.node 3507623 2022 (.node 3507533 8316 .empty .empty) .empty) (.node 3507748 1436 (.node 3507653 8422 .empty .empty) .empty))) (.node 3522519 292 (.node 3519839 6646 (.node 3519719 9575 (.node 3519694 6352 .empty .empty) (.node 3519814 5087 .empty .empty)) (.node 3521064 5661 (.node 3520344 202 .empty .empty) .empty)) (.node 3523294 8972 (.node 3523254 451 (.node 3522719 276 .empty .empty) .empty) (.node 3523504 2357 (.node 3523344 4574 .empty .empty) .empty))))

private def branch3527184 : AnchorTree :=
  (.node 3527184 4702 (.node 3526534 10018 (.node 3525639 5845 (.node 3523759 2284 (.node 3523584 9230 .empty .empty) (.node 3524159 2268 .empty .empty)) (.node 3526259 10034 (.node 3525814 5829 .empty .empty) .empty)) (.node 3527064 8956 (.node 3527039 4590 (.node 3527004 8732 .empty .empty) .empty) (.node 3527159 6322 (.node 3527129 2469 .empty .empty) .empty))) (.node 3573409 800 (.node 3553969 8138 (.node 3536689 3020 (.node 3535969 8490 .empty .empty) .empty) (.node 3572689 9846 (.node 3555409 10278 .empty .empty) .empty)) (.node 3609694 8384 (.node 3596064 3182 (.node 3595344 7389 .empty .empty) .empty) (.node 3609814 681 (.node 3609719 1669 .empty .empty) .empty))))

private def branch3523534 : AnchorTree :=
  (.node 3523534 7087 branch3519659 branch3527184)

private def branch3618814 : AnchorTree :=
  (.node 3618814 9874 (.node 3616969 8864 (.node 3615794 8182 (.node 3611689 9820 (.node 3610969 8112 .empty .empty) (.node 3615719 8166 .empty .empty)) (.node 3616909 7626 (.node 3616894 643 .empty .empty) .empty)) (.node 3617329 599 (.node 3617284 7067 (.node 3617254 2377 .empty .empty) .empty) (.node 3617879 6998 (.node 3617654 7014 .empty .empty) .empty))) (.node 3620689 583 (.node 3620254 6819 (.node 3620154 6835 (.node 3618914 9890 .empty .empty) .empty) (.node 3620659 3994 (.node 3620639 5359 .empty .empty) .empty)) (.node 3620929 8880 (.node 3620909 6302 (.node 3620879 2489 .empty .empty) .empty) (.node 3633504 4441 (.node 3631344 248 .empty .empty) .empty))))

private def branch3706569 : AnchorTree :=
  (.node 3706569 7271 (.node 3703344 2901 (.node 3690719 2832 (.node 3672719 7513 (.node 3651504 5142 .empty .empty) (.node 3674159 5389 .empty .empty)) (.node 3703294 5530 (.node 3692879 4731 .empty .empty) .empty)) (.node 3703969 7217 (.node 3703584 8788 (.node 3703534 4308 .empty .empty) .empty) (.node 3706344 7255 (.node 3705409 774 .empty .empty) .empty))) (.node 3707329 4030 (.node 3706969 2687 (.node 3706939 8440 (.node 3706894 4270 .empty .empty) .empty) (.node 3707314 5067 (.node 3707254 5568 .empty .empty) .empty)) (.node 3712534 828 (.node 3708504 4883 (.node 3708429 4899 .empty .empty) .empty) (.node 3713254 9367 (.node 3712809 844 .empty .empty) .empty))))

private def branch3650064 : AnchorTree :=
  (.node 3650064 5787 branch3618814 branch3706569)

private def branch3609839 : AnchorTree :=
  (.node 3609839 2611 branch3523534 branch3650064)

private def branch3787534 : AnchorTree :=
  (.node 3787534 9990 (.node 3728159 4239 (.node 3714504 8752 (.node 3714409 4014 (.node 3714384 2863 .empty .empty) (.node 3714439 563 .empty .empty)) (.node 3714564 8936 (.node 3714529 2703 .empty .empty) .empty)) (.node 3751534 976 (.node 3750814 3867 (.node 3728879 6189 .empty .empty) .empty) (.node 3770254 9339 (.node 3768814 5987 .empty .empty) .empty))) (.node 3797689 2994 (.node 3797064 6056 (.node 3797039 71 (.node 3788254 6791 .empty .empty) .empty) (.node 3797184 507 (.node 3797159 7904 .empty .empty) .empty)) (.node 3800464 3064 (.node 3800064 3048 (.node 3798409 10252 .empty .empty) .empty) (.node 3800689 8460 (.node 3800639 7866 .empty .empty) .empty))))

private def branch3804504 : AnchorTree :=
  (.node 3804504 471 (.node 3803584 10322 (.node 3801504 9486 (.node 3800929 7662 (.node 3800879 109 .empty .empty) (.node 3800969 9555 .empty .empty)) (.node 3803159 10306 (.node 3801704 9502 .empty .empty) .empty)) (.node 3804384 6018 (.node 3804204 4775 (.node 3803879 4759 .empty .empty) .empty) (.node 3804469 8844 (.node 3804409 7646 .empty .empty) .empty))) (.node 3828969 6763 (.node 3828939 6469 (.node 3804594 4554 (.node 3804529 8506 .empty .empty) .empty) (.node 3828964 6747 (.node 3828944 6453 .empty .empty) .empty)) (.node 3829189 3254 (.node 3829094 3619 (.node 3829069 7189 .empty .empty) .empty) (.node 3829544 8084 (.node 3829214 2966 .empty .empty) .empty))))

private def branch3800719 : AnchorTree :=
  (.node 3800719 2667 branch3787534 branch3804504)

private def branch3830434 : AnchorTree :=
  (.node 3830434 2452 (.node 3830164 9677 (.node 3829719 9311 (.node 3829669 434 (.node 3829659 9053 .empty .empty) (.node 3829709 2340 .empty .empty)) (.node 3829834 10109 (.node 3829784 2135 .empty .empty) .empty)) (.node 3830309 746 (.node 3830284 1048 (.node 3830189 1399 .empty .empty) .empty) (.node 3830414 8715 (.node 3830409 9177 .empty .empty) .empty))) (.node 3832844 4617 (.node 3832219 6169 (.node 3832194 3498 (.node 3830439 6593 .empty .empty) .empty) (.node 3832339 3319 (.node 3832314 6531 .empty .empty) .empty)) (.node 3835794 1818 (.node 3835219 4685 (.node 3833564 9079 .empty .empty) .empty) (.node 3836034 9115 (.node 3835844 5122 .empty .empty) .empty))))

private def branch3846064 : AnchorTree :=
  (.node 3846064 920 (.node 3839684 1113 (.node 3839539 1292 (.node 3838314 9133 (.node 3836659 6495 .empty .empty) (.node 3839034 6549 .empty .empty)) (.node 3839659 4667 (.node 3839564 4421 .empty .empty) .empty)) (.node 3844189 2572 (.node 3844094 2412 (.node 3844069 3552 .empty .empty) .empty) (.node 3845344 1591 (.node 3844214 3674 .empty .empty) .empty))) (.node 3847219 3717 (.node 3846964 9926 (.node 3846944 8333 (.node 3846939 8349 .empty .empty) .empty) (.node 3847194 7291 (.node 3846969 9942 .empty .empty) .empty)) (.node 3848144 174 (.node 3847339 3084 (.node 3847314 3771 .empty .empty) .empty) (.node 3848379 5306 (.node 3848219 1313 .empty .empty) .empty))))

private def branch3836084 : AnchorTree :=
  (.node 3836084 1754 branch3830434 branch3846064)

private def branch3829594 : AnchorTree :=
  (.node 3829594 1909 branch3800719 branch3836084)

private def branch3713429 : AnchorTree :=
  (.node 3713429 9383 branch3609839 branch3829594)

private def branch3850094 : AnchorTree :=
  (.node 3850094 5262 (.node 3849004 1985 (.node 3848579 9522 (.node 3848469 4499 (.node 3848454 7050 .empty .empty) (.node 3848504 1475 .empty .empty)) (.node 3848814 2068 (.node 3848764 5633 .empty .empty) .empty)) (.node 3849139 3963 (.node 3849129 5729 (.node 3849054 5034 .empty .empty) .empty) (.node 3849189 5236 (.node 3849179 6285 .empty .empty) .empty))) (.node 3853189 626 (.node 3851629 956 (.node 3851344 716 (.node 3851269 1260 .empty .empty) .empty) (.node 3852254 2536 (.node 3851704 1378 .empty .empty) .empty)) (.node 3855064 1704 (.node 3855014 1786 (.node 3854629 5192 .empty .empty) .empty) (.node 3855304 1888 (.node 3855254 1627 .empty .empty) .empty))))

private def branch3865669 : AnchorTree :=
  (.node 3865669 7307 (.node 3863144 1081 (.node 3860219 3126 (.node 3859784 5947 (.node 3859594 5603 .empty .empty) (.node 3859834 1964 .empty .empty)) (.node 3862594 2730 (.node 3861659 3811 .empty .empty) .empty)) (.node 3863579 1530 (.node 3863504 3847 (.node 3863219 4343 .empty .empty) .empty) (.node 3865659 7571 (.node 3864754 5911 .empty .empty) .empty))) (.node 3866084 10342 (.node 3865794 8317 (.node 3865719 5447 (.node 3865709 894 .empty .empty) .empty) (.node 3866034 2091 (.node 3865844 2007 .empty .empty) .empty)) (.node 3866379 2774 (.node 3866344 1421 (.node 3866269 312 .empty .empty) .empty) (.node 3866454 5050 (.node 3866394 8423 .empty .empty) .empty))))

private def branch3859544 : AnchorTree :=
  (.node 3859544 1856 branch3850094 branch3865669)

private def branch3870634 : AnchorTree :=
  (.node 3870634 3466 (.node 3867879 4181 (.node 3867534 3519 (.node 3866704 9458 (.node 3866629 1026 .empty .empty) (.node 3867509 2304 .empty .empty)) (.node 3867654 7034 (.node 3867629 3695 .empty .empty) .empty)) (.node 3867909 6247 (.node 3867904 8919 (.node 3867884 546 .empty .empty) .empty) (.node 3869504 5493 (.node 3868784 4137 .empty .empty) .empty))) (.node 3875284 394 (.node 3870779 3584 (.node 3870754 3162 (.node 3870659 2936 .empty .empty) .empty) (.node 3875189 144 (.node 3875164 1346 .empty .empty) .empty)) (.node 3876534 7457 (.node 3875814 7333 (.node 3875309 1454 .empty .empty) .empty) (.node 3878764 2168 (.node 3878189 8613 .empty .empty) .empty))))

private def branch3884439 : AnchorTree :=
  (.node 3884439 10374 (.node 3882534 6091 (.node 3881284 7769 (.node 3879054 2040 (.node 3879004 7493 .empty .empty) (.node 3879629 358 .empty .empty)) (.node 3882509 3287 (.node 3882004 34 .empty .empty) .empty)) (.node 3884409 3925 (.node 3882654 3750 (.node 3882629 7369 .empty .empty) .empty) (.node 3884434 10358 (.node 3884414 3100 .empty .empty) .empty))) (.node 3885064 1931 (.node 3884659 1551 (.node 3884564 1497 (.node 3884539 9910 .empty .empty) .empty) (.node 3885014 5865 (.node 3884684 864 .empty .empty) .empty)) (.node 3885179 9538 (.node 3885139 2650 (.node 3885129 8657 .empty .empty) .empty) (.node 3885254 2113 (.node 3885189 7743 .empty .empty) .empty))))

private def branch3878814 : AnchorTree :=
  (.node 3878814 8054 branch3870634 branch3884439)

private def branch3866469 : AnchorTree :=
  (.node 3866469 4111 branch3859544 branch3878814)

private def branch9884185 : AnchorTree :=
  (.node 9884185 6067 (.node 3885904 4537 (.node 3885779 6970 (.node 3885659 3641 (.node 3885634 10054 .empty .empty) (.node 3885754 3232 .empty .empty)) (.node 3885884 8827 (.node 3885879 7813 .empty .empty) .empty)) (.node 9871235 3120 (.node 9867490 7327 (.node 3885909 8587 .empty .empty) .empty) (.node 9883685 7199 (.node 9874835 3637 .empty .empty) .empty))) (.node 9943530 7915 (.node 9920495 3479 (.node 9902840 2912 (.node 9901840 2976 .empty .empty) .empty) (.node 9943030 8094 (.node 9920995 3300 .empty .empty) .empty)) (.node 9968580 1927 (.node 9964980 1585 (.node 9957490 7451 .empty .empty) .empty) (.node 9980840 1680 (.node 9979340 10119 .empty .empty) .empty))))

private def branch10116685 : AnchorTree :=
  (.node 10116685 4897 (.node 10054980 914 (.node 10038685 756 (.node 10020530 9687 (.node 9998995 2181 .empty .empty) (.node 10021530 4319 .empty .empty)) (.node 10051235 3805 (.node 10040185 692 .empty .empty) .empty)) (.node 10076495 1094 (.node 10075995 1273 (.node 10062180 1417 .empty .empty) .empty) (.node 10099030 6833 (.node 10098530 7012 .empty .empty) .empty))) (.node 10152180 4535 (.node 10135840 4773 (.node 10135340 9500 (.node 10117685 9381 .empty .empty) .empty) (.node 10148580 8917 (.node 10144835 6283 .empty .empty) .empty)) (.node 10274965 55 (.node 10274245 6436 (.node 10273435 10407 .empty .empty) .empty) (.node 10292245 6730 (.node 10292155 6780 .empty .empty) .empty))))

private def branch9997995 : AnchorTree :=
  (.node 9997995 1799 branch9884185 branch10116685)

private def branch10780435 : AnchorTree :=
  (.node 10780435 6014 (.node 10760185 9328 (.node 10311685 9967 (.node 10310965 4216 (.node 10310905 4266 .empty .empty) (.node 10311655 7862 .empty .empty)) (.node 10724965 491 (.node 10724245 417 .empty .empty) .empty)) (.node 10778935 639 (.node 10762405 8368 (.node 10760245 2323 .empty .empty) .empty) (.node 10780405 5964 (.node 10778965 5764 .empty .empty) .empty))) (.node 11210245 2435 (.node 11193655 10417 (.node 11192995 10497 (.node 11192245 8698 .empty .empty) .empty) (.node 11210215 4720 (.node 11193685 8772 .empty .empty) .empty)) (.node 11212435 10441 (.node 11212405 2595 (.node 11211745 10427 .empty .empty) .empty) (.node 11247715 5355 (.node 11247685 225 .empty .empty) .empty))))

private def branch11776501 : AnchorTree :=
  (.node 11776501 9959 (.node 11697685 337 (.node 11678965 5890 (.node 11660965 2515 (.node 11248465 2859 .empty .empty) (.node 11661685 5171 .empty .empty)) (.node 11680405 5472 (.node 11678995 1041 .empty .empty) .empty)) (.node 11698495 3247 (.node 11698405 13 (.node 11697745 2128 .empty .empty) .empty) (.node 11759341 5962 (.node 11758621 8366 .empty .empty) .empty))) (.node 11796061 11 (.node 11795251 5506 (.node 11778061 2807 (.node 11776621 2593 .empty .empty) .empty) (.node 11796001 47 (.node 11795341 5470 .empty .empty) .empty)) (.node 12104746 3764 (.node 12014091 2699 (.node 11921061 8472 .empty .empty) .empty) (.node 12121236 2724 (.node 12117491 8607 .empty .empty) .empty))))

private def branch11248405 : AnchorTree :=
  (.node 11248405 2809 branch10780435 branch11776501)

private def branch10293685 : AnchorTree :=
  (.node 10293685 5514 branch9997995 branch11248405)

private def branch3885304 : AnchorTree :=
  (.node 3885304 9403 branch3866469 branch10293685)

private def branch3848394 : AnchorTree :=
  (.node 3848394 7609 branch3713429 branch3885304)

private def branch12383811 : AnchorTree :=
  (.node 12383811 5098 (.node 12312311 7345 (.node 12297491 352 (.node 12268501 120 (.node 12268001 184 .empty .empty) (.node 12297346 240 .empty .empty)) (.node 12308726 4611 (.node 12308686 7237 .empty .empty) .empty)) (.node 12342621 1359 (.node 12324466 9586 (.node 12312326 1493 .empty .empty) .empty) (.node 12346501 5579 (.node 12345501 5643 .empty .empty) .empty))) (.node 12420121 1869 (.node 12398726 9073 (.node 12391236 5905 (.node 12390946 5779 .empty .empty) (.node 12398716 3030 .empty .empty)) (.node 12405966 3138 (.node 12405926 2003 .empty .empty) .empty)) (.node 12461311 842 (.node 12424001 10032 (.node 12423501 2282 .empty .empty) .empty) (.node 12484691 2338 (.node 12479466 10320 .empty .empty) .empty))))

private def branch12733501 : AnchorTree :=
  (.node 12733501 57 (.node 12658621 221 (.node 12495996 3655 (.node 12492371 3533 (.node 12492326 544 .empty .empty) (.node 12495926 8825 .empty .empty)) (.node 12658446 661 (.node 12496751 10466 .empty .empty) .empty)) (.node 12712621 2519 (.node 12659341 333 (.node 12659066 9350 .empty .empty) .empty) (.node 12731341 8702 (.node 12715501 6438 .empty .empty) .empty))) (.node 13127961 4742 (.node 13081186 5045 (.node 12877371 1306 (.node 12784341 9533 .empty .empty) .empty) (.node 13126721 1649 (.node 13126621 5760 .empty .empty) .empty)) (.node 13165501 6732 (.node 13162621 5175 (.node 13128061 5886 .empty .empty) .empty) (.node 13201501 5516 (.node 13200061 421 .empty .empty) .empty))))

private def branch12484836 : AnchorTree :=
  (.node 12484836 2450 branch12383811 branch12733501)

private def branch13671751 : AnchorTree :=
  (.node 13671751 10515 (.node 13631311 10457 (.node 13595616 2150 (.node 13564091 10267 (.node 13471061 789 .empty .empty) (.node 13595341 2319 .empty .empty)) (.node 13596236 1063 (.node 13596061 2431 .empty .empty) .empty)) (.node 13650061 495 (.node 13633501 4218 (.node 13631341 8776 .empty .empty) .empty) (.node 13651501 9969 (.node 13650091 10479 .empty .empty) .empty))) (.node 13731157 223 (.node 13693142 10001 (.node 13692997 5512 (.node 13692522 5548 .empty .empty) .empty) (.node 13728997 8770 (.node 13693717 9965 .empty .empty) .empty)) (.node 13780407 7658 (.node 13749157 335 (.node 13747717 5169 .empty .empty) .empty) (.node 14057122 2054 (.node 13966467 8876 .empty .empty) .empty))))

private def branch14464982 : AnchorTree :=
  (.node 14464982 5256 (.node 14215717 2439 (.node 14143717 9 (.node 14142997 2805 (.node 14142672 4288 .empty .empty) (.node 14143292 6802 .empty .empty)) (.node 14199877 419 (.node 14196997 5894 .empty .empty) .empty)) (.node 14439982 1127 (.node 14346707 9469 (.node 14217877 493 .empty .empty) .empty) (.node 14464877 258 (.node 14457492 7763 .empty .empty) .empty))) (.node 14558657 8148 (.node 14547347 2824 (.node 14468582 2109 (.node 14468502 370 .empty .empty) .empty) (.node 14558147 4723 (.node 14547492 28 .empty .empty) .empty)) (.node 14690127 2388 (.node 14562282 7469 (.node 14561892 1044 .empty .empty) .empty) (.node 14734547 4231 (.node 14708782 7098 .empty .empty) .empty))))

private def branch14077252 : AnchorTree :=
  (.node 14077252 483 branch13671751 branch14464982)

private def branch13267246 : AnchorTree :=
  (.node 13267246 1832 branch12484836 branch14077252)

private def branch14832372 : AnchorTree :=
  (.node 14832372 1837 (.node 14767627 5843 (.node 14749527 3713 (.node 14738727 6489 (.node 14738717 10288 .empty .empty) (.node 14749467 4643 .empty .empty)) (.node 14763247 3565 (.node 14749592 1603 .empty .empty) .empty)) (.node 14828292 6745 (.node 14822592 3062 (.node 14786282 9888 .empty .empty) .empty) (.node 14832327 3961 (.node 14828582 8713 .empty .empty) .empty))) (.node 15078997 4212 (.node 14839622 1945 (.node 14839527 2648 (.node 14839497 1511 .empty .empty) .empty) (.node 14940532 7045 (.node 14849877 2315 .empty .empty) .empty)) (.node 15081217 4532 (.node 15081157 2511 (.node 15079222 2881 .empty .empty) .empty) (.node 15099877 2325 (.node 15096997 5476 .empty .empty) .empty))))

private def branch15567877 : AnchorTree :=
  (.node 15567877 5766 (.node 15547717 6726 (.node 15239752 5676 (.node 15153877 8370 (.node 15153157 6440 .empty .empty) (.node 15219622 3512 .empty .empty)) (.node 15516467 3009 (.node 15330407 9835 .empty .empty) .empty)) (.node 15549247 1414 (.node 15549157 8694 (.node 15548117 3269 .empty .empty) .empty) (.node 15566407 10569 (.node 15565717 2599 .empty .empty) .empty))) (.node 15646813 4214 (.node 15645023 89 (.node 15603877 5966 (.node 15603157 59 .empty .empty) .empty) (.node 15646753 2427 (.node 15645373 53 .empty .empty) .empty)) (.node 15700813 2513 (.node 15665533 5762 (.node 15663373 489 .empty .empty) .empty) (.node 15732783 4026 (.node 15701533 5888 .empty .empty) .empty))))

private def branch15136627 : AnchorTree :=
  (.node 15136627 10543 branch14832372 branch15567877)

private def branch16392483 : AnchorTree :=
  (.node 16392483 1768 (.node 16131373 341 (.node 16095373 5960 (.node 16029628 8764 (.node 16007123 1544 .empty .empty) (.node 16095173 7884 .empty .empty)) (.node 16096813 5468 (.node 16096783 6280 .empty .empty) .empty)) (.node 16169503 10419 (.node 16168813 2327 (.node 16134253 8700 .empty .empty) .empty) (.node 16205933 9414 (.node 16170253 8774 .empty .empty) .empty))) (.node 16565563 8914 (.node 16563373 9963 (.node 16502663 6981 (.node 16411888 10065 .empty .empty) .empty) (.node 16565533 5167 (.node 16563448 6036 .empty .empty) .empty)) (.node 16637533 6734 (.node 16584253 2437 (.node 16581373 17 .empty .empty) .empty) (.node 16782488 3333 (.node 16638253 2597 .empty .empty) .empty))))

private def branch16984548 : AnchorTree :=
  (.node 16984548 9982 (.node 16891238 5487 (.node 16812128 5923 (.node 16804983 620 (.node 16804878 5811 .empty .empty) (.node 16812003 2548 .empty .empty)) (.node 16890948 5979 (.node 16812183 1022 .empty .empty) .empty)) (.node 16905638 2131 (.node 16898658 9856 (.node 16898148 9331 .empty .empty) .empty) (.node 16905908 3823 (.node 16905658 6507 .empty .empty) .empty))) (.node 16999563 932 (.node 16988688 810 (.node 16988148 6783 (.node 16984983 5186 .empty .empty) .empty) (.node 16999438 9091 (.node 16999383 3250 .empty .empty) .empty)) (.node 17147563 7269 (.node 17129408 8180 (.node 17110753 290 .empty .empty) .empty) (.node 17172183 432 (.node 17172038 6451 .empty .empty) .empty))))

private def branch16801238 : AnchorTree :=
  (.node 16801238 4131 branch16392483 branch16984548)

private def branch15825813 : AnchorTree :=
  (.node 15825813 595 branch15136627 branch16801238)

private def branch14734982 : AnchorTree :=
  (.node 14734982 2530 branch13267246 branch15825813)

private def branch17501533 : AnchorTree :=
  (.node 17501533 413 (.node 17282783 8127 (.node 17179528 8421 (.node 17175998 1327 (.node 17175928 7607 .empty .empty) (.node 17179498 2021 .empty .empty)) (.node 17192128 217 (.node 17179623 1435 .empty .empty) .empty)) (.node 17500813 6432 (.node 17500753 10433 (.node 17375813 7232 .empty .empty) .empty) (.node 17501503 10503 (.node 17500873 3634 .empty .empty) .empty))) (.node 17598379 329 (.node 17520253 227 (.node 17518813 8372 (.node 17501623 1924 .empty .empty) .empty) (.node 17538253 2811 (.node 17537533 5518 .empty .empty) .empty)) (.node 17599189 6728 (.node 17599129 5882 (.node 17598469 6434 .empty .empty) .empty) (.node 17617909 2321 (.node 17616469 415 .empty .empty) .empty))))

private def branch18103189 : AnchorTree :=
  (.node 18103189 5768 (.node 18048409 7448 (.node 17775814 9124 (.node 17635909 2433 (.node 17635219 10495 .empty .empty) (.node 17682784 6540 .empty .empty)) (.node 17979629 2581 (.node 17866469 4676 .empty .empty) .empty)) (.node 18049189 2591 (.node 18049159 3802 (.node 18048469 8364 .empty .empty) .empty) (.node 18086629 2517 (.node 18084469 229 .empty .empty) .empty))) (.node 18516439 7324 (.node 18251709 1713 (.node 18158434 725 (.node 18104629 5173 .empty .empty) .empty) (.node 18455164 4352 (.node 18364389 5612 .empty .empty) .empty)) (.node 18517909 8768 (.node 18517159 10459 (.node 18516469 5510 .empty .empty) .empty) (.node 18534469 2813 (.node 18517939 911 .empty .empty) .empty))))

private def branch17635189 : AnchorTree :=
  (.node 17635189 8696 branch17501533 branch18103189)

private def branch19004629 : AnchorTree :=
  (.node 19004629 339 (.node 18985189 51 (.node 18754394 153 (.node 18572629 5474 (.node 18571909 4220 .empty .empty) (.node 18641714 2945 .empty .empty)) (.node 18938444 6100 (.node 18845169 8063 .empty .empty) .empty)) (.node 18985969 1582 (.node 18985909 487 (.node 18985219 3117 .empty .empty) .empty) (.node 19003189 5968 (.node 18986659 10481 .empty .empty) .empty))) (.node 19148504 2356 (.node 19144659 10471 (.node 19022629 15 (.node 19021909 9971 .empty .empty) .empty) (.node 19148254 450 (.node 19144839 6645 .empty .empty) .empty)) (.node 19152129 2468 (.node 19152004 8731 (.node 19148584 9229 .empty .empty) .empty) (.node 19234694 8383 (.node 19152184 4701 .empty .empty) .empty))))

private def branch19339439 : AnchorTree :=
  (.node 19339439 562 (.node 19328294 5529 (.node 19245639 5358 (.node 19241909 7625 (.node 19241894 642 .empty .empty) (.node 19242284 7066 .empty .empty)) (.node 19245909 6301 (.node 19245659 3993 .empty .empty) .empty)) (.node 19331939 8439 (.node 19331894 4269 (.node 19328584 8787 .empty .empty) .empty) (.node 19339384 2862 (.node 19332314 5066 .empty .empty) .empty))) (.node 19425969 9554 (.node 19422184 506 (.node 19422039 70 (.node 19339564 8935 .empty .empty) .empty) (.node 19425719 2666 (.node 19425639 7865 .empty .empty) .empty)) (.node 19429594 4553 (.node 19429469 8843 (.node 19429384 6017 .empty .empty) .empty) (.node 49336745 6435 (.node 49335935 10406 .empty .empty) .empty))))

private def branch19234839 : AnchorTree :=
  (.node 19234839 2610 branch19004629 branch19339439)

private def branch18536629 : AnchorTree :=
  (.node 18536629 5892 branch17635189 branch19234839)

private def branch49841435 : AnchorTree :=
  (.node 49841435 638 (.node 49374185 9966 (.node 49373405 4265 (.node 49354745 6729 (.node 49354655 6779 .empty .empty) (.node 49356185 5513 .empty .empty)) (.node 49374155 7861 (.node 49373465 4215 .empty .empty) .empty)) (.node 49822685 9327 (.node 49787465 490 (.node 49786745 416 .empty .empty) .empty) (.node 49824905 8367 (.node 49822745 2322 .empty .empty) .empty))) (.node 50256155 10416 (.node 49842935 6013 (.node 49842905 5963 (.node 49841465 5763 .empty .empty) .empty) (.node 50255495 10496 (.node 50254745 8697 .empty .empty) .empty)) (.node 50272745 2434 (.node 50272715 4719 (.node 50256185 8771 .empty .empty) .empty) (.node 50274905 2594 (.node 50274245 10426 .empty .empty) .empty))))

private def branch50760995 : AnchorTree :=
  (.node 50760995 3246 (.node 50741465 5889 (.node 50310965 2858 (.node 50310215 5354 (.node 50310185 224 .empty .empty) (.node 50310905 2808 .empty .empty)) (.node 50724185 5170 (.node 50723465 2514 .empty .empty) .empty)) (.node 50760185 336 (.node 50742905 5471 (.node 50741495 1040 .empty .empty) .empty) (.node 50760905 12 (.node 50760245 2127 .empty .empty) .empty))) (.node 53624870 10463 (.node 51444620 6541 (.node 51370280 6340 (.node 51349965 10474 .empty .empty) .empty) (.node 51541435 7659 (.node 51522715 4027 .empty .empty) .empty)) (.node 53885905 8473 (.node 53848465 596 (.node 53770370 9125 .empty .empty) .empty) (.node 55966465 1642 (.node 53896810 888 .empty .empty) .empty))))

private def branch50274935 : AnchorTree :=
  (.node 50274935 10440 branch49841435 branch50760995)

private def branch60604746 : AnchorTree :=
  (.node 60604746 2592 (.node 58865746 2582 (.node 58459310 2055 (.node 56211655 2700 (.node 56192935 8877 .empty .empty) (.node 58381215 1545 .empty .empty)) (.node 58492995 3611 (.node 58478030 3765 .empty .empty) .empty)) (.node 60586746 8365 (.node 58962561 484 (.node 58943841 8765 .empty .empty) .empty) (.node 60604626 9958 (.node 60587466 5961 .empty .empty) .empty))) (.node 60749186 8471 (.node 60623466 5469 (.node 60623376 5505 (.node 60606186 2806 .empty .empty) .empty) (.node 60624186 10 (.node 60624126 46 .empty .empty) .empty)) (.node 61486571 660 (.node 60932871 3763 (.node 60842216 2698 .empty .empty) .empty) (.node 61487191 9349 (.node 61486746 230 .empty .empty) .empty))))

private def branch61993626 : AnchorTree :=
  (.node 61993626 6731 (.node 61909311 5044 (.node 61561626 56 (.node 61543626 6437 (.node 61540746 2518 .empty .empty) (.node 61559466 8701 .empty .empty)) (.node 61705496 1305 (.node 61612466 9532 .empty .empty) .empty)) (.node 61956086 4741 (.node 61954846 1648 (.node 61954746 5769 .empty .empty) .empty) (.node 61990746 5174 (.node 61956186 5885 .empty .empty) .empty))) (.node 62423466 2328 (.node 62095371 1831 (.node 62029626 5515 (.node 62028186 420 .empty .empty) .empty) (.node 62392216 10266 (.node 62299186 788 .empty .empty) .empty)) (.node 62424361 1062 (.node 62424186 2430 (.node 62423741 2149 .empty .empty) .empty) (.node 62459466 8775 (.node 62459436 10456 .empty .empty) .empty))))

private def branch61487466 : AnchorTree :=
  (.node 61487466 332 branch60604746 branch61993626)

private def branch56036745 : AnchorTree :=
  (.node 56036745 4677 branch50274935 branch61487466)

private def branch49337465 : AnchorTree :=
  (.node 49337465 54 branch18536629 branch56036745)

private def branch17175748 : AnchorTree :=
  (.node 17175748 3731 branch14734982 branch49337465)

private def branch12124836 : AnchorTree :=
  (.node 12124836 3228 branch3848394 branch17175748)

private def branch72286747 : AnchorTree :=
  (.node 72286747 5511 (.node 68157871 2060 (.node 62499876 10514 (.node 62478216 10478 (.node 62478186 494 .empty .empty) (.node 62479626 9968 .empty .empty)) (.node 65631341 5377 (.node 63577311 8501 .empty .empty) .empty)) (.node 70984967 4740 (.node 70715657 6347 (.node 68646002 5805 .empty .empty) .empty) (.node 72286272 5547 (.node 71078622 1061 .empty .empty) .empty))) (.node 72374157 7657 (.node 72324907 222 (.node 72287467 9964 (.node 72286892 10000 .empty .empty) (.node 72322747 8769 .empty .empty)) (.node 72342907 334 (.node 72341467 5168 .empty .empty) .empty)) (.node 72671002 482 (.node 72650872 2053 (.node 72560217 8875 .empty .empty) .empty) (.node 72736747 2814 (.node 72736422 4287 .empty .empty) .empty))))

private def branch73674967 : AnchorTree :=
  (.node 73674967 4531 (.node 73033732 1126 (.node 72809467 2438 (.node 72790747 5893 (.node 72737467 8 .empty .empty) (.node 72793627 418 .empty .empty)) (.node 72940457 9468 (.node 72811627 492 .empty .empty) .empty)) (.node 73672747 4221 (.node 73534282 7044 (.node 73443627 2314 .empty .empty) .empty) (.node 73674907 2510 (.node 73672972 2880 .empty .empty) .empty))) (.node 73813372 3511 (.node 73730377 10542 (.node 73693627 2324 (.node 73690747 5475 .empty .empty) .empty) (.node 73747627 8369 (.node 73746907 6439 .empty .empty) .empty)) (.node 74110217 3008 (.node 73924157 9834 (.node 73833502 5675 .empty .empty) .empty) (.node 74141867 3268 (.node 74141467 6735 .empty .empty) .empty))))

private def branch72737042 : AnchorTree :=
  (.node 72737042 6801 branch72286747 branch73674967)

private def branch80544563 : AnchorTree :=
  (.node 80544563 7046 (.node 75467907 9534 (.node 74161627 5765 (.node 74159467 2598 (.node 74142997 1413 .empty .empty) (.node 74160157 10568 .empty .empty)) (.node 74197627 5965 (.node 74196907 58 .empty .empty) .empty)) (.node 77838372 2083 (.node 77793657 1307 (.node 75768717 4630 .empty .empty) .empty) (.node 78326503 5798 (.node 78278188 2316 .empty .empty) .empty))) (.node 82906783 6800 (.node 80853033 3987 (.node 80844123 2148 (.node 80656813 9348 .empty .empty) .empty) (.node 82889033 5046 (.node 82816753 9999 .empty .empty) .empty)) (.node 84004398 88 (.node 83187748 3267 (.node 82907063 8478 .empty .empty) .empty) (.node 84006128 2426 (.node 84004748 52 .empty .empty) .empty))))

private def branch84490748 : AnchorTree :=
  (.node 84490748 340 (.node 84366498 1543 (.node 84060908 5887 (.node 84024908 5761 (.node 84022748 488 .empty .empty) (.node 84060188 2512 .empty .empty)) (.node 84185188 594 (.node 84092158 4025 .empty .empty) .empty)) (.node 84454748 5969 (.node 84454548 7883 (.node 84389003 8763 .empty .empty) .empty) (.node 84456188 5467 (.node 84456158 6279 .empty .empty) .empty))) (.node 84751858 1767 (.node 84528878 10418 (.node 84528188 2326 (.node 84493628 8699 .empty .empty) .empty) (.node 84565308 9413 (.node 84529628 8773 .empty .empty) .empty)) (.node 84922748 9962 (.node 84862038 6980 (.node 84771263 10064 .empty .empty) .empty) (.node 84924908 5176 (.node 84922823 6035 .empty .empty) .empty))))

private def branch84006188 : AnchorTree :=
  (.node 84006188 4213 branch80544563 branch84490748)

private def branch74142907 : AnchorTree :=
  (.node 74142907 8693 branch72737042 branch84006188)

private def branch85860908 : AnchorTree :=
  (.node 85860908 412 (.node 85642158 8126 (.node 84997628 2596 (.node 84943628 2436 (.node 84940748 16 .empty .empty) (.node 84996908 6733 .empty .empty)) (.node 85551503 216 (.node 85141863 3332 .empty .empty) .empty)) (.node 85860188 6441 (.node 85860128 10432 (.node 85735188 7231 .empty .empty) .empty) (.node 85860878 10502 (.node 85860248 3633 .empty .empty) .empty))) (.node 87503248 3604 (.node 85879628 226 (.node 85878188 8371 (.node 85860998 1923 .empty .empty) .empty) (.node 85897628 2810 (.node 85896908 5517 .empty .empty) .empty)) (.node 88006344 218 (.node 87540533 1833 (.node 87521813 3513 .empty .empty) .empty) (.node 90272719 8128 (.node 88025064 5677 .empty .empty) .empty))))

private def branch95015909 : AnchorTree :=
  (.node 95015909 7882 (.node 92635909 790 (.node 92582254 5546 (.node 90515969 1647 (.node 90422314 659 .empty .empty) (.node 90517909 3980 .empty .empty)) (.node 92598469 7233 (.node 92587564 881 .empty .empty) .empty)) (.node 94925879 87 (.node 92859594 2879 (.node 92672284 4286 .empty .empty) .empty) (.node 94961659 10268 (.node 94942939 3010 .empty .empty) .empty))) (.node 95724189 6727 (.node 95723379 328 (.node 95114094 4637 (.node 95109564 6034 .empty .empty) .empty) (.node 95724129 5881 (.node 95723469 6433 .empty .empty) .empty)) (.node 95760189 8695 (.node 95742909 2320 (.node 95741469 414 .empty .empty) .empty) (.node 95760909 2432 (.node 95760219 10494 .empty .empty) .empty))))

private def branch90291439 : AnchorTree :=
  (.node 90291439 9836 branch85860908 branch95015909)

private def branch96376709 : AnchorTree :=
  (.node 96376709 1712 (.node 96174189 2590 (.node 96173409 7447 (.node 95991469 4675 (.node 95900814 9123 .empty .empty) (.node 96104629 2580 .empty .empty)) (.node 96174159 3801 (.node 96173469 8373 .empty .empty) .empty)) (.node 96228189 5767 (.node 96211629 2516 (.node 96209469 228 .empty .empty) .empty) (.node 96283434 724 (.node 96229629 5172 .empty .empty) .empty))) (.node 96642909 8777 (.node 96641439 7323 (.node 96580164 4351 (.node 96489389 5611 .empty .empty) .empty) (.node 96642159 10458 (.node 96641469 5509 .empty .empty) .empty)) (.node 96661629 5891 (.node 96659469 2812 (.node 96642939 910 .empty .empty) .empty) (.node 96697629 5473 (.node 96696909 4219 .empty .empty) .empty))))

private def branch246662465 : AnchorTree :=
  (.node 246662465 10473 (.node 97110969 1581 (.node 97110189 50 (.node 96970169 8062 (.node 96879394 152 .empty .empty) (.node 97063444 6099 .empty .empty)) (.node 97110909 496 (.node 97110219 3116 .empty .empty) .empty)) (.node 97129629 338 (.node 97128189 5967 (.node 97111659 10480 .empty .empty) .empty) (.node 97147629 14 (.node 97146909 9970 .empty .empty) .empty))) (.node 256853995 6486 (.node 249209310 887 (.node 248937370 10462 (.node 246682780 6339 .empty .empty) .empty) (.node 253805495 3610 (.node 251278965 1641 .empty .empty) .empty)) (.node 256855930 7236 (.node 256855465 10539 (.node 256854655 10523 .empty .empty) .empty) (.node 256874055 7344 (.node 256872715 3958 .empty .empty) .empty))))

private def branch96766714 : AnchorTree :=
  (.node 96766714 2944 branch96376709 branch246662465)

private def branch95807784 : AnchorTree :=
  (.node 95807784 6539 branch90291439 branch96766714)

private def branch84924938 : AnchorTree :=
  (.node 84924938 8913 branch74142907 branch95807784)

private def branch269474360 : AnchorTree :=
  (.node 269474360 1836 (.node 268105785 8147 (.node 257774355 3532 (.node 257341435 7604 (.node 257306080 3029 .empty .empty) (.node 257342330 3137 .empty .empty)) (.node 268104745 9070 (.node 257792480 3654 .empty .empty) .empty)) (.node 269006085 10287 (.node 268123910 7468 (.node 268123465 541 .empty .empty) .empty) (.node 269060905 8418 (.node 269060460 1602 .empty .empty) .empty))) (.node 279842245 10485 (.node 279805495 4608 (.node 269510610 1944 (.node 269474935 10551 .empty .empty) .empty) (.node 279842040 3822 (.node 279805790 9855 .empty .empty) .empty)) (.node 280255940 809 (.node 279843745 10511 (.node 279842935 8822 .empty .empty) .empty) (.node 280311655 2645 (.node 280310315 931 .empty .empty) .empty))))

private def branch293981341 : AnchorTree :=
  (.node 293981341 8690 (.node 292010320 8934 (.node 291542045 6300 (.node 291523920 7065 (.node 281210615 1434 .empty .empty) (.node 291524965 1490 .empty .empty)) (.node 291974070 5065 (.node 291543685 2000 .empty .empty) .empty)) (.node 292460470 4552 (.node 292442345 9553 (.node 292012405 3710 .empty .empty) .empty) (.node 293965561 8416 (.node 293962621 2507 .empty .empty) .empty))) (.node 300233501 3095 (.node 294883621 3708 (.node 294450061 409 (.node 294415591 2643 .empty .empty) .empty) (.node 297967126 7302 (.node 294903001 10397 .empty .empty) .empty)) (.node 309771966 5376 (.node 307717936 8500 (.node 302559251 3598 .empty .empty) .empty) (.node 316465011 257 (.node 312298496 2059 .empty .empty) .empty))))

private def branch281192490 : AnchorTree :=
  (.node 281192490 1326 branch269474360 branch293981341)

private def branch339883146 : AnchorTree :=
  (.node 339883146 2355 (.node 328165016 5810 (.node 317889811 10607 (.node 317814121 617 (.node 317381341 10409 .empty .empty) (.node 317887961 4642 .empty .empty)) (.node 318338111 1510 (.node 318282841 9226 .empty .empty) .empty)) (.node 329137816 9090 (.node 329064871 5253 (.node 328201266 5922 .empty .empty) .empty) (.node 330038116 2020 (.node 330002311 4698 .empty .empty) .empty))) (.node 341287971 8842 (.node 340837821 561 (.node 340784341 2106 (.node 339901271 2467 .empty .empty) .empty) (.node 341253061 1019 (.node 340856341 10489 .empty .empty) .empty)) (.node 343221997 5464 (.node 342324907 7602 (.node 342322747 10449 .empty .empty) .empty) (.node 343690717 2587 (.node 343224967 8820 .empty .empty) .empty))))

private def branch361614752 : AnchorTree :=
  (.node 361614752 5804 (.node 354922747 4128 (.node 351871907 323 (.node 348983502 10353 (.node 344450752 8328 .empty .empty) (.node 351309252 1902 .empty .empty)) (.node 353590657 10531 (.node 353574877 407 .empty .empty) .empty)) (.node 355446997 1017 (.node 355391467 6642 (.node 354996967 4696 .empty .empty) .empty) (.node 361174907 1468 (.node 358908532 4586 .empty .empty) .empty))) (.node 377497042 6506 (.node 370807122 2082 (.node 368737467 4629 (.node 363684407 6346 .empty .empty) .empty) (.node 377424247 2721 (.node 377028767 2547 .empty .empty) .empty)) (.node 388728772 8730 (.node 378847492 3730 (.node 378831217 10579 .empty .empty) .empty) (.node 389197047 3992 (.node 389143717 3225 .empty .empty) .empty))))

private def branch343692997 : AnchorTree :=
  (.node 343692997 1998 branch339883146 branch361614752)

private def branch316483136 : AnchorTree :=
  (.node 316483136 369 branch281192490 branch343692997)

private def branch404259253 : AnchorTree :=
  (.node 404259253 10487 (.node 400118628 1392 (.node 392520373 1488 (.node 391581373 10391 (.node 391134283 3956 .empty .empty) (.node 391584313 539 .empty .empty)) (.node 395467128 875 (.node 393200753 9921 .empty .empty) .empty)) (.node 403282123 7760 (.node 402384253 8688 (.node 400621908 5876 .empty .empty) .empty) (.node 404256373 2104 (.node 403356313 9224 .empty .empty) .empty))) (.node 414532063 10615 (.node 410487563 2501 (.node 409924908 1978 (.node 405392158 8968 .empty .empty) .empty) (.node 414138253 2585 (.node 412813313 6334 .empty .empty) .empty)) (.node 415956373 3223 (.node 414606283 6640 (.node 414532873 8604 .empty .empty) .empty) (.node 419612438 3688 (.node 415975033 10443 .empty .empty) .empty))))

private def branch442010129 : AnchorTree :=
  (.node 442010129 6178 (.node 439924189 10435 (.node 437538148 449 (.node 424703938 8477 (.node 422649908 3986 .empty .empty) (.node 429300123 3603 .empty .empty)) (.node 438456573 8438 (.node 438006423 7624 .empty .empty) .empty)) (.node 440392909 10505 (.node 439961659 6484 (.node 439960129 3 .empty .empty) .empty) (.node 440879719 4606 (.node 440411689 9068 .empty .empty) .empty))) (.node 451660969 10571 (.node 449431284 2421 (.node 446602254 4430 (.node 444276504 5131 .empty .empty) .empty) (.node 451229719 10423 (.node 451211629 2505 .empty .empty) .empty)) (.node 454142159 965 (.node 452615719 5251 (.node 452165689 615 .empty .empty) .empty) (.node 459237564 5956 (.node 456408534 1636 .empty .empty) .empty))))

private def branch420123378 : AnchorTree :=
  (.node 420123378 5797 branch404259253 branch442010129)

private def branch475567219 : AnchorTree :=
  (.node 475567219 10587 (.node 468925094 403 (.node 463415659 4126 (.node 462946939 10559 (.node 462911659 10447 .empty .empty) (.node 462947629 5462 .empty .empty)) (.node 466096064 3171 (.node 464315719 2719 .empty .empty) .empty)) (.node 474647629 10389 (.node 473517219 7378 (.node 471250844 7502 .empty .empty) .empty) (.node 475565689 8602 (.node 475115659 7758 .empty .empty) .empty))) (.node 1233417965 10538 (.node 485739094 4636 (.node 483212564 880 (.node 481142909 3979 .empty .empty) .empty) (.node 1233417155 10522 (.node 1233416495 6485 .empty .empty) .empty)) (.node 1233903935 7603 (.node 1233849935 10450 (.node 1233435215 3957 .empty .empty) .empty) (.node 1244685965 540 (.node 1244667245 9069 .empty .empty) .empty))))

private def branch1515606126 : AnchorTree :=
  (.node 1515606126 10396 (.node 1268087465 1489 (.node 1256405435 8821 (.node 1256367995 4607 (.node 1246037435 10550 .empty .empty) (.node 1256404745 10484 .empty .empty)) (.node 1256874155 2644 (.node 1256406245 10510 .empty .empty) .empty)) (.node 1514665746 2506 (.node 1268574905 3709 (.node 1268106185 1999 .empty .empty) .empty) (.node 1515153186 408 (.node 1514684466 8689 .empty .empty) .empty))) (.node 1538592936 10606 (.node 1523262376 3597 (.node 1520936626 3094 (.node 1518670251 7301 .empty .empty) .empty) (.node 1538517246 616 (.node 1538084466 10408 .empty .empty) .empty)) (.node 1550705436 4697 (.node 1549767996 5252 (.node 1538985966 9225 .empty .empty) .empty) (.node 1561559466 10488 (.node 1561487466 2105 .empty .empty) .empty))))

private def branch1245623405 : AnchorTree :=
  (.node 1245623405 8417 branch475567219 branch1515606126)

private def branch461563314 : AnchorTree :=
  (.node 461563314 3856 branch420123378 branch1245623405)

private def branch390097347 : AnchorTree :=
  (.node 390097347 2665 branch316483136 branch461563314)

private def branch257287435 : AnchorTree :=
  (.node 257287435 10451 branch84924938 branch390097347)

private def branch1826018657 : AnchorTree :=
  (.node 1826018657 1467 (.node 1816153002 1901 (.node 1808534467 2586 (.node 1807166497 10448 (.node 1777262532 10465 .empty .empty) (.node 1808065747 5463 .empty .empty)) (.node 1813827252 10352 (.node 1809294502 8327 .empty .empty) .empty)) (.node 1819766497 4127 (.node 1818434407 10530 (.node 1816715657 322 .empty .empty) .empty) (.node 1823752282 4585 (.node 1820235217 6641 .empty .empty) .empty))) (.node 2109103003 1391 (.node 2100565748 10390 (.node 1843674967 10578 (.node 1842267997 2720 .empty .empty) (.node 1853987467 3224 .empty .empty)) (.node 2104451503 874 (.node 2102185128 9920 .empty .empty) .empty)) (.node 2113243628 10486 (.node 2112266498 7759 (.node 2109606283 5875 .empty .empty) .empty) (.node 2118909283 1977 (.node 2114376533 8967 .empty .empty) .empty))))

private def branch2402556284 : AnchorTree :=
  (.node 2402556284 2420 (.node 2393049189 10434 (.node 2124959408 10442 (.node 2123516438 10614 (.node 2121797688 6333 .empty .empty) (.node 2123517248 8603 .empty .empty)) (.node 2187600873 10470 (.node 2128596813 3687 .empty .empty) .empty)) (.node 2395135129 6177 (.node 2393517909 10504 (.node 2393085129 2 .empty .empty) .empty) (.node 2399727254 4429 (.node 2397401504 5130 .empty .empty) .empty))) (.node 2414688314 3855 (.node 2407267159 964 (.node 2404785969 10570 (.node 2404354719 10422 .empty .empty) .empty) (.node 2412362564 5955 (.node 2409533534 1635 .empty .empty) .empty)) (.node 2419221064 3170 (.node 2416071939 10558 (.node 2416036659 10446 .empty .empty) .empty) (.node 2424375844 7501 (.node 2422050094 402 .empty .empty) .empty))))

private def branch2119471938 : AnchorTree :=
  (.node 2119471938 2500 branch1826018657 branch2402556284)

private def branch8519589121 : AnchorTree :=
  (.node 8519589121 909 (.node 7945389811 4530 (.node 7360389001 10439 (.node 7349589001 6012 (.node 2428692219 10586 .empty .empty) (.node 7360371751 10425 .empty .empty)) (.node 7372540501 3245 (.node 7361289751 2857 .empty .empty) .empty)) (.node 8226639091 8912 (.node 7957090561 1412 (.node 7947187501 10593 .empty .empty) .empty) (.node 8250040591 1922 (.node 8250037591 10501 .empty .empty) .empty))) (.node 9101481282 10464 (.node 8581974127 5353 (.node 8558572627 7860 (.node 8531289871 1580 .empty .empty) .empty) (.node 8839821907 45 (.node 8593224877 2126 .empty .empty) .empty)) (.node 9470703157 10595 (.node 9435622717 6278 (.node 9424371967 2425 .empty .empty) .empty) (.node 9470724967 3632 (.node 9470721967 10431 .empty .empty) .empty))))

private def branch11011192129 : AnchorTree :=
  (.node 11011192129 9326 (.node 10937500813 10597 (.node 9790957753 637 (.node 9751974247 3115 (.node 9728572747 3800 .empty .empty) (.node 9779257003 4264 .empty .empty)) (.node 10060506283 5504 (.node 9813459253 1039 .empty .empty) .empty)) (.node 10960957873 7322 (.node 10949257123 7446 (.node 10938006373 327 .empty .empty) .empty) (.node 10999491379 6778 (.node 10986348469 10599 .empty .empty) .empty))) (.node 36557539870 4635 (.node 32107010905 8499 (.node 11280740659 9957 (.node 11022442879 4718 .empty .empty) .empty) (.node 34980310215 3985 (.node 33684240560 2081 .empty .empty) .empty)) (.node 37877967126 10438 (.node 37877949876 10424 (.node 36862715501 3609 .empty .empty) .empty) (.node 38767615716 10500 (.node 38464765626 10592 .empty .empty) .empty))))

private def branch9717321997 : AnchorTree :=
  (.node 9717321997 5880 branch8519589121 branch11011192129)

private def branch2426642219 : AnchorTree :=
  (.node 2426642219 7377 branch2119471938 branch9717321997)

private def branch56572424159 : AnchorTree :=
  (.node 56572424159 5375 (.node 48649666497 3978 (.node 46091796907 10594 (.node 42597892246 879 (.node 41020662591 5796 .empty .empty) (.node 42903067877 1640 .empty .empty)) (.node 47353596842 3602 (.node 46091815717 10430 .empty .empty) .empty)) (.node 51816719563 6345 (.node 50532071783 2058 (.node 48954842128 886 .empty .empty) .empty) (.node 54995194504 6338 (.node 53662110188 10596 .empty .empty) .empty))) (.node 198669376621 10541 (.node 59814473469 10598 (.node 59445723469 8476 (.node 57868493814 5803 .empty .empty) .empty) (.node 182787617995 10585 (.node 160535135905 10605 .empty .empty) .empty)) (.node 214515565717 10415 (.node 212989689121 10557 (.node 198679764811 10577 .empty .empty) .empty) (.node 222154353997 10477 (.node 220995621907 10395 .empty .empty) .empty))))

private def branch961619217936 : AnchorTree :=
  (.node 961619217936 10576 (.node 273450195253 10403 (.node 252685469563 10513 (.node 244773982753 10549 (.node 244773925813 10565 .empty .empty) (.node 252660194623 10455 .empty .empty)) (.node 273450175123 1 (.node 259083907063 10529 .empty .empty) .empty)) (.node 770886698405 10604 (.node 297228535969 10613 (.node 274976053879 10521 .empty .empty) .empty) (.node 961608829746 10540 (.node 793139180495 10584 .empty .empty) .empty))) (.node 1312889217128 10548 (.node 1136522965657 10394 (.node 1130042909467 10414 (.node 975929142246 10556 .empty .empty) .empty) (.node 1312889160188 10564 (.node 1158482949877 10492 .empty .empty) .empty)) (.node 1327199141438 10528 (.node 1320800703938 10512 (.node 1320775428998 10454 .empty .empty) .empty) (.node 1341565429628 10402 (.node 1341565409498 0 .empty .empty) .empty))))

private def branch242955606127 : AnchorTree :=
  (.node 242955606127 10493 branch56572424159 branch961619217936)

private def branch4232067152120 : AnchorTree :=
  (.node 4232067152120 1717 (.node 4117040109090 3337 (.node 4025311537190 3394 (.node 4014614754845 7114 (.node 1517931660969 10612 .empty .empty) (.node 4022087849360 8196 .empty .empty)) (.node 4082605261810 8254 (.node 4045239789245 6104 .empty .empty) .empty)) (.node 4200904836420 2220 (.node 4193040991865 10158 (.node 4162220582465 10216 .empty .empty) .empty) (.node 4210510274245 10567 (.node 4209794399830 7954 .empty .empty) .empty))) (.node 4390027855785 1188 (.node 4351001695530 9784 (.node 4312659347870 4356 (.node 4270409499780 8012 .empty .empty) .empty) (.node 4382164011230 9726 (.node 4373274447820 9602 .empty .empty) .empty)) (.node 4500463585840 9418 (.node 4466028738560 4994 (.node 4420848265185 1131 .empty .empty) .empty) (.node 4557757310460 4936 (.node 4537829058405 6930 .empty .empty) .empty))))

private def branch5030174108841 : AnchorTree :=
  (.node 5030174108841 4379 (.node 4728319702936 6861 (.node 4606552221711 6918 (.node 4595855439366 8000 (.node 4568454092805 6872 .empty .empty) (.node 4599079127196 9772 .empty .empty)) (.node 4690954230371 9715 (.node 4656519383091 7943 .empty .empty) .empty)) (.node 4968044852476 6115 (.node 4948458506721 1165 (.node 4887550344246 1223 .empty .empty) .empty) (.node 4997693011751 7126 (.node 4968435602516 9625 .empty .empty) .empty))) (.node 5184520374626 8208 (.node 5132941369361 4789 (.node 5109789429496 4902 (.node 5040919734936 4847 .empty .empty) .empty) (.node 5154334934051 8265 (.node 5139388745021 4959 .empty .empty) .empty)) (.node 5298570542561 10124 (.node 5265112570376 3406 (.node 5191358500341 10069 .empty .empty) .empty) (.node 5326704545451 3348 (.node 5313174825316 2197 .empty .empty) .empty))))

private def branch4560980998290 : AnchorTree :=
  (.node 4560980998290 4812 branch4232067152120 branch5030174108841)

private def branch1495679178879 : AnchorTree :=
  (.node 1495679178879 10520 branch242955606127 branch4560980998290)

private def branch39736014811 : AnchorTree :=
  (.node 39736014811 4628 branch2426642219 branch1495679178879)

private def branch5643407452877 : AnchorTree :=
  (.node 5643407452877 10170 (.node 5489061187092 4925 (.node 5366609893292 4982 (.node 5362890621907 10509 (.node 5351272954222 8242 .empty .empty) (.node 5364802674357 1234 .empty .empty)) (.node 5455603214907 1177 (.node 5381849144872 8185 .empty .empty) .empty)) (.node 5542203192522 4835 (.node 5529699191242 6849 (.node 5498829938092 6907 .empty .empty) .empty) (.node 5604088230122 4778 (.node 5552509224827 10227 .empty .empty) .empty))) (.node 5945261858782 6127 (.node 5891582572047 3371 (.node 5840003566752 2232 (.node 5800684343997 3429 .empty .empty) .empty) (.node 5914392605632 7137 (.node 5901888604352 1728 .empty .empty) .empty)) (.node 6062242652002 7966 (.node 5988488581967 9692 (.node 5955030609782 9637 .empty .empty) .empty) (.node 6079289122517 9749 (.node 6077481903582 4390 .empty .empty) .empty))))

private def branch6413917688033 : AnchorTree :=
  (.node 6413917688033 4971 (.node 6259571422248 7989 (.node 6145521254313 3383 (.node 6117387251423 10204 (.node 6115580032488 3440 .empty .empty) (.node 6130916971558 4858 .empty .empty)) (.node 6252733296533 4801 (.node 6178979226498 10147 .empty .empty) .empty)) (.node 6311150427513 2243 (.node 6304703051853 4367 (.node 6289756862823 7931 .empty .empty) .empty) (.node 6403172061938 2186 (.node 6334302367378 9614 .empty .empty) .empty))) (.node 6715772093938 7149 (.node 6476046944398 6895 (.node 6475656194358 4913 (.node 6446398785123 6838 .empty .empty) .empty) (.node 6556541452628 9738 (.node 6495633290153 9795 .empty .empty) .empty)) (.node 6837539575163 6138 (.node 6787572413783 8277 (.node 6753137566503 1200 .empty .empty) .empty) (.node 6848236357508 8219 (.node 6845012669678 1142 .empty .empty) .empty))))

private def branch6092818842652 : AnchorTree :=
  (.node 6092818842652 8023 branch5643407452877 branch6413917688033)

private def branch7131432449004 : AnchorTree :=
  (.node 7131432449004 4948 (.node 6978063058314 9591 (.node 6886334486414 9648 (.node 6875637704069 7160 (.node 6874401853189 10537 .empty .empty) (.node 6883110798584 10080 .empty .empty)) (.node 6943628211034 2209 (.node 6906262738469 7103 .empty .empty) .empty)) (.node 7061927785644 1211 (.node 7054063941089 9703 (.node 7023243531689 9761 .empty .empty) .empty) (.node 7093090101344 1154 (.node 7070817349054 5005 .empty .empty) .empty))) (.node 7281871214409 3360 (.node 7234297397044 8288 (.node 7212024644754 4824 (.node 7173682297094 8231 .empty .empty) .empty) (.node 7251050805009 3417 (.node 7243186960454 9429 .empty .empty) .empty)) (.node 7398852007629 6884 (.node 7361486535064 7920 (.node 7327051687784 10193 .empty .empty) .empty) (.node 7422003947514 7977 (.node 7418780259684 10135 .empty .empty) .empty))))

private def branch65675340156072745 : AnchorTree :=
  (.node 65675340156072745 9262 (.node 62818888798573495 6678 (.node 37391979978189 10536 (.node 28251074215657 10508 (.node 19469299336745 10566 .empty .empty) (.node 37391967736659 10404 .empty .empty)) (.node 62713418698556215 3892 (.node 62709024111055495 6384 .empty .empty) .empty)) (.node 62937542661092935 7796 (.node 62933148073592215 4164 (.node 62827677973574935 7538 .empty .empty) .empty) (.node 65460005368537465 1001 (.node 65455610781036745 9004 .empty .empty) .empty))) (.node 68421926826053995 6624 (.node 65798388606092905 8640 (.node 65789599431091465 5712 (.node 65688523918574905 7414 .empty .empty) .empty) (.node 68320851313537435 5414 (.node 68312062138535995 9208 .empty .empty) .empty)) (.node 68654839963592155 2757 (.node 68650445376091435 5289 (.node 68435110588556155 3207 .empty .empty) .empty) (.node 71177302671036685 5235 (.node 71172908083535965 4498 .empty .empty) .empty))))

private def branch7429477042029 : AnchorTree :=
  (.node 7429477042029 6941 branch7131432449004 branch65675340156072745)

private def branch6874389611659 : AnchorTree :=
  (.node 6874389611659 10405 branch6092818842652 branch7429477042029)

private def branch77609269765840501 : AnchorTree :=
  (.node 77609269765840501 6400 (.node 71887577875840561 2741 (.node 71768924013321121 7398 (.node 71397032046072685 7742 (.node 71291561946055405 6246 .empty .empty) (.node 71401426633573405 8586 .empty .empty)) (.node 71878788700839121 3191 (.node 71773318600821841 8624 .empty .empty) .empty)) (.node 77262097353283621 5337 (.node 71997442563358561 8570 (.node 71993047975857841 6230 .empty .empty) .empty) (.node 77591691415837621 4450 (.node 77266491940784341 7710 .empty .empty) .empty))) (.node 80355856435821751 6694 (.node 80118548710782871 5680 (.node 77719134453358501 3908 (.node 77705950690856341 9160 .empty .empty) .empty) (.node 80338278085818871 5151 (.node 80127337885784311 4078 .empty .empty) .empty)) (.node 82979394655782841 9310 (.node 80575585810857751 7554 (.node 80566796635856311 9036 .empty .empty) .empty) (.node 83199124030818841 5446 (.node 82983789243283561 6592 .empty .empty) .empty))))

private def branch86765850593121967 : AnchorTree :=
  (.node 86765850593121967 6576 (.node 83909399235622717 5219 (.node 83579805173068717 7780 (.node 83322172480839001 7812 (.node 83313383305837561 10373 .empty .empty) (.node 83575410585567997 7522 .empty .empty)) (.node 83808323723106157 5273 (.node 83795139960603997 5398 .empty .empty) .empty)) (.node 86326391843049967 8554 (.node 86321997255549247 2841 (.node 83918188410624157 7726 .empty .empty) .empty) (.node 86669169668106127 9020 (.node 86651591318103247 4062 .empty .empty) .empty))) (.node 92487542483121907 6416 (.node 92048083733049907 4466 (.node 92034899970547747 4248 (.node 86779034355624127 1564 .empty .empty) .empty) (.node 92162343008068627 9278 (.node 92144764658065747 6198 .empty .empty) .empty)) (.node 94904535090549157 9176 (.node 94895745915547717 6762 (.node 92491937070622627 7430 .empty .empty) .empty) (.node 95018794365567877 5728 (.node 95005610603065717 9941 .empty .empty) .empty))))

private def branch83212307793321001 : AnchorTree :=
  (.node 83212307793321001 4180 branch77609269765840501 branch86765850593121967)

private def branch98695385615389003 : AnchorTree :=
  (.node 98695385615389003 5430 (.node 95834539670389033 4094 (.node 95601626532850873 985 (.node 95491761845332873 3876 (.node 95238523740603877 8656 .empty .empty) (.node 95500551020334313 4148 .empty .empty)) (.node 95830145082888313 4482 (.node 95614810295353033 5696 .empty .empty) .empty)) (.node 98458077890350123 7694 (.node 98247137690315563 6214 (.node 98238348515314123 5996 .empty .empty) .empty) (.node 98686596440387563 9294 (.node 98475656240353003 9144 .empty .empty) .empty))) (.node 101551836972888253 3784 (.node 101204664560331373 8538 (.node 101107983635315533 5203 (.node 101094799872813373 7844 .empty .empty) .empty) (.node 101547442385387533 6710 (.node 101222242910334253 6560 .empty .empty) .empty)) (.node 106926356450331313 8348 (.node 106820886350314033 9052 (.node 106816491762813313 6468 .empty .empty) .empty) (.node 107040615725350033 7570 (.node 106935145625332753 5305 .empty .empty) .empty))))

private def branch113015545720078969 : AnchorTree :=
  (.node 113015545720078969 7586 (.node 110159094362579719 8400 (.node 107531161555117909 9246 (.node 107416902280099189 6662 (.node 107412507692598469 6368 .empty .empty) (.node 107522372380116469 8988 .empty .empty)) (.node 107641026242635909 6608 (.node 107636631655135189 9192 .empty .empty) .empty)) (.node 110392007500117879 4514 (.node 110378823737615719 5321 (.node 110163488950080439 2627 .empty .empty) .empty) (.node 110501872187635879 8896 (.node 110493083012634439 5744 .empty .empty) .empty))) (.node 115876391665078939 3940 (.node 113138594170099129 4046 (.node 113125410407596969 2789 (.node 113024334895080409 8804 .empty .empty) .empty) (.node 113358323545135129 6262 (.node 113353928957634409 4196 .empty .empty) .empty)) (.node 115995045527598379 7678 (.node 115986256352596939 8672 (.node 115880786252579659 523 .empty .empty) .empty) (.node 116104910215116379 8522 (.node 116100515627615659 7828 .empty .empty) .empty))))

private def branch107045010312850753 : AnchorTree :=
  (.node 107045010312850753 2773 branch98695385615389003 branch113015545720078969)

private def branch95234129153103157 : AnchorTree :=
  (.node 95234129153103157 3924 branch83212307793321001 branch107045010312850753)

private def branch71282772771053965 : AnchorTree :=
  (.node 71282772771053965 4110 branch6874389611659 branch95234129153103157)

private def branch5328511764386 : AnchorTree :=
  (.node 5328511764386 10181 branch39736014811 branch71282772771053965)

private def branch1561956186 : AnchorTree :=
  (.node 1561956186 1018 branch257287435 branch5328511764386)

private def branch62461626 : AnchorTree :=
  (.node 62461626 4217 branch12124836 branch1561956186)

private def branch3504123 : AnchorTree :=
  (.node 3504123 1328 branch2459991 branch62461626)

private def branch662548 : AnchorTree :=
  (.node 662548 6020 branch105351 branch3504123)

def anchor (block : List Letter) : Nat :=
  branch662548.lookup (block.foldl (fun k x => 5 * k + x.val) 1)

end ZiminF35
