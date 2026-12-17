import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer2880 : strictStarts anchor 512 1474560 (chunk2880.word ++ chunk2881.word) = true := by
  decide +kernel

theorem range2880 : coveredStarts anchor 512 1474560 (witness.drop 1474560) = true :=
  ofBuffer 1474560 chunk2880 chunk2881 at2880_2881 at2881_2882 size2880_2881 buffer2880

private theorem buffer2881 : strictStarts anchor 512 1475072 (chunk2881.word ++ chunk2882.word) = true := by
  decide +kernel

theorem range2881 : coveredStarts anchor 512 1475072 (witness.drop 1475072) = true :=
  ofBuffer 1475072 chunk2881 chunk2882 at2881_2882 at2882_2883 size2881_2882 buffer2881

private theorem buffer2882 : strictStarts anchor 512 1475584 (chunk2882.word ++ chunk2883.word) = true := by
  decide +kernel

theorem range2882 : coveredStarts anchor 512 1475584 (witness.drop 1475584) = true :=
  ofBuffer 1475584 chunk2882 chunk2883 at2882_2883 at2883_2884 size2882_2883 buffer2882

private theorem buffer2883 : strictStarts anchor 512 1476096 (chunk2883.word ++ chunk2884.word) = true := by
  decide +kernel

theorem range2883 : coveredStarts anchor 512 1476096 (witness.drop 1476096) = true :=
  ofBuffer 1476096 chunk2883 chunk2884 at2883_2884 at2884_2885 size2883_2884 buffer2883

private theorem buffer2884 : strictStarts anchor 512 1476608 (chunk2884.word ++ chunk2885.word) = true := by
  decide +kernel

theorem range2884 : coveredStarts anchor 512 1476608 (witness.drop 1476608) = true :=
  ofBuffer 1476608 chunk2884 chunk2885 at2884_2885 at2885_2886 size2884_2885 buffer2884

private theorem buffer2885 : strictStarts anchor 512 1477120 (chunk2885.word ++ chunk2886.word) = true := by
  decide +kernel

theorem range2885 : coveredStarts anchor 512 1477120 (witness.drop 1477120) = true :=
  ofBuffer 1477120 chunk2885 chunk2886 at2885_2886 at2886_2887 size2885_2886 buffer2885

private theorem buffer2886 : strictStarts anchor 512 1477632 (chunk2886.word ++ chunk2887.word) = true := by
  decide +kernel

theorem range2886 : coveredStarts anchor 512 1477632 (witness.drop 1477632) = true :=
  ofBuffer 1477632 chunk2886 chunk2887 at2886_2887 at2887_2888 size2886_2887 buffer2886

private theorem buffer2887 : strictStarts anchor 512 1478144 (chunk2887.word ++ chunk2888.word) = true := by
  decide +kernel

theorem range2887 : coveredStarts anchor 512 1478144 (witness.drop 1478144) = true :=
  ofBuffer 1478144 chunk2887 chunk2888 at2887_2888 at2888_2889 size2887_2888 buffer2887

private theorem buffer2888 : strictStarts anchor 512 1478656 (chunk2888.word ++ chunk2889.word) = true := by
  decide +kernel

theorem range2888 : coveredStarts anchor 512 1478656 (witness.drop 1478656) = true :=
  ofBuffer 1478656 chunk2888 chunk2889 at2888_2889 at2889_2890 size2888_2889 buffer2888

private theorem buffer2889 : strictStarts anchor 512 1479168 (chunk2889.word ++ chunk2890.word) = true := by
  decide +kernel

theorem range2889 : coveredStarts anchor 512 1479168 (witness.drop 1479168) = true :=
  ofBuffer 1479168 chunk2889 chunk2890 at2889_2890 at2890_2891 size2889_2890 buffer2889

private theorem buffer2890 : strictStarts anchor 512 1479680 (chunk2890.word ++ chunk2891.word) = true := by
  decide +kernel

theorem range2890 : coveredStarts anchor 512 1479680 (witness.drop 1479680) = true :=
  ofBuffer 1479680 chunk2890 chunk2891 at2890_2891 at2891_2892 size2890_2891 buffer2890

private theorem buffer2891 : strictStarts anchor 512 1480192 (chunk2891.word ++ chunk2892.word) = true := by
  decide +kernel

theorem range2891 : coveredStarts anchor 512 1480192 (witness.drop 1480192) = true :=
  ofBuffer 1480192 chunk2891 chunk2892 at2891_2892 at2892_2893 size2891_2892 buffer2891

private theorem buffer2892 : strictStarts anchor 512 1480704 (chunk2892.word ++ chunk2893.word) = true := by
  decide +kernel

theorem range2892 : coveredStarts anchor 512 1480704 (witness.drop 1480704) = true :=
  ofBuffer 1480704 chunk2892 chunk2893 at2892_2893 at2893_2894 size2892_2893 buffer2892

private theorem buffer2893 : strictStarts anchor 512 1481216 (chunk2893.word ++ chunk2894.word) = true := by
  decide +kernel

theorem range2893 : coveredStarts anchor 512 1481216 (witness.drop 1481216) = true :=
  ofBuffer 1481216 chunk2893 chunk2894 at2893_2894 at2894_2895 size2893_2894 buffer2893

private theorem buffer2894 : strictStarts anchor 512 1481728 (chunk2894.word ++ chunk2895.word) = true := by
  decide +kernel

theorem range2894 : coveredStarts anchor 512 1481728 (witness.drop 1481728) = true :=
  ofBuffer 1481728 chunk2894 chunk2895 at2894_2895 at2895_2896 size2894_2895 buffer2894

private theorem buffer2895 : strictStarts anchor 512 1482240 (chunk2895.word ++ chunk2896.word) = true := by
  decide +kernel

theorem range2895 : coveredStarts anchor 512 1482240 (witness.drop 1482240) = true :=
  ofBuffer 1482240 chunk2895 chunk2896 at2895_2896 at2896_2897 size2895_2896 buffer2895

end ZiminF37.Lower
