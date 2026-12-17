import ZiminF37.Lower.Merge04

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem span1285_1287 : coveredStarts anchor 1024 657920 (witness.drop 657920) = true :=
  join 657920 512 512 range1285 range1286

theorem span1284_1287 : coveredStarts anchor 1536 657408 (witness.drop 657408) = true :=
  join 657408 512 1024 range1284 span1285_1287

theorem span1288_1290 : coveredStarts anchor 1024 659456 (witness.drop 659456) = true :=
  join 659456 512 512 range1288 range1289

theorem span1287_1290 : coveredStarts anchor 1536 658944 (witness.drop 658944) = true :=
  join 658944 512 1024 range1287 span1288_1290

theorem span1284_1290 : coveredStarts anchor 3072 657408 (witness.drop 657408) = true :=
  join 657408 1536 1536 span1284_1287 span1287_1290

theorem span1291_1293 : coveredStarts anchor 1024 660992 (witness.drop 660992) = true :=
  join 660992 512 512 range1291 range1292

theorem span1290_1293 : coveredStarts anchor 1536 660480 (witness.drop 660480) = true :=
  join 660480 512 1024 range1290 span1291_1293

theorem span1293_1295 : coveredStarts anchor 1024 662016 (witness.drop 662016) = true :=
  join 662016 512 512 range1293 range1294

theorem span1295_1297 : coveredStarts anchor 1024 663040 (witness.drop 663040) = true :=
  join 663040 512 512 range1295 range1296

theorem span1293_1297 : coveredStarts anchor 2048 662016 (witness.drop 662016) = true :=
  join 662016 1024 1024 span1293_1295 span1295_1297

theorem span1290_1297 : coveredStarts anchor 3584 660480 (witness.drop 660480) = true :=
  join 660480 1536 2048 span1290_1293 span1293_1297

theorem span1284_1297 : coveredStarts anchor 6656 657408 (witness.drop 657408) = true :=
  join 657408 3072 3584 span1284_1290 span1290_1297

theorem span1271_1297 : coveredStarts anchor 13312 650752 (witness.drop 650752) = true :=
  join 650752 6656 6656 span1271_1284 span1284_1297

theorem span1298_1300 : coveredStarts anchor 1024 664576 (witness.drop 664576) = true :=
  join 664576 512 512 range1298 range1299

theorem span1297_1300 : coveredStarts anchor 1536 664064 (witness.drop 664064) = true :=
  join 664064 512 1024 range1297 span1298_1300

theorem span1301_1303 : coveredStarts anchor 1024 666112 (witness.drop 666112) = true :=
  join 666112 512 512 range1301 range1302

theorem span1300_1303 : coveredStarts anchor 1536 665600 (witness.drop 665600) = true :=
  join 665600 512 1024 range1300 span1301_1303

theorem span1297_1303 : coveredStarts anchor 3072 664064 (witness.drop 664064) = true :=
  join 664064 1536 1536 span1297_1300 span1300_1303

theorem span1304_1306 : coveredStarts anchor 1024 667648 (witness.drop 667648) = true :=
  join 667648 512 512 range1304 range1305

theorem span1303_1306 : coveredStarts anchor 1536 667136 (witness.drop 667136) = true :=
  join 667136 512 1024 range1303 span1304_1306

theorem span1306_1308 : coveredStarts anchor 1024 668672 (witness.drop 668672) = true :=
  join 668672 512 512 range1306 range1307

theorem span1308_1310 : coveredStarts anchor 1024 669696 (witness.drop 669696) = true :=
  join 669696 512 512 range1308 range1309

theorem span1306_1310 : coveredStarts anchor 2048 668672 (witness.drop 668672) = true :=
  join 668672 1024 1024 span1306_1308 span1308_1310

theorem span1303_1310 : coveredStarts anchor 3584 667136 (witness.drop 667136) = true :=
  join 667136 1536 2048 span1303_1306 span1306_1310

theorem span1297_1310 : coveredStarts anchor 6656 664064 (witness.drop 664064) = true :=
  join 664064 3072 3584 span1297_1303 span1303_1310

theorem span1311_1313 : coveredStarts anchor 1024 671232 (witness.drop 671232) = true :=
  join 671232 512 512 range1311 range1312

theorem span1310_1313 : coveredStarts anchor 1536 670720 (witness.drop 670720) = true :=
  join 670720 512 1024 range1310 span1311_1313

theorem span1313_1315 : coveredStarts anchor 1024 672256 (witness.drop 672256) = true :=
  join 672256 512 512 range1313 range1314

theorem span1315_1317 : coveredStarts anchor 1024 673280 (witness.drop 673280) = true :=
  join 673280 512 512 range1315 range1316

theorem span1313_1317 : coveredStarts anchor 2048 672256 (witness.drop 672256) = true :=
  join 672256 1024 1024 span1313_1315 span1315_1317

theorem span1310_1317 : coveredStarts anchor 3584 670720 (witness.drop 670720) = true :=
  join 670720 1536 2048 span1310_1313 span1313_1317

theorem span1318_1320 : coveredStarts anchor 1024 674816 (witness.drop 674816) = true :=
  join 674816 512 512 range1318 range1319

