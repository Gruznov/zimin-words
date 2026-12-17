import ZiminF37.Lower.Merge08

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem span2314_2316 : coveredStarts anchor 1024 1184768 (witness.drop 1184768) = true :=
  join 1184768 512 512 range2314 range2315

theorem span2312_2316 : coveredStarts anchor 2048 1183744 (witness.drop 1183744) = true :=
  join 1183744 1024 1024 span2312_2314 span2314_2316

theorem span2309_2316 : coveredStarts anchor 3584 1182208 (witness.drop 1182208) = true :=
  join 1182208 1536 2048 span2309_2312 span2312_2316

theorem span2303_2316 : coveredStarts anchor 6656 1179136 (witness.drop 1179136) = true :=
  join 1179136 3072 3584 span2303_2309 span2309_2316

theorem span2317_2319 : coveredStarts anchor 1024 1186304 (witness.drop 1186304) = true :=
  join 1186304 512 512 range2317 range2318

theorem span2316_2319 : coveredStarts anchor 1536 1185792 (witness.drop 1185792) = true :=
  join 1185792 512 1024 range2316 span2317_2319

theorem span2319_2321 : coveredStarts anchor 1024 1187328 (witness.drop 1187328) = true :=
  join 1187328 512 512 range2319 range2320

theorem span2321_2323 : coveredStarts anchor 1024 1188352 (witness.drop 1188352) = true :=
  join 1188352 512 512 range2321 range2322

theorem span2319_2323 : coveredStarts anchor 2048 1187328 (witness.drop 1187328) = true :=
  join 1187328 1024 1024 span2319_2321 span2321_2323

theorem span2316_2323 : coveredStarts anchor 3584 1185792 (witness.drop 1185792) = true :=
  join 1185792 1536 2048 span2316_2319 span2319_2323

theorem span2324_2326 : coveredStarts anchor 1024 1189888 (witness.drop 1189888) = true :=
  join 1189888 512 512 range2324 range2325

theorem span2323_2326 : coveredStarts anchor 1536 1189376 (witness.drop 1189376) = true :=
  join 1189376 512 1024 range2323 span2324_2326

theorem span2326_2328 : coveredStarts anchor 1024 1190912 (witness.drop 1190912) = true :=
  join 1190912 512 512 range2326 range2327

theorem span2328_2330 : coveredStarts anchor 1024 1191936 (witness.drop 1191936) = true :=
  join 1191936 512 512 range2328 range2329

theorem span2326_2330 : coveredStarts anchor 2048 1190912 (witness.drop 1190912) = true :=
  join 1190912 1024 1024 span2326_2328 span2328_2330

theorem span2323_2330 : coveredStarts anchor 3584 1189376 (witness.drop 1189376) = true :=
  join 1189376 1536 2048 span2323_2326 span2326_2330

theorem span2316_2330 : coveredStarts anchor 7168 1185792 (witness.drop 1185792) = true :=
  join 1185792 3584 3584 span2316_2323 span2323_2330

theorem span2303_2330 : coveredStarts anchor 13824 1179136 (witness.drop 1179136) = true :=
  join 1179136 6656 7168 span2303_2316 span2316_2330

theorem span2277_2330 : coveredStarts anchor 27136 1165824 (witness.drop 1165824) = true :=
  join 1165824 13312 13824 span2277_2303 span2303_2330

theorem span2224_2330 : coveredStarts anchor 54272 1138688 (witness.drop 1138688) = true :=
  join 1138688 27136 27136 span2224_2277 span2277_2330

theorem span2118_2330 : coveredStarts anchor 108544 1084416 (witness.drop 1084416) = true :=
  join 1084416 54272 54272 span2118_2224 span2224_2330

theorem span2331_2333 : coveredStarts anchor 1024 1193472 (witness.drop 1193472) = true :=
  join 1193472 512 512 range2331 range2332

theorem span2330_2333 : coveredStarts anchor 1536 1192960 (witness.drop 1192960) = true :=
  join 1192960 512 1024 range2330 span2331_2333

theorem span2334_2336 : coveredStarts anchor 1024 1195008 (witness.drop 1195008) = true :=
  join 1195008 512 512 range2334 range2335

theorem span2333_2336 : coveredStarts anchor 1536 1194496 (witness.drop 1194496) = true :=
  join 1194496 512 1024 range2333 span2334_2336

theorem span2330_2336 : coveredStarts anchor 3072 1192960 (witness.drop 1192960) = true :=
  join 1192960 1536 1536 span2330_2333 span2333_2336

theorem span2337_2339 : coveredStarts anchor 1024 1196544 (witness.drop 1196544) = true :=
  join 1196544 512 512 range2337 range2338

theorem span2336_2339 : coveredStarts anchor 1536 1196032 (witness.drop 1196032) = true :=
  join 1196032 512 1024 range2336 span2337_2339

theorem span2339_2341 : coveredStarts anchor 1024 1197568 (witness.drop 1197568) = true :=
  join 1197568 512 512 range2339 range2340

theorem span2341_2343 : coveredStarts anchor 1024 1198592 (witness.drop 1198592) = true :=
  join 1198592 512 512 range2341 range2342

theorem span2339_2343 : coveredStarts anchor 2048 1197568 (witness.drop 1197568) = true :=
  join 1197568 1024 1024 span2339_2341 span2341_2343

