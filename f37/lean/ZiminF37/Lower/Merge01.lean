import ZiminF37.Lower.Merge00

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem span0260_0264 : coveredStarts anchor 2048 133120 (witness.drop 133120) = true :=
  join 133120 1024 1024 span0260_0262 span0262_0264

theorem span0257_0264 : coveredStarts anchor 3584 131584 (witness.drop 131584) = true :=
  join 131584 1536 2048 span0257_0260 span0260_0264

theorem span0250_0264 : coveredStarts anchor 7168 128000 (witness.drop 128000) = true :=
  join 128000 3584 3584 span0250_0257 span0257_0264

theorem span0237_0264 : coveredStarts anchor 13824 121344 (witness.drop 121344) = true :=
  join 121344 6656 7168 span0237_0250 span0250_0264

theorem span0211_0264 : coveredStarts anchor 27136 108032 (witness.drop 108032) = true :=
  join 108032 13312 13824 span0211_0237 span0237_0264

theorem span0265_0267 : coveredStarts anchor 1024 135680 (witness.drop 135680) = true :=
  join 135680 512 512 range0265 range0266

theorem span0264_0267 : coveredStarts anchor 1536 135168 (witness.drop 135168) = true :=
  join 135168 512 1024 range0264 span0265_0267

theorem span0268_0270 : coveredStarts anchor 1024 137216 (witness.drop 137216) = true :=
  join 137216 512 512 range0268 range0269

theorem span0267_0270 : coveredStarts anchor 1536 136704 (witness.drop 136704) = true :=
  join 136704 512 1024 range0267 span0268_0270

theorem span0264_0270 : coveredStarts anchor 3072 135168 (witness.drop 135168) = true :=
  join 135168 1536 1536 span0264_0267 span0267_0270

theorem span0271_0273 : coveredStarts anchor 1024 138752 (witness.drop 138752) = true :=
  join 138752 512 512 range0271 range0272

theorem span0270_0273 : coveredStarts anchor 1536 138240 (witness.drop 138240) = true :=
  join 138240 512 1024 range0270 span0271_0273

theorem span0273_0275 : coveredStarts anchor 1024 139776 (witness.drop 139776) = true :=
  join 139776 512 512 range0273 range0274

theorem span0275_0277 : coveredStarts anchor 1024 140800 (witness.drop 140800) = true :=
  join 140800 512 512 range0275 range0276

theorem span0273_0277 : coveredStarts anchor 2048 139776 (witness.drop 139776) = true :=
  join 139776 1024 1024 span0273_0275 span0275_0277

theorem span0270_0277 : coveredStarts anchor 3584 138240 (witness.drop 138240) = true :=
  join 138240 1536 2048 span0270_0273 span0273_0277

theorem span0264_0277 : coveredStarts anchor 6656 135168 (witness.drop 135168) = true :=
  join 135168 3072 3584 span0264_0270 span0270_0277

theorem span0278_0280 : coveredStarts anchor 1024 142336 (witness.drop 142336) = true :=
  join 142336 512 512 range0278 range0279

theorem span0277_0280 : coveredStarts anchor 1536 141824 (witness.drop 141824) = true :=
  join 141824 512 1024 range0277 span0278_0280

theorem span0281_0283 : coveredStarts anchor 1024 143872 (witness.drop 143872) = true :=
  join 143872 512 512 range0281 range0282

theorem span0280_0283 : coveredStarts anchor 1536 143360 (witness.drop 143360) = true :=
  join 143360 512 1024 range0280 span0281_0283

theorem span0277_0283 : coveredStarts anchor 3072 141824 (witness.drop 141824) = true :=
  join 141824 1536 1536 span0277_0280 span0280_0283

theorem span0284_0286 : coveredStarts anchor 1024 145408 (witness.drop 145408) = true :=
  join 145408 512 512 range0284 range0285

theorem span0283_0286 : coveredStarts anchor 1536 144896 (witness.drop 144896) = true :=
  join 144896 512 1024 range0283 span0284_0286

theorem span0286_0288 : coveredStarts anchor 1024 146432 (witness.drop 146432) = true :=
  join 146432 512 512 range0286 range0287

theorem span0288_0290 : coveredStarts anchor 1024 147456 (witness.drop 147456) = true :=
  join 147456 512 512 range0288 range0289

theorem span0286_0290 : coveredStarts anchor 2048 146432 (witness.drop 146432) = true :=
  join 146432 1024 1024 span0286_0288 span0288_0290

theorem span0283_0290 : coveredStarts anchor 3584 144896 (witness.drop 144896) = true :=
  join 144896 1536 2048 span0283_0286 span0286_0290

theorem span0277_0290 : coveredStarts anchor 6656 141824 (witness.drop 141824) = true :=
  join 141824 3072 3584 span0277_0283 span0283_0290

theorem span0264_0290 : coveredStarts anchor 13312 135168 (witness.drop 135168) = true :=
  join 135168 6656 6656 span0264_0277 span0277_0290

theorem span0291_0293 : coveredStarts anchor 1024 148992 (witness.drop 148992) = true :=
  join 148992 512 512 range0291 range0292

