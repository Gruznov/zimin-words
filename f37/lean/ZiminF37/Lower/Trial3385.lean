import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer3385 : strictStarts anchor 512 1733120 (chunk3385.word ++ chunk3386.word) = true := by
  decide +kernel

theorem range3385 : coveredStarts anchor 512 1733120 (witness.drop 1733120) = true :=
  ofBuffer 1733120 chunk3385 chunk3386 at3385_3386 at3386_3387 size3385_3386 buffer3385

private theorem buffer3386 : strictStarts anchor 512 1733632 (chunk3386.word ++ chunk3387.word) = true := by
  decide +kernel

theorem range3386 : coveredStarts anchor 512 1733632 (witness.drop 1733632) = true :=
  ofBuffer 1733632 chunk3386 chunk3387 at3386_3387 at3387_3388 size3386_3387 buffer3386

private theorem buffer3387 : strictStarts anchor 512 1734144 (chunk3387.word ++ chunk3388.word) = true := by
  decide +kernel

theorem range3387 : coveredStarts anchor 512 1734144 (witness.drop 1734144) = true :=
  ofBuffer 1734144 chunk3387 chunk3388 at3387_3388 at3388_3389 size3387_3388 buffer3387

private theorem buffer3388 : strictStarts anchor 512 1734656 (chunk3388.word ++ chunk3389.word) = true := by
  decide +kernel

theorem range3388 : coveredStarts anchor 512 1734656 (witness.drop 1734656) = true :=
  ofBuffer 1734656 chunk3388 chunk3389 at3388_3389 at3389_3390 size3388_3389 buffer3388

end ZiminF37.Lower