theorem span2336_2343 : coveredStarts anchor 3584 1196032 (witness.drop 1196032) = true :=
  join 1196032 1536 2048 span2336_2339 span2339_2343

theorem span2330_2343 : coveredStarts anchor 6656 1192960 (witness.drop 1192960) = true :=
  join 1192960 3072 3584 span2330_2336 span2336_2343

theorem span2344_2346 : coveredStarts anchor 1024 1200128 (witness.drop 1200128) = true :=
  join 1200128 512 512 range2344 range2345

theorem span2343_2346 : coveredStarts anchor 1536 1199616 (witness.drop 1199616) = true :=
  join 1199616 512 1024 range2343 span2344_2346

theorem span2347_2349 : coveredStarts anchor 1024 1201664 (witness.drop 1201664) = true :=
  join 1201664 512 512 range2347 range2348

theorem span2346_2349 : coveredStarts anchor 1536 1201152 (witness.drop 1201152) = true :=
  join 1201152 512 1024 range2346 span2347_2349

theorem span2343_2349 : coveredStarts anchor 3072 1199616 (witness.drop 1199616) = true :=
  join 1199616 1536 1536 span2343_2346 span2346_2349

theorem span2350_2352 : coveredStarts anchor 1024 1203200 (witness.drop 1203200) = true :=
  join 1203200 512 512 range2350 range2351

theorem span2349_2352 : coveredStarts anchor 1536 1202688 (witness.drop 1202688) = true :=
  join 1202688 512 1024 range2349 span2350_2352

theorem span2352_2354 : coveredStarts anchor 1024 1204224 (witness.drop 1204224) = true :=
  join 1204224 512 512 range2352 range2353

theorem span2354_2356 : coveredStarts anchor 1024 1205248 (witness.drop 1205248) = true :=
  join 1205248 512 512 range2354 range2355

theorem span2352_2356 : coveredStarts anchor 2048 1204224 (witness.drop 1204224) = true :=
  join 1204224 1024 1024 span2352_2354 span2354_2356

theorem span2349_2356 : coveredStarts anchor 3584 1202688 (witness.drop 1202688) = true :=
  join 1202688 1536 2048 span2349_2352 span2352_2356

theorem span2343_2356 : coveredStarts anchor 6656 1199616 (witness.drop 1199616) = true :=
  join 1199616 3072 3584 span2343_2349 span2349_2356

theorem span2330_2356 : coveredStarts anchor 13312 1192960 (witness.drop 1192960) = true :=
  join 1192960 6656 6656 span2330_2343 span2343_2356

theorem span2357_2359 : coveredStarts anchor 1024 1206784 (witness.drop 1206784) = true :=
  join 1206784 512 512 range2357 range2358

theorem span2356_2359 : coveredStarts anchor 1536 1206272 (witness.drop 1206272) = true :=
  join 1206272 512 1024 range2356 span2357_2359

theorem span2360_2362 : coveredStarts anchor 1024 1208320 (witness.drop 1208320) = true :=
  join 1208320 512 512 range2360 range2361

theorem span2359_2362 : coveredStarts anchor 1536 1207808 (witness.drop 1207808) = true :=
  join 1207808 512 1024 range2359 span2360_2362

theorem span2356_2362 : coveredStarts anchor 3072 1206272 (witness.drop 1206272) = true :=
  join 1206272 1536 1536 span2356_2359 span2359_2362

theorem span2363_2365 : coveredStarts anchor 1024 1209856 (witness.drop 1209856) = true :=
  join 1209856 512 512 range2363 range2364

theorem span2362_2365 : coveredStarts anchor 1536 1209344 (witness.drop 1209344) = true :=
  join 1209344 512 1024 range2362 span2363_2365

theorem span2365_2367 : coveredStarts anchor 1024 1210880 (witness.drop 1210880) = true :=
  join 1210880 512 512 range2365 range2366

theorem span2367_2369 : coveredStarts anchor 1024 1211904 (witness.drop 1211904) = true :=
  join 1211904 512 512 range2367 range2368

theorem span2365_2369 : coveredStarts anchor 2048 1210880 (witness.drop 1210880) = true :=
  join 1210880 1024 1024 span2365_2367 span2367_2369

theorem span2362_2369 : coveredStarts anchor 3584 1209344 (witness.drop 1209344) = true :=
  join 1209344 1536 2048 span2362_2365 span2365_2369

theorem span2356_2369 : coveredStarts anchor 6656 1206272 (witness.drop 1206272) = true :=
  join 1206272 3072 3584 span2356_2362 span2362_2369

theorem span2370_2372 : coveredStarts anchor 1024 1213440 (witness.drop 1213440) = true :=
  join 1213440 512 512 range2370 range2371

theorem span2369_2372 : coveredStarts anchor 1536 1212928 (witness.drop 1212928) = true :=
  join 1212928 512 1024 range2369 span2370_2372

theorem span2372_2374 : coveredStarts anchor 1024 1214464 (witness.drop 1214464) = true :=
  join 1214464 512 512 range2372 range2373

theorem span2374_2376 : coveredStarts anchor 1024 1215488 (witness.drop 1215488) = true :=
  join 1215488 512 512 range2374 range2375

theorem span2372_2376 : coveredStarts anchor 2048 1214464 (witness.drop 1214464) = true :=
  join 1214464 1024 1024 span2372_2374 span2374_2376

theorem span2369_2376 : coveredStarts anchor 3584 1212928 (witness.drop 1212928) = true :=
  join 1212928 1536 2048 span2369_2372 span2372_2376