theorem span1317_1320 : coveredStarts anchor 1536 674304 (witness.drop 674304) = true :=
  join 674304 512 1024 range1317 span1318_1320

theorem span1320_1322 : coveredStarts anchor 1024 675840 (witness.drop 675840) = true :=
  join 675840 512 512 range1320 range1321

theorem span1322_1324 : coveredStarts anchor 1024 676864 (witness.drop 676864) = true :=
  join 676864 512 512 range1322 range1323

theorem span1320_1324 : coveredStarts anchor 2048 675840 (witness.drop 675840) = true :=
  join 675840 1024 1024 span1320_1322 span1322_1324

theorem span1317_1324 : coveredStarts anchor 3584 674304 (witness.drop 674304) = true :=
  join 674304 1536 2048 span1317_1320 span1320_1324

theorem span1310_1324 : coveredStarts anchor 7168 670720 (witness.drop 670720) = true :=
  join 670720 3584 3584 span1310_1317 span1317_1324

theorem span1297_1324 : coveredStarts anchor 13824 664064 (witness.drop 664064) = true :=
  join 664064 6656 7168 span1297_1310 span1310_1324

theorem span1271_1324 : coveredStarts anchor 27136 650752 (witness.drop 650752) = true :=
  join 650752 13312 13824 span1271_1297 span1297_1324

theorem span1325_1327 : coveredStarts anchor 1024 678400 (witness.drop 678400) = true :=
  join 678400 512 512 range1325 range1326

theorem span1324_1327 : coveredStarts anchor 1536 677888 (witness.drop 677888) = true :=
  join 677888 512 1024 range1324 span1325_1327

theorem span1328_1330 : coveredStarts anchor 1024 679936 (witness.drop 679936) = true :=
  join 679936 512 512 range1328 range1329

theorem span1327_1330 : coveredStarts anchor 1536 679424 (witness.drop 679424) = true :=
  join 679424 512 1024 range1327 span1328_1330

theorem span1324_1330 : coveredStarts anchor 3072 677888 (witness.drop 677888) = true :=
  join 677888 1536 1536 span1324_1327 span1327_1330

theorem span1331_1333 : coveredStarts anchor 1024 681472 (witness.drop 681472) = true :=
  join 681472 512 512 range1331 range1332

theorem span1330_1333 : coveredStarts anchor 1536 680960 (witness.drop 680960) = true :=
  join 680960 512 1024 range1330 span1331_1333

theorem span1333_1335 : coveredStarts anchor 1024 682496 (witness.drop 682496) = true :=
  join 682496 512 512 range1333 range1334

theorem span1335_1337 : coveredStarts anchor 1024 683520 (witness.drop 683520) = true :=
  join 683520 512 512 range1335 range1336

theorem span1333_1337 : coveredStarts anchor 2048 682496 (witness.drop 682496) = true :=
  join 682496 1024 1024 span1333_1335 span1335_1337

theorem span1330_1337 : coveredStarts anchor 3584 680960 (witness.drop 680960) = true :=
  join 680960 1536 2048 span1330_1333 span1333_1337

theorem span1324_1337 : coveredStarts anchor 6656 677888 (witness.drop 677888) = true :=
  join 677888 3072 3584 span1324_1330 span1330_1337

theorem span1338_1340 : coveredStarts anchor 1024 685056 (witness.drop 685056) = true :=
  join 685056 512 512 range1338 range1339

theorem span1337_1340 : coveredStarts anchor 1536 684544 (witness.drop 684544) = true :=
  join 684544 512 1024 range1337 span1338_1340

theorem span1341_1343 : coveredStarts anchor 1024 686592 (witness.drop 686592) = true :=
  join 686592 512 512 range1341 range1342

theorem span1340_1343 : coveredStarts anchor 1536 686080 (witness.drop 686080) = true :=
  join 686080 512 1024 range1340 span1341_1343

theorem span1337_1343 : coveredStarts anchor 3072 684544 (witness.drop 684544) = true :=
  join 684544 1536 1536 span1337_1340 span1340_1343

theorem span1344_1346 : coveredStarts anchor 1024 688128 (witness.drop 688128) = true :=
  join 688128 512 512 range1344 range1345

theorem span1343_1346 : coveredStarts anchor 1536 687616 (witness.drop 687616) = true :=
  join 687616 512 1024 range1343 span1344_1346

theorem span1346_1348 : coveredStarts anchor 1024 689152 (witness.drop 689152) = true :=
  join 689152 512 512 range1346 range1347

theorem span1348_1350 : coveredStarts anchor 1024 690176 (witness.drop 690176) = true :=
  join 690176 512 512 range1348 range1349

theorem span1346_1350 : coveredStarts anchor 2048 689152 (witness.drop 689152) = true :=
  join 689152 1024 1024 span1346_1348 span1348_1350

theorem span1343_1350 : coveredStarts anchor 3584 687616 (witness.drop 687616) = true :=
  join 687616 1536 2048 span1343_1346 span1346_1350

theorem span1337_1350 : coveredStarts anchor 6656 684544 (witness.drop 684544) = true :=
  join 684544 3072 3584 span1337_1343 span1343_1350

