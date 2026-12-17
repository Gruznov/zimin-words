import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer1200 : strictStarts anchor 512 614400 (chunk1200.word ++ chunk1201.word) = true := by
  decide +kernel

theorem range1200 : coveredStarts anchor 512 614400 (witness.drop 614400) = true :=
  ofBuffer 614400 chunk1200 chunk1201 at1200_1201 at1201_1202 size1200_1201 buffer1200

private theorem buffer1201 : strictStarts anchor 512 614912 (chunk1201.word ++ chunk1202.word) = true := by
  decide +kernel

theorem range1201 : coveredStarts anchor 512 614912 (witness.drop 614912) = true :=
  ofBuffer 614912 chunk1201 chunk1202 at1201_1202 at1202_1203 size1201_1202 buffer1201

private theorem buffer1202 : strictStarts anchor 512 615424 (chunk1202.word ++ chunk1203.word) = true := by
  decide +kernel

theorem range1202 : coveredStarts anchor 512 615424 (witness.drop 615424) = true :=
  ofBuffer 615424 chunk1202 chunk1203 at1202_1203 at1203_1204 size1202_1203 buffer1202

private theorem buffer1203 : strictStarts anchor 512 615936 (chunk1203.word ++ chunk1204.word) = true := by
  decide +kernel

theorem range1203 : coveredStarts anchor 512 615936 (witness.drop 615936) = true :=
  ofBuffer 615936 chunk1203 chunk1204 at1203_1204 at1204_1205 size1203_1204 buffer1203

private theorem buffer1204 : strictStarts anchor 512 616448 (chunk1204.word ++ chunk1205.word) = true := by
  decide +kernel

theorem range1204 : coveredStarts anchor 512 616448 (witness.drop 616448) = true :=
  ofBuffer 616448 chunk1204 chunk1205 at1204_1205 at1205_1206 size1204_1205 buffer1204

private theorem buffer1205 : strictStarts anchor 512 616960 (chunk1205.word ++ chunk1206.word) = true := by
  decide +kernel

theorem range1205 : coveredStarts anchor 512 616960 (witness.drop 616960) = true :=
  ofBuffer 616960 chunk1205 chunk1206 at1205_1206 at1206_1207 size1205_1206 buffer1205

private theorem buffer1206 : strictStarts anchor 512 617472 (chunk1206.word ++ chunk1207.word) = true := by
  decide +kernel

theorem range1206 : coveredStarts anchor 512 617472 (witness.drop 617472) = true :=
  ofBuffer 617472 chunk1206 chunk1207 at1206_1207 at1207_1208 size1206_1207 buffer1206

private theorem buffer1207 : strictStarts anchor 512 617984 (chunk1207.word ++ chunk1208.word) = true := by
  decide +kernel

theorem range1207 : coveredStarts anchor 512 617984 (witness.drop 617984) = true :=
  ofBuffer 617984 chunk1207 chunk1208 at1207_1208 at1208_1209 size1207_1208 buffer1207

private theorem buffer1208 : strictStarts anchor 512 618496 (chunk1208.word ++ chunk1209.word) = true := by
  decide +kernel

theorem range1208 : coveredStarts anchor 512 618496 (witness.drop 618496) = true :=
  ofBuffer 618496 chunk1208 chunk1209 at1208_1209 at1209_1210 size1208_1209 buffer1208

private theorem buffer1209 : strictStarts anchor 512 619008 (chunk1209.word ++ chunk1210.word) = true := by
  decide +kernel

theorem range1209 : coveredStarts anchor 512 619008 (witness.drop 619008) = true :=
  ofBuffer 619008 chunk1209 chunk1210 at1209_1210 at1210_1211 size1209_1210 buffer1209

private theorem buffer1210 : strictStarts anchor 512 619520 (chunk1210.word ++ chunk1211.word) = true := by
  decide +kernel

theorem range1210 : coveredStarts anchor 512 619520 (witness.drop 619520) = true :=
  ofBuffer 619520 chunk1210 chunk1211 at1210_1211 at1211_1212 size1210_1211 buffer1210

private theorem buffer1211 : strictStarts anchor 512 620032 (chunk1211.word ++ chunk1212.word) = true := by
  decide +kernel

theorem range1211 : coveredStarts anchor 512 620032 (witness.drop 620032) = true :=
  ofBuffer 620032 chunk1211 chunk1212 at1211_1212 at1212_1213 size1211_1212 buffer1211

private theorem buffer1212 : strictStarts anchor 512 620544 (chunk1212.word ++ chunk1213.word) = true := by
  decide +kernel

theorem range1212 : coveredStarts anchor 512 620544 (witness.drop 620544) = true :=
  ofBuffer 620544 chunk1212 chunk1213 at1212_1213 at1213_1214 size1212_1213 buffer1212

private theorem buffer1213 : strictStarts anchor 512 621056 (chunk1213.word ++ chunk1214.word) = true := by
  decide +kernel

theorem range1213 : coveredStarts anchor 512 621056 (witness.drop 621056) = true :=
  ofBuffer 621056 chunk1213 chunk1214 at1213_1214 at1214_1215 size1213_1214 buffer1213

private theorem buffer1214 : strictStarts anchor 512 621568 (chunk1214.word ++ chunk1215.word) = true := by
  decide +kernel

theorem range1214 : coveredStarts anchor 512 621568 (witness.drop 621568) = true :=
  ofBuffer 621568 chunk1214 chunk1215 at1214_1215 at1215_1216 size1214_1215 buffer1214

private theorem buffer1215 : strictStarts anchor 512 622080 (chunk1215.word ++ chunk1216.word) = true := by
  decide +kernel

theorem range1215 : coveredStarts anchor 512 622080 (witness.drop 622080) = true :=
  ofBuffer 622080 chunk1215 chunk1216 at1215_1216 at1216_1217 size1215_1216 buffer1215

end ZiminF37.Lower