theorem span2377_2379 : coveredStarts anchor 1024 1217024 (witness.drop 1217024) = true :=
  join 1217024 512 512 range2377 range2378

theorem span2376_2379 : coveredStarts anchor 1536 1216512 (witness.drop 1216512) = true :=
  join 1216512 512 1024 range2376 span2377_2379

theorem span2379_2381 : coveredStarts anchor 1024 1218048 (witness.drop 1218048) = true :=
  join 1218048 512 512 range2379 range2380

theorem span2381_2383 : coveredStarts anchor 1024 1219072 (witness.drop 1219072) = true :=
  join 1219072 512 512 range2381 range2382

theorem span2379_2383 : coveredStarts anchor 2048 1218048 (witness.drop 1218048) = true :=
  join 1218048 1024 1024 span2379_2381 span2381_2383

theorem span2376_2383 : coveredStarts anchor 3584 1216512 (witness.drop 1216512) = true :=
  join 1216512 1536 2048 span2376_2379 span2379_2383

theorem span2369_2383 : coveredStarts anchor 7168 1212928 (witness.drop 1212928) = true :=
  join 1212928 3584 3584 span2369_2376 span2376_2383

theorem span2356_2383 : coveredStarts anchor 13824 1206272 (witness.drop 1206272) = true :=
  join 1206272 6656 7168 span2356_2369 span2369_2383

theorem span2330_2383 : coveredStarts anchor 27136 1192960 (witness.drop 1192960) = true :=
  join 1192960 13312 13824 span2330_2356 span2356_2383

theorem span2384_2386 : coveredStarts anchor 1024 1220608 (witness.drop 1220608) = true :=
  join 1220608 512 512 range2384 range2385

theorem span2383_2386 : coveredStarts anchor 1536 1220096 (witness.drop 1220096) = true :=
  join 1220096 512 1024 range2383 span2384_2386

theorem span2387_2389 : coveredStarts anchor 1024 1222144 (witness.drop 1222144) = true :=
  join 1222144 512 512 range2387 range2388

theorem span2386_2389 : coveredStarts anchor 1536 1221632 (witness.drop 1221632) = true :=
  join 1221632 512 1024 range2386 span2387_2389

theorem span2383_2389 : coveredStarts anchor 3072 1220096 (witness.drop 1220096) = true :=
  join 1220096 1536 1536 span2383_2386 span2386_2389

theorem span2390_2392 : coveredStarts anchor 1024 1223680 (witness.drop 1223680) = true :=
  join 1223680 512 512 range2390 range2391

theorem span2389_2392 : coveredStarts anchor 1536 1223168 (witness.drop 1223168) = true :=
  join 1223168 512 1024 range2389 span2390_2392

theorem span2392_2394 : coveredStarts anchor 1024 1224704 (witness.drop 1224704) = true :=
  join 1224704 512 512 range2392 range2393

theorem span2394_2396 : coveredStarts anchor 1024 1225728 (witness.drop 1225728) = true :=
  join 1225728 512 512 range2394 range2395

theorem span2392_2396 : coveredStarts anchor 2048 1224704 (witness.drop 1224704) = true :=
  join 1224704 1024 1024 span2392_2394 span2394_2396

theorem span2389_2396 : coveredStarts anchor 3584 1223168 (witness.drop 1223168) = true :=
  join 1223168 1536 2048 span2389_2392 span2392_2396

theorem span2383_2396 : coveredStarts anchor 6656 1220096 (witness.drop 1220096) = true :=
  join 1220096 3072 3584 span2383_2389 span2389_2396

theorem span2397_2399 : coveredStarts anchor 1024 1227264 (witness.drop 1227264) = true :=
  join 1227264 512 512 range2397 range2398

theorem span2396_2399 : coveredStarts anchor 1536 1226752 (witness.drop 1226752) = true :=
  join 1226752 512 1024 range2396 span2397_2399

theorem span2400_2402 : coveredStarts anchor 1024 1228800 (witness.drop 1228800) = true :=
  join 1228800 512 512 range2400 range2401

theorem span2399_2402 : coveredStarts anchor 1536 1228288 (witness.drop 1228288) = true :=
  join 1228288 512 1024 range2399 span2400_2402

theorem span2396_2402 : coveredStarts anchor 3072 1226752 (witness.drop 1226752) = true :=
  join 1226752 1536 1536 span2396_2399 span2399_2402

theorem span2403_2405 : coveredStarts anchor 1024 1230336 (witness.drop 1230336) = true :=
  join 1230336 512 512 range2403 range2404

theorem span2402_2405 : coveredStarts anchor 1536 1229824 (witness.drop 1229824) = true :=
  join 1229824 512 1024 range2402 span2403_2405

theorem span2405_2407 : coveredStarts anchor 1024 1231360 (witness.drop 1231360) = true :=
  join 1231360 512 512 range2405 range2406

theorem span2407_2409 : coveredStarts anchor 1024 1232384 (witness.drop 1232384) = true :=
  join 1232384 512 512 range2407 range2408

theorem span2405_2409 : coveredStarts anchor 2048 1231360 (witness.drop 1231360) = true :=
  join 1231360 1024 1024 span2405_2407 span2407_2409

theorem span2402_2409 : coveredStarts anchor 3584 1229824 (witness.drop 1229824) = true :=
  join 1229824 1536 2048 span2402_2405 span2405_2409