theorem span0290_0293 : coveredStarts anchor 1536 148480 (witness.drop 148480) = true :=
  join 148480 512 1024 range0290 span0291_0293

theorem span0294_0296 : coveredStarts anchor 1024 150528 (witness.drop 150528) = true :=
  join 150528 512 512 range0294 range0295

theorem span0293_0296 : coveredStarts anchor 1536 150016 (witness.drop 150016) = true :=
  join 150016 512 1024 range0293 span0294_0296

theorem span0290_0296 : coveredStarts anchor 3072 148480 (witness.drop 148480) = true :=
  join 148480 1536 1536 span0290_0293 span0293_0296

theorem span0297_0299 : coveredStarts anchor 1024 152064 (witness.drop 152064) = true :=
  join 152064 512 512 range0297 range0298

theorem span0296_0299 : coveredStarts anchor 1536 151552 (witness.drop 151552) = true :=
  join 151552 512 1024 range0296 span0297_0299

theorem span0299_0301 : coveredStarts anchor 1024 153088 (witness.drop 153088) = true :=
  join 153088 512 512 range0299 range0300

theorem span0301_0303 : coveredStarts anchor 1024 154112 (witness.drop 154112) = true :=
  join 154112 512 512 range0301 range0302

theorem span0299_0303 : coveredStarts anchor 2048 153088 (witness.drop 153088) = true :=
  join 153088 1024 1024 span0299_0301 span0301_0303

theorem span0296_0303 : coveredStarts anchor 3584 151552 (witness.drop 151552) = true :=
  join 151552 1536 2048 span0296_0299 span0299_0303

theorem span0290_0303 : coveredStarts anchor 6656 148480 (witness.drop 148480) = true :=
  join 148480 3072 3584 span0290_0296 span0296_0303

theorem span0304_0306 : coveredStarts anchor 1024 155648 (witness.drop 155648) = true :=
  join 155648 512 512 range0304 range0305

theorem span0303_0306 : coveredStarts anchor 1536 155136 (witness.drop 155136) = true :=
  join 155136 512 1024 range0303 span0304_0306

theorem span0306_0308 : coveredStarts anchor 1024 156672 (witness.drop 156672) = true :=
  join 156672 512 512 range0306 range0307

theorem span0308_0310 : coveredStarts anchor 1024 157696 (witness.drop 157696) = true :=
  join 157696 512 512 range0308 range0309

theorem span0306_0310 : coveredStarts anchor 2048 156672 (witness.drop 156672) = true :=
  join 156672 1024 1024 span0306_0308 span0308_0310

theorem span0303_0310 : coveredStarts anchor 3584 155136 (witness.drop 155136) = true :=
  join 155136 1536 2048 span0303_0306 span0306_0310

theorem span0311_0313 : coveredStarts anchor 1024 159232 (witness.drop 159232) = true :=
  join 159232 512 512 range0311 range0312

theorem span0310_0313 : coveredStarts anchor 1536 158720 (witness.drop 158720) = true :=
  join 158720 512 1024 range0310 span0311_0313

theorem span0313_0315 : coveredStarts anchor 1024 160256 (witness.drop 160256) = true :=
  join 160256 512 512 range0313 range0314

theorem span0315_0317 : coveredStarts anchor 1024 161280 (witness.drop 161280) = true :=
  join 161280 512 512 range0315 range0316

theorem span0313_0317 : coveredStarts anchor 2048 160256 (witness.drop 160256) = true :=
  join 160256 1024 1024 span0313_0315 span0315_0317

theorem span0310_0317 : coveredStarts anchor 3584 158720 (witness.drop 158720) = true :=
  join 158720 1536 2048 span0310_0313 span0313_0317

theorem span0303_0317 : coveredStarts anchor 7168 155136 (witness.drop 155136) = true :=
  join 155136 3584 3584 span0303_0310 span0310_0317

theorem span0290_0317 : coveredStarts anchor 13824 148480 (witness.drop 148480) = true :=
  join 148480 6656 7168 span0290_0303 span0303_0317

theorem span0264_0317 : coveredStarts anchor 27136 135168 (witness.drop 135168) = true :=
  join 135168 13312 13824 span0264_0290 span0290_0317

theorem span0211_0317 : coveredStarts anchor 54272 108032 (witness.drop 108032) = true :=
  join 108032 27136 27136 span0211_0264 span0264_0317

theorem span0318_0320 : coveredStarts anchor 1024 162816 (witness.drop 162816) = true :=
  join 162816 512 512 range0318 range0319

theorem span0317_0320 : coveredStarts anchor 1536 162304 (witness.drop 162304) = true :=
  join 162304 512 1024 range0317 span0318_0320

theorem span0321_0323 : coveredStarts anchor 1024 164352 (witness.drop 164352) = true :=
  join 164352 512 512 range0321 range0322

theorem span0320_0323 : coveredStarts anchor 1536 163840 (witness.drop 163840) = true :=
  join 163840 512 1024 range0320 span0321_0323

theorem span0317_0323 : coveredStarts anchor 3072 162304 (witness.drop 162304) = true :=
  join 162304 1536 1536 span0317_0320 span0320_0323