theorem span1324_1350 : coveredStarts anchor 13312 677888 (witness.drop 677888) = true :=
  join 677888 6656 6656 span1324_1337 span1337_1350

theorem span1351_1353 : coveredStarts anchor 1024 691712 (witness.drop 691712) = true :=
  join 691712 512 512 range1351 range1352

theorem span1350_1353 : coveredStarts anchor 1536 691200 (witness.drop 691200) = true :=
  join 691200 512 1024 range1350 span1351_1353

theorem span1354_1356 : coveredStarts anchor 1024 693248 (witness.drop 693248) = true :=
  join 693248 512 512 range1354 range1355

theorem span1353_1356 : coveredStarts anchor 1536 692736 (witness.drop 692736) = true :=
  join 692736 512 1024 range1353 span1354_1356

theorem span1350_1356 : coveredStarts anchor 3072 691200 (witness.drop 691200) = true :=
  join 691200 1536 1536 span1350_1353 span1353_1356

theorem span1357_1359 : coveredStarts anchor 1024 694784 (witness.drop 694784) = true :=
  join 694784 512 512 range1357 range1358

theorem span1356_1359 : coveredStarts anchor 1536 694272 (witness.drop 694272) = true :=
  join 694272 512 1024 range1356 span1357_1359

theorem span1359_1361 : coveredStarts anchor 1024 695808 (witness.drop 695808) = true :=
  join 695808 512 512 range1359 range1360

theorem span1361_1363 : coveredStarts anchor 1024 696832 (witness.drop 696832) = true :=
  join 696832 512 512 range1361 range1362

theorem span1359_1363 : coveredStarts anchor 2048 695808 (witness.drop 695808) = true :=
  join 695808 1024 1024 span1359_1361 span1361_1363

theorem span1356_1363 : coveredStarts anchor 3584 694272 (witness.drop 694272) = true :=
  join 694272 1536 2048 span1356_1359 span1359_1363

theorem span1350_1363 : coveredStarts anchor 6656 691200 (witness.drop 691200) = true :=
  join 691200 3072 3584 span1350_1356 span1356_1363

theorem span1364_1366 : coveredStarts anchor 1024 698368 (witness.drop 698368) = true :=
  join 698368 512 512 range1364 range1365

theorem span1363_1366 : coveredStarts anchor 1536 697856 (witness.drop 697856) = true :=
  join 697856 512 1024 range1363 span1364_1366

theorem span1366_1368 : coveredStarts anchor 1024 699392 (witness.drop 699392) = true :=
  join 699392 512 512 range1366 range1367

theorem span1368_1370 : coveredStarts anchor 1024 700416 (witness.drop 700416) = true :=
  join 700416 512 512 range1368 range1369

theorem span1366_1370 : coveredStarts anchor 2048 699392 (witness.drop 699392) = true :=
  join 699392 1024 1024 span1366_1368 span1368_1370

theorem span1363_1370 : coveredStarts anchor 3584 697856 (witness.drop 697856) = true :=
  join 697856 1536 2048 span1363_1366 span1366_1370

theorem span1371_1373 : coveredStarts anchor 1024 701952 (witness.drop 701952) = true :=
  join 701952 512 512 range1371 range1372

theorem span1370_1373 : coveredStarts anchor 1536 701440 (witness.drop 701440) = true :=
  join 701440 512 1024 range1370 span1371_1373

theorem span1373_1375 : coveredStarts anchor 1024 702976 (witness.drop 702976) = true :=
  join 702976 512 512 range1373 range1374

theorem span1375_1377 : coveredStarts anchor 1024 704000 (witness.drop 704000) = true :=
  join 704000 512 512 range1375 range1376

theorem span1373_1377 : coveredStarts anchor 2048 702976 (witness.drop 702976) = true :=
  join 702976 1024 1024 span1373_1375 span1375_1377

theorem span1370_1377 : coveredStarts anchor 3584 701440 (witness.drop 701440) = true :=
  join 701440 1536 2048 span1370_1373 span1373_1377

theorem span1363_1377 : coveredStarts anchor 7168 697856 (witness.drop 697856) = true :=
  join 697856 3584 3584 span1363_1370 span1370_1377

theorem span1350_1377 : coveredStarts anchor 13824 691200 (witness.drop 691200) = true :=
  join 691200 6656 7168 span1350_1363 span1363_1377

theorem span1324_1377 : coveredStarts anchor 27136 677888 (witness.drop 677888) = true :=
  join 677888 13312 13824 span1324_1350 span1350_1377

theorem span1271_1377 : coveredStarts anchor 54272 650752 (witness.drop 650752) = true :=
  join 650752 27136 27136 span1271_1324 span1324_1377

theorem span1378_1380 : coveredStarts anchor 1024 705536 (witness.drop 705536) = true :=
  join 705536 512 512 range1378 range1379

theorem span1377_1380 : coveredStarts anchor 1536 705024 (witness.drop 705024) = true :=
  join 705024 512 1024 range1377 span1378_1380

theorem span1381_1383 : coveredStarts anchor 1024 707072 (witness.drop 707072) = true :=
  join 707072 512 512 range1381 range1382