theorem span2396_2409 : coveredStarts anchor 6656 1226752 (witness.drop 1226752) = true :=
  join 1226752 3072 3584 span2396_2402 span2402_2409

theorem span2383_2409 : coveredStarts anchor 13312 1220096 (witness.drop 1220096) = true :=
  join 1220096 6656 6656 span2383_2396 span2396_2409

theorem span2410_2412 : coveredStarts anchor 1024 1233920 (witness.drop 1233920) = true :=
  join 1233920 512 512 range2410 range2411

theorem span2409_2412 : coveredStarts anchor 1536 1233408 (witness.drop 1233408) = true :=
  join 1233408 512 1024 range2409 span2410_2412

theorem span2413_2415 : coveredStarts anchor 1024 1235456 (witness.drop 1235456) = true :=
  join 1235456 512 512 range2413 range2414

theorem span2412_2415 : coveredStarts anchor 1536 1234944 (witness.drop 1234944) = true :=
  join 1234944 512 1024 range2412 span2413_2415

theorem span2409_2415 : coveredStarts anchor 3072 1233408 (witness.drop 1233408) = true :=
  join 1233408 1536 1536 span2409_2412 span2412_2415

theorem span2416_2418 : coveredStarts anchor 1024 1236992 (witness.drop 1236992) = true :=
  join 1236992 512 512 range2416 range2417

theorem span2415_2418 : coveredStarts anchor 1536 1236480 (witness.drop 1236480) = true :=
  join 1236480 512 1024 range2415 span2416_2418

theorem span2418_2420 : coveredStarts anchor 1024 1238016 (witness.drop 1238016) = true :=
  join 1238016 512 512 range2418 range2419

theorem span2420_2422 : coveredStarts anchor 1024 1239040 (witness.drop 1239040) = true :=
  join 1239040 512 512 range2420 range2421

theorem span2418_2422 : coveredStarts anchor 2048 1238016 (witness.drop 1238016) = true :=
  join 1238016 1024 1024 span2418_2420 span2420_2422

theorem span2415_2422 : coveredStarts anchor 3584 1236480 (witness.drop 1236480) = true :=
  join 1236480 1536 2048 span2415_2418 span2418_2422

theorem span2409_2422 : coveredStarts anchor 6656 1233408 (witness.drop 1233408) = true :=
  join 1233408 3072 3584 span2409_2415 span2415_2422

theorem span2423_2425 : coveredStarts anchor 1024 1240576 (witness.drop 1240576) = true :=
  join 1240576 512 512 range2423 range2424

theorem span2422_2425 : coveredStarts anchor 1536 1240064 (witness.drop 1240064) = true :=
  join 1240064 512 1024 range2422 span2423_2425

theorem span2425_2427 : coveredStarts anchor 1024 1241600 (witness.drop 1241600) = true :=
  join 1241600 512 512 range2425 range2426

theorem span2427_2429 : coveredStarts anchor 1024 1242624 (witness.drop 1242624) = true :=
  join 1242624 512 512 range2427 range2428

theorem span2425_2429 : coveredStarts anchor 2048 1241600 (witness.drop 1241600) = true :=
  join 1241600 1024 1024 span2425_2427 span2427_2429

theorem span2422_2429 : coveredStarts anchor 3584 1240064 (witness.drop 1240064) = true :=
  join 1240064 1536 2048 span2422_2425 span2425_2429

theorem span2430_2432 : coveredStarts anchor 1024 1244160 (witness.drop 1244160) = true :=
  join 1244160 512 512 range2430 range2431

theorem span2429_2432 : coveredStarts anchor 1536 1243648 (witness.drop 1243648) = true :=
  join 1243648 512 1024 range2429 span2430_2432

theorem span2432_2434 : coveredStarts anchor 1024 1245184 (witness.drop 1245184) = true :=
  join 1245184 512 512 range2432 range2433

theorem span2434_2436 : coveredStarts anchor 1024 1246208 (witness.drop 1246208) = true :=
  join 1246208 512 512 range2434 range2435

theorem span2432_2436 : coveredStarts anchor 2048 1245184 (witness.drop 1245184) = true :=
  join 1245184 1024 1024 span2432_2434 span2434_2436

theorem span2429_2436 : coveredStarts anchor 3584 1243648 (witness.drop 1243648) = true :=
  join 1243648 1536 2048 span2429_2432 span2432_2436

theorem span2422_2436 : coveredStarts anchor 7168 1240064 (witness.drop 1240064) = true :=
  join 1240064 3584 3584 span2422_2429 span2429_2436

theorem span2409_2436 : coveredStarts anchor 13824 1233408 (witness.drop 1233408) = true :=
  join 1233408 6656 7168 span2409_2422 span2422_2436

theorem span2383_2436 : coveredStarts anchor 27136 1220096 (witness.drop 1220096) = true :=
  join 1220096 13312 13824 span2383_2409 span2409_2436

theorem span2330_2436 : coveredStarts anchor 54272 1192960 (witness.drop 1192960) = true :=
  join 1192960 27136 27136 span2330_2383 span2383_2436

theorem span2437_2439 : coveredStarts anchor 1024 1247744 (witness.drop 1247744) = true :=
  join 1247744 512 512 range2437 range2438

theorem span2436_2439 : coveredStarts anchor 1536 1247232 (witness.drop 1247232) = true :=
  join 1247232 512 1024 range2436 span2437_2439