theorem span0324_0326 : coveredStarts anchor 1024 165888 (witness.drop 165888) = true :=
  join 165888 512 512 range0324 range0325

theorem span0323_0326 : coveredStarts anchor 1536 165376 (witness.drop 165376) = true :=
  join 165376 512 1024 range0323 span0324_0326

theorem span0326_0328 : coveredStarts anchor 1024 166912 (witness.drop 166912) = true :=
  join 166912 512 512 range0326 range0327

theorem span0328_0330 : coveredStarts anchor 1024 167936 (witness.drop 167936) = true :=
  join 167936 512 512 range0328 range0329

theorem span0326_0330 : coveredStarts anchor 2048 166912 (witness.drop 166912) = true :=
  join 166912 1024 1024 span0326_0328 span0328_0330

theorem span0323_0330 : coveredStarts anchor 3584 165376 (witness.drop 165376) = true :=
  join 165376 1536 2048 span0323_0326 span0326_0330

theorem span0317_0330 : coveredStarts anchor 6656 162304 (witness.drop 162304) = true :=
  join 162304 3072 3584 span0317_0323 span0323_0330

theorem span0331_0333 : coveredStarts anchor 1024 169472 (witness.drop 169472) = true :=
  join 169472 512 512 range0331 range0332

theorem span0330_0333 : coveredStarts anchor 1536 168960 (witness.drop 168960) = true :=
  join 168960 512 1024 range0330 span0331_0333

theorem span0334_0336 : coveredStarts anchor 1024 171008 (witness.drop 171008) = true :=
  join 171008 512 512 range0334 range0335

theorem span0333_0336 : coveredStarts anchor 1536 170496 (witness.drop 170496) = true :=
  join 170496 512 1024 range0333 span0334_0336

theorem span0330_0336 : coveredStarts anchor 3072 168960 (witness.drop 168960) = true :=
  join 168960 1536 1536 span0330_0333 span0333_0336

theorem span0337_0339 : coveredStarts anchor 1024 172544 (witness.drop 172544) = true :=
  join 172544 512 512 range0337 range0338

theorem span0336_0339 : coveredStarts anchor 1536 172032 (witness.drop 172032) = true :=
  join 172032 512 1024 range0336 span0337_0339

theorem span0339_0341 : coveredStarts anchor 1024 173568 (witness.drop 173568) = true :=
  join 173568 512 512 range0339 range0340

theorem span0341_0343 : coveredStarts anchor 1024 174592 (witness.drop 174592) = true :=
  join 174592 512 512 range0341 range0342

theorem span0339_0343 : coveredStarts anchor 2048 173568 (witness.drop 173568) = true :=
  join 173568 1024 1024 span0339_0341 span0341_0343

theorem span0336_0343 : coveredStarts anchor 3584 172032 (witness.drop 172032) = true :=
  join 172032 1536 2048 span0336_0339 span0339_0343

theorem span0330_0343 : coveredStarts anchor 6656 168960 (witness.drop 168960) = true :=
  join 168960 3072 3584 span0330_0336 span0336_0343

theorem span0317_0343 : coveredStarts anchor 13312 162304 (witness.drop 162304) = true :=
  join 162304 6656 6656 span0317_0330 span0330_0343

theorem span0344_0346 : coveredStarts anchor 1024 176128 (witness.drop 176128) = true :=
  join 176128 512 512 range0344 range0345

theorem span0343_0346 : coveredStarts anchor 1536 175616 (witness.drop 175616) = true :=
  join 175616 512 1024 range0343 span0344_0346

theorem span0347_0349 : coveredStarts anchor 1024 177664 (witness.drop 177664) = true :=
  join 177664 512 512 range0347 range0348

theorem span0346_0349 : coveredStarts anchor 1536 177152 (witness.drop 177152) = true :=
  join 177152 512 1024 range0346 span0347_0349

theorem span0343_0349 : coveredStarts anchor 3072 175616 (witness.drop 175616) = true :=
  join 175616 1536 1536 span0343_0346 span0346_0349

theorem span0350_0352 : coveredStarts anchor 1024 179200 (witness.drop 179200) = true :=
  join 179200 512 512 range0350 range0351

theorem span0349_0352 : coveredStarts anchor 1536 178688 (witness.drop 178688) = true :=
  join 178688 512 1024 range0349 span0350_0352

theorem span0352_0354 : coveredStarts anchor 1024 180224 (witness.drop 180224) = true :=
  join 180224 512 512 range0352 range0353

theorem span0354_0356 : coveredStarts anchor 1024 181248 (witness.drop 181248) = true :=
  join 181248 512 512 range0354 range0355

theorem span0352_0356 : coveredStarts anchor 2048 180224 (witness.drop 180224) = true :=
  join 180224 1024 1024 span0352_0354 span0354_0356

theorem span0349_0356 : coveredStarts anchor 3584 178688 (witness.drop 178688) = true :=
  join 178688 1536 2048 span0349_0352 span0352_0356

theorem span0343_0356 : coveredStarts anchor 6656 175616 (witness.drop 175616) = true :=
  join 175616 3072 3584 span0343_0349 span0349_0356

theorem span0357_0359 : coveredStarts anchor 1024 182784 (witness.drop 182784) = true :=
  join 182784 512 512 range0357 range0358

