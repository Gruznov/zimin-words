import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer1008 : strictStarts anchor 512 516096 (chunk1008.word ++ chunk1009.word) = true := by
  decide +kernel

theorem range1008 : coveredStarts anchor 512 516096 (witness.drop 516096) = true :=
  ofBuffer 516096 chunk1008 chunk1009 at1008_1009 at1009_1010 size1008_1009 buffer1008

private theorem buffer1009 : strictStarts anchor 512 516608 (chunk1009.word ++ chunk1010.word) = true := by
  decide +kernel

theorem range1009 : coveredStarts anchor 512 516608 (witness.drop 516608) = true :=
  ofBuffer 516608 chunk1009 chunk1010 at1009_1010 at1010_1011 size1009_1010 buffer1009

private theorem buffer1010 : strictStarts anchor 512 517120 (chunk1010.word ++ chunk1011.word) = true := by
  decide +kernel

theorem range1010 : coveredStarts anchor 512 517120 (witness.drop 517120) = true :=
  ofBuffer 517120 chunk1010 chunk1011 at1010_1011 at1011_1012 size1010_1011 buffer1010

private theorem buffer1011 : strictStarts anchor 512 517632 (chunk1011.word ++ chunk1012.word) = true := by
  decide +kernel

theorem range1011 : coveredStarts anchor 512 517632 (witness.drop 517632) = true :=
  ofBuffer 517632 chunk1011 chunk1012 at1011_1012 at1012_1013 size1011_1012 buffer1011

private theorem buffer1012 : strictStarts anchor 512 518144 (chunk1012.word ++ chunk1013.word) = true := by
  decide +kernel

theorem range1012 : coveredStarts anchor 512 518144 (witness.drop 518144) = true :=
  ofBuffer 518144 chunk1012 chunk1013 at1012_1013 at1013_1014 size1012_1013 buffer1012

private theorem buffer1013 : strictStarts anchor 512 518656 (chunk1013.word ++ chunk1014.word) = true := by
  decide +kernel

theorem range1013 : coveredStarts anchor 512 518656 (witness.drop 518656) = true :=
  ofBuffer 518656 chunk1013 chunk1014 at1013_1014 at1014_1015 size1013_1014 buffer1013

private theorem buffer1014 : strictStarts anchor 512 519168 (chunk1014.word ++ chunk1015.word) = true := by
  decide +kernel

theorem range1014 : coveredStarts anchor 512 519168 (witness.drop 519168) = true :=
  ofBuffer 519168 chunk1014 chunk1015 at1014_1015 at1015_1016 size1014_1015 buffer1014

private theorem buffer1015 : strictStarts anchor 512 519680 (chunk1015.word ++ chunk1016.word) = true := by
  decide +kernel

theorem range1015 : coveredStarts anchor 512 519680 (witness.drop 519680) = true :=
  ofBuffer 519680 chunk1015 chunk1016 at1015_1016 at1016_1017 size1015_1016 buffer1015

private theorem buffer1016 : strictStarts anchor 512 520192 (chunk1016.word ++ chunk1017.word) = true := by
  decide +kernel

theorem range1016 : coveredStarts anchor 512 520192 (witness.drop 520192) = true :=
  ofBuffer 520192 chunk1016 chunk1017 at1016_1017 at1017_1018 size1016_1017 buffer1016

private theorem buffer1017 : strictStarts anchor 512 520704 (chunk1017.word ++ chunk1018.word) = true := by
  decide +kernel

theorem range1017 : coveredStarts anchor 512 520704 (witness.drop 520704) = true :=
  ofBuffer 520704 chunk1017 chunk1018 at1017_1018 at1018_1019 size1017_1018 buffer1017

private theorem buffer1018 : strictStarts anchor 512 521216 (chunk1018.word ++ chunk1019.word) = true := by
  decide +kernel

theorem range1018 : coveredStarts anchor 512 521216 (witness.drop 521216) = true :=
  ofBuffer 521216 chunk1018 chunk1019 at1018_1019 at1019_1020 size1018_1019 buffer1018

private theorem buffer1019 : strictStarts anchor 512 521728 (chunk1019.word ++ chunk1020.word) = true := by
  decide +kernel

theorem range1019 : coveredStarts anchor 512 521728 (witness.drop 521728) = true :=
  ofBuffer 521728 chunk1019 chunk1020 at1019_1020 at1020_1021 size1019_1020 buffer1019

private theorem buffer1020 : strictStarts anchor 512 522240 (chunk1020.word ++ chunk1021.word) = true := by
  decide +kernel

theorem range1020 : coveredStarts anchor 512 522240 (witness.drop 522240) = true :=
  ofBuffer 522240 chunk1020 chunk1021 at1020_1021 at1021_1022 size1020_1021 buffer1020

private theorem buffer1021 : strictStarts anchor 512 522752 (chunk1021.word ++ chunk1022.word) = true := by
  decide +kernel

theorem range1021 : coveredStarts anchor 512 522752 (witness.drop 522752) = true :=
  ofBuffer 522752 chunk1021 chunk1022 at1021_1022 at1022_1023 size1021_1022 buffer1021

private theorem buffer1022 : strictStarts anchor 512 523264 (chunk1022.word ++ chunk1023.word) = true := by
  decide +kernel

theorem range1022 : coveredStarts anchor 512 523264 (witness.drop 523264) = true :=
  ofBuffer 523264 chunk1022 chunk1023 at1022_1023 at1023_1024 size1022_1023 buffer1022

private theorem buffer1023 : strictStarts anchor 512 523776 (chunk1023.word ++ chunk1024.word) = true := by
  decide +kernel

theorem range1023 : coveredStarts anchor 512 523776 (witness.drop 523776) = true :=
  ofBuffer 523776 chunk1023 chunk1024 at1023_1024 at1024_1025 size1023_1024 buffer1023

end ZiminF37.Lower