theorem span2440_2442 : coveredStarts anchor 1024 1249280 (witness.drop 1249280) = true :=
  join 1249280 512 512 range2440 range2441

theorem span2439_2442 : coveredStarts anchor 1536 1248768 (witness.drop 1248768) = true :=
  join 1248768 512 1024 range2439 span2440_2442

theorem span2436_2442 : coveredStarts anchor 3072 1247232 (witness.drop 1247232) = true :=
  join 1247232 1536 1536 span2436_2439 span2439_2442

theorem span2443_2445 : coveredStarts anchor 1024 1250816 (witness.drop 1250816) = true :=
  join 1250816 512 512 range2443 range2444

theorem span2442_2445 : coveredStarts anchor 1536 1250304 (witness.drop 1250304) = true :=
  join 1250304 512 1024 range2442 span2443_2445

theorem span2445_2447 : coveredStarts anchor 1024 1251840 (witness.drop 1251840) = true :=
  join 1251840 512 512 range2445 range2446

theorem span2447_2449 : coveredStarts anchor 1024 1252864 (witness.drop 1252864) = true :=
  join 1252864 512 512 range2447 range2448

theorem span2445_2449 : coveredStarts anchor 2048 1251840 (witness.drop 1251840) = true :=
  join 1251840 1024 1024 span2445_2447 span2447_2449

theorem span2442_2449 : coveredStarts anchor 3584 1250304 (witness.drop 1250304) = true :=
  join 1250304 1536 2048 span2442_2445 span2445_2449

theorem span2436_2449 : coveredStarts anchor 6656 1247232 (witness.drop 1247232) = true :=
  join 1247232 3072 3584 span2436_2442 span2442_2449

theorem span2450_2452 : coveredStarts anchor 1024 1254400 (witness.drop 1254400) = true :=
  join 1254400 512 512 range2450 range2451

theorem span2449_2452 : coveredStarts anchor 1536 1253888 (witness.drop 1253888) = true :=
  join 1253888 512 1024 range2449 span2450_2452

theorem span2453_2455 : coveredStarts anchor 1024 1255936 (witness.drop 1255936) = true :=
  join 1255936 512 512 range2453 range2454

theorem span2452_2455 : coveredStarts anchor 1536 1255424 (witness.drop 1255424) = true :=
  join 1255424 512 1024 range2452 span2453_2455

theorem span2449_2455 : coveredStarts anchor 3072 1253888 (witness.drop 1253888) = true :=
  join 1253888 1536 1536 span2449_2452 span2452_2455

theorem span2456_2458 : coveredStarts anchor 1024 1257472 (witness.drop 1257472) = true :=
  join 1257472 512 512 range2456 range2457

theorem span2455_2458 : coveredStarts anchor 1536 1256960 (witness.drop 1256960) = true :=
  join 1256960 512 1024 range2455 span2456_2458

theorem span2458_2460 : coveredStarts anchor 1024 1258496 (witness.drop 1258496) = true :=
  join 1258496 512 512 range2458 range2459

theorem span2460_2462 : coveredStarts anchor 1024 1259520 (witness.drop 1259520) = true :=
  join 1259520 512 512 range2460 range2461

theorem span2458_2462 : coveredStarts anchor 2048 1258496 (witness.drop 1258496) = true :=
  join 1258496 1024 1024 span2458_2460 span2460_2462

theorem span2455_2462 : coveredStarts anchor 3584 1256960 (witness.drop 1256960) = true :=
  join 1256960 1536 2048 span2455_2458 span2458_2462

theorem span2449_2462 : coveredStarts anchor 6656 1253888 (witness.drop 1253888) = true :=
  join 1253888 3072 3584 span2449_2455 span2455_2462

theorem span2436_2462 : coveredStarts anchor 13312 1247232 (witness.drop 1247232) = true :=
  join 1247232 6656 6656 span2436_2449 span2449_2462

theorem span2463_2465 : coveredStarts anchor 1024 1261056 (witness.drop 1261056) = true :=
  join 1261056 512 512 range2463 range2464

theorem span2462_2465 : coveredStarts anchor 1536 1260544 (witness.drop 1260544) = true :=
  join 1260544 512 1024 range2462 span2463_2465

theorem span2466_2468 : coveredStarts anchor 1024 1262592 (witness.drop 1262592) = true :=
  join 1262592 512 512 range2466 range2467

theorem span2465_2468 : coveredStarts anchor 1536 1262080 (witness.drop 1262080) = true :=
  join 1262080 512 1024 range2465 span2466_2468

theorem span2462_2468 : coveredStarts anchor 3072 1260544 (witness.drop 1260544) = true :=
  join 1260544 1536 1536 span2462_2465 span2465_2468

theorem span2469_2471 : coveredStarts anchor 1024 1264128 (witness.drop 1264128) = true :=
  join 1264128 512 512 range2469 range2470

theorem span2468_2471 : coveredStarts anchor 1536 1263616 (witness.drop 1263616) = true :=
  join 1263616 512 1024 range2468 span2469_2471

theorem span2471_2473 : coveredStarts anchor 1024 1265152 (witness.drop 1265152) = true :=
  join 1265152 512 512 range2471 range2472

theorem span2473_2475 : coveredStarts anchor 1024 1266176 (witness.drop 1266176) = true :=
  join 1266176 512 512 range2473 range2474