theorem span0356_0359 : coveredStarts anchor 1536 182272 (witness.drop 182272) = true :=
  join 182272 512 1024 range0356 span0357_0359

theorem span0359_0361 : coveredStarts anchor 1024 183808 (witness.drop 183808) = true :=
  join 183808 512 512 range0359 range0360

theorem span0361_0363 : coveredStarts anchor 1024 184832 (witness.drop 184832) = true :=
  join 184832 512 512 range0361 range0362

theorem span0359_0363 : coveredStarts anchor 2048 183808 (witness.drop 183808) = true :=
  join 183808 1024 1024 span0359_0361 span0361_0363

theorem span0356_0363 : coveredStarts anchor 3584 182272 (witness.drop 182272) = true :=
  join 182272 1536 2048 span0356_0359 span0359_0363

theorem span0364_0366 : coveredStarts anchor 1024 186368 (witness.drop 186368) = true :=
  join 186368 512 512 range0364 range0365

theorem span0363_0366 : coveredStarts anchor 1536 185856 (witness.drop 185856) = true :=
  join 185856 512 1024 range0363 span0364_0366

theorem span0366_0368 : coveredStarts anchor 1024 187392 (witness.drop 187392) = true :=
  join 187392 512 512 range0366 range0367

theorem span0368_0370 : coveredStarts anchor 1024 188416 (witness.drop 188416) = true :=
  join 188416 512 512 range0368 range0369

theorem span0366_0370 : coveredStarts anchor 2048 187392 (witness.drop 187392) = true :=
  join 187392 1024 1024 span0366_0368 span0368_0370

theorem span0363_0370 : coveredStarts anchor 3584 185856 (witness.drop 185856) = true :=
  join 185856 1536 2048 span0363_0366 span0366_0370

theorem span0356_0370 : coveredStarts anchor 7168 182272 (witness.drop 182272) = true :=
  join 182272 3584 3584 span0356_0363 span0363_0370

theorem span0343_0370 : coveredStarts anchor 13824 175616 (witness.drop 175616) = true :=
  join 175616 6656 7168 span0343_0356 span0356_0370

theorem span0317_0370 : coveredStarts anchor 27136 162304 (witness.drop 162304) = true :=
  join 162304 13312 13824 span0317_0343 span0343_0370

theorem span0371_0373 : coveredStarts anchor 1024 189952 (witness.drop 189952) = true :=
  join 189952 512 512 range0371 range0372

theorem span0370_0373 : coveredStarts anchor 1536 189440 (witness.drop 189440) = true :=
  join 189440 512 1024 range0370 span0371_0373

theorem span0374_0376 : coveredStarts anchor 1024 191488 (witness.drop 191488) = true :=
  join 191488 512 512 range0374 range0375

theorem span0373_0376 : coveredStarts anchor 1536 190976 (witness.drop 190976) = true :=
  join 190976 512 1024 range0373 span0374_0376

theorem span0370_0376 : coveredStarts anchor 3072 189440 (witness.drop 189440) = true :=
  join 189440 1536 1536 span0370_0373 span0373_0376

theorem span0377_0379 : coveredStarts anchor 1024 193024 (witness.drop 193024) = true :=
  join 193024 512 512 range0377 range0378

theorem span0376_0379 : coveredStarts anchor 1536 192512 (witness.drop 192512) = true :=
  join 192512 512 1024 range0376 span0377_0379

theorem span0379_0381 : coveredStarts anchor 1024 194048 (witness.drop 194048) = true :=
  join 194048 512 512 range0379 range0380

theorem span0381_0383 : coveredStarts anchor 1024 195072 (witness.drop 195072) = true :=
  join 195072 512 512 range0381 range0382

theorem span0379_0383 : coveredStarts anchor 2048 194048 (witness.drop 194048) = true :=
  join 194048 1024 1024 span0379_0381 span0381_0383

theorem span0376_0383 : coveredStarts anchor 3584 192512 (witness.drop 192512) = true :=
  join 192512 1536 2048 span0376_0379 span0379_0383

theorem span0370_0383 : coveredStarts anchor 6656 189440 (witness.drop 189440) = true :=
  join 189440 3072 3584 span0370_0376 span0376_0383

theorem span0384_0386 : coveredStarts anchor 1024 196608 (witness.drop 196608) = true :=
  join 196608 512 512 range0384 range0385

theorem span0383_0386 : coveredStarts anchor 1536 196096 (witness.drop 196096) = true :=
  join 196096 512 1024 range0383 span0384_0386

theorem span0387_0389 : coveredStarts anchor 1024 198144 (witness.drop 198144) = true :=
  join 198144 512 512 range0387 range0388

theorem span0386_0389 : coveredStarts anchor 1536 197632 (witness.drop 197632) = true :=
  join 197632 512 1024 range0386 span0387_0389

theorem span0383_0389 : coveredStarts anchor 3072 196096 (witness.drop 196096) = true :=
  join 196096 1536 1536 span0383_0386 span0386_0389

theorem span0390_0392 : coveredStarts anchor 1024 199680 (witness.drop 199680) = true :=
  join 199680 512 512 range0390 range0391