theorem span1380_1383 : coveredStarts anchor 1536 706560 (witness.drop 706560) = true :=
  join 706560 512 1024 range1380 span1381_1383

theorem span1377_1383 : coveredStarts anchor 3072 705024 (witness.drop 705024) = true :=
  join 705024 1536 1536 span1377_1380 span1380_1383

theorem span1384_1386 : coveredStarts anchor 1024 708608 (witness.drop 708608) = true :=
  join 708608 512 512 range1384 range1385

theorem span1383_1386 : coveredStarts anchor 1536 708096 (witness.drop 708096) = true :=
  join 708096 512 1024 range1383 span1384_1386

theorem span1386_1388 : coveredStarts anchor 1024 709632 (witness.drop 709632) = true :=
  join 709632 512 512 range1386 range1387

theorem span1388_1390 : coveredStarts anchor 1024 710656 (witness.drop 710656) = true :=
  join 710656 512 512 range1388 range1389

theorem span1386_1390 : coveredStarts anchor 2048 709632 (witness.drop 709632) = true :=
  join 709632 1024 1024 span1386_1388 span1388_1390

theorem span1383_1390 : coveredStarts anchor 3584 708096 (witness.drop 708096) = true :=
  join 708096 1536 2048 span1383_1386 span1386_1390

theorem span1377_1390 : coveredStarts anchor 6656 705024 (witness.drop 705024) = true :=
  join 705024 3072 3584 span1377_1383 span1383_1390

theorem span1391_1393 : coveredStarts anchor 1024 712192 (witness.drop 712192) = true :=
  join 712192 512 512 range1391 range1392

theorem span1390_1393 : coveredStarts anchor 1536 711680 (witness.drop 711680) = true :=
  join 711680 512 1024 range1390 span1391_1393

theorem span1394_1396 : coveredStarts anchor 1024 713728 (witness.drop 713728) = true :=
  join 713728 512 512 range1394 range1395

theorem span1393_1396 : coveredStarts anchor 1536 713216 (witness.drop 713216) = true :=
  join 713216 512 1024 range1393 span1394_1396

theorem span1390_1396 : coveredStarts anchor 3072 711680 (witness.drop 711680) = true :=
  join 711680 1536 1536 span1390_1393 span1393_1396

theorem span1397_1399 : coveredStarts anchor 1024 715264 (witness.drop 715264) = true :=
  join 715264 512 512 range1397 range1398

theorem span1396_1399 : coveredStarts anchor 1536 714752 (witness.drop 714752) = true :=
  join 714752 512 1024 range1396 span1397_1399

theorem span1399_1401 : coveredStarts anchor 1024 716288 (witness.drop 716288) = true :=
  join 716288 512 512 range1399 range1400

theorem span1401_1403 : coveredStarts anchor 1024 717312 (witness.drop 717312) = true :=
  join 717312 512 512 range1401 range1402

theorem span1399_1403 : coveredStarts anchor 2048 716288 (witness.drop 716288) = true :=
  join 716288 1024 1024 span1399_1401 span1401_1403

theorem span1396_1403 : coveredStarts anchor 3584 714752 (witness.drop 714752) = true :=
  join 714752 1536 2048 span1396_1399 span1399_1403

theorem span1390_1403 : coveredStarts anchor 6656 711680 (witness.drop 711680) = true :=
  join 711680 3072 3584 span1390_1396 span1396_1403

theorem span1377_1403 : coveredStarts anchor 13312 705024 (witness.drop 705024) = true :=
  join 705024 6656 6656 span1377_1390 span1390_1403

theorem span1404_1406 : coveredStarts anchor 1024 718848 (witness.drop 718848) = true :=
  join 718848 512 512 range1404 range1405

theorem span1403_1406 : coveredStarts anchor 1536 718336 (witness.drop 718336) = true :=
  join 718336 512 1024 range1403 span1404_1406

theorem span1407_1409 : coveredStarts anchor 1024 720384 (witness.drop 720384) = true :=
  join 720384 512 512 range1407 range1408

theorem span1406_1409 : coveredStarts anchor 1536 719872 (witness.drop 719872) = true :=
  join 719872 512 1024 range1406 span1407_1409

theorem span1403_1409 : coveredStarts anchor 3072 718336 (witness.drop 718336) = true :=
  join 718336 1536 1536 span1403_1406 span1406_1409

theorem span1410_1412 : coveredStarts anchor 1024 721920 (witness.drop 721920) = true :=
  join 721920 512 512 range1410 range1411

theorem span1409_1412 : coveredStarts anchor 1536 721408 (witness.drop 721408) = true :=
  join 721408 512 1024 range1409 span1410_1412

theorem span1412_1414 : coveredStarts anchor 1024 722944 (witness.drop 722944) = true :=
  join 722944 512 512 range1412 range1413

theorem span1414_1416 : coveredStarts anchor 1024 723968 (witness.drop 723968) = true :=
  join 723968 512 512 range1414 range1415

theorem span1412_1416 : coveredStarts anchor 2048 722944 (witness.drop 722944) = true :=
  join 722944 1024 1024 span1412_1414 span1414_1416