theorem span2471_2475 : coveredStarts anchor 2048 1265152 (witness.drop 1265152) = true :=
  join 1265152 1024 1024 span2471_2473 span2473_2475

theorem span2468_2475 : coveredStarts anchor 3584 1263616 (witness.drop 1263616) = true :=
  join 1263616 1536 2048 span2468_2471 span2471_2475

theorem span2462_2475 : coveredStarts anchor 6656 1260544 (witness.drop 1260544) = true :=
  join 1260544 3072 3584 span2462_2468 span2468_2475

theorem span2476_2478 : coveredStarts anchor 1024 1267712 (witness.drop 1267712) = true :=
  join 1267712 512 512 range2476 range2477

theorem span2475_2478 : coveredStarts anchor 1536 1267200 (witness.drop 1267200) = true :=
  join 1267200 512 1024 range2475 span2476_2478

theorem span2478_2480 : coveredStarts anchor 1024 1268736 (witness.drop 1268736) = true :=
  join 1268736 512 512 range2478 range2479

theorem span2480_2482 : coveredStarts anchor 1024 1269760 (witness.drop 1269760) = true :=
  join 1269760 512 512 range2480 range2481

theorem span2478_2482 : coveredStarts anchor 2048 1268736 (witness.drop 1268736) = true :=
  join 1268736 1024 1024 span2478_2480 span2480_2482

theorem span2475_2482 : coveredStarts anchor 3584 1267200 (witness.drop 1267200) = true :=
  join 1267200 1536 2048 span2475_2478 span2478_2482

theorem span2483_2485 : coveredStarts anchor 1024 1271296 (witness.drop 1271296) = true :=
  join 1271296 512 512 range2483 range2484

theorem span2482_2485 : coveredStarts anchor 1536 1270784 (witness.drop 1270784) = true :=
  join 1270784 512 1024 range2482 span2483_2485

theorem span2485_2487 : coveredStarts anchor 1024 1272320 (witness.drop 1272320) = true :=
  join 1272320 512 512 range2485 range2486

theorem span2487_2489 : coveredStarts anchor 1024 1273344 (witness.drop 1273344) = true :=
  join 1273344 512 512 range2487 range2488

theorem span2485_2489 : coveredStarts anchor 2048 1272320 (witness.drop 1272320) = true :=
  join 1272320 1024 1024 span2485_2487 span2487_2489

theorem span2482_2489 : coveredStarts anchor 3584 1270784 (witness.drop 1270784) = true :=
  join 1270784 1536 2048 span2482_2485 span2485_2489

theorem span2475_2489 : coveredStarts anchor 7168 1267200 (witness.drop 1267200) = true :=
  join 1267200 3584 3584 span2475_2482 span2482_2489

theorem span2462_2489 : coveredStarts anchor 13824 1260544 (witness.drop 1260544) = true :=
  join 1260544 6656 7168 span2462_2475 span2475_2489

theorem span2436_2489 : coveredStarts anchor 27136 1247232 (witness.drop 1247232) = true :=
  join 1247232 13312 13824 span2436_2462 span2462_2489

theorem span2490_2492 : coveredStarts anchor 1024 1274880 (witness.drop 1274880) = true :=
  join 1274880 512 512 range2490 range2491

theorem span2489_2492 : coveredStarts anchor 1536 1274368 (witness.drop 1274368) = true :=
  join 1274368 512 1024 range2489 span2490_2492

theorem span2493_2495 : coveredStarts anchor 1024 1276416 (witness.drop 1276416) = true :=
  join 1276416 512 512 range2493 range2494

theorem span2492_2495 : coveredStarts anchor 1536 1275904 (witness.drop 1275904) = true :=
  join 1275904 512 1024 range2492 span2493_2495

theorem span2489_2495 : coveredStarts anchor 3072 1274368 (witness.drop 1274368) = true :=
  join 1274368 1536 1536 span2489_2492 span2492_2495

theorem span2496_2498 : coveredStarts anchor 1024 1277952 (witness.drop 1277952) = true :=
  join 1277952 512 512 range2496 range2497

theorem span2495_2498 : coveredStarts anchor 1536 1277440 (witness.drop 1277440) = true :=
  join 1277440 512 1024 range2495 span2496_2498

theorem span2498_2500 : coveredStarts anchor 1024 1278976 (witness.drop 1278976) = true :=
  join 1278976 512 512 range2498 range2499

theorem span2500_2502 : coveredStarts anchor 1024 1280000 (witness.drop 1280000) = true :=
  join 1280000 512 512 range2500 range2501

theorem span2498_2502 : coveredStarts anchor 2048 1278976 (witness.drop 1278976) = true :=
  join 1278976 1024 1024 span2498_2500 span2500_2502

theorem span2495_2502 : coveredStarts anchor 3584 1277440 (witness.drop 1277440) = true :=
  join 1277440 1536 2048 span2495_2498 span2498_2502

theorem span2489_2502 : coveredStarts anchor 6656 1274368 (witness.drop 1274368) = true :=
  join 1274368 3072 3584 span2489_2495 span2495_2502

theorem span2503_2505 : coveredStarts anchor 1024 1281536 (witness.drop 1281536) = true :=
  join 1281536 512 512 range2503 range2504

theorem span2502_2505 : coveredStarts anchor 1536 1281024 (witness.drop 1281024) = true :=
  join 1281024 512 1024 range2502 span2503_2505