theorem span0389_0392 : coveredStarts anchor 1536 199168 (witness.drop 199168) = true :=
  join 199168 512 1024 range0389 span0390_0392

theorem span0392_0394 : coveredStarts anchor 1024 200704 (witness.drop 200704) = true :=
  join 200704 512 512 range0392 range0393

theorem span0394_0396 : coveredStarts anchor 1024 201728 (witness.drop 201728) = true :=
  join 201728 512 512 range0394 range0395

theorem span0392_0396 : coveredStarts anchor 2048 200704 (witness.drop 200704) = true :=
  join 200704 1024 1024 span0392_0394 span0394_0396

theorem span0389_0396 : coveredStarts anchor 3584 199168 (witness.drop 199168) = true :=
  join 199168 1536 2048 span0389_0392 span0392_0396

theorem span0383_0396 : coveredStarts anchor 6656 196096 (witness.drop 196096) = true :=
  join 196096 3072 3584 span0383_0389 span0389_0396

theorem span0370_0396 : coveredStarts anchor 13312 189440 (witness.drop 189440) = true :=
  join 189440 6656 6656 span0370_0383 span0383_0396

theorem span0397_0399 : coveredStarts anchor 1024 203264 (witness.drop 203264) = true :=
  join 203264 512 512 range0397 range0398

theorem span0396_0399 : coveredStarts anchor 1536 202752 (witness.drop 202752) = true :=
  join 202752 512 1024 range0396 span0397_0399

theorem span0400_0402 : coveredStarts anchor 1024 204800 (witness.drop 204800) = true :=
  join 204800 512 512 range0400 range0401

theorem span0399_0402 : coveredStarts anchor 1536 204288 (witness.drop 204288) = true :=
  join 204288 512 1024 range0399 span0400_0402

theorem span0396_0402 : coveredStarts anchor 3072 202752 (witness.drop 202752) = true :=
  join 202752 1536 1536 span0396_0399 span0399_0402

theorem span0403_0405 : coveredStarts anchor 1024 206336 (witness.drop 206336) = true :=
  join 206336 512 512 range0403 range0404

theorem span0402_0405 : coveredStarts anchor 1536 205824 (witness.drop 205824) = true :=
  join 205824 512 1024 range0402 span0403_0405

theorem span0405_0407 : coveredStarts anchor 1024 207360 (witness.drop 207360) = true :=
  join 207360 512 512 range0405 range0406

theorem span0407_0409 : coveredStarts anchor 1024 208384 (witness.drop 208384) = true :=
  join 208384 512 512 range0407 range0408

theorem span0405_0409 : coveredStarts anchor 2048 207360 (witness.drop 207360) = true :=
  join 207360 1024 1024 span0405_0407 span0407_0409

theorem span0402_0409 : coveredStarts anchor 3584 205824 (witness.drop 205824) = true :=
  join 205824 1536 2048 span0402_0405 span0405_0409

theorem span0396_0409 : coveredStarts anchor 6656 202752 (witness.drop 202752) = true :=
  join 202752 3072 3584 span0396_0402 span0402_0409

theorem span0410_0412 : coveredStarts anchor 1024 209920 (witness.drop 209920) = true :=
  join 209920 512 512 range0410 range0411

theorem span0409_0412 : coveredStarts anchor 1536 209408 (witness.drop 209408) = true :=
  join 209408 512 1024 range0409 span0410_0412

theorem span0412_0414 : coveredStarts anchor 1024 210944 (witness.drop 210944) = true :=
  join 210944 512 512 range0412 range0413

theorem span0414_0416 : coveredStarts anchor 1024 211968 (witness.drop 211968) = true :=
  join 211968 512 512 range0414 range0415

theorem span0412_0416 : coveredStarts anchor 2048 210944 (witness.drop 210944) = true :=
  join 210944 1024 1024 span0412_0414 span0414_0416

theorem span0409_0416 : coveredStarts anchor 3584 209408 (witness.drop 209408) = true :=
  join 209408 1536 2048 span0409_0412 span0412_0416

theorem span0417_0419 : coveredStarts anchor 1024 213504 (witness.drop 213504) = true :=
  join 213504 512 512 range0417 range0418

theorem span0416_0419 : coveredStarts anchor 1536 212992 (witness.drop 212992) = true :=
  join 212992 512 1024 range0416 span0417_0419

theorem span0419_0421 : coveredStarts anchor 1024 214528 (witness.drop 214528) = true :=
  join 214528 512 512 range0419 range0420

theorem span0421_0423 : coveredStarts anchor 1024 215552 (witness.drop 215552) = true :=
  join 215552 512 512 range0421 range0422

theorem span0419_0423 : coveredStarts anchor 2048 214528 (witness.drop 214528) = true :=
  join 214528 1024 1024 span0419_0421 span0421_0423

theorem span0416_0423 : coveredStarts anchor 3584 212992 (witness.drop 212992) = true :=
  join 212992 1536 2048 span0416_0419 span0419_0423

theorem span0409_0423 : coveredStarts anchor 7168 209408 (witness.drop 209408) = true :=
  join 209408 3584 3584 span0409_0416 span0416_0423