theorem span1409_1416 : coveredStarts anchor 3584 721408 (witness.drop 721408) = true :=
  join 721408 1536 2048 span1409_1412 span1412_1416

theorem span1403_1416 : coveredStarts anchor 6656 718336 (witness.drop 718336) = true :=
  join 718336 3072 3584 span1403_1409 span1409_1416

theorem span1417_1419 : coveredStarts anchor 1024 725504 (witness.drop 725504) = true :=
  join 725504 512 512 range1417 range1418

theorem span1416_1419 : coveredStarts anchor 1536 724992 (witness.drop 724992) = true :=
  join 724992 512 1024 range1416 span1417_1419

theorem span1419_1421 : coveredStarts anchor 1024 726528 (witness.drop 726528) = true :=
  join 726528 512 512 range1419 range1420

theorem span1421_1423 : coveredStarts anchor 1024 727552 (witness.drop 727552) = true :=
  join 727552 512 512 range1421 range1422

theorem span1419_1423 : coveredStarts anchor 2048 726528 (witness.drop 726528) = true :=
  join 726528 1024 1024 span1419_1421 span1421_1423

theorem span1416_1423 : coveredStarts anchor 3584 724992 (witness.drop 724992) = true :=
  join 724992 1536 2048 span1416_1419 span1419_1423

theorem span1424_1426 : coveredStarts anchor 1024 729088 (witness.drop 729088) = true :=
  join 729088 512 512 range1424 range1425

theorem span1423_1426 : coveredStarts anchor 1536 728576 (witness.drop 728576) = true :=
  join 728576 512 1024 range1423 span1424_1426

theorem span1426_1428 : coveredStarts anchor 1024 730112 (witness.drop 730112) = true :=
  join 730112 512 512 range1426 range1427

theorem span1428_1430 : coveredStarts anchor 1024 731136 (witness.drop 731136) = true :=
  join 731136 512 512 range1428 range1429

theorem span1426_1430 : coveredStarts anchor 2048 730112 (witness.drop 730112) = true :=
  join 730112 1024 1024 span1426_1428 span1428_1430

theorem span1423_1430 : coveredStarts anchor 3584 728576 (witness.drop 728576) = true :=
  join 728576 1536 2048 span1423_1426 span1426_1430

theorem span1416_1430 : coveredStarts anchor 7168 724992 (witness.drop 724992) = true :=
  join 724992 3584 3584 span1416_1423 span1423_1430

theorem span1403_1430 : coveredStarts anchor 13824 718336 (witness.drop 718336) = true :=
  join 718336 6656 7168 span1403_1416 span1416_1430

theorem span1377_1430 : coveredStarts anchor 27136 705024 (witness.drop 705024) = true :=
  join 705024 13312 13824 span1377_1403 span1403_1430

theorem span1431_1433 : coveredStarts anchor 1024 732672 (witness.drop 732672) = true :=
  join 732672 512 512 range1431 range1432

theorem span1430_1433 : coveredStarts anchor 1536 732160 (witness.drop 732160) = true :=
  join 732160 512 1024 range1430 span1431_1433

theorem span1434_1436 : coveredStarts anchor 1024 734208 (witness.drop 734208) = true :=
  join 734208 512 512 range1434 range1435

theorem span1433_1436 : coveredStarts anchor 1536 733696 (witness.drop 733696) = true :=
  join 733696 512 1024 range1433 span1434_1436

theorem span1430_1436 : coveredStarts anchor 3072 732160 (witness.drop 732160) = true :=
  join 732160 1536 1536 span1430_1433 span1433_1436

theorem span1437_1439 : coveredStarts anchor 1024 735744 (witness.drop 735744) = true :=
  join 735744 512 512 range1437 range1438

theorem span1436_1439 : coveredStarts anchor 1536 735232 (witness.drop 735232) = true :=
  join 735232 512 1024 range1436 span1437_1439

theorem span1439_1441 : coveredStarts anchor 1024 736768 (witness.drop 736768) = true :=
  join 736768 512 512 range1439 range1440

theorem span1441_1443 : coveredStarts anchor 1024 737792 (witness.drop 737792) = true :=
  join 737792 512 512 range1441 range1442

theorem span1439_1443 : coveredStarts anchor 2048 736768 (witness.drop 736768) = true :=
  join 736768 1024 1024 span1439_1441 span1441_1443

theorem span1436_1443 : coveredStarts anchor 3584 735232 (witness.drop 735232) = true :=
  join 735232 1536 2048 span1436_1439 span1439_1443

theorem span1430_1443 : coveredStarts anchor 6656 732160 (witness.drop 732160) = true :=
  join 732160 3072 3584 span1430_1436 span1436_1443

theorem span1444_1446 : coveredStarts anchor 1024 739328 (witness.drop 739328) = true :=
  join 739328 512 512 range1444 range1445

theorem span1443_1446 : coveredStarts anchor 1536 738816 (witness.drop 738816) = true :=
  join 738816 512 1024 range1443 span1444_1446

theorem span1447_1449 : coveredStarts anchor 1024 740864 (witness.drop 740864) = true :=
  join 740864 512 512 range1447 range1448