theorem span2506_2508 : coveredStarts anchor 1024 1283072 (witness.drop 1283072) = true :=
  join 1283072 512 512 range2506 range2507

theorem span2505_2508 : coveredStarts anchor 1536 1282560 (witness.drop 1282560) = true :=
  join 1282560 512 1024 range2505 span2506_2508

theorem span2502_2508 : coveredStarts anchor 3072 1281024 (witness.drop 1281024) = true :=
  join 1281024 1536 1536 span2502_2505 span2505_2508

theorem span2509_2511 : coveredStarts anchor 1024 1284608 (witness.drop 1284608) = true :=
  join 1284608 512 512 range2509 range2510

theorem span2508_2511 : coveredStarts anchor 1536 1284096 (witness.drop 1284096) = true :=
  join 1284096 512 1024 range2508 span2509_2511

theorem span2511_2513 : coveredStarts anchor 1024 1285632 (witness.drop 1285632) = true :=
  join 1285632 512 512 range2511 range2512

theorem span2513_2515 : coveredStarts anchor 1024 1286656 (witness.drop 1286656) = true :=
  join 1286656 512 512 range2513 range2514

theorem span2511_2515 : coveredStarts anchor 2048 1285632 (witness.drop 1285632) = true :=
  join 1285632 1024 1024 span2511_2513 span2513_2515

theorem span2508_2515 : coveredStarts anchor 3584 1284096 (witness.drop 1284096) = true :=
  join 1284096 1536 2048 span2508_2511 span2511_2515

theorem span2502_2515 : coveredStarts anchor 6656 1281024 (witness.drop 1281024) = true :=
  join 1281024 3072 3584 span2502_2508 span2508_2515

theorem span2489_2515 : coveredStarts anchor 13312 1274368 (witness.drop 1274368) = true :=
  join 1274368 6656 6656 span2489_2502 span2502_2515

theorem span2516_2518 : coveredStarts anchor 1024 1288192 (witness.drop 1288192) = true :=
  join 1288192 512 512 range2516 range2517

theorem span2515_2518 : coveredStarts anchor 1536 1287680 (witness.drop 1287680) = true :=
  join 1287680 512 1024 range2515 span2516_2518

theorem span2519_2521 : coveredStarts anchor 1024 1289728 (witness.drop 1289728) = true :=
  join 1289728 512 512 range2519 range2520

theorem span2518_2521 : coveredStarts anchor 1536 1289216 (witness.drop 1289216) = true :=
  join 1289216 512 1024 range2518 span2519_2521

theorem span2515_2521 : coveredStarts anchor 3072 1287680 (witness.drop 1287680) = true :=
  join 1287680 1536 1536 span2515_2518 span2518_2521

theorem span2522_2524 : coveredStarts anchor 1024 1291264 (witness.drop 1291264) = true :=
  join 1291264 512 512 range2522 range2523

theorem span2521_2524 : coveredStarts anchor 1536 1290752 (witness.drop 1290752) = true :=
  join 1290752 512 1024 range2521 span2522_2524

theorem span2524_2526 : coveredStarts anchor 1024 1292288 (witness.drop 1292288) = true :=
  join 1292288 512 512 range2524 range2525

theorem span2526_2528 : coveredStarts anchor 1024 1293312 (witness.drop 1293312) = true :=
  join 1293312 512 512 range2526 range2527

theorem span2524_2528 : coveredStarts anchor 2048 1292288 (witness.drop 1292288) = true :=
  join 1292288 1024 1024 span2524_2526 span2526_2528

theorem span2521_2528 : coveredStarts anchor 3584 1290752 (witness.drop 1290752) = true :=
  join 1290752 1536 2048 span2521_2524 span2524_2528

theorem span2515_2528 : coveredStarts anchor 6656 1287680 (witness.drop 1287680) = true :=
  join 1287680 3072 3584 span2515_2521 span2521_2528

theorem span2529_2531 : coveredStarts anchor 1024 1294848 (witness.drop 1294848) = true :=
  join 1294848 512 512 range2529 range2530

theorem span2528_2531 : coveredStarts anchor 1536 1294336 (witness.drop 1294336) = true :=
  join 1294336 512 1024 range2528 span2529_2531

theorem span2531_2533 : coveredStarts anchor 1024 1295872 (witness.drop 1295872) = true :=
  join 1295872 512 512 range2531 range2532

theorem span2533_2535 : coveredStarts anchor 1024 1296896 (witness.drop 1296896) = true :=
  join 1296896 512 512 range2533 range2534

theorem span2531_2535 : coveredStarts anchor 2048 1295872 (witness.drop 1295872) = true :=
  join 1295872 1024 1024 span2531_2533 span2533_2535

theorem span2528_2535 : coveredStarts anchor 3584 1294336 (witness.drop 1294336) = true :=
  join 1294336 1536 2048 span2528_2531 span2531_2535

theorem span2536_2538 : coveredStarts anchor 1024 1298432 (witness.drop 1298432) = true :=
  join 1298432 512 512 range2536 range2537

theorem span2535_2538 : coveredStarts anchor 1536 1297920 (witness.drop 1297920) = true :=
  join 1297920 512 1024 range2535 span2536_2538

theorem span2538_2540 : coveredStarts anchor 1024 1299456 (witness.drop 1299456) = true :=
  join 1299456 512 512 range2538 range2539

