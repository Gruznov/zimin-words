import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer056 :
    strictStarts anchor 512 28672 (chunk056.word ++ chunk057.word) = true := by decide +kernel

theorem range056 : coveredStarts anchor 512 28672 (witness.drop 28672) = true :=
  ofBuffer 56 (by decide) chunk056 chunk057 rfl buffer056

private theorem buffer057 :
    strictStarts anchor 512 29184 (chunk057.word ++ chunk058.word) = true := by decide +kernel

theorem range057 : coveredStarts anchor 512 29184 (witness.drop 29184) = true :=
  ofBuffer 57 (by decide) chunk057 chunk058 rfl buffer057

private theorem buffer058 :
    strictStarts anchor 512 29696 (chunk058.word ++ chunk059.word) = true := by decide +kernel

theorem range058 : coveredStarts anchor 512 29696 (witness.drop 29696) = true :=
  ofBuffer 58 (by decide) chunk058 chunk059 rfl buffer058

private theorem buffer059 :
    strictStarts anchor 512 30208 (chunk059.word ++ chunk060.word) = true := by decide +kernel

theorem range059 : coveredStarts anchor 512 30208 (witness.drop 30208) = true :=
  ofBuffer 59 (by decide) chunk059 chunk060 rfl buffer059

private theorem buffer060 :
    strictStarts anchor 512 30720 (chunk060.word ++ chunk061.word) = true := by decide +kernel

theorem range060 : coveredStarts anchor 512 30720 (witness.drop 30720) = true :=
  ofBuffer 60 (by decide) chunk060 chunk061 rfl buffer060

private theorem buffer061 :
    strictStarts anchor 512 31232 (chunk061.word ++ chunk062.word) = true := by decide +kernel

theorem range061 : coveredStarts anchor 512 31232 (witness.drop 31232) = true :=
  ofBuffer 61 (by decide) chunk061 chunk062 rfl buffer061

private theorem buffer062 :
    strictStarts anchor 512 31744 (chunk062.word ++ chunk063.word) = true := by decide +kernel

theorem range062 : coveredStarts anchor 512 31744 (witness.drop 31744) = true :=
  ofBuffer 62 (by decide) chunk062 chunk063 rfl buffer062

private theorem buffer063 :
    strictStarts anchor 512 32256 (chunk063.word ++ chunk064.word) = true := by decide +kernel

theorem range063 : coveredStarts anchor 512 32256 (witness.drop 32256) = true :=
  ofBuffer 63 (by decide) chunk063 chunk064 rfl buffer063

end ZiminF36.Lower