theorem span1446_1449 : coveredStarts anchor 1536 740352 (witness.drop 740352) = true :=
  join 740352 512 1024 range1446 span1447_1449

theorem span1443_1449 : coveredStarts anchor 3072 738816 (witness.drop 738816) = true :=
  join 738816 1536 1536 span1443_1446 span1446_1449

theorem span1450_1452 : coveredStarts anchor 1024 742400 (witness.drop 742400) = true :=
  join 742400 512 512 range1450 range1451

theorem span1449_1452 : coveredStarts anchor 1536 741888 (witness.drop 741888) = true :=
  join 741888 512 1024 range1449 span1450_1452

theorem span1452_1454 : coveredStarts anchor 1024 743424 (witness.drop 743424) = true :=
  join 743424 512 512 range1452 range1453

theorem span1454_1456 : coveredStarts anchor 1024 744448 (witness.drop 744448) = true :=
  join 744448 512 512 range1454 range1455

theorem span1452_1456 : coveredStarts anchor 2048 743424 (witness.drop 743424) = true :=
  join 743424 1024 1024 span1452_1454 span1454_1456

theorem span1449_1456 : coveredStarts anchor 3584 741888 (witness.drop 741888) = true :=
  join 741888 1536 2048 span1449_1452 span1452_1456

theorem span1443_1456 : coveredStarts anchor 6656 738816 (witness.drop 738816) = true :=
  join 738816 3072 3584 span1443_1449 span1449_1456

theorem span1430_1456 : coveredStarts anchor 13312 732160 (witness.drop 732160) = true :=
  join 732160 6656 6656 span1430_1443 span1443_1456

theorem span1457_1459 : coveredStarts anchor 1024 745984 (witness.drop 745984) = true :=
  join 745984 512 512 range1457 range1458

theorem span1456_1459 : coveredStarts anchor 1536 745472 (witness.drop 745472) = true :=
  join 745472 512 1024 range1456 span1457_1459

theorem span1460_1462 : coveredStarts anchor 1024 747520 (witness.drop 747520) = true :=
  join 747520 512 512 range1460 range1461

theorem span1459_1462 : coveredStarts anchor 1536 747008 (witness.drop 747008) = true :=
  join 747008 512 1024 range1459 span1460_1462

theorem span1456_1462 : coveredStarts anchor 3072 745472 (witness.drop 745472) = true :=
  join 745472 1536 1536 span1456_1459 span1459_1462

theorem span1463_1465 : coveredStarts anchor 1024 749056 (witness.drop 749056) = true :=
  join 749056 512 512 range1463 range1464

theorem span1462_1465 : coveredStarts anchor 1536 748544 (witness.drop 748544) = true :=
  join 748544 512 1024 range1462 span1463_1465

theorem span1465_1467 : coveredStarts anchor 1024 750080 (witness.drop 750080) = true :=
  join 750080 512 512 range1465 range1466

theorem span1467_1469 : coveredStarts anchor 1024 751104 (witness.drop 751104) = true :=
  join 751104 512 512 range1467 range1468

theorem span1465_1469 : coveredStarts anchor 2048 750080 (witness.drop 750080) = true :=
  join 750080 1024 1024 span1465_1467 span1467_1469

theorem span1462_1469 : coveredStarts anchor 3584 748544 (witness.drop 748544) = true :=
  join 748544 1536 2048 span1462_1465 span1465_1469

theorem span1456_1469 : coveredStarts anchor 6656 745472 (witness.drop 745472) = true :=
  join 745472 3072 3584 span1456_1462 span1462_1469

theorem span1470_1472 : coveredStarts anchor 1024 752640 (witness.drop 752640) = true :=
  join 752640 512 512 range1470 range1471

theorem span1469_1472 : coveredStarts anchor 1536 752128 (witness.drop 752128) = true :=
  join 752128 512 1024 range1469 span1470_1472

theorem span1472_1474 : coveredStarts anchor 1024 753664 (witness.drop 753664) = true :=
  join 753664 512 512 range1472 range1473

theorem span1474_1476 : coveredStarts anchor 1024 754688 (witness.drop 754688) = true :=
  join 754688 512 512 range1474 range1475

theorem span1472_1476 : coveredStarts anchor 2048 753664 (witness.drop 753664) = true :=
  join 753664 1024 1024 span1472_1474 span1474_1476

theorem span1469_1476 : coveredStarts anchor 3584 752128 (witness.drop 752128) = true :=
  join 752128 1536 2048 span1469_1472 span1472_1476

theorem span1477_1479 : coveredStarts anchor 1024 756224 (witness.drop 756224) = true :=
  join 756224 512 512 range1477 range1478

theorem span1476_1479 : coveredStarts anchor 1536 755712 (witness.drop 755712) = true :=
  join 755712 512 1024 range1476 span1477_1479

theorem span1479_1481 : coveredStarts anchor 1024 757248 (witness.drop 757248) = true :=
  join 757248 512 512 range1479 range1480

theorem span1481_1483 : coveredStarts anchor 1024 758272 (witness.drop 758272) = true :=
  join 758272 512 512 range1481 range1482