theorem span2540_2542 : coveredStarts anchor 1024 1300480 (witness.drop 1300480) = true :=
  join 1300480 512 512 range2540 range2541

theorem span2538_2542 : coveredStarts anchor 2048 1299456 (witness.drop 1299456) = true :=
  join 1299456 1024 1024 span2538_2540 span2540_2542

theorem span2535_2542 : coveredStarts anchor 3584 1297920 (witness.drop 1297920) = true :=
  join 1297920 1536 2048 span2535_2538 span2538_2542

theorem span2528_2542 : coveredStarts anchor 7168 1294336 (witness.drop 1294336) = true :=
  join 1294336 3584 3584 span2528_2535 span2535_2542

theorem span2515_2542 : coveredStarts anchor 13824 1287680 (witness.drop 1287680) = true :=
  join 1287680 6656 7168 span2515_2528 span2528_2542

theorem span2489_2542 : coveredStarts anchor 27136 1274368 (witness.drop 1274368) = true :=
  join 1274368 13312 13824 span2489_2515 span2515_2542

theorem span2436_2542 : coveredStarts anchor 54272 1247232 (witness.drop 1247232) = true :=
  join 1247232 27136 27136 span2436_2489 span2489_2542

theorem span2330_2542 : coveredStarts anchor 108544 1192960 (witness.drop 1192960) = true :=
  join 1192960 54272 54272 span2330_2436 span2436_2542

theorem span2118_2542 : coveredStarts anchor 217088 1084416 (witness.drop 1084416) = true :=
  join 1084416 108544 108544 span2118_2330 span2330_2542

theorem span1695_2542 : coveredStarts anchor 433664 867840 (witness.drop 867840) = true :=
  join 867840 216576 217088 span1695_2118 span2118_2542

theorem span2543_2545 : coveredStarts anchor 1024 1302016 (witness.drop 1302016) = true :=
  join 1302016 512 512 range2543 range2544

theorem span2542_2545 : coveredStarts anchor 1536 1301504 (witness.drop 1301504) = true :=
  join 1301504 512 1024 range2542 span2543_2545

theorem span2546_2548 : coveredStarts anchor 1024 1303552 (witness.drop 1303552) = true :=
  join 1303552 512 512 range2546 range2547

theorem span2545_2548 : coveredStarts anchor 1536 1303040 (witness.drop 1303040) = true :=
  join 1303040 512 1024 range2545 span2546_2548

theorem span2542_2548 : coveredStarts anchor 3072 1301504 (witness.drop 1301504) = true :=
  join 1301504 1536 1536 span2542_2545 span2545_2548

theorem span2549_2551 : coveredStarts anchor 1024 1305088 (witness.drop 1305088) = true :=
  join 1305088 512 512 range2549 range2550

theorem span2548_2551 : coveredStarts anchor 1536 1304576 (witness.drop 1304576) = true :=
  join 1304576 512 1024 range2548 span2549_2551

theorem span2551_2553 : coveredStarts anchor 1024 1306112 (witness.drop 1306112) = true :=
  join 1306112 512 512 range2551 range2552

theorem span2553_2555 : coveredStarts anchor 1024 1307136 (witness.drop 1307136) = true :=
  join 1307136 512 512 range2553 range2554

theorem span2551_2555 : coveredStarts anchor 2048 1306112 (witness.drop 1306112) = true :=
  join 1306112 1024 1024 span2551_2553 span2553_2555

theorem span2548_2555 : coveredStarts anchor 3584 1304576 (witness.drop 1304576) = true :=
  join 1304576 1536 2048 span2548_2551 span2551_2555

theorem span2542_2555 : coveredStarts anchor 6656 1301504 (witness.drop 1301504) = true :=
  join 1301504 3072 3584 span2542_2548 span2548_2555

theorem span2556_2558 : coveredStarts anchor 1024 1308672 (witness.drop 1308672) = true :=
  join 1308672 512 512 range2556 range2557

theorem span2555_2558 : coveredStarts anchor 1536 1308160 (witness.drop 1308160) = true :=
  join 1308160 512 1024 range2555 span2556_2558

theorem span2559_2561 : coveredStarts anchor 1024 1310208 (witness.drop 1310208) = true :=
  join 1310208 512 512 range2559 range2560

theorem span2558_2561 : coveredStarts anchor 1536 1309696 (witness.drop 1309696) = true :=
  join 1309696 512 1024 range2558 span2559_2561

theorem span2555_2561 : coveredStarts anchor 3072 1308160 (witness.drop 1308160) = true :=
  join 1308160 1536 1536 span2555_2558 span2558_2561

theorem span2562_2564 : coveredStarts anchor 1024 1311744 (witness.drop 1311744) = true :=
  join 1311744 512 512 range2562 range2563

theorem span2561_2564 : coveredStarts anchor 1536 1311232 (witness.drop 1311232) = true :=
  join 1311232 512 1024 range2561 span2562_2564

theorem span2564_2566 : coveredStarts anchor 1024 1312768 (witness.drop 1312768) = true :=
  join 1312768 512 512 range2564 range2565

theorem span2566_2568 : coveredStarts anchor 1024 1313792 (witness.drop 1313792) = true :=
  join 1313792 512 512 range2566 range2567

theorem span2564_2568 : coveredStarts anchor 2048 1312768 (witness.drop 1312768) = true :=
  join 1312768 1024 1024 span2564_2566 span2566_2568

end ZiminF37.Lower
