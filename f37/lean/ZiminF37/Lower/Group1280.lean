import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer1280 : strictStarts anchor 512 655360 (chunk1280.word ++ chunk1281.word) = true := by
  decide +kernel

theorem range1280 : coveredStarts anchor 512 655360 (witness.drop 655360) = true :=
  ofBuffer 655360 chunk1280 chunk1281 at1280_1281 at1281_1282 size1280_1281 buffer1280

private theorem buffer1281 : strictStarts anchor 512 655872 (chunk1281.word ++ chunk1282.word) = true := by
  decide +kernel

theorem range1281 : coveredStarts anchor 512 655872 (witness.drop 655872) = true :=
  ofBuffer 655872 chunk1281 chunk1282 at1281_1282 at1282_1283 size1281_1282 buffer1281

private theorem buffer1282 : strictStarts anchor 512 656384 (chunk1282.word ++ chunk1283.word) = true := by
  decide +kernel

theorem range1282 : coveredStarts anchor 512 656384 (witness.drop 656384) = true :=
  ofBuffer 656384 chunk1282 chunk1283 at1282_1283 at1283_1284 size1282_1283 buffer1282

private theorem buffer1283 : strictStarts anchor 512 656896 (chunk1283.word ++ chunk1284.word) = true := by
  decide +kernel

theorem range1283 : coveredStarts anchor 512 656896 (witness.drop 656896) = true :=
  ofBuffer 656896 chunk1283 chunk1284 at1283_1284 at1284_1285 size1283_1284 buffer1283

private theorem buffer1284 : strictStarts anchor 512 657408 (chunk1284.word ++ chunk1285.word) = true := by
  decide +kernel

theorem range1284 : coveredStarts anchor 512 657408 (witness.drop 657408) = true :=
  ofBuffer 657408 chunk1284 chunk1285 at1284_1285 at1285_1286 size1284_1285 buffer1284

private theorem buffer1285 : strictStarts anchor 512 657920 (chunk1285.word ++ chunk1286.word) = true := by
  decide +kernel

theorem range1285 : coveredStarts anchor 512 657920 (witness.drop 657920) = true :=
  ofBuffer 657920 chunk1285 chunk1286 at1285_1286 at1286_1287 size1285_1286 buffer1285

private theorem buffer1286 : strictStarts anchor 512 658432 (chunk1286.word ++ chunk1287.word) = true := by
  decide +kernel

theorem range1286 : coveredStarts anchor 512 658432 (witness.drop 658432) = true :=
  ofBuffer 658432 chunk1286 chunk1287 at1286_1287 at1287_1288 size1286_1287 buffer1286

private theorem buffer1287 : strictStarts anchor 512 658944 (chunk1287.word ++ chunk1288.word) = true := by
  decide +kernel

theorem range1287 : coveredStarts anchor 512 658944 (witness.drop 658944) = true :=
  ofBuffer 658944 chunk1287 chunk1288 at1287_1288 at1288_1289 size1287_1288 buffer1287

private theorem buffer1288 : strictStarts anchor 512 659456 (chunk1288.word ++ chunk1289.word) = true := by
  decide +kernel

theorem range1288 : coveredStarts anchor 512 659456 (witness.drop 659456) = true :=
  ofBuffer 659456 chunk1288 chunk1289 at1288_1289 at1289_1290 size1288_1289 buffer1288

private theorem buffer1289 : strictStarts anchor 512 659968 (chunk1289.word ++ chunk1290.word) = true := by
  decide +kernel

theorem range1289 : coveredStarts anchor 512 659968 (witness.drop 659968) = true :=
  ofBuffer 659968 chunk1289 chunk1290 at1289_1290 at1290_1291 size1289_1290 buffer1289

private theorem buffer1290 : strictStarts anchor 512 660480 (chunk1290.word ++ chunk1291.word) = true := by
  decide +kernel

theorem range1290 : coveredStarts anchor 512 660480 (witness.drop 660480) = true :=
  ofBuffer 660480 chunk1290 chunk1291 at1290_1291 at1291_1292 size1290_1291 buffer1290

private theorem buffer1291 : strictStarts anchor 512 660992 (chunk1291.word ++ chunk1292.word) = true := by
  decide +kernel

theorem range1291 : coveredStarts anchor 512 660992 (witness.drop 660992) = true :=
  ofBuffer 660992 chunk1291 chunk1292 at1291_1292 at1292_1293 size1291_1292 buffer1291

private theorem buffer1292 : strictStarts anchor 512 661504 (chunk1292.word ++ chunk1293.word) = true := by
  decide +kernel

theorem range1292 : coveredStarts anchor 512 661504 (witness.drop 661504) = true :=
  ofBuffer 661504 chunk1292 chunk1293 at1292_1293 at1293_1294 size1292_1293 buffer1292

private theorem buffer1293 : strictStarts anchor 512 662016 (chunk1293.word ++ chunk1294.word) = true := by
  decide +kernel

theorem range1293 : coveredStarts anchor 512 662016 (witness.drop 662016) = true :=
  ofBuffer 662016 chunk1293 chunk1294 at1293_1294 at1294_1295 size1293_1294 buffer1293

private theorem buffer1294 : strictStarts anchor 512 662528 (chunk1294.word ++ chunk1295.word) = true := by
  decide +kernel

theorem range1294 : coveredStarts anchor 512 662528 (witness.drop 662528) = true :=
  ofBuffer 662528 chunk1294 chunk1295 at1294_1295 at1295_1296 size1294_1295 buffer1294

private theorem buffer1295 : strictStarts anchor 512 663040 (chunk1295.word ++ chunk1296.word) = true := by
  decide +kernel

theorem range1295 : coveredStarts anchor 512 663040 (witness.drop 663040) = true :=
  ofBuffer 663040 chunk1295 chunk1296 at1295_1296 at1296_1297 size1295_1296 buffer1295

end ZiminF37.Lower