theorem span0396_0423 : coveredStarts anchor 13824 202752 (witness.drop 202752) = true :=
  join 202752 6656 7168 span0396_0409 span0409_0423

theorem span0370_0423 : coveredStarts anchor 27136 189440 (witness.drop 189440) = true :=
  join 189440 13312 13824 span0370_0396 span0396_0423

theorem span0317_0423 : coveredStarts anchor 54272 162304 (witness.drop 162304) = true :=
  join 162304 27136 27136 span0317_0370 span0370_0423

theorem span0211_0423 : coveredStarts anchor 108544 108032 (witness.drop 108032) = true :=
  join 108032 54272 54272 span0211_0317 span0317_0423

theorem span0000_0423 : coveredStarts anchor 216576 0 (witness.drop 0) = true :=
  join 0 108032 108544 span0000_0211 span0211_0423

theorem span0424_0426 : coveredStarts anchor 1024 217088 (witness.drop 217088) = true :=
  join 217088 512 512 range0424 range0425

theorem span0423_0426 : coveredStarts anchor 1536 216576 (witness.drop 216576) = true :=
  join 216576 512 1024 range0423 span0424_0426

theorem span0427_0429 : coveredStarts anchor 1024 218624 (witness.drop 218624) = true :=
  join 218624 512 512 range0427 range0428

theorem span0426_0429 : coveredStarts anchor 1536 218112 (witness.drop 218112) = true :=
  join 218112 512 1024 range0426 span0427_0429

theorem span0423_0429 : coveredStarts anchor 3072 216576 (witness.drop 216576) = true :=
  join 216576 1536 1536 span0423_0426 span0426_0429

theorem span0430_0432 : coveredStarts anchor 1024 220160 (witness.drop 220160) = true :=
  join 220160 512 512 range0430 range0431

theorem span0429_0432 : coveredStarts anchor 1536 219648 (witness.drop 219648) = true :=
  join 219648 512 1024 range0429 span0430_0432

theorem span0432_0434 : coveredStarts anchor 1024 221184 (witness.drop 221184) = true :=
  join 221184 512 512 range0432 range0433

theorem span0434_0436 : coveredStarts anchor 1024 222208 (witness.drop 222208) = true :=
  join 222208 512 512 range0434 range0435

theorem span0432_0436 : coveredStarts anchor 2048 221184 (witness.drop 221184) = true :=
  join 221184 1024 1024 span0432_0434 span0434_0436

theorem span0429_0436 : coveredStarts anchor 3584 219648 (witness.drop 219648) = true :=
  join 219648 1536 2048 span0429_0432 span0432_0436

theorem span0423_0436 : coveredStarts anchor 6656 216576 (witness.drop 216576) = true :=
  join 216576 3072 3584 span0423_0429 span0429_0436

theorem span0437_0439 : coveredStarts anchor 1024 223744 (witness.drop 223744) = true :=
  join 223744 512 512 range0437 range0438

theorem span0436_0439 : coveredStarts anchor 1536 223232 (witness.drop 223232) = true :=
  join 223232 512 1024 range0436 span0437_0439

theorem span0440_0442 : coveredStarts anchor 1024 225280 (witness.drop 225280) = true :=
  join 225280 512 512 range0440 range0441

theorem span0439_0442 : coveredStarts anchor 1536 224768 (witness.drop 224768) = true :=
  join 224768 512 1024 range0439 span0440_0442

theorem span0436_0442 : coveredStarts anchor 3072 223232 (witness.drop 223232) = true :=
  join 223232 1536 1536 span0436_0439 span0439_0442

theorem span0443_0445 : coveredStarts anchor 1024 226816 (witness.drop 226816) = true :=
  join 226816 512 512 range0443 range0444

theorem span0442_0445 : coveredStarts anchor 1536 226304 (witness.drop 226304) = true :=
  join 226304 512 1024 range0442 span0443_0445

theorem span0445_0447 : coveredStarts anchor 1024 227840 (witness.drop 227840) = true :=
  join 227840 512 512 range0445 range0446

theorem span0447_0449 : coveredStarts anchor 1024 228864 (witness.drop 228864) = true :=
  join 228864 512 512 range0447 range0448

theorem span0445_0449 : coveredStarts anchor 2048 227840 (witness.drop 227840) = true :=
  join 227840 1024 1024 span0445_0447 span0447_0449

theorem span0442_0449 : coveredStarts anchor 3584 226304 (witness.drop 226304) = true :=
  join 226304 1536 2048 span0442_0445 span0445_0449

theorem span0436_0449 : coveredStarts anchor 6656 223232 (witness.drop 223232) = true :=
  join 223232 3072 3584 span0436_0442 span0442_0449

theorem span0423_0449 : coveredStarts anchor 13312 216576 (witness.drop 216576) = true :=
  join 216576 6656 6656 span0423_0436 span0436_0449

theorem span0450_0452 : coveredStarts anchor 1024 230400 (witness.drop 230400) = true :=
  join 230400 512 512 range0450 range0451

theorem span0449_0452 : coveredStarts anchor 1536 229888 (witness.drop 229888) = true :=
  join 229888 512 1024 range0449 span0450_0452

