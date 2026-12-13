import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer016 :
    strictStarts anchor 512 8192 (chunk016.word ++ chunk017.word) = true := by decide +kernel

theorem range016 : coveredStarts anchor 512 8192 (witness.drop 8192) = true :=
  ofBuffer 16 (by decide) chunk016 chunk017 rfl buffer016

private theorem buffer017 :
    strictStarts anchor 512 8704 (chunk017.word ++ chunk018.word) = true := by decide +kernel

theorem range017 : coveredStarts anchor 512 8704 (witness.drop 8704) = true :=
  ofBuffer 17 (by decide) chunk017 chunk018 rfl buffer017

private theorem buffer018 :
    strictStarts anchor 512 9216 (chunk018.word ++ chunk019.word) = true := by decide +kernel

theorem range018 : coveredStarts anchor 512 9216 (witness.drop 9216) = true :=
  ofBuffer 18 (by decide) chunk018 chunk019 rfl buffer018

private theorem buffer019 :
    strictStarts anchor 512 9728 (chunk019.word ++ chunk020.word) = true := by decide +kernel

theorem range019 : coveredStarts anchor 512 9728 (witness.drop 9728) = true :=
  ofBuffer 19 (by decide) chunk019 chunk020 rfl buffer019

private theorem buffer020 :
    strictStarts anchor 512 10240 (chunk020.word ++ chunk021.word) = true := by decide +kernel

theorem range020 : coveredStarts anchor 512 10240 (witness.drop 10240) = true :=
  ofBuffer 20 (by decide) chunk020 chunk021 rfl buffer020

private theorem buffer021 :
    strictStarts anchor 512 10752 (chunk021.word ++ chunk022.word) = true := by decide +kernel

theorem range021 : coveredStarts anchor 512 10752 (witness.drop 10752) = true :=
  ofBuffer 21 (by decide) chunk021 chunk022 rfl buffer021

private theorem buffer022 :
    strictStarts anchor 512 11264 (chunk022.word ++ chunk023.word) = true := by decide +kernel

theorem range022 : coveredStarts anchor 512 11264 (witness.drop 11264) = true :=
  ofBuffer 22 (by decide) chunk022 chunk023 rfl buffer022

private theorem buffer023 :
    strictStarts anchor 512 11776 (chunk023.word ++ chunk024.word) = true := by decide +kernel

theorem range023 : coveredStarts anchor 512 11776 (witness.drop 11776) = true :=
  ofBuffer 23 (by decide) chunk023 chunk024 rfl buffer023

end ZiminF36.Lower
