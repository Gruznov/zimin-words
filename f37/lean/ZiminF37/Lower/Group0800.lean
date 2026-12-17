import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer0800 : strictStarts anchor 512 409600 (chunk0800.word ++ chunk0801.word) = true := by
  decide +kernel

theorem range0800 : coveredStarts anchor 512 409600 (witness.drop 409600) = true :=
  ofBuffer 409600 chunk0800 chunk0801 at0800_0801 at0801_0802 size0800_0801 buffer0800

private theorem buffer0801 : strictStarts anchor 512 410112 (chunk0801.word ++ chunk0802.word) = true := by
  decide +kernel

theorem range0801 : coveredStarts anchor 512 410112 (witness.drop 410112) = true :=
  ofBuffer 410112 chunk0801 chunk0802 at0801_0802 at0802_0803 size0801_0802 buffer0801

private theorem buffer0802 : strictStarts anchor 512 410624 (chunk0802.word ++ chunk0803.word) = true := by
  decide +kernel

theorem range0802 : coveredStarts anchor 512 410624 (witness.drop 410624) = true :=
  ofBuffer 410624 chunk0802 chunk0803 at0802_0803 at0803_0804 size0802_0803 buffer0802

private theorem buffer0803 : strictStarts anchor 512 411136 (chunk0803.word ++ chunk0804.word) = true := by
  decide +kernel

theorem range0803 : coveredStarts anchor 512 411136 (witness.drop 411136) = true :=
  ofBuffer 411136 chunk0803 chunk0804 at0803_0804 at0804_0805 size0803_0804 buffer0803

private theorem buffer0804 : strictStarts anchor 512 411648 (chunk0804.word ++ chunk0805.word) = true := by
  decide +kernel

theorem range0804 : coveredStarts anchor 512 411648 (witness.drop 411648) = true :=
  ofBuffer 411648 chunk0804 chunk0805 at0804_0805 at0805_0806 size0804_0805 buffer0804

private theorem buffer0805 : strictStarts anchor 512 412160 (chunk0805.word ++ chunk0806.word) = true := by
  decide +kernel

theorem range0805 : coveredStarts anchor 512 412160 (witness.drop 412160) = true :=
  ofBuffer 412160 chunk0805 chunk0806 at0805_0806 at0806_0807 size0805_0806 buffer0805

private theorem buffer0806 : strictStarts anchor 512 412672 (chunk0806.word ++ chunk0807.word) = true := by
  decide +kernel

theorem range0806 : coveredStarts anchor 512 412672 (witness.drop 412672) = true :=
  ofBuffer 412672 chunk0806 chunk0807 at0806_0807 at0807_0808 size0806_0807 buffer0806

private theorem buffer0807 : strictStarts anchor 512 413184 (chunk0807.word ++ chunk0808.word) = true := by
  decide +kernel

theorem range0807 : coveredStarts anchor 512 413184 (witness.drop 413184) = true :=
  ofBuffer 413184 chunk0807 chunk0808 at0807_0808 at0808_0809 size0807_0808 buffer0807

private theorem buffer0808 : strictStarts anchor 512 413696 (chunk0808.word ++ chunk0809.word) = true := by
  decide +kernel

theorem range0808 : coveredStarts anchor 512 413696 (witness.drop 413696) = true :=
  ofBuffer 413696 chunk0808 chunk0809 at0808_0809 at0809_0810 size0808_0809 buffer0808

private theorem buffer0809 : strictStarts anchor 512 414208 (chunk0809.word ++ chunk0810.word) = true := by
  decide +kernel

theorem range0809 : coveredStarts anchor 512 414208 (witness.drop 414208) = true :=
  ofBuffer 414208 chunk0809 chunk0810 at0809_0810 at0810_0811 size0809_0810 buffer0809

private theorem buffer0810 : strictStarts anchor 512 414720 (chunk0810.word ++ chunk0811.word) = true := by
  decide +kernel

theorem range0810 : coveredStarts anchor 512 414720 (witness.drop 414720) = true :=
  ofBuffer 414720 chunk0810 chunk0811 at0810_0811 at0811_0812 size0810_0811 buffer0810

private theorem buffer0811 : strictStarts anchor 512 415232 (chunk0811.word ++ chunk0812.word) = true := by
  decide +kernel

theorem range0811 : coveredStarts anchor 512 415232 (witness.drop 415232) = true :=
  ofBuffer 415232 chunk0811 chunk0812 at0811_0812 at0812_0813 size0811_0812 buffer0811

private theorem buffer0812 : strictStarts anchor 512 415744 (chunk0812.word ++ chunk0813.word) = true := by
  decide +kernel

theorem range0812 : coveredStarts anchor 512 415744 (witness.drop 415744) = true :=
  ofBuffer 415744 chunk0812 chunk0813 at0812_0813 at0813_0814 size0812_0813 buffer0812

private theorem buffer0813 : strictStarts anchor 512 416256 (chunk0813.word ++ chunk0814.word) = true := by
  decide +kernel

theorem range0813 : coveredStarts anchor 512 416256 (witness.drop 416256) = true :=
  ofBuffer 416256 chunk0813 chunk0814 at0813_0814 at0814_0815 size0813_0814 buffer0813

private theorem buffer0814 : strictStarts anchor 512 416768 (chunk0814.word ++ chunk0815.word) = true := by
  decide +kernel

theorem range0814 : coveredStarts anchor 512 416768 (witness.drop 416768) = true :=
  ofBuffer 416768 chunk0814 chunk0815 at0814_0815 at0815_0816 size0814_0815 buffer0814

private theorem buffer0815 : strictStarts anchor 512 417280 (chunk0815.word ++ chunk0816.word) = true := by
  decide +kernel

theorem range0815 : coveredStarts anchor 512 417280 (witness.drop 417280) = true :=
  ofBuffer 417280 chunk0815 chunk0816 at0815_0816 at0816_0817 size0815_0816 buffer0815

end ZiminF37.Lower