theorem span0453_0455 : coveredStarts anchor 1024 231936 (witness.drop 231936) = true :=
  join 231936 512 512 range0453 range0454

theorem span0452_0455 : coveredStarts anchor 1536 231424 (witness.drop 231424) = true :=
  join 231424 512 1024 range0452 span0453_0455

theorem span0449_0455 : coveredStarts anchor 3072 229888 (witness.drop 229888) = true :=
  join 229888 1536 1536 span0449_0452 span0452_0455

theorem span0456_0458 : coveredStarts anchor 1024 233472 (witness.drop 233472) = true :=
  join 233472 512 512 range0456 range0457

theorem span0455_0458 : coveredStarts anchor 1536 232960 (witness.drop 232960) = true :=
  join 232960 512 1024 range0455 span0456_0458

theorem span0458_0460 : coveredStarts anchor 1024 234496 (witness.drop 234496) = true :=
  join 234496 512 512 range0458 range0459

theorem span0460_0462 : coveredStarts anchor 1024 235520 (witness.drop 235520) = true :=
  join 235520 512 512 range0460 range0461

theorem span0458_0462 : coveredStarts anchor 2048 234496 (witness.drop 234496) = true :=
  join 234496 1024 1024 span0458_0460 span0460_0462

theorem span0455_0462 : coveredStarts anchor 3584 232960 (witness.drop 232960) = true :=
  join 232960 1536 2048 span0455_0458 span0458_0462

theorem span0449_0462 : coveredStarts anchor 6656 229888 (witness.drop 229888) = true :=
  join 229888 3072 3584 span0449_0455 span0455_0462

theorem span0463_0465 : coveredStarts anchor 1024 237056 (witness.drop 237056) = true :=
  join 237056 512 512 range0463 range0464

theorem span0462_0465 : coveredStarts anchor 1536 236544 (witness.drop 236544) = true :=
  join 236544 512 1024 range0462 span0463_0465

theorem span0465_0467 : coveredStarts anchor 1024 238080 (witness.drop 238080) = true :=
  join 238080 512 512 range0465 range0466

theorem span0467_0469 : coveredStarts anchor 1024 239104 (witness.drop 239104) = true :=
  join 239104 512 512 range0467 range0468

theorem span0465_0469 : coveredStarts anchor 2048 238080 (witness.drop 238080) = true :=
  join 238080 1024 1024 span0465_0467 span0467_0469

theorem span0462_0469 : coveredStarts anchor 3584 236544 (witness.drop 236544) = true :=
  join 236544 1536 2048 span0462_0465 span0465_0469

theorem span0470_0472 : coveredStarts anchor 1024 240640 (witness.drop 240640) = true :=
  join 240640 512 512 range0470 range0471

theorem span0469_0472 : coveredStarts anchor 1536 240128 (witness.drop 240128) = true :=
  join 240128 512 1024 range0469 span0470_0472

theorem span0472_0474 : coveredStarts anchor 1024 241664 (witness.drop 241664) = true :=
  join 241664 512 512 range0472 range0473

theorem span0474_0476 : coveredStarts anchor 1024 242688 (witness.drop 242688) = true :=
  join 242688 512 512 range0474 range0475

theorem span0472_0476 : coveredStarts anchor 2048 241664 (witness.drop 241664) = true :=
  join 241664 1024 1024 span0472_0474 span0474_0476

theorem span0469_0476 : coveredStarts anchor 3584 240128 (witness.drop 240128) = true :=
  join 240128 1536 2048 span0469_0472 span0472_0476

theorem span0462_0476 : coveredStarts anchor 7168 236544 (witness.drop 236544) = true :=
  join 236544 3584 3584 span0462_0469 span0469_0476

theorem span0449_0476 : coveredStarts anchor 13824 229888 (witness.drop 229888) = true :=
  join 229888 6656 7168 span0449_0462 span0462_0476

theorem span0423_0476 : coveredStarts anchor 27136 216576 (witness.drop 216576) = true :=
  join 216576 13312 13824 span0423_0449 span0449_0476

theorem span0477_0479 : coveredStarts anchor 1024 244224 (witness.drop 244224) = true :=
  join 244224 512 512 range0477 range0478

theorem span0476_0479 : coveredStarts anchor 1536 243712 (witness.drop 243712) = true :=
  join 243712 512 1024 range0476 span0477_0479

theorem span0480_0482 : coveredStarts anchor 1024 245760 (witness.drop 245760) = true :=
  join 245760 512 512 range0480 range0481

theorem span0479_0482 : coveredStarts anchor 1536 245248 (witness.drop 245248) = true :=
  join 245248 512 1024 range0479 span0480_0482

theorem span0476_0482 : coveredStarts anchor 3072 243712 (witness.drop 243712) = true :=
  join 243712 1536 1536 span0476_0479 span0479_0482

theorem span0483_0485 : coveredStarts anchor 1024 247296 (witness.drop 247296) = true :=
  join 247296 512 512 range0483 range0484

theorem span0482_0485 : coveredStarts anchor 1536 246784 (witness.drop 246784) = true :=
  join 246784 512 1024 range0482 span0483_0485

