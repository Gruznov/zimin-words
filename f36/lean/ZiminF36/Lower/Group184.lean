import ZiminF36.Lower.Sequence

namespace ZiminF36.Lower

set_option maxRecDepth 8192

private theorem buffer184 :
    strictStarts anchor 512 94208 (chunk184.word ++ chunk185.word) = true := by decide +kernel

theorem range184 : coveredStarts anchor 512 94208 (witness.drop 94208) = true :=
  ofBuffer 184 (by decide) chunk184 chunk185 rfl buffer184

private theorem buffer185 :
    strictStarts anchor 512 94720 (chunk185.word ++ chunk186.word) = true := by decide +kernel

theorem range185 : coveredStarts anchor 512 94720 (witness.drop 94720) = true :=
  ofBuffer 185 (by decide) chunk185 chunk186 rfl buffer185

private theorem buffer186 :
    strictStarts anchor 512 95232 (chunk186.word ++ chunk187.word) = true := by decide +kernel

theorem range186 : coveredStarts anchor 512 95232 (witness.drop 95232) = true :=
  ofBuffer 186 (by decide) chunk186 chunk187 rfl buffer186

private theorem buffer187 :
    strictStarts anchor 512 95744 (chunk187.word ++ chunk188.word) = true := by decide +kernel

theorem range187 : coveredStarts anchor 512 95744 (witness.drop 95744) = true :=
  ofBuffer 187 (by decide) chunk187 chunk188 rfl buffer187

private theorem buffer188 :
    strictStarts anchor 512 96256 (chunk188.word ++ chunk189.word) = true := by decide +kernel

theorem range188 : coveredStarts anchor 512 96256 (witness.drop 96256) = true :=
  ofBuffer 188 (by decide) chunk188 chunk189 rfl buffer188

private theorem buffer189 :
    strictStarts anchor 512 96768 (chunk189.word ++ chunk190.word) = true := by decide +kernel

theorem range189 : coveredStarts anchor 512 96768 (witness.drop 96768) = true :=
  ofBuffer 189 (by decide) chunk189 chunk190 rfl buffer189

private theorem buffer190 :
    strictStarts anchor 512 97280 (chunk190.word ++ chunk191.word) = true := by decide +kernel

theorem range190 : coveredStarts anchor 512 97280 (witness.drop 97280) = true :=
  ofBuffer 190 (by decide) chunk190 chunk191 rfl buffer190

private theorem buffer191 :
    strictStarts anchor 512 97792 (chunk191.word ++ chunk192.word) = true := by decide +kernel

theorem range191 : coveredStarts anchor 512 97792 (witness.drop 97792) = true :=
  ofBuffer 191 (by decide) chunk191 chunk192 rfl buffer191

end ZiminF36.Lower