theorem span1479_1483 : coveredStarts anchor 2048 757248 (witness.drop 757248) = true :=
  join 757248 1024 1024 span1479_1481 span1481_1483

theorem span1476_1483 : coveredStarts anchor 3584 755712 (witness.drop 755712) = true :=
  join 755712 1536 2048 span1476_1479 span1479_1483

theorem span1469_1483 : coveredStarts anchor 7168 752128 (witness.drop 752128) = true :=
  join 752128 3584 3584 span1469_1476 span1476_1483

theorem span1456_1483 : coveredStarts anchor 13824 745472 (witness.drop 745472) = true :=
  join 745472 6656 7168 span1456_1469 span1469_1483

theorem span1430_1483 : coveredStarts anchor 27136 732160 (witness.drop 732160) = true :=
  join 732160 13312 13824 span1430_1456 span1456_1483

theorem span1377_1483 : coveredStarts anchor 54272 705024 (witness.drop 705024) = true :=
  join 705024 27136 27136 span1377_1430 span1430_1483

theorem span1271_1483 : coveredStarts anchor 108544 650752 (witness.drop 650752) = true :=
  join 650752 54272 54272 span1271_1377 span1377_1483

theorem span1484_1486 : coveredStarts anchor 1024 759808 (witness.drop 759808) = true :=
  join 759808 512 512 range1484 range1485

theorem span1483_1486 : coveredStarts anchor 1536 759296 (witness.drop 759296) = true :=
  join 759296 512 1024 range1483 span1484_1486

theorem span1487_1489 : coveredStarts anchor 1024 761344 (witness.drop 761344) = true :=
  join 761344 512 512 range1487 range1488

theorem span1486_1489 : coveredStarts anchor 1536 760832 (witness.drop 760832) = true :=
  join 760832 512 1024 range1486 span1487_1489

theorem span1483_1489 : coveredStarts anchor 3072 759296 (witness.drop 759296) = true :=
  join 759296 1536 1536 span1483_1486 span1486_1489

theorem span1490_1492 : coveredStarts anchor 1024 762880 (witness.drop 762880) = true :=
  join 762880 512 512 range1490 range1491

theorem span1489_1492 : coveredStarts anchor 1536 762368 (witness.drop 762368) = true :=
  join 762368 512 1024 range1489 span1490_1492

theorem span1492_1494 : coveredStarts anchor 1024 763904 (witness.drop 763904) = true :=
  join 763904 512 512 range1492 range1493

theorem span1494_1496 : coveredStarts anchor 1024 764928 (witness.drop 764928) = true :=
  join 764928 512 512 range1494 range1495

theorem span1492_1496 : coveredStarts anchor 2048 763904 (witness.drop 763904) = true :=
  join 763904 1024 1024 span1492_1494 span1494_1496

theorem span1489_1496 : coveredStarts anchor 3584 762368 (witness.drop 762368) = true :=
  join 762368 1536 2048 span1489_1492 span1492_1496

theorem span1483_1496 : coveredStarts anchor 6656 759296 (witness.drop 759296) = true :=
  join 759296 3072 3584 span1483_1489 span1489_1496

theorem span1497_1499 : coveredStarts anchor 1024 766464 (witness.drop 766464) = true :=
  join 766464 512 512 range1497 range1498

theorem span1496_1499 : coveredStarts anchor 1536 765952 (witness.drop 765952) = true :=
  join 765952 512 1024 range1496 span1497_1499

theorem span1500_1502 : coveredStarts anchor 1024 768000 (witness.drop 768000) = true :=
  join 768000 512 512 range1500 range1501

theorem span1499_1502 : coveredStarts anchor 1536 767488 (witness.drop 767488) = true :=
  join 767488 512 1024 range1499 span1500_1502

theorem span1496_1502 : coveredStarts anchor 3072 765952 (witness.drop 765952) = true :=
  join 765952 1536 1536 span1496_1499 span1499_1502

theorem span1503_1505 : coveredStarts anchor 1024 769536 (witness.drop 769536) = true :=
  join 769536 512 512 range1503 range1504

theorem span1502_1505 : coveredStarts anchor 1536 769024 (witness.drop 769024) = true :=
  join 769024 512 1024 range1502 span1503_1505

theorem span1505_1507 : coveredStarts anchor 1024 770560 (witness.drop 770560) = true :=
  join 770560 512 512 range1505 range1506

theorem span1507_1509 : coveredStarts anchor 1024 771584 (witness.drop 771584) = true :=
  join 771584 512 512 range1507 range1508

theorem span1505_1509 : coveredStarts anchor 2048 770560 (witness.drop 770560) = true :=
  join 770560 1024 1024 span1505_1507 span1507_1509

theorem span1502_1509 : coveredStarts anchor 3584 769024 (witness.drop 769024) = true :=
  join 769024 1536 2048 span1502_1505 span1505_1509

theorem span1496_1509 : coveredStarts anchor 6656 765952 (witness.drop 765952) = true :=
  join 765952 3072 3584 span1496_1502 span1502_1509

theorem span1483_1509 : coveredStarts anchor 13312 759296 (witness.drop 759296) = true :=
  join 759296 6656 6656 span1483_1496 span1496_1509