theorem span0485_0487 : coveredStarts anchor 1024 248320 (witness.drop 248320) = true :=
  join 248320 512 512 range0485 range0486

theorem span0487_0489 : coveredStarts anchor 1024 249344 (witness.drop 249344) = true :=
  join 249344 512 512 range0487 range0488

theorem span0485_0489 : coveredStarts anchor 2048 248320 (witness.drop 248320) = true :=
  join 248320 1024 1024 span0485_0487 span0487_0489

theorem span0482_0489 : coveredStarts anchor 3584 246784 (witness.drop 246784) = true :=
  join 246784 1536 2048 span0482_0485 span0485_0489

theorem span0476_0489 : coveredStarts anchor 6656 243712 (witness.drop 243712) = true :=
  join 243712 3072 3584 span0476_0482 span0482_0489

theorem span0490_0492 : coveredStarts anchor 1024 250880 (witness.drop 250880) = true :=
  join 250880 512 512 range0490 range0491

theorem span0489_0492 : coveredStarts anchor 1536 250368 (witness.drop 250368) = true :=
  join 250368 512 1024 range0489 span0490_0492

theorem span0493_0495 : coveredStarts anchor 1024 252416 (witness.drop 252416) = true :=
  join 252416 512 512 range0493 range0494

theorem span0492_0495 : coveredStarts anchor 1536 251904 (witness.drop 251904) = true :=
  join 251904 512 1024 range0492 span0493_0495

theorem span0489_0495 : coveredStarts anchor 3072 250368 (witness.drop 250368) = true :=
  join 250368 1536 1536 span0489_0492 span0492_0495

theorem span0496_0498 : coveredStarts anchor 1024 253952 (witness.drop 253952) = true :=
  join 253952 512 512 range0496 range0497

theorem span0495_0498 : coveredStarts anchor 1536 253440 (witness.drop 253440) = true :=
  join 253440 512 1024 range0495 span0496_0498

theorem span0498_0500 : coveredStarts anchor 1024 254976 (witness.drop 254976) = true :=
  join 254976 512 512 range0498 range0499

theorem span0500_0502 : coveredStarts anchor 1024 256000 (witness.drop 256000) = true :=
  join 256000 512 512 range0500 range0501

theorem span0498_0502 : coveredStarts anchor 2048 254976 (witness.drop 254976) = true :=
  join 254976 1024 1024 span0498_0500 span0500_0502

theorem span0495_0502 : coveredStarts anchor 3584 253440 (witness.drop 253440) = true :=
  join 253440 1536 2048 span0495_0498 span0498_0502

theorem span0489_0502 : coveredStarts anchor 6656 250368 (witness.drop 250368) = true :=
  join 250368 3072 3584 span0489_0495 span0495_0502

theorem span0476_0502 : coveredStarts anchor 13312 243712 (witness.drop 243712) = true :=
  join 243712 6656 6656 span0476_0489 span0489_0502

theorem span0503_0505 : coveredStarts anchor 1024 257536 (witness.drop 257536) = true :=
  join 257536 512 512 range0503 range0504

theorem span0502_0505 : coveredStarts anchor 1536 257024 (witness.drop 257024) = true :=
  join 257024 512 1024 range0502 span0503_0505

theorem span0506_0508 : coveredStarts anchor 1024 259072 (witness.drop 259072) = true :=
  join 259072 512 512 range0506 range0507

theorem span0505_0508 : coveredStarts anchor 1536 258560 (witness.drop 258560) = true :=
  join 258560 512 1024 range0505 span0506_0508

theorem span0502_0508 : coveredStarts anchor 3072 257024 (witness.drop 257024) = true :=
  join 257024 1536 1536 span0502_0505 span0505_0508

theorem span0509_0511 : coveredStarts anchor 1024 260608 (witness.drop 260608) = true :=
  join 260608 512 512 range0509 range0510

theorem span0508_0511 : coveredStarts anchor 1536 260096 (witness.drop 260096) = true :=
  join 260096 512 1024 range0508 span0509_0511

theorem span0511_0513 : coveredStarts anchor 1024 261632 (witness.drop 261632) = true :=
  join 261632 512 512 range0511 range0512

theorem span0513_0515 : coveredStarts anchor 1024 262656 (witness.drop 262656) = true :=
  join 262656 512 512 range0513 range0514

theorem span0511_0515 : coveredStarts anchor 2048 261632 (witness.drop 261632) = true :=
  join 261632 1024 1024 span0511_0513 span0513_0515

theorem span0508_0515 : coveredStarts anchor 3584 260096 (witness.drop 260096) = true :=
  join 260096 1536 2048 span0508_0511 span0511_0515

theorem span0502_0515 : coveredStarts anchor 6656 257024 (witness.drop 257024) = true :=
  join 257024 3072 3584 span0502_0508 span0508_0515

theorem span0516_0518 : coveredStarts anchor 1024 264192 (witness.drop 264192) = true :=
  join 264192 512 512 range0516 range0517

theorem span0515_0518 : coveredStarts anchor 1536 263680 (witness.drop 263680) = true :=
  join 263680 512 1024 range0515 span0516_0518

end ZiminF37.Lower
