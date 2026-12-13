import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer032 :
    strictStarts anchor 512 16384 (chunk032.word ++ chunk033.word) = true := by decide +kernel

theorem range032 : coveredStarts anchor 512 16384 (witness.drop 16384) = true :=
  ofBuffer 32 (by decide) chunk032 chunk033 rfl buffer032

private theorem buffer033 :
    strictStarts anchor 512 16896 (chunk033.word ++ chunk034.word) = true := by decide +kernel

theorem range033 : coveredStarts anchor 512 16896 (witness.drop 16896) = true :=
  ofBuffer 33 (by decide) chunk033 chunk034 rfl buffer033

private theorem buffer034 :
    strictStarts anchor 512 17408 (chunk034.word ++ chunk035.word) = true := by decide +kernel

theorem range034 : coveredStarts anchor 512 17408 (witness.drop 17408) = true :=
  ofBuffer 34 (by decide) chunk034 chunk035 rfl buffer034

private theorem buffer035 :
    strictStarts anchor 512 17920 (chunk035.word ++ chunk036.word) = true := by decide +kernel

theorem range035 : coveredStarts anchor 512 17920 (witness.drop 17920) = true :=
  ofBuffer 35 (by decide) chunk035 chunk036 rfl buffer035

private theorem buffer036 :
    strictStarts anchor 512 18432 (chunk036.word ++ chunk037.word) = true := by decide +kernel

theorem range036 : coveredStarts anchor 512 18432 (witness.drop 18432) = true :=
  ofBuffer 36 (by decide) chunk036 chunk037 rfl buffer036

private theorem buffer037 :
    strictStarts anchor 512 18944 (chunk037.word ++ chunk038.word) = true := by decide +kernel

theorem range037 : coveredStarts anchor 512 18944 (witness.drop 18944) = true :=
  ofBuffer 37 (by decide) chunk037 chunk038 rfl buffer037

private theorem buffer038 :
    strictStarts anchor 512 19456 (chunk038.word ++ chunk039.word) = true := by decide +kernel

theorem range038 : coveredStarts anchor 512 19456 (witness.drop 19456) = true :=
  ofBuffer 38 (by decide) chunk038 chunk039 rfl buffer038

private theorem buffer039 :
    strictStarts anchor 512 19968 (chunk039.word ++ chunk040.word) = true := by decide +kernel

theorem range039 : coveredStarts anchor 512 19968 (witness.drop 19968) = true :=
  ofBuffer 39 (by decide) chunk039 chunk040 rfl buffer039

end ZiminF36.Lower