theorem span1510_1512 : coveredStarts anchor 1024 773120 (witness.drop 773120) = true :=
  join 773120 512 512 range1510 range1511

theorem span1509_1512 : coveredStarts anchor 1536 772608 (witness.drop 772608) = true :=
  join 772608 512 1024 range1509 span1510_1512

theorem span1513_1515 : coveredStarts anchor 1024 774656 (witness.drop 774656) = true :=
  join 774656 512 512 range1513 range1514

theorem span1512_1515 : coveredStarts anchor 1536 774144 (witness.drop 774144) = true :=
  join 774144 512 1024 range1512 span1513_1515

theorem span1509_1515 : coveredStarts anchor 3072 772608 (witness.drop 772608) = true :=
  join 772608 1536 1536 span1509_1512 span1512_1515

theorem span1516_1518 : coveredStarts anchor 1024 776192 (witness.drop 776192) = true :=
  join 776192 512 512 range1516 range1517

theorem span1515_1518 : coveredStarts anchor 1536 775680 (witness.drop 775680) = true :=
  join 775680 512 1024 range1515 span1516_1518

theorem span1518_1520 : coveredStarts anchor 1024 777216 (witness.drop 777216) = true :=
  join 777216 512 512 range1518 range1519

theorem span1520_1522 : coveredStarts anchor 1024 778240 (witness.drop 778240) = true :=
  join 778240 512 512 range1520 range1521

theorem span1518_1522 : coveredStarts anchor 2048 777216 (witness.drop 777216) = true :=
  join 777216 1024 1024 span1518_1520 span1520_1522

theorem span1515_1522 : coveredStarts anchor 3584 775680 (witness.drop 775680) = true :=
  join 775680 1536 2048 span1515_1518 span1518_1522

theorem span1509_1522 : coveredStarts anchor 6656 772608 (witness.drop 772608) = true :=
  join 772608 3072 3584 span1509_1515 span1515_1522

theorem span1523_1525 : coveredStarts anchor 1024 779776 (witness.drop 779776) = true :=
  join 779776 512 512 range1523 range1524

theorem span1522_1525 : coveredStarts anchor 1536 779264 (witness.drop 779264) = true :=
  join 779264 512 1024 range1522 span1523_1525

theorem span1525_1527 : coveredStarts anchor 1024 780800 (witness.drop 780800) = true :=
  join 780800 512 512 range1525 range1526

theorem span1527_1529 : coveredStarts anchor 1024 781824 (witness.drop 781824) = true :=
  join 781824 512 512 range1527 range1528

theorem span1525_1529 : coveredStarts anchor 2048 780800 (witness.drop 780800) = true :=
  join 780800 1024 1024 span1525_1527 span1527_1529

theorem span1522_1529 : coveredStarts anchor 3584 779264 (witness.drop 779264) = true :=
  join 779264 1536 2048 span1522_1525 span1525_1529

theorem span1530_1532 : coveredStarts anchor 1024 783360 (witness.drop 783360) = true :=
  join 783360 512 512 range1530 range1531

theorem span1529_1532 : coveredStarts anchor 1536 782848 (witness.drop 782848) = true :=
  join 782848 512 1024 range1529 span1530_1532

theorem span1532_1534 : coveredStarts anchor 1024 784384 (witness.drop 784384) = true :=
  join 784384 512 512 range1532 range1533

theorem span1534_1536 : coveredStarts anchor 1024 785408 (witness.drop 785408) = true :=
  join 785408 512 512 range1534 range1535

theorem span1532_1536 : coveredStarts anchor 2048 784384 (witness.drop 784384) = true :=
  join 784384 1024 1024 span1532_1534 span1534_1536

theorem span1529_1536 : coveredStarts anchor 3584 782848 (witness.drop 782848) = true :=
  join 782848 1536 2048 span1529_1532 span1532_1536

theorem span1522_1536 : coveredStarts anchor 7168 779264 (witness.drop 779264) = true :=
  join 779264 3584 3584 span1522_1529 span1529_1536

theorem span1509_1536 : coveredStarts anchor 13824 772608 (witness.drop 772608) = true :=
  join 772608 6656 7168 span1509_1522 span1522_1536

theorem span1483_1536 : coveredStarts anchor 27136 759296 (witness.drop 759296) = true :=
  join 759296 13312 13824 span1483_1509 span1509_1536

theorem span1537_1539 : coveredStarts anchor 1024 786944 (witness.drop 786944) = true :=
  join 786944 512 512 range1537 range1538

theorem span1536_1539 : coveredStarts anchor 1536 786432 (witness.drop 786432) = true :=
  join 786432 512 1024 range1536 span1537_1539

theorem span1540_1542 : coveredStarts anchor 1024 788480 (witness.drop 788480) = true :=
  join 788480 512 512 range1540 range1541

theorem span1539_1542 : coveredStarts anchor 1536 787968 (witness.drop 787968) = true :=
  join 787968 512 1024 range1539 span1540_1542

theorem span1536_1542 : coveredStarts anchor 3072 786432 (witness.drop 786432) = true :=
  join 786432 1536 1536 span1536_1539 span1539_1542

end ZiminF37.Lower
