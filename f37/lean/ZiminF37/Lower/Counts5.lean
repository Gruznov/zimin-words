import ZiminF37.Lower.Counts4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

def tree2495_2506 : PackedTree := .join tree2495_2500 tree2500_2506

theorem size2495_2506 : tree2495_2506.count = 5632 := countPair tree2495_2500 tree2500_2506 2560 3072 size2495_2500 size2500_2506

def tree2485_2506 : PackedTree := .join tree2485_2495 tree2495_2506

theorem size2485_2506 : tree2485_2506.count = 10752 := countPair tree2485_2495 tree2495_2506 5120 5632 size2485_2495 size2495_2506

theorem size2506_2507 : chunk2506.count = 512 := rfl

theorem size2507_2508 : chunk2507.count = 512 := rfl

def tree2506_2508 : PackedTree := .join chunk2506 chunk2507

theorem size2506_2508 : tree2506_2508.count = 1024 := countPair chunk2506 chunk2507 512 512 size2506_2507 size2507_2508

theorem size2508_2509 : chunk2508.count = 512 := rfl

theorem size2509_2510 : chunk2509.count = 512 := rfl

theorem size2510_2511 : chunk2510.count = 512 := rfl

def tree2509_2511 : PackedTree := .join chunk2509 chunk2510

theorem size2509_2511 : tree2509_2511.count = 1024 := countPair chunk2509 chunk2510 512 512 size2509_2510 size2510_2511

def tree2508_2511 : PackedTree := .join chunk2508 tree2509_2511

theorem size2508_2511 : tree2508_2511.count = 1536 := countPair chunk2508 tree2509_2511 512 1024 size2508_2509 size2509_2511

def tree2506_2511 : PackedTree := .join tree2506_2508 tree2508_2511

theorem size2506_2511 : tree2506_2511.count = 2560 := countPair tree2506_2508 tree2508_2511 1024 1536 size2506_2508 size2508_2511

theorem size2511_2512 : chunk2511.count = 512 := rfl

theorem size2512_2513 : chunk2512.count = 512 := rfl

theorem size2513_2514 : chunk2513.count = 512 := rfl

def tree2512_2514 : PackedTree := .join chunk2512 chunk2513

theorem size2512_2514 : tree2512_2514.count = 1024 := countPair chunk2512 chunk2513 512 512 size2512_2513 size2513_2514

def tree2511_2514 : PackedTree := .join chunk2511 tree2512_2514

theorem size2511_2514 : tree2511_2514.count = 1536 := countPair chunk2511 tree2512_2514 512 1024 size2511_2512 size2512_2514

theorem size2514_2515 : chunk2514.count = 512 := rfl

theorem size2515_2516 : chunk2515.count = 512 := rfl

theorem size2516_2517 : chunk2516.count = 512 := rfl

def tree2515_2517 : PackedTree := .join chunk2515 chunk2516

theorem size2515_2517 : tree2515_2517.count = 1024 := countPair chunk2515 chunk2516 512 512 size2515_2516 size2516_2517

def tree2514_2517 : PackedTree := .join chunk2514 tree2515_2517

theorem size2514_2517 : tree2514_2517.count = 1536 := countPair chunk2514 tree2515_2517 512 1024 size2514_2515 size2515_2517

def tree2511_2517 : PackedTree := .join tree2511_2514 tree2514_2517

theorem size2511_2517 : tree2511_2517.count = 3072 := countPair tree2511_2514 tree2514_2517 1536 1536 size2511_2514 size2514_2517

def tree2506_2517 : PackedTree := .join tree2506_2511 tree2511_2517

theorem size2506_2517 : tree2506_2517.count = 5632 := countPair tree2506_2511 tree2511_2517 2560 3072 size2506_2511 size2511_2517

theorem size2517_2518 : chunk2517.count = 512 := rfl

theorem size2518_2519 : chunk2518.count = 512 := rfl

def tree2517_2519 : PackedTree := .join chunk2517 chunk2518

theorem size2517_2519 : tree2517_2519.count = 1024 := countPair chunk2517 chunk2518 512 512 size2517_2518 size2518_2519

theorem size2519_2520 : chunk2519.count = 512 := rfl

theorem size2520_2521 : chunk2520.count = 512 := rfl

theorem size2521_2522 : chunk2521.count = 512 := rfl

def tree2520_2522 : PackedTree := .join chunk2520 chunk2521

theorem size2520_2522 : tree2520_2522.count = 1024 := countPair chunk2520 chunk2521 512 512 size2520_2521 size2521_2522

def tree2519_2522 : PackedTree := .join chunk2519 tree2520_2522

theorem size2519_2522 : tree2519_2522.count = 1536 := countPair chunk2519 tree2520_2522 512 1024 size2519_2520 size2520_2522

def tree2517_2522 : PackedTree := .join tree2517_2519 tree2519_2522

theorem size2517_2522 : tree2517_2522.count = 2560 := countPair tree2517_2519 tree2519_2522 1024 1536 size2517_2519 size2519_2522

theorem size2522_2523 : chunk2522.count = 512 := rfl

theorem size2523_2524 : chunk2523.count = 512 := rfl

theorem size2524_2525 : chunk2524.count = 512 := rfl

def tree2523_2525 : PackedTree := .join chunk2523 chunk2524

theorem size2523_2525 : tree2523_2525.count = 1024 := countPair chunk2523 chunk2524 512 512 size2523_2524 size2524_2525

def tree2522_2525 : PackedTree := .join chunk2522 tree2523_2525

theorem size2522_2525 : tree2522_2525.count = 1536 := countPair chunk2522 tree2523_2525 512 1024 size2522_2523 size2523_2525

theorem size2525_2526 : chunk2525.count = 512 := rfl

theorem size2526_2527 : chunk2526.count = 512 := rfl

theorem size2527_2528 : chunk2527.count = 512 := rfl

def tree2526_2528 : PackedTree := .join chunk2526 chunk2527

theorem size2526_2528 : tree2526_2528.count = 1024 := countPair chunk2526 chunk2527 512 512 size2526_2527 size2527_2528

def tree2525_2528 : PackedTree := .join chunk2525 tree2526_2528

theorem size2525_2528 : tree2525_2528.count = 1536 := countPair chunk2525 tree2526_2528 512 1024 size2525_2526 size2526_2528

def tree2522_2528 : PackedTree := .join tree2522_2525 tree2525_2528

theorem size2522_2528 : tree2522_2528.count = 3072 := countPair tree2522_2525 tree2525_2528 1536 1536 size2522_2525 size2525_2528

def tree2517_2528 : PackedTree := .join tree2517_2522 tree2522_2528

theorem size2517_2528 : tree2517_2528.count = 5632 := countPair tree2517_2522 tree2522_2528 2560 3072 size2517_2522 size2522_2528

def tree2506_2528 : PackedTree := .join tree2506_2517 tree2517_2528

theorem size2506_2528 : tree2506_2528.count = 11264 := countPair tree2506_2517 tree2517_2528 5632 5632 size2506_2517 size2517_2528

def tree2485_2528 : PackedTree := .join tree2485_2506 tree2506_2528

theorem size2485_2528 : tree2485_2528.count = 22016 := countPair tree2485_2506 tree2506_2528 10752 11264 size2485_2506 size2506_2528

def tree2442_2528 : PackedTree := .join tree2442_2485 tree2485_2528

theorem size2442_2528 : tree2442_2528.count = 44032 := countPair tree2442_2485 tree2485_2528 22016 22016 size2442_2485 size2485_2528

theorem size2528_2529 : chunk2528.count = 512 := rfl

theorem size2529_2530 : chunk2529.count = 512 := rfl

def tree2528_2530 : PackedTree := .join chunk2528 chunk2529

theorem size2528_2530 : tree2528_2530.count = 1024 := countPair chunk2528 chunk2529 512 512 size2528_2529 size2529_2530

theorem size2530_2531 : chunk2530.count = 512 := rfl

theorem size2531_2532 : chunk2531.count = 512 := rfl

theorem size2532_2533 : chunk2532.count = 512 := rfl

def tree2531_2533 : PackedTree := .join chunk2531 chunk2532

theorem size2531_2533 : tree2531_2533.count = 1024 := countPair chunk2531 chunk2532 512 512 size2531_2532 size2532_2533

def tree2530_2533 : PackedTree := .join chunk2530 tree2531_2533

theorem size2530_2533 : tree2530_2533.count = 1536 := countPair chunk2530 tree2531_2533 512 1024 size2530_2531 size2531_2533

def tree2528_2533 : PackedTree := .join tree2528_2530 tree2530_2533

theorem size2528_2533 : tree2528_2533.count = 2560 := countPair tree2528_2530 tree2530_2533 1024 1536 size2528_2530 size2530_2533

theorem size2533_2534 : chunk2533.count = 512 := rfl

theorem size2534_2535 : chunk2534.count = 512 := rfl

def tree2533_2535 : PackedTree := .join chunk2533 chunk2534

theorem size2533_2535 : tree2533_2535.count = 1024 := countPair chunk2533 chunk2534 512 512 size2533_2534 size2534_2535

theorem size2535_2536 : chunk2535.count = 512 := rfl

theorem size2536_2537 : chunk2536.count = 512 := rfl

theorem size2537_2538 : chunk2537.count = 512 := rfl

def tree2536_2538 : PackedTree := .join chunk2536 chunk2537

theorem size2536_2538 : tree2536_2538.count = 1024 := countPair chunk2536 chunk2537 512 512 size2536_2537 size2537_2538

def tree2535_2538 : PackedTree := .join chunk2535 tree2536_2538

theorem size2535_2538 : tree2535_2538.count = 1536 := countPair chunk2535 tree2536_2538 512 1024 size2535_2536 size2536_2538

def tree2533_2538 : PackedTree := .join tree2533_2535 tree2535_2538

theorem size2533_2538 : tree2533_2538.count = 2560 := countPair tree2533_2535 tree2535_2538 1024 1536 size2533_2535 size2535_2538

def tree2528_2538 : PackedTree := .join tree2528_2533 tree2533_2538

theorem size2528_2538 : tree2528_2538.count = 5120 := countPair tree2528_2533 tree2533_2538 2560 2560 size2528_2533 size2533_2538

theorem size2538_2539 : chunk2538.count = 512 := rfl

theorem size2539_2540 : chunk2539.count = 512 := rfl

def tree2538_2540 : PackedTree := .join chunk2538 chunk2539

theorem size2538_2540 : tree2538_2540.count = 1024 := countPair chunk2538 chunk2539 512 512 size2538_2539 size2539_2540

theorem size2540_2541 : chunk2540.count = 512 := rfl

theorem size2541_2542 : chunk2541.count = 512 := rfl

theorem size2542_2543 : chunk2542.count = 512 := rfl

def tree2541_2543 : PackedTree := .join chunk2541 chunk2542

theorem size2541_2543 : tree2541_2543.count = 1024 := countPair chunk2541 chunk2542 512 512 size2541_2542 size2542_2543

def tree2540_2543 : PackedTree := .join chunk2540 tree2541_2543

theorem size2540_2543 : tree2540_2543.count = 1536 := countPair chunk2540 tree2541_2543 512 1024 size2540_2541 size2541_2543

def tree2538_2543 : PackedTree := .join tree2538_2540 tree2540_2543

theorem size2538_2543 : tree2538_2543.count = 2560 := countPair tree2538_2540 tree2540_2543 1024 1536 size2538_2540 size2540_2543

theorem size2543_2544 : chunk2543.count = 512 := rfl

theorem size2544_2545 : chunk2544.count = 512 := rfl

theorem size2545_2546 : chunk2545.count = 512 := rfl

def tree2544_2546 : PackedTree := .join chunk2544 chunk2545

theorem size2544_2546 : tree2544_2546.count = 1024 := countPair chunk2544 chunk2545 512 512 size2544_2545 size2545_2546

def tree2543_2546 : PackedTree := .join chunk2543 tree2544_2546

theorem size2543_2546 : tree2543_2546.count = 1536 := countPair chunk2543 tree2544_2546 512 1024 size2543_2544 size2544_2546

theorem size2546_2547 : chunk2546.count = 512 := rfl

theorem size2547_2548 : chunk2547.count = 512 := rfl

theorem size2548_2549 : chunk2548.count = 512 := rfl

def tree2547_2549 : PackedTree := .join chunk2547 chunk2548

theorem size2547_2549 : tree2547_2549.count = 1024 := countPair chunk2547 chunk2548 512 512 size2547_2548 size2548_2549

def tree2546_2549 : PackedTree := .join chunk2546 tree2547_2549

theorem size2546_2549 : tree2546_2549.count = 1536 := countPair chunk2546 tree2547_2549 512 1024 size2546_2547 size2547_2549

def tree2543_2549 : PackedTree := .join tree2543_2546 tree2546_2549

theorem size2543_2549 : tree2543_2549.count = 3072 := countPair tree2543_2546 tree2546_2549 1536 1536 size2543_2546 size2546_2549

def tree2538_2549 : PackedTree := .join tree2538_2543 tree2543_2549

theorem size2538_2549 : tree2538_2549.count = 5632 := countPair tree2538_2543 tree2543_2549 2560 3072 size2538_2543 size2543_2549

def tree2528_2549 : PackedTree := .join tree2528_2538 tree2538_2549

theorem size2528_2549 : tree2528_2549.count = 10752 := countPair tree2528_2538 tree2538_2549 5120 5632 size2528_2538 size2538_2549

theorem size2549_2550 : chunk2549.count = 512 := rfl

theorem size2550_2551 : chunk2550.count = 512 := rfl

def tree2549_2551 : PackedTree := .join chunk2549 chunk2550

theorem size2549_2551 : tree2549_2551.count = 1024 := countPair chunk2549 chunk2550 512 512 size2549_2550 size2550_2551

theorem size2551_2552 : chunk2551.count = 512 := rfl

theorem size2552_2553 : chunk2552.count = 512 := rfl

theorem size2553_2554 : chunk2553.count = 512 := rfl

def tree2552_2554 : PackedTree := .join chunk2552 chunk2553

theorem size2552_2554 : tree2552_2554.count = 1024 := countPair chunk2552 chunk2553 512 512 size2552_2553 size2553_2554

def tree2551_2554 : PackedTree := .join chunk2551 tree2552_2554

theorem size2551_2554 : tree2551_2554.count = 1536 := countPair chunk2551 tree2552_2554 512 1024 size2551_2552 size2552_2554

def tree2549_2554 : PackedTree := .join tree2549_2551 tree2551_2554

theorem size2549_2554 : tree2549_2554.count = 2560 := countPair tree2549_2551 tree2551_2554 1024 1536 size2549_2551 size2551_2554

theorem size2554_2555 : chunk2554.count = 512 := rfl

theorem size2555_2556 : chunk2555.count = 512 := rfl

theorem size2556_2557 : chunk2556.count = 512 := rfl

def tree2555_2557 : PackedTree := .join chunk2555 chunk2556

theorem size2555_2557 : tree2555_2557.count = 1024 := countPair chunk2555 chunk2556 512 512 size2555_2556 size2556_2557

def tree2554_2557 : PackedTree := .join chunk2554 tree2555_2557

theorem size2554_2557 : tree2554_2557.count = 1536 := countPair chunk2554 tree2555_2557 512 1024 size2554_2555 size2555_2557

theorem size2557_2558 : chunk2557.count = 512 := rfl

theorem size2558_2559 : chunk2558.count = 512 := rfl

theorem size2559_2560 : chunk2559.count = 512 := rfl

def tree2558_2560 : PackedTree := .join chunk2558 chunk2559

theorem size2558_2560 : tree2558_2560.count = 1024 := countPair chunk2558 chunk2559 512 512 size2558_2559 size2559_2560

def tree2557_2560 : PackedTree := .join chunk2557 tree2558_2560

theorem size2557_2560 : tree2557_2560.count = 1536 := countPair chunk2557 tree2558_2560 512 1024 size2557_2558 size2558_2560

def tree2554_2560 : PackedTree := .join tree2554_2557 tree2557_2560

theorem size2554_2560 : tree2554_2560.count = 3072 := countPair tree2554_2557 tree2557_2560 1536 1536 size2554_2557 size2557_2560

def tree2549_2560 : PackedTree := .join tree2549_2554 tree2554_2560

theorem size2549_2560 : tree2549_2560.count = 5632 := countPair tree2549_2554 tree2554_2560 2560 3072 size2549_2554 size2554_2560

theorem size2560_2561 : chunk2560.count = 512 := rfl

theorem size2561_2562 : chunk2561.count = 512 := rfl

def tree2560_2562 : PackedTree := .join chunk2560 chunk2561

theorem size2560_2562 : tree2560_2562.count = 1024 := countPair chunk2560 chunk2561 512 512 size2560_2561 size2561_2562

theorem size2562_2563 : chunk2562.count = 512 := rfl

theorem size2563_2564 : chunk2563.count = 512 := rfl

theorem size2564_2565 : chunk2564.count = 512 := rfl

def tree2563_2565 : PackedTree := .join chunk2563 chunk2564

theorem size2563_2565 : tree2563_2565.count = 1024 := countPair chunk2563 chunk2564 512 512 size2563_2564 size2564_2565

def tree2562_2565 : PackedTree := .join chunk2562 tree2563_2565

theorem size2562_2565 : tree2562_2565.count = 1536 := countPair chunk2562 tree2563_2565 512 1024 size2562_2563 size2563_2565

def tree2560_2565 : PackedTree := .join tree2560_2562 tree2562_2565

theorem size2560_2565 : tree2560_2565.count = 2560 := countPair tree2560_2562 tree2562_2565 1024 1536 size2560_2562 size2562_2565

theorem size2565_2566 : chunk2565.count = 512 := rfl

theorem size2566_2567 : chunk2566.count = 512 := rfl

theorem size2567_2568 : chunk2567.count = 512 := rfl

def tree2566_2568 : PackedTree := .join chunk2566 chunk2567

theorem size2566_2568 : tree2566_2568.count = 1024 := countPair chunk2566 chunk2567 512 512 size2566_2567 size2567_2568

def tree2565_2568 : PackedTree := .join chunk2565 tree2566_2568

theorem size2565_2568 : tree2565_2568.count = 1536 := countPair chunk2565 tree2566_2568 512 1024 size2565_2566 size2566_2568

theorem size2568_2569 : chunk2568.count = 512 := rfl

theorem size2569_2570 : chunk2569.count = 512 := rfl

theorem size2570_2571 : chunk2570.count = 512 := rfl

def tree2569_2571 : PackedTree := .join chunk2569 chunk2570

theorem size2569_2571 : tree2569_2571.count = 1024 := countPair chunk2569 chunk2570 512 512 size2569_2570 size2570_2571

def tree2568_2571 : PackedTree := .join chunk2568 tree2569_2571

theorem size2568_2571 : tree2568_2571.count = 1536 := countPair chunk2568 tree2569_2571 512 1024 size2568_2569 size2569_2571

def tree2565_2571 : PackedTree := .join tree2565_2568 tree2568_2571

theorem size2565_2571 : tree2565_2571.count = 3072 := countPair tree2565_2568 tree2568_2571 1536 1536 size2565_2568 size2568_2571

def tree2560_2571 : PackedTree := .join tree2560_2565 tree2565_2571

theorem size2560_2571 : tree2560_2571.count = 5632 := countPair tree2560_2565 tree2565_2571 2560 3072 size2560_2565 size2565_2571

def tree2549_2571 : PackedTree := .join tree2549_2560 tree2560_2571

theorem size2549_2571 : tree2549_2571.count = 11264 := countPair tree2549_2560 tree2560_2571 5632 5632 size2549_2560 size2560_2571

def tree2528_2571 : PackedTree := .join tree2528_2549 tree2549_2571

theorem size2528_2571 : tree2528_2571.count = 22016 := countPair tree2528_2549 tree2549_2571 10752 11264 size2528_2549 size2549_2571

theorem size2571_2572 : chunk2571.count = 512 := rfl

theorem size2572_2573 : chunk2572.count = 512 := rfl

def tree2571_2573 : PackedTree := .join chunk2571 chunk2572

theorem size2571_2573 : tree2571_2573.count = 1024 := countPair chunk2571 chunk2572 512 512 size2571_2572 size2572_2573

theorem size2573_2574 : chunk2573.count = 512 := rfl

theorem size2574_2575 : chunk2574.count = 512 := rfl

theorem size2575_2576 : chunk2575.count = 512 := rfl

def tree2574_2576 : PackedTree := .join chunk2574 chunk2575

theorem size2574_2576 : tree2574_2576.count = 1024 := countPair chunk2574 chunk2575 512 512 size2574_2575 size2575_2576

def tree2573_2576 : PackedTree := .join chunk2573 tree2574_2576

theorem size2573_2576 : tree2573_2576.count = 1536 := countPair chunk2573 tree2574_2576 512 1024 size2573_2574 size2574_2576

def tree2571_2576 : PackedTree := .join tree2571_2573 tree2573_2576

theorem size2571_2576 : tree2571_2576.count = 2560 := countPair tree2571_2573 tree2573_2576 1024 1536 size2571_2573 size2573_2576

theorem size2576_2577 : chunk2576.count = 512 := rfl

theorem size2577_2578 : chunk2577.count = 512 := rfl

theorem size2578_2579 : chunk2578.count = 512 := rfl

def tree2577_2579 : PackedTree := .join chunk2577 chunk2578

theorem size2577_2579 : tree2577_2579.count = 1024 := countPair chunk2577 chunk2578 512 512 size2577_2578 size2578_2579

def tree2576_2579 : PackedTree := .join chunk2576 tree2577_2579

theorem size2576_2579 : tree2576_2579.count = 1536 := countPair chunk2576 tree2577_2579 512 1024 size2576_2577 size2577_2579

theorem size2579_2580 : chunk2579.count = 512 := rfl

theorem size2580_2581 : chunk2580.count = 512 := rfl

theorem size2581_2582 : chunk2581.count = 512 := rfl

def tree2580_2582 : PackedTree := .join chunk2580 chunk2581

theorem size2580_2582 : tree2580_2582.count = 1024 := countPair chunk2580 chunk2581 512 512 size2580_2581 size2581_2582

def tree2579_2582 : PackedTree := .join chunk2579 tree2580_2582

theorem size2579_2582 : tree2579_2582.count = 1536 := countPair chunk2579 tree2580_2582 512 1024 size2579_2580 size2580_2582

def tree2576_2582 : PackedTree := .join tree2576_2579 tree2579_2582

theorem size2576_2582 : tree2576_2582.count = 3072 := countPair tree2576_2579 tree2579_2582 1536 1536 size2576_2579 size2579_2582

def tree2571_2582 : PackedTree := .join tree2571_2576 tree2576_2582

theorem size2571_2582 : tree2571_2582.count = 5632 := countPair tree2571_2576 tree2576_2582 2560 3072 size2571_2576 size2576_2582

theorem size2582_2583 : chunk2582.count = 512 := rfl

theorem size2583_2584 : chunk2583.count = 512 := rfl

def tree2582_2584 : PackedTree := .join chunk2582 chunk2583

theorem size2582_2584 : tree2582_2584.count = 1024 := countPair chunk2582 chunk2583 512 512 size2582_2583 size2583_2584

theorem size2584_2585 : chunk2584.count = 512 := rfl

theorem size2585_2586 : chunk2585.count = 512 := rfl

theorem size2586_2587 : chunk2586.count = 512 := rfl

def tree2585_2587 : PackedTree := .join chunk2585 chunk2586

theorem size2585_2587 : tree2585_2587.count = 1024 := countPair chunk2585 chunk2586 512 512 size2585_2586 size2586_2587

def tree2584_2587 : PackedTree := .join chunk2584 tree2585_2587

theorem size2584_2587 : tree2584_2587.count = 1536 := countPair chunk2584 tree2585_2587 512 1024 size2584_2585 size2585_2587

def tree2582_2587 : PackedTree := .join tree2582_2584 tree2584_2587

theorem size2582_2587 : tree2582_2587.count = 2560 := countPair tree2582_2584 tree2584_2587 1024 1536 size2582_2584 size2584_2587

theorem size2587_2588 : chunk2587.count = 512 := rfl

theorem size2588_2589 : chunk2588.count = 512 := rfl

theorem size2589_2590 : chunk2589.count = 512 := rfl

def tree2588_2590 : PackedTree := .join chunk2588 chunk2589

theorem size2588_2590 : tree2588_2590.count = 1024 := countPair chunk2588 chunk2589 512 512 size2588_2589 size2589_2590

def tree2587_2590 : PackedTree := .join chunk2587 tree2588_2590

theorem size2587_2590 : tree2587_2590.count = 1536 := countPair chunk2587 tree2588_2590 512 1024 size2587_2588 size2588_2590

theorem size2590_2591 : chunk2590.count = 512 := rfl

theorem size2591_2592 : chunk2591.count = 512 := rfl

theorem size2592_2593 : chunk2592.count = 512 := rfl

def tree2591_2593 : PackedTree := .join chunk2591 chunk2592

theorem size2591_2593 : tree2591_2593.count = 1024 := countPair chunk2591 chunk2592 512 512 size2591_2592 size2592_2593

def tree2590_2593 : PackedTree := .join chunk2590 tree2591_2593

theorem size2590_2593 : tree2590_2593.count = 1536 := countPair chunk2590 tree2591_2593 512 1024 size2590_2591 size2591_2593

def tree2587_2593 : PackedTree := .join tree2587_2590 tree2590_2593

theorem size2587_2593 : tree2587_2593.count = 3072 := countPair tree2587_2590 tree2590_2593 1536 1536 size2587_2590 size2590_2593

def tree2582_2593 : PackedTree := .join tree2582_2587 tree2587_2593

theorem size2582_2593 : tree2582_2593.count = 5632 := countPair tree2582_2587 tree2587_2593 2560 3072 size2582_2587 size2587_2593

def tree2571_2593 : PackedTree := .join tree2571_2582 tree2582_2593

theorem size2571_2593 : tree2571_2593.count = 11264 := countPair tree2571_2582 tree2582_2593 5632 5632 size2571_2582 size2582_2593

theorem size2593_2594 : chunk2593.count = 512 := rfl

theorem size2594_2595 : chunk2594.count = 512 := rfl

def tree2593_2595 : PackedTree := .join chunk2593 chunk2594

theorem size2593_2595 : tree2593_2595.count = 1024 := countPair chunk2593 chunk2594 512 512 size2593_2594 size2594_2595

theorem size2595_2596 : chunk2595.count = 512 := rfl

theorem size2596_2597 : chunk2596.count = 512 := rfl

theorem size2597_2598 : chunk2597.count = 512 := rfl

def tree2596_2598 : PackedTree := .join chunk2596 chunk2597

theorem size2596_2598 : tree2596_2598.count = 1024 := countPair chunk2596 chunk2597 512 512 size2596_2597 size2597_2598

def tree2595_2598 : PackedTree := .join chunk2595 tree2596_2598

theorem size2595_2598 : tree2595_2598.count = 1536 := countPair chunk2595 tree2596_2598 512 1024 size2595_2596 size2596_2598

def tree2593_2598 : PackedTree := .join tree2593_2595 tree2595_2598

theorem size2593_2598 : tree2593_2598.count = 2560 := countPair tree2593_2595 tree2595_2598 1024 1536 size2593_2595 size2595_2598

theorem size2598_2599 : chunk2598.count = 512 := rfl

theorem size2599_2600 : chunk2599.count = 512 := rfl

theorem size2600_2601 : chunk2600.count = 512 := rfl

def tree2599_2601 : PackedTree := .join chunk2599 chunk2600

theorem size2599_2601 : tree2599_2601.count = 1024 := countPair chunk2599 chunk2600 512 512 size2599_2600 size2600_2601

def tree2598_2601 : PackedTree := .join chunk2598 tree2599_2601

theorem size2598_2601 : tree2598_2601.count = 1536 := countPair chunk2598 tree2599_2601 512 1024 size2598_2599 size2599_2601

theorem size2601_2602 : chunk2601.count = 512 := rfl

theorem size2602_2603 : chunk2602.count = 512 := rfl

theorem size2603_2604 : chunk2603.count = 512 := rfl

def tree2602_2604 : PackedTree := .join chunk2602 chunk2603

theorem size2602_2604 : tree2602_2604.count = 1024 := countPair chunk2602 chunk2603 512 512 size2602_2603 size2603_2604

def tree2601_2604 : PackedTree := .join chunk2601 tree2602_2604

theorem size2601_2604 : tree2601_2604.count = 1536 := countPair chunk2601 tree2602_2604 512 1024 size2601_2602 size2602_2604

def tree2598_2604 : PackedTree := .join tree2598_2601 tree2601_2604

theorem size2598_2604 : tree2598_2604.count = 3072 := countPair tree2598_2601 tree2601_2604 1536 1536 size2598_2601 size2601_2604

def tree2593_2604 : PackedTree := .join tree2593_2598 tree2598_2604

theorem size2593_2604 : tree2593_2604.count = 5632 := countPair tree2593_2598 tree2598_2604 2560 3072 size2593_2598 size2598_2604

theorem size2604_2605 : chunk2604.count = 512 := rfl

theorem size2605_2606 : chunk2605.count = 512 := rfl

def tree2604_2606 : PackedTree := .join chunk2604 chunk2605

theorem size2604_2606 : tree2604_2606.count = 1024 := countPair chunk2604 chunk2605 512 512 size2604_2605 size2605_2606

theorem size2606_2607 : chunk2606.count = 512 := rfl

theorem size2607_2608 : chunk2607.count = 512 := rfl

theorem size2608_2609 : chunk2608.count = 512 := rfl

def tree2607_2609 : PackedTree := .join chunk2607 chunk2608

theorem size2607_2609 : tree2607_2609.count = 1024 := countPair chunk2607 chunk2608 512 512 size2607_2608 size2608_2609

def tree2606_2609 : PackedTree := .join chunk2606 tree2607_2609

theorem size2606_2609 : tree2606_2609.count = 1536 := countPair chunk2606 tree2607_2609 512 1024 size2606_2607 size2607_2609

def tree2604_2609 : PackedTree := .join tree2604_2606 tree2606_2609

theorem size2604_2609 : tree2604_2609.count = 2560 := countPair tree2604_2606 tree2606_2609 1024 1536 size2604_2606 size2606_2609

theorem size2609_2610 : chunk2609.count = 512 := rfl

theorem size2610_2611 : chunk2610.count = 512 := rfl

theorem size2611_2612 : chunk2611.count = 512 := rfl

def tree2610_2612 : PackedTree := .join chunk2610 chunk2611

theorem size2610_2612 : tree2610_2612.count = 1024 := countPair chunk2610 chunk2611 512 512 size2610_2611 size2611_2612

def tree2609_2612 : PackedTree := .join chunk2609 tree2610_2612

theorem size2609_2612 : tree2609_2612.count = 1536 := countPair chunk2609 tree2610_2612 512 1024 size2609_2610 size2610_2612

theorem size2612_2613 : chunk2612.count = 512 := rfl

theorem size2613_2614 : chunk2613.count = 512 := rfl

theorem size2614_2615 : chunk2614.count = 512 := rfl

def tree2613_2615 : PackedTree := .join chunk2613 chunk2614

theorem size2613_2615 : tree2613_2615.count = 1024 := countPair chunk2613 chunk2614 512 512 size2613_2614 size2614_2615

def tree2612_2615 : PackedTree := .join chunk2612 tree2613_2615

theorem size2612_2615 : tree2612_2615.count = 1536 := countPair chunk2612 tree2613_2615 512 1024 size2612_2613 size2613_2615

def tree2609_2615 : PackedTree := .join tree2609_2612 tree2612_2615

theorem size2609_2615 : tree2609_2615.count = 3072 := countPair tree2609_2612 tree2612_2615 1536 1536 size2609_2612 size2612_2615

def tree2604_2615 : PackedTree := .join tree2604_2609 tree2609_2615

theorem size2604_2615 : tree2604_2615.count = 5632 := countPair tree2604_2609 tree2609_2615 2560 3072 size2604_2609 size2609_2615

def tree2593_2615 : PackedTree := .join tree2593_2604 tree2604_2615

theorem size2593_2615 : tree2593_2615.count = 11264 := countPair tree2593_2604 tree2604_2615 5632 5632 size2593_2604 size2604_2615

def tree2571_2615 : PackedTree := .join tree2571_2593 tree2593_2615

theorem size2571_2615 : tree2571_2615.count = 22528 := countPair tree2571_2593 tree2593_2615 11264 11264 size2571_2593 size2593_2615

def tree2528_2615 : PackedTree := .join tree2528_2571 tree2571_2615

theorem size2528_2615 : tree2528_2615.count = 44544 := countPair tree2528_2571 tree2571_2615 22016 22528 size2528_2571 size2571_2615

def tree2442_2615 : PackedTree := .join tree2442_2528 tree2528_2615

theorem size2442_2615 : tree2442_2615.count = 88576 := countPair tree2442_2528 tree2528_2615 44032 44544 size2442_2528 size2528_2615

theorem size2615_2616 : chunk2615.count = 512 := rfl

theorem size2616_2617 : chunk2616.count = 512 := rfl

def tree2615_2617 : PackedTree := .join chunk2615 chunk2616

theorem size2615_2617 : tree2615_2617.count = 1024 := countPair chunk2615 chunk2616 512 512 size2615_2616 size2616_2617

theorem size2617_2618 : chunk2617.count = 512 := rfl

theorem size2618_2619 : chunk2618.count = 512 := rfl

theorem size2619_2620 : chunk2619.count = 512 := rfl

def tree2618_2620 : PackedTree := .join chunk2618 chunk2619

theorem size2618_2620 : tree2618_2620.count = 1024 := countPair chunk2618 chunk2619 512 512 size2618_2619 size2619_2620

def tree2617_2620 : PackedTree := .join chunk2617 tree2618_2620

theorem size2617_2620 : tree2617_2620.count = 1536 := countPair chunk2617 tree2618_2620 512 1024 size2617_2618 size2618_2620

def tree2615_2620 : PackedTree := .join tree2615_2617 tree2617_2620

theorem size2615_2620 : tree2615_2620.count = 2560 := countPair tree2615_2617 tree2617_2620 1024 1536 size2615_2617 size2617_2620

theorem size2620_2621 : chunk2620.count = 512 := rfl

theorem size2621_2622 : chunk2621.count = 512 := rfl

def tree2620_2622 : PackedTree := .join chunk2620 chunk2621

theorem size2620_2622 : tree2620_2622.count = 1024 := countPair chunk2620 chunk2621 512 512 size2620_2621 size2621_2622

theorem size2622_2623 : chunk2622.count = 512 := rfl

theorem size2623_2624 : chunk2623.count = 512 := rfl

theorem size2624_2625 : chunk2624.count = 512 := rfl

def tree2623_2625 : PackedTree := .join chunk2623 chunk2624

theorem size2623_2625 : tree2623_2625.count = 1024 := countPair chunk2623 chunk2624 512 512 size2623_2624 size2624_2625

def tree2622_2625 : PackedTree := .join chunk2622 tree2623_2625

theorem size2622_2625 : tree2622_2625.count = 1536 := countPair chunk2622 tree2623_2625 512 1024 size2622_2623 size2623_2625

def tree2620_2625 : PackedTree := .join tree2620_2622 tree2622_2625

theorem size2620_2625 : tree2620_2625.count = 2560 := countPair tree2620_2622 tree2622_2625 1024 1536 size2620_2622 size2622_2625

def tree2615_2625 : PackedTree := .join tree2615_2620 tree2620_2625

theorem size2615_2625 : tree2615_2625.count = 5120 := countPair tree2615_2620 tree2620_2625 2560 2560 size2615_2620 size2620_2625

theorem size2625_2626 : chunk2625.count = 512 := rfl

theorem size2626_2627 : chunk2626.count = 512 := rfl

def tree2625_2627 : PackedTree := .join chunk2625 chunk2626

theorem size2625_2627 : tree2625_2627.count = 1024 := countPair chunk2625 chunk2626 512 512 size2625_2626 size2626_2627

theorem size2627_2628 : chunk2627.count = 512 := rfl

theorem size2628_2629 : chunk2628.count = 512 := rfl

theorem size2629_2630 : chunk2629.count = 512 := rfl

def tree2628_2630 : PackedTree := .join chunk2628 chunk2629

theorem size2628_2630 : tree2628_2630.count = 1024 := countPair chunk2628 chunk2629 512 512 size2628_2629 size2629_2630

def tree2627_2630 : PackedTree := .join chunk2627 tree2628_2630

theorem size2627_2630 : tree2627_2630.count = 1536 := countPair chunk2627 tree2628_2630 512 1024 size2627_2628 size2628_2630

def tree2625_2630 : PackedTree := .join tree2625_2627 tree2627_2630

theorem size2625_2630 : tree2625_2630.count = 2560 := countPair tree2625_2627 tree2627_2630 1024 1536 size2625_2627 size2627_2630

theorem size2630_2631 : chunk2630.count = 512 := rfl

theorem size2631_2632 : chunk2631.count = 512 := rfl

theorem size2632_2633 : chunk2632.count = 512 := rfl

def tree2631_2633 : PackedTree := .join chunk2631 chunk2632

theorem size2631_2633 : tree2631_2633.count = 1024 := countPair chunk2631 chunk2632 512 512 size2631_2632 size2632_2633

def tree2630_2633 : PackedTree := .join chunk2630 tree2631_2633

theorem size2630_2633 : tree2630_2633.count = 1536 := countPair chunk2630 tree2631_2633 512 1024 size2630_2631 size2631_2633

theorem size2633_2634 : chunk2633.count = 512 := rfl

theorem size2634_2635 : chunk2634.count = 512 := rfl

theorem size2635_2636 : chunk2635.count = 512 := rfl

def tree2634_2636 : PackedTree := .join chunk2634 chunk2635

theorem size2634_2636 : tree2634_2636.count = 1024 := countPair chunk2634 chunk2635 512 512 size2634_2635 size2635_2636

def tree2633_2636 : PackedTree := .join chunk2633 tree2634_2636

theorem size2633_2636 : tree2633_2636.count = 1536 := countPair chunk2633 tree2634_2636 512 1024 size2633_2634 size2634_2636

def tree2630_2636 : PackedTree := .join tree2630_2633 tree2633_2636

theorem size2630_2636 : tree2630_2636.count = 3072 := countPair tree2630_2633 tree2633_2636 1536 1536 size2630_2633 size2633_2636

def tree2625_2636 : PackedTree := .join tree2625_2630 tree2630_2636

theorem size2625_2636 : tree2625_2636.count = 5632 := countPair tree2625_2630 tree2630_2636 2560 3072 size2625_2630 size2630_2636

def tree2615_2636 : PackedTree := .join tree2615_2625 tree2625_2636

theorem size2615_2636 : tree2615_2636.count = 10752 := countPair tree2615_2625 tree2625_2636 5120 5632 size2615_2625 size2625_2636

theorem size2636_2637 : chunk2636.count = 512 := rfl

theorem size2637_2638 : chunk2637.count = 512 := rfl

def tree2636_2638 : PackedTree := .join chunk2636 chunk2637

theorem size2636_2638 : tree2636_2638.count = 1024 := countPair chunk2636 chunk2637 512 512 size2636_2637 size2637_2638

theorem size2638_2639 : chunk2638.count = 512 := rfl

theorem size2639_2640 : chunk2639.count = 512 := rfl

theorem size2640_2641 : chunk2640.count = 512 := rfl

def tree2639_2641 : PackedTree := .join chunk2639 chunk2640

theorem size2639_2641 : tree2639_2641.count = 1024 := countPair chunk2639 chunk2640 512 512 size2639_2640 size2640_2641

def tree2638_2641 : PackedTree := .join chunk2638 tree2639_2641

theorem size2638_2641 : tree2638_2641.count = 1536 := countPair chunk2638 tree2639_2641 512 1024 size2638_2639 size2639_2641

def tree2636_2641 : PackedTree := .join tree2636_2638 tree2638_2641

theorem size2636_2641 : tree2636_2641.count = 2560 := countPair tree2636_2638 tree2638_2641 1024 1536 size2636_2638 size2638_2641

theorem size2641_2642 : chunk2641.count = 512 := rfl

theorem size2642_2643 : chunk2642.count = 512 := rfl

theorem size2643_2644 : chunk2643.count = 512 := rfl

def tree2642_2644 : PackedTree := .join chunk2642 chunk2643

theorem size2642_2644 : tree2642_2644.count = 1024 := countPair chunk2642 chunk2643 512 512 size2642_2643 size2643_2644

def tree2641_2644 : PackedTree := .join chunk2641 tree2642_2644

theorem size2641_2644 : tree2641_2644.count = 1536 := countPair chunk2641 tree2642_2644 512 1024 size2641_2642 size2642_2644

theorem size2644_2645 : chunk2644.count = 512 := rfl

theorem size2645_2646 : chunk2645.count = 512 := rfl

theorem size2646_2647 : chunk2646.count = 512 := rfl

def tree2645_2647 : PackedTree := .join chunk2645 chunk2646

theorem size2645_2647 : tree2645_2647.count = 1024 := countPair chunk2645 chunk2646 512 512 size2645_2646 size2646_2647

def tree2644_2647 : PackedTree := .join chunk2644 tree2645_2647

theorem size2644_2647 : tree2644_2647.count = 1536 := countPair chunk2644 tree2645_2647 512 1024 size2644_2645 size2645_2647

def tree2641_2647 : PackedTree := .join tree2641_2644 tree2644_2647

theorem size2641_2647 : tree2641_2647.count = 3072 := countPair tree2641_2644 tree2644_2647 1536 1536 size2641_2644 size2644_2647

def tree2636_2647 : PackedTree := .join tree2636_2641 tree2641_2647

theorem size2636_2647 : tree2636_2647.count = 5632 := countPair tree2636_2641 tree2641_2647 2560 3072 size2636_2641 size2641_2647

theorem size2647_2648 : chunk2647.count = 512 := rfl

theorem size2648_2649 : chunk2648.count = 512 := rfl

def tree2647_2649 : PackedTree := .join chunk2647 chunk2648

theorem size2647_2649 : tree2647_2649.count = 1024 := countPair chunk2647 chunk2648 512 512 size2647_2648 size2648_2649

theorem size2649_2650 : chunk2649.count = 512 := rfl

theorem size2650_2651 : chunk2650.count = 512 := rfl

theorem size2651_2652 : chunk2651.count = 512 := rfl

def tree2650_2652 : PackedTree := .join chunk2650 chunk2651

theorem size2650_2652 : tree2650_2652.count = 1024 := countPair chunk2650 chunk2651 512 512 size2650_2651 size2651_2652

def tree2649_2652 : PackedTree := .join chunk2649 tree2650_2652

theorem size2649_2652 : tree2649_2652.count = 1536 := countPair chunk2649 tree2650_2652 512 1024 size2649_2650 size2650_2652

def tree2647_2652 : PackedTree := .join tree2647_2649 tree2649_2652

theorem size2647_2652 : tree2647_2652.count = 2560 := countPair tree2647_2649 tree2649_2652 1024 1536 size2647_2649 size2649_2652

theorem size2652_2653 : chunk2652.count = 512 := rfl

theorem size2653_2654 : chunk2653.count = 512 := rfl

theorem size2654_2655 : chunk2654.count = 512 := rfl

def tree2653_2655 : PackedTree := .join chunk2653 chunk2654

theorem size2653_2655 : tree2653_2655.count = 1024 := countPair chunk2653 chunk2654 512 512 size2653_2654 size2654_2655

def tree2652_2655 : PackedTree := .join chunk2652 tree2653_2655

theorem size2652_2655 : tree2652_2655.count = 1536 := countPair chunk2652 tree2653_2655 512 1024 size2652_2653 size2653_2655

theorem size2655_2656 : chunk2655.count = 512 := rfl

theorem size2656_2657 : chunk2656.count = 512 := rfl

theorem size2657_2658 : chunk2657.count = 512 := rfl

def tree2656_2658 : PackedTree := .join chunk2656 chunk2657

theorem size2656_2658 : tree2656_2658.count = 1024 := countPair chunk2656 chunk2657 512 512 size2656_2657 size2657_2658

def tree2655_2658 : PackedTree := .join chunk2655 tree2656_2658

theorem size2655_2658 : tree2655_2658.count = 1536 := countPair chunk2655 tree2656_2658 512 1024 size2655_2656 size2656_2658

def tree2652_2658 : PackedTree := .join tree2652_2655 tree2655_2658

theorem size2652_2658 : tree2652_2658.count = 3072 := countPair tree2652_2655 tree2655_2658 1536 1536 size2652_2655 size2655_2658

def tree2647_2658 : PackedTree := .join tree2647_2652 tree2652_2658

theorem size2647_2658 : tree2647_2658.count = 5632 := countPair tree2647_2652 tree2652_2658 2560 3072 size2647_2652 size2652_2658

def tree2636_2658 : PackedTree := .join tree2636_2647 tree2647_2658

theorem size2636_2658 : tree2636_2658.count = 11264 := countPair tree2636_2647 tree2647_2658 5632 5632 size2636_2647 size2647_2658

def tree2615_2658 : PackedTree := .join tree2615_2636 tree2636_2658

theorem size2615_2658 : tree2615_2658.count = 22016 := countPair tree2615_2636 tree2636_2658 10752 11264 size2615_2636 size2636_2658

theorem size2658_2659 : chunk2658.count = 512 := rfl

theorem size2659_2660 : chunk2659.count = 512 := rfl

def tree2658_2660 : PackedTree := .join chunk2658 chunk2659

theorem size2658_2660 : tree2658_2660.count = 1024 := countPair chunk2658 chunk2659 512 512 size2658_2659 size2659_2660

theorem size2660_2661 : chunk2660.count = 512 := rfl

theorem size2661_2662 : chunk2661.count = 512 := rfl

theorem size2662_2663 : chunk2662.count = 512 := rfl

def tree2661_2663 : PackedTree := .join chunk2661 chunk2662

theorem size2661_2663 : tree2661_2663.count = 1024 := countPair chunk2661 chunk2662 512 512 size2661_2662 size2662_2663

def tree2660_2663 : PackedTree := .join chunk2660 tree2661_2663

theorem size2660_2663 : tree2660_2663.count = 1536 := countPair chunk2660 tree2661_2663 512 1024 size2660_2661 size2661_2663

def tree2658_2663 : PackedTree := .join tree2658_2660 tree2660_2663

theorem size2658_2663 : tree2658_2663.count = 2560 := countPair tree2658_2660 tree2660_2663 1024 1536 size2658_2660 size2660_2663

theorem size2663_2664 : chunk2663.count = 512 := rfl

theorem size2664_2665 : chunk2664.count = 512 := rfl

theorem size2665_2666 : chunk2665.count = 512 := rfl

def tree2664_2666 : PackedTree := .join chunk2664 chunk2665

theorem size2664_2666 : tree2664_2666.count = 1024 := countPair chunk2664 chunk2665 512 512 size2664_2665 size2665_2666

def tree2663_2666 : PackedTree := .join chunk2663 tree2664_2666

theorem size2663_2666 : tree2663_2666.count = 1536 := countPair chunk2663 tree2664_2666 512 1024 size2663_2664 size2664_2666

theorem size2666_2667 : chunk2666.count = 512 := rfl

theorem size2667_2668 : chunk2667.count = 512 := rfl

theorem size2668_2669 : chunk2668.count = 512 := rfl

def tree2667_2669 : PackedTree := .join chunk2667 chunk2668

theorem size2667_2669 : tree2667_2669.count = 1024 := countPair chunk2667 chunk2668 512 512 size2667_2668 size2668_2669

def tree2666_2669 : PackedTree := .join chunk2666 tree2667_2669

theorem size2666_2669 : tree2666_2669.count = 1536 := countPair chunk2666 tree2667_2669 512 1024 size2666_2667 size2667_2669

def tree2663_2669 : PackedTree := .join tree2663_2666 tree2666_2669

theorem size2663_2669 : tree2663_2669.count = 3072 := countPair tree2663_2666 tree2666_2669 1536 1536 size2663_2666 size2666_2669

def tree2658_2669 : PackedTree := .join tree2658_2663 tree2663_2669

theorem size2658_2669 : tree2658_2669.count = 5632 := countPair tree2658_2663 tree2663_2669 2560 3072 size2658_2663 size2663_2669

theorem size2669_2670 : chunk2669.count = 512 := rfl

theorem size2670_2671 : chunk2670.count = 512 := rfl

def tree2669_2671 : PackedTree := .join chunk2669 chunk2670

theorem size2669_2671 : tree2669_2671.count = 1024 := countPair chunk2669 chunk2670 512 512 size2669_2670 size2670_2671

theorem size2671_2672 : chunk2671.count = 512 := rfl

theorem size2672_2673 : chunk2672.count = 512 := rfl

theorem size2673_2674 : chunk2673.count = 512 := rfl

def tree2672_2674 : PackedTree := .join chunk2672 chunk2673

theorem size2672_2674 : tree2672_2674.count = 1024 := countPair chunk2672 chunk2673 512 512 size2672_2673 size2673_2674

def tree2671_2674 : PackedTree := .join chunk2671 tree2672_2674

theorem size2671_2674 : tree2671_2674.count = 1536 := countPair chunk2671 tree2672_2674 512 1024 size2671_2672 size2672_2674

def tree2669_2674 : PackedTree := .join tree2669_2671 tree2671_2674

theorem size2669_2674 : tree2669_2674.count = 2560 := countPair tree2669_2671 tree2671_2674 1024 1536 size2669_2671 size2671_2674

theorem size2674_2675 : chunk2674.count = 512 := rfl

theorem size2675_2676 : chunk2675.count = 512 := rfl

theorem size2676_2677 : chunk2676.count = 512 := rfl

def tree2675_2677 : PackedTree := .join chunk2675 chunk2676

theorem size2675_2677 : tree2675_2677.count = 1024 := countPair chunk2675 chunk2676 512 512 size2675_2676 size2676_2677

def tree2674_2677 : PackedTree := .join chunk2674 tree2675_2677

theorem size2674_2677 : tree2674_2677.count = 1536 := countPair chunk2674 tree2675_2677 512 1024 size2674_2675 size2675_2677

theorem size2677_2678 : chunk2677.count = 512 := rfl

theorem size2678_2679 : chunk2678.count = 512 := rfl

theorem size2679_2680 : chunk2679.count = 512 := rfl

def tree2678_2680 : PackedTree := .join chunk2678 chunk2679

theorem size2678_2680 : tree2678_2680.count = 1024 := countPair chunk2678 chunk2679 512 512 size2678_2679 size2679_2680

def tree2677_2680 : PackedTree := .join chunk2677 tree2678_2680

theorem size2677_2680 : tree2677_2680.count = 1536 := countPair chunk2677 tree2678_2680 512 1024 size2677_2678 size2678_2680

def tree2674_2680 : PackedTree := .join tree2674_2677 tree2677_2680

theorem size2674_2680 : tree2674_2680.count = 3072 := countPair tree2674_2677 tree2677_2680 1536 1536 size2674_2677 size2677_2680

def tree2669_2680 : PackedTree := .join tree2669_2674 tree2674_2680

theorem size2669_2680 : tree2669_2680.count = 5632 := countPair tree2669_2674 tree2674_2680 2560 3072 size2669_2674 size2674_2680

def tree2658_2680 : PackedTree := .join tree2658_2669 tree2669_2680

theorem size2658_2680 : tree2658_2680.count = 11264 := countPair tree2658_2669 tree2669_2680 5632 5632 size2658_2669 size2669_2680

theorem size2680_2681 : chunk2680.count = 512 := rfl

theorem size2681_2682 : chunk2681.count = 512 := rfl

def tree2680_2682 : PackedTree := .join chunk2680 chunk2681

theorem size2680_2682 : tree2680_2682.count = 1024 := countPair chunk2680 chunk2681 512 512 size2680_2681 size2681_2682

theorem size2682_2683 : chunk2682.count = 512 := rfl

theorem size2683_2684 : chunk2683.count = 512 := rfl

theorem size2684_2685 : chunk2684.count = 512 := rfl

def tree2683_2685 : PackedTree := .join chunk2683 chunk2684

theorem size2683_2685 : tree2683_2685.count = 1024 := countPair chunk2683 chunk2684 512 512 size2683_2684 size2684_2685

def tree2682_2685 : PackedTree := .join chunk2682 tree2683_2685

theorem size2682_2685 : tree2682_2685.count = 1536 := countPair chunk2682 tree2683_2685 512 1024 size2682_2683 size2683_2685

def tree2680_2685 : PackedTree := .join tree2680_2682 tree2682_2685

theorem size2680_2685 : tree2680_2685.count = 2560 := countPair tree2680_2682 tree2682_2685 1024 1536 size2680_2682 size2682_2685

theorem size2685_2686 : chunk2685.count = 512 := rfl

theorem size2686_2687 : chunk2686.count = 512 := rfl

theorem size2687_2688 : chunk2687.count = 512 := rfl

def tree2686_2688 : PackedTree := .join chunk2686 chunk2687

theorem size2686_2688 : tree2686_2688.count = 1024 := countPair chunk2686 chunk2687 512 512 size2686_2687 size2687_2688

def tree2685_2688 : PackedTree := .join chunk2685 tree2686_2688

theorem size2685_2688 : tree2685_2688.count = 1536 := countPair chunk2685 tree2686_2688 512 1024 size2685_2686 size2686_2688

theorem size2688_2689 : chunk2688.count = 512 := rfl

theorem size2689_2690 : chunk2689.count = 512 := rfl

theorem size2690_2691 : chunk2690.count = 512 := rfl

def tree2689_2691 : PackedTree := .join chunk2689 chunk2690

theorem size2689_2691 : tree2689_2691.count = 1024 := countPair chunk2689 chunk2690 512 512 size2689_2690 size2690_2691

def tree2688_2691 : PackedTree := .join chunk2688 tree2689_2691

theorem size2688_2691 : tree2688_2691.count = 1536 := countPair chunk2688 tree2689_2691 512 1024 size2688_2689 size2689_2691

def tree2685_2691 : PackedTree := .join tree2685_2688 tree2688_2691

theorem size2685_2691 : tree2685_2691.count = 3072 := countPair tree2685_2688 tree2688_2691 1536 1536 size2685_2688 size2688_2691

def tree2680_2691 : PackedTree := .join tree2680_2685 tree2685_2691

theorem size2680_2691 : tree2680_2691.count = 5632 := countPair tree2680_2685 tree2685_2691 2560 3072 size2680_2685 size2685_2691

theorem size2691_2692 : chunk2691.count = 512 := rfl

theorem size2692_2693 : chunk2692.count = 512 := rfl

def tree2691_2693 : PackedTree := .join chunk2691 chunk2692

theorem size2691_2693 : tree2691_2693.count = 1024 := countPair chunk2691 chunk2692 512 512 size2691_2692 size2692_2693

theorem size2693_2694 : chunk2693.count = 512 := rfl

theorem size2694_2695 : chunk2694.count = 512 := rfl

theorem size2695_2696 : chunk2695.count = 512 := rfl

def tree2694_2696 : PackedTree := .join chunk2694 chunk2695

theorem size2694_2696 : tree2694_2696.count = 1024 := countPair chunk2694 chunk2695 512 512 size2694_2695 size2695_2696

def tree2693_2696 : PackedTree := .join chunk2693 tree2694_2696

theorem size2693_2696 : tree2693_2696.count = 1536 := countPair chunk2693 tree2694_2696 512 1024 size2693_2694 size2694_2696

def tree2691_2696 : PackedTree := .join tree2691_2693 tree2693_2696

theorem size2691_2696 : tree2691_2696.count = 2560 := countPair tree2691_2693 tree2693_2696 1024 1536 size2691_2693 size2693_2696

theorem size2696_2697 : chunk2696.count = 512 := rfl

theorem size2697_2698 : chunk2697.count = 512 := rfl

theorem size2698_2699 : chunk2698.count = 512 := rfl

def tree2697_2699 : PackedTree := .join chunk2697 chunk2698

theorem size2697_2699 : tree2697_2699.count = 1024 := countPair chunk2697 chunk2698 512 512 size2697_2698 size2698_2699

def tree2696_2699 : PackedTree := .join chunk2696 tree2697_2699

theorem size2696_2699 : tree2696_2699.count = 1536 := countPair chunk2696 tree2697_2699 512 1024 size2696_2697 size2697_2699

theorem size2699_2700 : chunk2699.count = 512 := rfl

theorem size2700_2701 : chunk2700.count = 512 := rfl

theorem size2701_2702 : chunk2701.count = 512 := rfl

def tree2700_2702 : PackedTree := .join chunk2700 chunk2701

theorem size2700_2702 : tree2700_2702.count = 1024 := countPair chunk2700 chunk2701 512 512 size2700_2701 size2701_2702

def tree2699_2702 : PackedTree := .join chunk2699 tree2700_2702

theorem size2699_2702 : tree2699_2702.count = 1536 := countPair chunk2699 tree2700_2702 512 1024 size2699_2700 size2700_2702

def tree2696_2702 : PackedTree := .join tree2696_2699 tree2699_2702

theorem size2696_2702 : tree2696_2702.count = 3072 := countPair tree2696_2699 tree2699_2702 1536 1536 size2696_2699 size2699_2702

def tree2691_2702 : PackedTree := .join tree2691_2696 tree2696_2702

theorem size2691_2702 : tree2691_2702.count = 5632 := countPair tree2691_2696 tree2696_2702 2560 3072 size2691_2696 size2696_2702

def tree2680_2702 : PackedTree := .join tree2680_2691 tree2691_2702

theorem size2680_2702 : tree2680_2702.count = 11264 := countPair tree2680_2691 tree2691_2702 5632 5632 size2680_2691 size2691_2702

def tree2658_2702 : PackedTree := .join tree2658_2680 tree2680_2702

theorem size2658_2702 : tree2658_2702.count = 22528 := countPair tree2658_2680 tree2680_2702 11264 11264 size2658_2680 size2680_2702

def tree2615_2702 : PackedTree := .join tree2615_2658 tree2658_2702

theorem size2615_2702 : tree2615_2702.count = 44544 := countPair tree2615_2658 tree2658_2702 22016 22528 size2615_2658 size2658_2702

theorem size2702_2703 : chunk2702.count = 512 := rfl

theorem size2703_2704 : chunk2703.count = 512 := rfl

def tree2702_2704 : PackedTree := .join chunk2702 chunk2703

theorem size2702_2704 : tree2702_2704.count = 1024 := countPair chunk2702 chunk2703 512 512 size2702_2703 size2703_2704

theorem size2704_2705 : chunk2704.count = 512 := rfl

theorem size2705_2706 : chunk2705.count = 512 := rfl

theorem size2706_2707 : chunk2706.count = 512 := rfl

def tree2705_2707 : PackedTree := .join chunk2705 chunk2706

theorem size2705_2707 : tree2705_2707.count = 1024 := countPair chunk2705 chunk2706 512 512 size2705_2706 size2706_2707

def tree2704_2707 : PackedTree := .join chunk2704 tree2705_2707

theorem size2704_2707 : tree2704_2707.count = 1536 := countPair chunk2704 tree2705_2707 512 1024 size2704_2705 size2705_2707

def tree2702_2707 : PackedTree := .join tree2702_2704 tree2704_2707

theorem size2702_2707 : tree2702_2707.count = 2560 := countPair tree2702_2704 tree2704_2707 1024 1536 size2702_2704 size2704_2707

theorem size2707_2708 : chunk2707.count = 512 := rfl

theorem size2708_2709 : chunk2708.count = 512 := rfl

def tree2707_2709 : PackedTree := .join chunk2707 chunk2708

theorem size2707_2709 : tree2707_2709.count = 1024 := countPair chunk2707 chunk2708 512 512 size2707_2708 size2708_2709

theorem size2709_2710 : chunk2709.count = 512 := rfl

theorem size2710_2711 : chunk2710.count = 512 := rfl

theorem size2711_2712 : chunk2711.count = 512 := rfl

def tree2710_2712 : PackedTree := .join chunk2710 chunk2711

theorem size2710_2712 : tree2710_2712.count = 1024 := countPair chunk2710 chunk2711 512 512 size2710_2711 size2711_2712

def tree2709_2712 : PackedTree := .join chunk2709 tree2710_2712

theorem size2709_2712 : tree2709_2712.count = 1536 := countPair chunk2709 tree2710_2712 512 1024 size2709_2710 size2710_2712

def tree2707_2712 : PackedTree := .join tree2707_2709 tree2709_2712

theorem size2707_2712 : tree2707_2712.count = 2560 := countPair tree2707_2709 tree2709_2712 1024 1536 size2707_2709 size2709_2712

def tree2702_2712 : PackedTree := .join tree2702_2707 tree2707_2712

theorem size2702_2712 : tree2702_2712.count = 5120 := countPair tree2702_2707 tree2707_2712 2560 2560 size2702_2707 size2707_2712

theorem size2712_2713 : chunk2712.count = 512 := rfl

theorem size2713_2714 : chunk2713.count = 512 := rfl

def tree2712_2714 : PackedTree := .join chunk2712 chunk2713

theorem size2712_2714 : tree2712_2714.count = 1024 := countPair chunk2712 chunk2713 512 512 size2712_2713 size2713_2714

theorem size2714_2715 : chunk2714.count = 512 := rfl

theorem size2715_2716 : chunk2715.count = 512 := rfl

theorem size2716_2717 : chunk2716.count = 512 := rfl

def tree2715_2717 : PackedTree := .join chunk2715 chunk2716

theorem size2715_2717 : tree2715_2717.count = 1024 := countPair chunk2715 chunk2716 512 512 size2715_2716 size2716_2717

def tree2714_2717 : PackedTree := .join chunk2714 tree2715_2717

theorem size2714_2717 : tree2714_2717.count = 1536 := countPair chunk2714 tree2715_2717 512 1024 size2714_2715 size2715_2717

def tree2712_2717 : PackedTree := .join tree2712_2714 tree2714_2717

theorem size2712_2717 : tree2712_2717.count = 2560 := countPair tree2712_2714 tree2714_2717 1024 1536 size2712_2714 size2714_2717

theorem size2717_2718 : chunk2717.count = 512 := rfl

theorem size2718_2719 : chunk2718.count = 512 := rfl

theorem size2719_2720 : chunk2719.count = 512 := rfl

def tree2718_2720 : PackedTree := .join chunk2718 chunk2719

theorem size2718_2720 : tree2718_2720.count = 1024 := countPair chunk2718 chunk2719 512 512 size2718_2719 size2719_2720

def tree2717_2720 : PackedTree := .join chunk2717 tree2718_2720

theorem size2717_2720 : tree2717_2720.count = 1536 := countPair chunk2717 tree2718_2720 512 1024 size2717_2718 size2718_2720

theorem size2720_2721 : chunk2720.count = 512 := rfl

theorem size2721_2722 : chunk2721.count = 512 := rfl

theorem size2722_2723 : chunk2722.count = 512 := rfl

def tree2721_2723 : PackedTree := .join chunk2721 chunk2722

theorem size2721_2723 : tree2721_2723.count = 1024 := countPair chunk2721 chunk2722 512 512 size2721_2722 size2722_2723

def tree2720_2723 : PackedTree := .join chunk2720 tree2721_2723

theorem size2720_2723 : tree2720_2723.count = 1536 := countPair chunk2720 tree2721_2723 512 1024 size2720_2721 size2721_2723

def tree2717_2723 : PackedTree := .join tree2717_2720 tree2720_2723

theorem size2717_2723 : tree2717_2723.count = 3072 := countPair tree2717_2720 tree2720_2723 1536 1536 size2717_2720 size2720_2723

def tree2712_2723 : PackedTree := .join tree2712_2717 tree2717_2723

theorem size2712_2723 : tree2712_2723.count = 5632 := countPair tree2712_2717 tree2717_2723 2560 3072 size2712_2717 size2717_2723

def tree2702_2723 : PackedTree := .join tree2702_2712 tree2712_2723

theorem size2702_2723 : tree2702_2723.count = 10752 := countPair tree2702_2712 tree2712_2723 5120 5632 size2702_2712 size2712_2723

theorem size2723_2724 : chunk2723.count = 512 := rfl

theorem size2724_2725 : chunk2724.count = 512 := rfl

def tree2723_2725 : PackedTree := .join chunk2723 chunk2724

theorem size2723_2725 : tree2723_2725.count = 1024 := countPair chunk2723 chunk2724 512 512 size2723_2724 size2724_2725

theorem size2725_2726 : chunk2725.count = 512 := rfl

theorem size2726_2727 : chunk2726.count = 512 := rfl

theorem size2727_2728 : chunk2727.count = 512 := rfl

def tree2726_2728 : PackedTree := .join chunk2726 chunk2727

theorem size2726_2728 : tree2726_2728.count = 1024 := countPair chunk2726 chunk2727 512 512 size2726_2727 size2727_2728

def tree2725_2728 : PackedTree := .join chunk2725 tree2726_2728

theorem size2725_2728 : tree2725_2728.count = 1536 := countPair chunk2725 tree2726_2728 512 1024 size2725_2726 size2726_2728

def tree2723_2728 : PackedTree := .join tree2723_2725 tree2725_2728

theorem size2723_2728 : tree2723_2728.count = 2560 := countPair tree2723_2725 tree2725_2728 1024 1536 size2723_2725 size2725_2728

theorem size2728_2729 : chunk2728.count = 512 := rfl

theorem size2729_2730 : chunk2729.count = 512 := rfl

theorem size2730_2731 : chunk2730.count = 512 := rfl

def tree2729_2731 : PackedTree := .join chunk2729 chunk2730

theorem size2729_2731 : tree2729_2731.count = 1024 := countPair chunk2729 chunk2730 512 512 size2729_2730 size2730_2731

def tree2728_2731 : PackedTree := .join chunk2728 tree2729_2731

theorem size2728_2731 : tree2728_2731.count = 1536 := countPair chunk2728 tree2729_2731 512 1024 size2728_2729 size2729_2731

theorem size2731_2732 : chunk2731.count = 512 := rfl

theorem size2732_2733 : chunk2732.count = 512 := rfl

theorem size2733_2734 : chunk2733.count = 512 := rfl

def tree2732_2734 : PackedTree := .join chunk2732 chunk2733

theorem size2732_2734 : tree2732_2734.count = 1024 := countPair chunk2732 chunk2733 512 512 size2732_2733 size2733_2734

def tree2731_2734 : PackedTree := .join chunk2731 tree2732_2734

theorem size2731_2734 : tree2731_2734.count = 1536 := countPair chunk2731 tree2732_2734 512 1024 size2731_2732 size2732_2734

def tree2728_2734 : PackedTree := .join tree2728_2731 tree2731_2734

theorem size2728_2734 : tree2728_2734.count = 3072 := countPair tree2728_2731 tree2731_2734 1536 1536 size2728_2731 size2731_2734

def tree2723_2734 : PackedTree := .join tree2723_2728 tree2728_2734

theorem size2723_2734 : tree2723_2734.count = 5632 := countPair tree2723_2728 tree2728_2734 2560 3072 size2723_2728 size2728_2734

theorem size2734_2735 : chunk2734.count = 512 := rfl

theorem size2735_2736 : chunk2735.count = 512 := rfl

def tree2734_2736 : PackedTree := .join chunk2734 chunk2735

theorem size2734_2736 : tree2734_2736.count = 1024 := countPair chunk2734 chunk2735 512 512 size2734_2735 size2735_2736

theorem size2736_2737 : chunk2736.count = 512 := rfl

theorem size2737_2738 : chunk2737.count = 512 := rfl

theorem size2738_2739 : chunk2738.count = 512 := rfl

def tree2737_2739 : PackedTree := .join chunk2737 chunk2738

theorem size2737_2739 : tree2737_2739.count = 1024 := countPair chunk2737 chunk2738 512 512 size2737_2738 size2738_2739

def tree2736_2739 : PackedTree := .join chunk2736 tree2737_2739

theorem size2736_2739 : tree2736_2739.count = 1536 := countPair chunk2736 tree2737_2739 512 1024 size2736_2737 size2737_2739

def tree2734_2739 : PackedTree := .join tree2734_2736 tree2736_2739

theorem size2734_2739 : tree2734_2739.count = 2560 := countPair tree2734_2736 tree2736_2739 1024 1536 size2734_2736 size2736_2739

theorem size2739_2740 : chunk2739.count = 512 := rfl

theorem size2740_2741 : chunk2740.count = 512 := rfl

theorem size2741_2742 : chunk2741.count = 512 := rfl

def tree2740_2742 : PackedTree := .join chunk2740 chunk2741

theorem size2740_2742 : tree2740_2742.count = 1024 := countPair chunk2740 chunk2741 512 512 size2740_2741 size2741_2742

def tree2739_2742 : PackedTree := .join chunk2739 tree2740_2742

theorem size2739_2742 : tree2739_2742.count = 1536 := countPair chunk2739 tree2740_2742 512 1024 size2739_2740 size2740_2742

theorem size2742_2743 : chunk2742.count = 512 := rfl

theorem size2743_2744 : chunk2743.count = 512 := rfl

theorem size2744_2745 : chunk2744.count = 512 := rfl

def tree2743_2745 : PackedTree := .join chunk2743 chunk2744

theorem size2743_2745 : tree2743_2745.count = 1024 := countPair chunk2743 chunk2744 512 512 size2743_2744 size2744_2745

def tree2742_2745 : PackedTree := .join chunk2742 tree2743_2745

theorem size2742_2745 : tree2742_2745.count = 1536 := countPair chunk2742 tree2743_2745 512 1024 size2742_2743 size2743_2745

def tree2739_2745 : PackedTree := .join tree2739_2742 tree2742_2745

theorem size2739_2745 : tree2739_2745.count = 3072 := countPair tree2739_2742 tree2742_2745 1536 1536 size2739_2742 size2742_2745

def tree2734_2745 : PackedTree := .join tree2734_2739 tree2739_2745

theorem size2734_2745 : tree2734_2745.count = 5632 := countPair tree2734_2739 tree2739_2745 2560 3072 size2734_2739 size2739_2745

def tree2723_2745 : PackedTree := .join tree2723_2734 tree2734_2745

theorem size2723_2745 : tree2723_2745.count = 11264 := countPair tree2723_2734 tree2734_2745 5632 5632 size2723_2734 size2734_2745

def tree2702_2745 : PackedTree := .join tree2702_2723 tree2723_2745

theorem size2702_2745 : tree2702_2745.count = 22016 := countPair tree2702_2723 tree2723_2745 10752 11264 size2702_2723 size2723_2745

theorem size2745_2746 : chunk2745.count = 512 := rfl

theorem size2746_2747 : chunk2746.count = 512 := rfl

def tree2745_2747 : PackedTree := .join chunk2745 chunk2746

theorem size2745_2747 : tree2745_2747.count = 1024 := countPair chunk2745 chunk2746 512 512 size2745_2746 size2746_2747

theorem size2747_2748 : chunk2747.count = 512 := rfl

theorem size2748_2749 : chunk2748.count = 512 := rfl

theorem size2749_2750 : chunk2749.count = 512 := rfl

def tree2748_2750 : PackedTree := .join chunk2748 chunk2749

theorem size2748_2750 : tree2748_2750.count = 1024 := countPair chunk2748 chunk2749 512 512 size2748_2749 size2749_2750

def tree2747_2750 : PackedTree := .join chunk2747 tree2748_2750

theorem size2747_2750 : tree2747_2750.count = 1536 := countPair chunk2747 tree2748_2750 512 1024 size2747_2748 size2748_2750

def tree2745_2750 : PackedTree := .join tree2745_2747 tree2747_2750

theorem size2745_2750 : tree2745_2750.count = 2560 := countPair tree2745_2747 tree2747_2750 1024 1536 size2745_2747 size2747_2750

theorem size2750_2751 : chunk2750.count = 512 := rfl

theorem size2751_2752 : chunk2751.count = 512 := rfl

theorem size2752_2753 : chunk2752.count = 512 := rfl

def tree2751_2753 : PackedTree := .join chunk2751 chunk2752

theorem size2751_2753 : tree2751_2753.count = 1024 := countPair chunk2751 chunk2752 512 512 size2751_2752 size2752_2753

def tree2750_2753 : PackedTree := .join chunk2750 tree2751_2753

theorem size2750_2753 : tree2750_2753.count = 1536 := countPair chunk2750 tree2751_2753 512 1024 size2750_2751 size2751_2753

theorem size2753_2754 : chunk2753.count = 512 := rfl

theorem size2754_2755 : chunk2754.count = 512 := rfl

theorem size2755_2756 : chunk2755.count = 512 := rfl

def tree2754_2756 : PackedTree := .join chunk2754 chunk2755

theorem size2754_2756 : tree2754_2756.count = 1024 := countPair chunk2754 chunk2755 512 512 size2754_2755 size2755_2756

def tree2753_2756 : PackedTree := .join chunk2753 tree2754_2756

theorem size2753_2756 : tree2753_2756.count = 1536 := countPair chunk2753 tree2754_2756 512 1024 size2753_2754 size2754_2756

def tree2750_2756 : PackedTree := .join tree2750_2753 tree2753_2756

theorem size2750_2756 : tree2750_2756.count = 3072 := countPair tree2750_2753 tree2753_2756 1536 1536 size2750_2753 size2753_2756

def tree2745_2756 : PackedTree := .join tree2745_2750 tree2750_2756

theorem size2745_2756 : tree2745_2756.count = 5632 := countPair tree2745_2750 tree2750_2756 2560 3072 size2745_2750 size2750_2756

theorem size2756_2757 : chunk2756.count = 512 := rfl

theorem size2757_2758 : chunk2757.count = 512 := rfl

def tree2756_2758 : PackedTree := .join chunk2756 chunk2757

theorem size2756_2758 : tree2756_2758.count = 1024 := countPair chunk2756 chunk2757 512 512 size2756_2757 size2757_2758

theorem size2758_2759 : chunk2758.count = 512 := rfl

theorem size2759_2760 : chunk2759.count = 512 := rfl

theorem size2760_2761 : chunk2760.count = 512 := rfl

def tree2759_2761 : PackedTree := .join chunk2759 chunk2760

theorem size2759_2761 : tree2759_2761.count = 1024 := countPair chunk2759 chunk2760 512 512 size2759_2760 size2760_2761

def tree2758_2761 : PackedTree := .join chunk2758 tree2759_2761

theorem size2758_2761 : tree2758_2761.count = 1536 := countPair chunk2758 tree2759_2761 512 1024 size2758_2759 size2759_2761

def tree2756_2761 : PackedTree := .join tree2756_2758 tree2758_2761

theorem size2756_2761 : tree2756_2761.count = 2560 := countPair tree2756_2758 tree2758_2761 1024 1536 size2756_2758 size2758_2761

theorem size2761_2762 : chunk2761.count = 512 := rfl

theorem size2762_2763 : chunk2762.count = 512 := rfl

theorem size2763_2764 : chunk2763.count = 512 := rfl

def tree2762_2764 : PackedTree := .join chunk2762 chunk2763

theorem size2762_2764 : tree2762_2764.count = 1024 := countPair chunk2762 chunk2763 512 512 size2762_2763 size2763_2764

def tree2761_2764 : PackedTree := .join chunk2761 tree2762_2764

theorem size2761_2764 : tree2761_2764.count = 1536 := countPair chunk2761 tree2762_2764 512 1024 size2761_2762 size2762_2764

theorem size2764_2765 : chunk2764.count = 512 := rfl

theorem size2765_2766 : chunk2765.count = 512 := rfl

theorem size2766_2767 : chunk2766.count = 512 := rfl

def tree2765_2767 : PackedTree := .join chunk2765 chunk2766

theorem size2765_2767 : tree2765_2767.count = 1024 := countPair chunk2765 chunk2766 512 512 size2765_2766 size2766_2767

def tree2764_2767 : PackedTree := .join chunk2764 tree2765_2767

theorem size2764_2767 : tree2764_2767.count = 1536 := countPair chunk2764 tree2765_2767 512 1024 size2764_2765 size2765_2767

def tree2761_2767 : PackedTree := .join tree2761_2764 tree2764_2767

theorem size2761_2767 : tree2761_2767.count = 3072 := countPair tree2761_2764 tree2764_2767 1536 1536 size2761_2764 size2764_2767

def tree2756_2767 : PackedTree := .join tree2756_2761 tree2761_2767

theorem size2756_2767 : tree2756_2767.count = 5632 := countPair tree2756_2761 tree2761_2767 2560 3072 size2756_2761 size2761_2767

def tree2745_2767 : PackedTree := .join tree2745_2756 tree2756_2767

theorem size2745_2767 : tree2745_2767.count = 11264 := countPair tree2745_2756 tree2756_2767 5632 5632 size2745_2756 size2756_2767

theorem size2767_2768 : chunk2767.count = 512 := rfl

theorem size2768_2769 : chunk2768.count = 512 := rfl

def tree2767_2769 : PackedTree := .join chunk2767 chunk2768

theorem size2767_2769 : tree2767_2769.count = 1024 := countPair chunk2767 chunk2768 512 512 size2767_2768 size2768_2769

theorem size2769_2770 : chunk2769.count = 512 := rfl

theorem size2770_2771 : chunk2770.count = 512 := rfl

theorem size2771_2772 : chunk2771.count = 512 := rfl

def tree2770_2772 : PackedTree := .join chunk2770 chunk2771

theorem size2770_2772 : tree2770_2772.count = 1024 := countPair chunk2770 chunk2771 512 512 size2770_2771 size2771_2772

def tree2769_2772 : PackedTree := .join chunk2769 tree2770_2772

theorem size2769_2772 : tree2769_2772.count = 1536 := countPair chunk2769 tree2770_2772 512 1024 size2769_2770 size2770_2772

def tree2767_2772 : PackedTree := .join tree2767_2769 tree2769_2772

theorem size2767_2772 : tree2767_2772.count = 2560 := countPair tree2767_2769 tree2769_2772 1024 1536 size2767_2769 size2769_2772

theorem size2772_2773 : chunk2772.count = 512 := rfl

theorem size2773_2774 : chunk2773.count = 512 := rfl

theorem size2774_2775 : chunk2774.count = 512 := rfl

def tree2773_2775 : PackedTree := .join chunk2773 chunk2774

theorem size2773_2775 : tree2773_2775.count = 1024 := countPair chunk2773 chunk2774 512 512 size2773_2774 size2774_2775

def tree2772_2775 : PackedTree := .join chunk2772 tree2773_2775

theorem size2772_2775 : tree2772_2775.count = 1536 := countPair chunk2772 tree2773_2775 512 1024 size2772_2773 size2773_2775

theorem size2775_2776 : chunk2775.count = 512 := rfl

theorem size2776_2777 : chunk2776.count = 512 := rfl

theorem size2777_2778 : chunk2777.count = 512 := rfl

def tree2776_2778 : PackedTree := .join chunk2776 chunk2777

theorem size2776_2778 : tree2776_2778.count = 1024 := countPair chunk2776 chunk2777 512 512 size2776_2777 size2777_2778

def tree2775_2778 : PackedTree := .join chunk2775 tree2776_2778

theorem size2775_2778 : tree2775_2778.count = 1536 := countPair chunk2775 tree2776_2778 512 1024 size2775_2776 size2776_2778

def tree2772_2778 : PackedTree := .join tree2772_2775 tree2775_2778

theorem size2772_2778 : tree2772_2778.count = 3072 := countPair tree2772_2775 tree2775_2778 1536 1536 size2772_2775 size2775_2778

def tree2767_2778 : PackedTree := .join tree2767_2772 tree2772_2778

theorem size2767_2778 : tree2767_2778.count = 5632 := countPair tree2767_2772 tree2772_2778 2560 3072 size2767_2772 size2772_2778

theorem size2778_2779 : chunk2778.count = 512 := rfl

theorem size2779_2780 : chunk2779.count = 512 := rfl

def tree2778_2780 : PackedTree := .join chunk2778 chunk2779

theorem size2778_2780 : tree2778_2780.count = 1024 := countPair chunk2778 chunk2779 512 512 size2778_2779 size2779_2780

theorem size2780_2781 : chunk2780.count = 512 := rfl

theorem size2781_2782 : chunk2781.count = 512 := rfl

theorem size2782_2783 : chunk2782.count = 512 := rfl

def tree2781_2783 : PackedTree := .join chunk2781 chunk2782

theorem size2781_2783 : tree2781_2783.count = 1024 := countPair chunk2781 chunk2782 512 512 size2781_2782 size2782_2783

def tree2780_2783 : PackedTree := .join chunk2780 tree2781_2783

theorem size2780_2783 : tree2780_2783.count = 1536 := countPair chunk2780 tree2781_2783 512 1024 size2780_2781 size2781_2783

def tree2778_2783 : PackedTree := .join tree2778_2780 tree2780_2783

theorem size2778_2783 : tree2778_2783.count = 2560 := countPair tree2778_2780 tree2780_2783 1024 1536 size2778_2780 size2780_2783

theorem size2783_2784 : chunk2783.count = 512 := rfl

theorem size2784_2785 : chunk2784.count = 512 := rfl

theorem size2785_2786 : chunk2785.count = 512 := rfl

def tree2784_2786 : PackedTree := .join chunk2784 chunk2785

theorem size2784_2786 : tree2784_2786.count = 1024 := countPair chunk2784 chunk2785 512 512 size2784_2785 size2785_2786

def tree2783_2786 : PackedTree := .join chunk2783 tree2784_2786

theorem size2783_2786 : tree2783_2786.count = 1536 := countPair chunk2783 tree2784_2786 512 1024 size2783_2784 size2784_2786

theorem size2786_2787 : chunk2786.count = 512 := rfl

theorem size2787_2788 : chunk2787.count = 512 := rfl

theorem size2788_2789 : chunk2788.count = 512 := rfl

def tree2787_2789 : PackedTree := .join chunk2787 chunk2788

theorem size2787_2789 : tree2787_2789.count = 1024 := countPair chunk2787 chunk2788 512 512 size2787_2788 size2788_2789

def tree2786_2789 : PackedTree := .join chunk2786 tree2787_2789

theorem size2786_2789 : tree2786_2789.count = 1536 := countPair chunk2786 tree2787_2789 512 1024 size2786_2787 size2787_2789

def tree2783_2789 : PackedTree := .join tree2783_2786 tree2786_2789

theorem size2783_2789 : tree2783_2789.count = 3072 := countPair tree2783_2786 tree2786_2789 1536 1536 size2783_2786 size2786_2789

def tree2778_2789 : PackedTree := .join tree2778_2783 tree2783_2789

theorem size2778_2789 : tree2778_2789.count = 5632 := countPair tree2778_2783 tree2783_2789 2560 3072 size2778_2783 size2783_2789

def tree2767_2789 : PackedTree := .join tree2767_2778 tree2778_2789

theorem size2767_2789 : tree2767_2789.count = 11264 := countPair tree2767_2778 tree2778_2789 5632 5632 size2767_2778 size2778_2789

def tree2745_2789 : PackedTree := .join tree2745_2767 tree2767_2789

theorem size2745_2789 : tree2745_2789.count = 22528 := countPair tree2745_2767 tree2767_2789 11264 11264 size2745_2767 size2767_2789

def tree2702_2789 : PackedTree := .join tree2702_2745 tree2745_2789

theorem size2702_2789 : tree2702_2789.count = 44544 := countPair tree2702_2745 tree2745_2789 22016 22528 size2702_2745 size2745_2789

def tree2615_2789 : PackedTree := .join tree2615_2702 tree2702_2789

theorem size2615_2789 : tree2615_2789.count = 89088 := countPair tree2615_2702 tree2702_2789 44544 44544 size2615_2702 size2702_2789

def tree2442_2789 : PackedTree := .join tree2442_2615 tree2615_2789

theorem size2442_2789 : tree2442_2789.count = 177664 := countPair tree2442_2615 tree2615_2789 88576 89088 size2442_2615 size2615_2789

def tree2095_2789 : PackedTree := .join tree2095_2442 tree2442_2789

theorem size2095_2789 : tree2095_2789.count = 355328 := countPair tree2095_2442 tree2442_2789 177664 177664 size2095_2442 size2442_2789

def tree1402_2789 : PackedTree := .join tree1402_2095 tree2095_2789

theorem size1402_2789 : tree1402_2789.count = 710144 := countPair tree1402_2095 tree2095_2789 354816 355328 size1402_2095 size2095_2789

def tree0016_2789 : PackedTree := .join tree0016_1402 tree1402_2789

theorem size0016_2789 : tree0016_2789.count = 1419776 := countPair tree0016_1402 tree1402_2789 709632 710144 size0016_1402 size1402_2789

theorem size2789_2790 : chunk2789.count = 512 := rfl

def tree0016_2790 : PackedTree := .join tree0016_2789 chunk2789

theorem size0016_2790 : tree0016_2790.count = 1420288 := countPair tree0016_2789 chunk2789 1419776 512 size0016_2789 size2789_2790

def tree0015_2790 : PackedTree := .join chunk0015 tree0016_2790

theorem size0015_2790 : tree0015_2790.count = 1420800 := countPair chunk0015 tree0016_2790 512 1420288 size0015_0016 size0016_2790

theorem size2790_2791 : chunk2790.count = 512 := rfl

theorem size2791_2792 : chunk2791.count = 512 := rfl

theorem size2792_2793 : chunk2792.count = 512 := rfl

def tree2791_2793 : PackedTree := .join chunk2791 chunk2792

theorem size2791_2793 : tree2791_2793.count = 1024 := countPair chunk2791 chunk2792 512 512 size2791_2792 size2792_2793

theorem size2793_2794 : chunk2793.count = 512 := rfl

theorem size2794_2795 : chunk2794.count = 512 := rfl

def tree2793_2795 : PackedTree := .join chunk2793 chunk2794

theorem size2793_2795 : tree2793_2795.count = 1024 := countPair chunk2793 chunk2794 512 512 size2793_2794 size2794_2795

def tree2791_2795 : PackedTree := .join tree2791_2793 tree2793_2795

theorem size2791_2795 : tree2791_2795.count = 2048 := countPair tree2791_2793 tree2793_2795 1024 1024 size2791_2793 size2793_2795

theorem size2795_2796 : chunk2795.count = 512 := rfl

theorem size2796_2797 : chunk2796.count = 512 := rfl

def tree2795_2797 : PackedTree := .join chunk2795 chunk2796

theorem size2795_2797 : tree2795_2797.count = 1024 := countPair chunk2795 chunk2796 512 512 size2795_2796 size2796_2797

theorem size2797_2798 : chunk2797.count = 512 := rfl

theorem size2798_2799 : chunk2798.count = 512 := rfl

theorem size2799_2800 : chunk2799.count = 512 := rfl

def tree2798_2800 : PackedTree := .join chunk2798 chunk2799

theorem size2798_2800 : tree2798_2800.count = 1024 := countPair chunk2798 chunk2799 512 512 size2798_2799 size2799_2800

def tree2797_2800 : PackedTree := .join chunk2797 tree2798_2800

theorem size2797_2800 : tree2797_2800.count = 1536 := countPair chunk2797 tree2798_2800 512 1024 size2797_2798 size2798_2800

def tree2795_2800 : PackedTree := .join tree2795_2797 tree2797_2800

theorem size2795_2800 : tree2795_2800.count = 2560 := countPair tree2795_2797 tree2797_2800 1024 1536 size2795_2797 size2797_2800

def tree2791_2800 : PackedTree := .join tree2791_2795 tree2795_2800

theorem size2791_2800 : tree2791_2800.count = 4608 := countPair tree2791_2795 tree2795_2800 2048 2560 size2791_2795 size2795_2800

theorem size2800_2801 : chunk2800.count = 512 := rfl

theorem size2801_2802 : chunk2801.count = 512 := rfl

def tree2800_2802 : PackedTree := .join chunk2800 chunk2801

theorem size2800_2802 : tree2800_2802.count = 1024 := countPair chunk2800 chunk2801 512 512 size2800_2801 size2801_2802

theorem size2802_2803 : chunk2802.count = 512 := rfl

theorem size2803_2804 : chunk2803.count = 512 := rfl

def tree2802_2804 : PackedTree := .join chunk2802 chunk2803

theorem size2802_2804 : tree2802_2804.count = 1024 := countPair chunk2802 chunk2803 512 512 size2802_2803 size2803_2804

def tree2800_2804 : PackedTree := .join tree2800_2802 tree2802_2804

theorem size2800_2804 : tree2800_2804.count = 2048 := countPair tree2800_2802 tree2802_2804 1024 1024 size2800_2802 size2802_2804

theorem size2804_2805 : chunk2804.count = 512 := rfl

theorem size2805_2806 : chunk2805.count = 512 := rfl

def tree2804_2806 : PackedTree := .join chunk2804 chunk2805

theorem size2804_2806 : tree2804_2806.count = 1024 := countPair chunk2804 chunk2805 512 512 size2804_2805 size2805_2806

theorem size2806_2807 : chunk2806.count = 512 := rfl

theorem size2807_2808 : chunk2807.count = 512 := rfl

theorem size2808_2809 : chunk2808.count = 512 := rfl

def tree2807_2809 : PackedTree := .join chunk2807 chunk2808

theorem size2807_2809 : tree2807_2809.count = 1024 := countPair chunk2807 chunk2808 512 512 size2807_2808 size2808_2809

def tree2806_2809 : PackedTree := .join chunk2806 tree2807_2809

theorem size2806_2809 : tree2806_2809.count = 1536 := countPair chunk2806 tree2807_2809 512 1024 size2806_2807 size2807_2809

def tree2804_2809 : PackedTree := .join tree2804_2806 tree2806_2809

theorem size2804_2809 : tree2804_2809.count = 2560 := countPair tree2804_2806 tree2806_2809 1024 1536 size2804_2806 size2806_2809

def tree2800_2809 : PackedTree := .join tree2800_2804 tree2804_2809

theorem size2800_2809 : tree2800_2809.count = 4608 := countPair tree2800_2804 tree2804_2809 2048 2560 size2800_2804 size2804_2809

def tree2791_2809 : PackedTree := .join tree2791_2800 tree2800_2809

theorem size2791_2809 : tree2791_2809.count = 9216 := countPair tree2791_2800 tree2800_2809 4608 4608 size2791_2800 size2800_2809

theorem size2809_2810 : chunk2809.count = 512 := rfl

theorem size2810_2811 : chunk2810.count = 512 := rfl

def tree2809_2811 : PackedTree := .join chunk2809 chunk2810

theorem size2809_2811 : tree2809_2811.count = 1024 := countPair chunk2809 chunk2810 512 512 size2809_2810 size2810_2811

theorem size2811_2812 : chunk2811.count = 512 := rfl

theorem size2812_2813 : chunk2812.count = 512 := rfl

def tree2811_2813 : PackedTree := .join chunk2811 chunk2812

theorem size2811_2813 : tree2811_2813.count = 1024 := countPair chunk2811 chunk2812 512 512 size2811_2812 size2812_2813

def tree2809_2813 : PackedTree := .join tree2809_2811 tree2811_2813

theorem size2809_2813 : tree2809_2813.count = 2048 := countPair tree2809_2811 tree2811_2813 1024 1024 size2809_2811 size2811_2813

theorem size2813_2814 : chunk2813.count = 512 := rfl

theorem size2814_2815 : chunk2814.count = 512 := rfl

def tree2813_2815 : PackedTree := .join chunk2813 chunk2814

theorem size2813_2815 : tree2813_2815.count = 1024 := countPair chunk2813 chunk2814 512 512 size2813_2814 size2814_2815

theorem size2815_2816 : chunk2815.count = 512 := rfl

theorem size2816_2817 : chunk2816.count = 512 := rfl

theorem size2817_2818 : chunk2817.count = 512 := rfl

def tree2816_2818 : PackedTree := .join chunk2816 chunk2817

theorem size2816_2818 : tree2816_2818.count = 1024 := countPair chunk2816 chunk2817 512 512 size2816_2817 size2817_2818

def tree2815_2818 : PackedTree := .join chunk2815 tree2816_2818

theorem size2815_2818 : tree2815_2818.count = 1536 := countPair chunk2815 tree2816_2818 512 1024 size2815_2816 size2816_2818

def tree2813_2818 : PackedTree := .join tree2813_2815 tree2815_2818

theorem size2813_2818 : tree2813_2818.count = 2560 := countPair tree2813_2815 tree2815_2818 1024 1536 size2813_2815 size2815_2818

def tree2809_2818 : PackedTree := .join tree2809_2813 tree2813_2818

theorem size2809_2818 : tree2809_2818.count = 4608 := countPair tree2809_2813 tree2813_2818 2048 2560 size2809_2813 size2813_2818

theorem size2818_2819 : chunk2818.count = 512 := rfl

theorem size2819_2820 : chunk2819.count = 512 := rfl

def tree2818_2820 : PackedTree := .join chunk2818 chunk2819

theorem size2818_2820 : tree2818_2820.count = 1024 := countPair chunk2818 chunk2819 512 512 size2818_2819 size2819_2820

theorem size2820_2821 : chunk2820.count = 512 := rfl

theorem size2821_2822 : chunk2821.count = 512 := rfl

theorem size2822_2823 : chunk2822.count = 512 := rfl

def tree2821_2823 : PackedTree := .join chunk2821 chunk2822

theorem size2821_2823 : tree2821_2823.count = 1024 := countPair chunk2821 chunk2822 512 512 size2821_2822 size2822_2823

def tree2820_2823 : PackedTree := .join chunk2820 tree2821_2823

theorem size2820_2823 : tree2820_2823.count = 1536 := countPair chunk2820 tree2821_2823 512 1024 size2820_2821 size2821_2823

def tree2818_2823 : PackedTree := .join tree2818_2820 tree2820_2823

theorem size2818_2823 : tree2818_2823.count = 2560 := countPair tree2818_2820 tree2820_2823 1024 1536 size2818_2820 size2820_2823

theorem size2823_2824 : chunk2823.count = 512 := rfl

theorem size2824_2825 : chunk2824.count = 512 := rfl

def tree2823_2825 : PackedTree := .join chunk2823 chunk2824

theorem size2823_2825 : tree2823_2825.count = 1024 := countPair chunk2823 chunk2824 512 512 size2823_2824 size2824_2825

theorem size2825_2826 : chunk2825.count = 512 := rfl

theorem size2826_2827 : chunk2826.count = 512 := rfl

theorem size2827_2828 : chunk2827.count = 512 := rfl

def tree2826_2828 : PackedTree := .join chunk2826 chunk2827

theorem size2826_2828 : tree2826_2828.count = 1024 := countPair chunk2826 chunk2827 512 512 size2826_2827 size2827_2828

def tree2825_2828 : PackedTree := .join chunk2825 tree2826_2828

theorem size2825_2828 : tree2825_2828.count = 1536 := countPair chunk2825 tree2826_2828 512 1024 size2825_2826 size2826_2828

def tree2823_2828 : PackedTree := .join tree2823_2825 tree2825_2828

theorem size2823_2828 : tree2823_2828.count = 2560 := countPair tree2823_2825 tree2825_2828 1024 1536 size2823_2825 size2825_2828

def tree2818_2828 : PackedTree := .join tree2818_2823 tree2823_2828

theorem size2818_2828 : tree2818_2828.count = 5120 := countPair tree2818_2823 tree2823_2828 2560 2560 size2818_2823 size2823_2828

def tree2809_2828 : PackedTree := .join tree2809_2818 tree2818_2828

theorem size2809_2828 : tree2809_2828.count = 9728 := countPair tree2809_2818 tree2818_2828 4608 5120 size2809_2818 size2818_2828

def tree2791_2828 : PackedTree := .join tree2791_2809 tree2809_2828

theorem size2791_2828 : tree2791_2828.count = 18944 := countPair tree2791_2809 tree2809_2828 9216 9728 size2791_2809 size2809_2828

theorem size2828_2829 : chunk2828.count = 512 := rfl

theorem size2829_2830 : chunk2829.count = 512 := rfl

def tree2828_2830 : PackedTree := .join chunk2828 chunk2829

theorem size2828_2830 : tree2828_2830.count = 1024 := countPair chunk2828 chunk2829 512 512 size2828_2829 size2829_2830

theorem size2830_2831 : chunk2830.count = 512 := rfl

theorem size2831_2832 : chunk2831.count = 512 := rfl

def tree2830_2832 : PackedTree := .join chunk2830 chunk2831

theorem size2830_2832 : tree2830_2832.count = 1024 := countPair chunk2830 chunk2831 512 512 size2830_2831 size2831_2832

def tree2828_2832 : PackedTree := .join tree2828_2830 tree2830_2832

theorem size2828_2832 : tree2828_2832.count = 2048 := countPair tree2828_2830 tree2830_2832 1024 1024 size2828_2830 size2830_2832

theorem size2832_2833 : chunk2832.count = 512 := rfl

theorem size2833_2834 : chunk2833.count = 512 := rfl

def tree2832_2834 : PackedTree := .join chunk2832 chunk2833

theorem size2832_2834 : tree2832_2834.count = 1024 := countPair chunk2832 chunk2833 512 512 size2832_2833 size2833_2834

theorem size2834_2835 : chunk2834.count = 512 := rfl

theorem size2835_2836 : chunk2835.count = 512 := rfl

theorem size2836_2837 : chunk2836.count = 512 := rfl

def tree2835_2837 : PackedTree := .join chunk2835 chunk2836

theorem size2835_2837 : tree2835_2837.count = 1024 := countPair chunk2835 chunk2836 512 512 size2835_2836 size2836_2837

def tree2834_2837 : PackedTree := .join chunk2834 tree2835_2837

theorem size2834_2837 : tree2834_2837.count = 1536 := countPair chunk2834 tree2835_2837 512 1024 size2834_2835 size2835_2837

def tree2832_2837 : PackedTree := .join tree2832_2834 tree2834_2837

theorem size2832_2837 : tree2832_2837.count = 2560 := countPair tree2832_2834 tree2834_2837 1024 1536 size2832_2834 size2834_2837

def tree2828_2837 : PackedTree := .join tree2828_2832 tree2832_2837

theorem size2828_2837 : tree2828_2837.count = 4608 := countPair tree2828_2832 tree2832_2837 2048 2560 size2828_2832 size2832_2837

theorem size2837_2838 : chunk2837.count = 512 := rfl

theorem size2838_2839 : chunk2838.count = 512 := rfl

def tree2837_2839 : PackedTree := .join chunk2837 chunk2838

theorem size2837_2839 : tree2837_2839.count = 1024 := countPair chunk2837 chunk2838 512 512 size2837_2838 size2838_2839

theorem size2839_2840 : chunk2839.count = 512 := rfl

theorem size2840_2841 : chunk2840.count = 512 := rfl

def tree2839_2841 : PackedTree := .join chunk2839 chunk2840

theorem size2839_2841 : tree2839_2841.count = 1024 := countPair chunk2839 chunk2840 512 512 size2839_2840 size2840_2841

def tree2837_2841 : PackedTree := .join tree2837_2839 tree2839_2841

theorem size2837_2841 : tree2837_2841.count = 2048 := countPair tree2837_2839 tree2839_2841 1024 1024 size2837_2839 size2839_2841

theorem size2841_2842 : chunk2841.count = 512 := rfl

theorem size2842_2843 : chunk2842.count = 512 := rfl

def tree2841_2843 : PackedTree := .join chunk2841 chunk2842

theorem size2841_2843 : tree2841_2843.count = 1024 := countPair chunk2841 chunk2842 512 512 size2841_2842 size2842_2843

theorem size2843_2844 : chunk2843.count = 512 := rfl

theorem size2844_2845 : chunk2844.count = 512 := rfl

theorem size2845_2846 : chunk2845.count = 512 := rfl

def tree2844_2846 : PackedTree := .join chunk2844 chunk2845

theorem size2844_2846 : tree2844_2846.count = 1024 := countPair chunk2844 chunk2845 512 512 size2844_2845 size2845_2846

def tree2843_2846 : PackedTree := .join chunk2843 tree2844_2846

theorem size2843_2846 : tree2843_2846.count = 1536 := countPair chunk2843 tree2844_2846 512 1024 size2843_2844 size2844_2846

def tree2841_2846 : PackedTree := .join tree2841_2843 tree2843_2846

theorem size2841_2846 : tree2841_2846.count = 2560 := countPair tree2841_2843 tree2843_2846 1024 1536 size2841_2843 size2843_2846

def tree2837_2846 : PackedTree := .join tree2837_2841 tree2841_2846

theorem size2837_2846 : tree2837_2846.count = 4608 := countPair tree2837_2841 tree2841_2846 2048 2560 size2837_2841 size2841_2846

def tree2828_2846 : PackedTree := .join tree2828_2837 tree2837_2846

theorem size2828_2846 : tree2828_2846.count = 9216 := countPair tree2828_2837 tree2837_2846 4608 4608 size2828_2837 size2837_2846

theorem size2846_2847 : chunk2846.count = 512 := rfl

theorem size2847_2848 : chunk2847.count = 512 := rfl

def tree2846_2848 : PackedTree := .join chunk2846 chunk2847

theorem size2846_2848 : tree2846_2848.count = 1024 := countPair chunk2846 chunk2847 512 512 size2846_2847 size2847_2848

theorem size2848_2849 : chunk2848.count = 512 := rfl

theorem size2849_2850 : chunk2849.count = 512 := rfl

def tree2848_2850 : PackedTree := .join chunk2848 chunk2849

theorem size2848_2850 : tree2848_2850.count = 1024 := countPair chunk2848 chunk2849 512 512 size2848_2849 size2849_2850

def tree2846_2850 : PackedTree := .join tree2846_2848 tree2848_2850

theorem size2846_2850 : tree2846_2850.count = 2048 := countPair tree2846_2848 tree2848_2850 1024 1024 size2846_2848 size2848_2850

theorem size2850_2851 : chunk2850.count = 512 := rfl

theorem size2851_2852 : chunk2851.count = 512 := rfl

def tree2850_2852 : PackedTree := .join chunk2850 chunk2851

theorem size2850_2852 : tree2850_2852.count = 1024 := countPair chunk2850 chunk2851 512 512 size2850_2851 size2851_2852

theorem size2852_2853 : chunk2852.count = 512 := rfl

theorem size2853_2854 : chunk2853.count = 512 := rfl

theorem size2854_2855 : chunk2854.count = 512 := rfl

def tree2853_2855 : PackedTree := .join chunk2853 chunk2854

theorem size2853_2855 : tree2853_2855.count = 1024 := countPair chunk2853 chunk2854 512 512 size2853_2854 size2854_2855

def tree2852_2855 : PackedTree := .join chunk2852 tree2853_2855

theorem size2852_2855 : tree2852_2855.count = 1536 := countPair chunk2852 tree2853_2855 512 1024 size2852_2853 size2853_2855

def tree2850_2855 : PackedTree := .join tree2850_2852 tree2852_2855

theorem size2850_2855 : tree2850_2855.count = 2560 := countPair tree2850_2852 tree2852_2855 1024 1536 size2850_2852 size2852_2855

def tree2846_2855 : PackedTree := .join tree2846_2850 tree2850_2855

theorem size2846_2855 : tree2846_2855.count = 4608 := countPair tree2846_2850 tree2850_2855 2048 2560 size2846_2850 size2850_2855

theorem size2855_2856 : chunk2855.count = 512 := rfl

theorem size2856_2857 : chunk2856.count = 512 := rfl

def tree2855_2857 : PackedTree := .join chunk2855 chunk2856

theorem size2855_2857 : tree2855_2857.count = 1024 := countPair chunk2855 chunk2856 512 512 size2855_2856 size2856_2857

theorem size2857_2858 : chunk2857.count = 512 := rfl

theorem size2858_2859 : chunk2858.count = 512 := rfl

theorem size2859_2860 : chunk2859.count = 512 := rfl

def tree2858_2860 : PackedTree := .join chunk2858 chunk2859

theorem size2858_2860 : tree2858_2860.count = 1024 := countPair chunk2858 chunk2859 512 512 size2858_2859 size2859_2860

def tree2857_2860 : PackedTree := .join chunk2857 tree2858_2860

theorem size2857_2860 : tree2857_2860.count = 1536 := countPair chunk2857 tree2858_2860 512 1024 size2857_2858 size2858_2860

def tree2855_2860 : PackedTree := .join tree2855_2857 tree2857_2860

theorem size2855_2860 : tree2855_2860.count = 2560 := countPair tree2855_2857 tree2857_2860 1024 1536 size2855_2857 size2857_2860

theorem size2860_2861 : chunk2860.count = 512 := rfl

theorem size2861_2862 : chunk2861.count = 512 := rfl

def tree2860_2862 : PackedTree := .join chunk2860 chunk2861

theorem size2860_2862 : tree2860_2862.count = 1024 := countPair chunk2860 chunk2861 512 512 size2860_2861 size2861_2862

theorem size2862_2863 : chunk2862.count = 512 := rfl

theorem size2863_2864 : chunk2863.count = 512 := rfl

theorem size2864_2865 : chunk2864.count = 512 := rfl

def tree2863_2865 : PackedTree := .join chunk2863 chunk2864

theorem size2863_2865 : tree2863_2865.count = 1024 := countPair chunk2863 chunk2864 512 512 size2863_2864 size2864_2865

def tree2862_2865 : PackedTree := .join chunk2862 tree2863_2865

theorem size2862_2865 : tree2862_2865.count = 1536 := countPair chunk2862 tree2863_2865 512 1024 size2862_2863 size2863_2865

def tree2860_2865 : PackedTree := .join tree2860_2862 tree2862_2865

theorem size2860_2865 : tree2860_2865.count = 2560 := countPair tree2860_2862 tree2862_2865 1024 1536 size2860_2862 size2862_2865

def tree2855_2865 : PackedTree := .join tree2855_2860 tree2860_2865

theorem size2855_2865 : tree2855_2865.count = 5120 := countPair tree2855_2860 tree2860_2865 2560 2560 size2855_2860 size2860_2865

def tree2846_2865 : PackedTree := .join tree2846_2855 tree2855_2865

theorem size2846_2865 : tree2846_2865.count = 9728 := countPair tree2846_2855 tree2855_2865 4608 5120 size2846_2855 size2855_2865

def tree2828_2865 : PackedTree := .join tree2828_2846 tree2846_2865

theorem size2828_2865 : tree2828_2865.count = 18944 := countPair tree2828_2846 tree2846_2865 9216 9728 size2828_2846 size2846_2865

def tree2791_2865 : PackedTree := .join tree2791_2828 tree2828_2865

theorem size2791_2865 : tree2791_2865.count = 37888 := countPair tree2791_2828 tree2828_2865 18944 18944 size2791_2828 size2828_2865

theorem size2865_2866 : chunk2865.count = 512 := rfl

theorem size2866_2867 : chunk2866.count = 512 := rfl

def tree2865_2867 : PackedTree := .join chunk2865 chunk2866

theorem size2865_2867 : tree2865_2867.count = 1024 := countPair chunk2865 chunk2866 512 512 size2865_2866 size2866_2867

theorem size2867_2868 : chunk2867.count = 512 := rfl

theorem size2868_2869 : chunk2868.count = 512 := rfl

def tree2867_2869 : PackedTree := .join chunk2867 chunk2868

theorem size2867_2869 : tree2867_2869.count = 1024 := countPair chunk2867 chunk2868 512 512 size2867_2868 size2868_2869

def tree2865_2869 : PackedTree := .join tree2865_2867 tree2867_2869

theorem size2865_2869 : tree2865_2869.count = 2048 := countPair tree2865_2867 tree2867_2869 1024 1024 size2865_2867 size2867_2869

theorem size2869_2870 : chunk2869.count = 512 := rfl

theorem size2870_2871 : chunk2870.count = 512 := rfl

def tree2869_2871 : PackedTree := .join chunk2869 chunk2870

theorem size2869_2871 : tree2869_2871.count = 1024 := countPair chunk2869 chunk2870 512 512 size2869_2870 size2870_2871

theorem size2871_2872 : chunk2871.count = 512 := rfl

theorem size2872_2873 : chunk2872.count = 512 := rfl

theorem size2873_2874 : chunk2873.count = 512 := rfl

def tree2872_2874 : PackedTree := .join chunk2872 chunk2873

theorem size2872_2874 : tree2872_2874.count = 1024 := countPair chunk2872 chunk2873 512 512 size2872_2873 size2873_2874

def tree2871_2874 : PackedTree := .join chunk2871 tree2872_2874

theorem size2871_2874 : tree2871_2874.count = 1536 := countPair chunk2871 tree2872_2874 512 1024 size2871_2872 size2872_2874

def tree2869_2874 : PackedTree := .join tree2869_2871 tree2871_2874

theorem size2869_2874 : tree2869_2874.count = 2560 := countPair tree2869_2871 tree2871_2874 1024 1536 size2869_2871 size2871_2874

def tree2865_2874 : PackedTree := .join tree2865_2869 tree2869_2874

theorem size2865_2874 : tree2865_2874.count = 4608 := countPair tree2865_2869 tree2869_2874 2048 2560 size2865_2869 size2869_2874

theorem size2874_2875 : chunk2874.count = 512 := rfl

theorem size2875_2876 : chunk2875.count = 512 := rfl

def tree2874_2876 : PackedTree := .join chunk2874 chunk2875

theorem size2874_2876 : tree2874_2876.count = 1024 := countPair chunk2874 chunk2875 512 512 size2874_2875 size2875_2876

theorem size2876_2877 : chunk2876.count = 512 := rfl

theorem size2877_2878 : chunk2877.count = 512 := rfl

def tree2876_2878 : PackedTree := .join chunk2876 chunk2877

theorem size2876_2878 : tree2876_2878.count = 1024 := countPair chunk2876 chunk2877 512 512 size2876_2877 size2877_2878

def tree2874_2878 : PackedTree := .join tree2874_2876 tree2876_2878

theorem size2874_2878 : tree2874_2878.count = 2048 := countPair tree2874_2876 tree2876_2878 1024 1024 size2874_2876 size2876_2878

theorem size2878_2879 : chunk2878.count = 512 := rfl

theorem size2879_2880 : chunk2879.count = 512 := rfl

def tree2878_2880 : PackedTree := .join chunk2878 chunk2879

theorem size2878_2880 : tree2878_2880.count = 1024 := countPair chunk2878 chunk2879 512 512 size2878_2879 size2879_2880

theorem size2880_2881 : chunk2880.count = 512 := rfl

theorem size2881_2882 : chunk2881.count = 512 := rfl

theorem size2882_2883 : chunk2882.count = 512 := rfl

def tree2881_2883 : PackedTree := .join chunk2881 chunk2882

theorem size2881_2883 : tree2881_2883.count = 1024 := countPair chunk2881 chunk2882 512 512 size2881_2882 size2882_2883

def tree2880_2883 : PackedTree := .join chunk2880 tree2881_2883

theorem size2880_2883 : tree2880_2883.count = 1536 := countPair chunk2880 tree2881_2883 512 1024 size2880_2881 size2881_2883

def tree2878_2883 : PackedTree := .join tree2878_2880 tree2880_2883

theorem size2878_2883 : tree2878_2883.count = 2560 := countPair tree2878_2880 tree2880_2883 1024 1536 size2878_2880 size2880_2883

def tree2874_2883 : PackedTree := .join tree2874_2878 tree2878_2883

theorem size2874_2883 : tree2874_2883.count = 4608 := countPair tree2874_2878 tree2878_2883 2048 2560 size2874_2878 size2878_2883

def tree2865_2883 : PackedTree := .join tree2865_2874 tree2874_2883

theorem size2865_2883 : tree2865_2883.count = 9216 := countPair tree2865_2874 tree2874_2883 4608 4608 size2865_2874 size2874_2883

theorem size2883_2884 : chunk2883.count = 512 := rfl

theorem size2884_2885 : chunk2884.count = 512 := rfl

def tree2883_2885 : PackedTree := .join chunk2883 chunk2884

theorem size2883_2885 : tree2883_2885.count = 1024 := countPair chunk2883 chunk2884 512 512 size2883_2884 size2884_2885

theorem size2885_2886 : chunk2885.count = 512 := rfl

theorem size2886_2887 : chunk2886.count = 512 := rfl

def tree2885_2887 : PackedTree := .join chunk2885 chunk2886

theorem size2885_2887 : tree2885_2887.count = 1024 := countPair chunk2885 chunk2886 512 512 size2885_2886 size2886_2887

def tree2883_2887 : PackedTree := .join tree2883_2885 tree2885_2887

theorem size2883_2887 : tree2883_2887.count = 2048 := countPair tree2883_2885 tree2885_2887 1024 1024 size2883_2885 size2885_2887

theorem size2887_2888 : chunk2887.count = 512 := rfl

theorem size2888_2889 : chunk2888.count = 512 := rfl

def tree2887_2889 : PackedTree := .join chunk2887 chunk2888

theorem size2887_2889 : tree2887_2889.count = 1024 := countPair chunk2887 chunk2888 512 512 size2887_2888 size2888_2889

theorem size2889_2890 : chunk2889.count = 512 := rfl

theorem size2890_2891 : chunk2890.count = 512 := rfl

theorem size2891_2892 : chunk2891.count = 512 := rfl

def tree2890_2892 : PackedTree := .join chunk2890 chunk2891

theorem size2890_2892 : tree2890_2892.count = 1024 := countPair chunk2890 chunk2891 512 512 size2890_2891 size2891_2892

def tree2889_2892 : PackedTree := .join chunk2889 tree2890_2892

theorem size2889_2892 : tree2889_2892.count = 1536 := countPair chunk2889 tree2890_2892 512 1024 size2889_2890 size2890_2892

def tree2887_2892 : PackedTree := .join tree2887_2889 tree2889_2892

theorem size2887_2892 : tree2887_2892.count = 2560 := countPair tree2887_2889 tree2889_2892 1024 1536 size2887_2889 size2889_2892

def tree2883_2892 : PackedTree := .join tree2883_2887 tree2887_2892

theorem size2883_2892 : tree2883_2892.count = 4608 := countPair tree2883_2887 tree2887_2892 2048 2560 size2883_2887 size2887_2892

theorem size2892_2893 : chunk2892.count = 512 := rfl

theorem size2893_2894 : chunk2893.count = 512 := rfl

def tree2892_2894 : PackedTree := .join chunk2892 chunk2893

theorem size2892_2894 : tree2892_2894.count = 1024 := countPair chunk2892 chunk2893 512 512 size2892_2893 size2893_2894

theorem size2894_2895 : chunk2894.count = 512 := rfl

theorem size2895_2896 : chunk2895.count = 512 := rfl

theorem size2896_2897 : chunk2896.count = 512 := rfl

def tree2895_2897 : PackedTree := .join chunk2895 chunk2896

theorem size2895_2897 : tree2895_2897.count = 1024 := countPair chunk2895 chunk2896 512 512 size2895_2896 size2896_2897

def tree2894_2897 : PackedTree := .join chunk2894 tree2895_2897

theorem size2894_2897 : tree2894_2897.count = 1536 := countPair chunk2894 tree2895_2897 512 1024 size2894_2895 size2895_2897

def tree2892_2897 : PackedTree := .join tree2892_2894 tree2894_2897

theorem size2892_2897 : tree2892_2897.count = 2560 := countPair tree2892_2894 tree2894_2897 1024 1536 size2892_2894 size2894_2897

theorem size2897_2898 : chunk2897.count = 512 := rfl

theorem size2898_2899 : chunk2898.count = 512 := rfl

def tree2897_2899 : PackedTree := .join chunk2897 chunk2898

theorem size2897_2899 : tree2897_2899.count = 1024 := countPair chunk2897 chunk2898 512 512 size2897_2898 size2898_2899

theorem size2899_2900 : chunk2899.count = 512 := rfl

theorem size2900_2901 : chunk2900.count = 512 := rfl

theorem size2901_2902 : chunk2901.count = 512 := rfl

def tree2900_2902 : PackedTree := .join chunk2900 chunk2901

theorem size2900_2902 : tree2900_2902.count = 1024 := countPair chunk2900 chunk2901 512 512 size2900_2901 size2901_2902

def tree2899_2902 : PackedTree := .join chunk2899 tree2900_2902

theorem size2899_2902 : tree2899_2902.count = 1536 := countPair chunk2899 tree2900_2902 512 1024 size2899_2900 size2900_2902

def tree2897_2902 : PackedTree := .join tree2897_2899 tree2899_2902

theorem size2897_2902 : tree2897_2902.count = 2560 := countPair tree2897_2899 tree2899_2902 1024 1536 size2897_2899 size2899_2902

def tree2892_2902 : PackedTree := .join tree2892_2897 tree2897_2902

theorem size2892_2902 : tree2892_2902.count = 5120 := countPair tree2892_2897 tree2897_2902 2560 2560 size2892_2897 size2897_2902

def tree2883_2902 : PackedTree := .join tree2883_2892 tree2892_2902

theorem size2883_2902 : tree2883_2902.count = 9728 := countPair tree2883_2892 tree2892_2902 4608 5120 size2883_2892 size2892_2902

def tree2865_2902 : PackedTree := .join tree2865_2883 tree2883_2902

theorem size2865_2902 : tree2865_2902.count = 18944 := countPair tree2865_2883 tree2883_2902 9216 9728 size2865_2883 size2883_2902

theorem size2902_2903 : chunk2902.count = 512 := rfl

theorem size2903_2904 : chunk2903.count = 512 := rfl

def tree2902_2904 : PackedTree := .join chunk2902 chunk2903

theorem size2902_2904 : tree2902_2904.count = 1024 := countPair chunk2902 chunk2903 512 512 size2902_2903 size2903_2904

theorem size2904_2905 : chunk2904.count = 512 := rfl

theorem size2905_2906 : chunk2905.count = 512 := rfl

def tree2904_2906 : PackedTree := .join chunk2904 chunk2905

theorem size2904_2906 : tree2904_2906.count = 1024 := countPair chunk2904 chunk2905 512 512 size2904_2905 size2905_2906

def tree2902_2906 : PackedTree := .join tree2902_2904 tree2904_2906

theorem size2902_2906 : tree2902_2906.count = 2048 := countPair tree2902_2904 tree2904_2906 1024 1024 size2902_2904 size2904_2906

theorem size2906_2907 : chunk2906.count = 512 := rfl

theorem size2907_2908 : chunk2907.count = 512 := rfl

def tree2906_2908 : PackedTree := .join chunk2906 chunk2907

theorem size2906_2908 : tree2906_2908.count = 1024 := countPair chunk2906 chunk2907 512 512 size2906_2907 size2907_2908

theorem size2908_2909 : chunk2908.count = 512 := rfl

theorem size2909_2910 : chunk2909.count = 512 := rfl

theorem size2910_2911 : chunk2910.count = 512 := rfl

def tree2909_2911 : PackedTree := .join chunk2909 chunk2910

theorem size2909_2911 : tree2909_2911.count = 1024 := countPair chunk2909 chunk2910 512 512 size2909_2910 size2910_2911

def tree2908_2911 : PackedTree := .join chunk2908 tree2909_2911

theorem size2908_2911 : tree2908_2911.count = 1536 := countPair chunk2908 tree2909_2911 512 1024 size2908_2909 size2909_2911

def tree2906_2911 : PackedTree := .join tree2906_2908 tree2908_2911

theorem size2906_2911 : tree2906_2911.count = 2560 := countPair tree2906_2908 tree2908_2911 1024 1536 size2906_2908 size2908_2911

def tree2902_2911 : PackedTree := .join tree2902_2906 tree2906_2911

theorem size2902_2911 : tree2902_2911.count = 4608 := countPair tree2902_2906 tree2906_2911 2048 2560 size2902_2906 size2906_2911

theorem size2911_2912 : chunk2911.count = 512 := rfl

theorem size2912_2913 : chunk2912.count = 512 := rfl

def tree2911_2913 : PackedTree := .join chunk2911 chunk2912

theorem size2911_2913 : tree2911_2913.count = 1024 := countPair chunk2911 chunk2912 512 512 size2911_2912 size2912_2913

theorem size2913_2914 : chunk2913.count = 512 := rfl

theorem size2914_2915 : chunk2914.count = 512 := rfl

theorem size2915_2916 : chunk2915.count = 512 := rfl

def tree2914_2916 : PackedTree := .join chunk2914 chunk2915

theorem size2914_2916 : tree2914_2916.count = 1024 := countPair chunk2914 chunk2915 512 512 size2914_2915 size2915_2916

def tree2913_2916 : PackedTree := .join chunk2913 tree2914_2916

theorem size2913_2916 : tree2913_2916.count = 1536 := countPair chunk2913 tree2914_2916 512 1024 size2913_2914 size2914_2916

def tree2911_2916 : PackedTree := .join tree2911_2913 tree2913_2916

theorem size2911_2916 : tree2911_2916.count = 2560 := countPair tree2911_2913 tree2913_2916 1024 1536 size2911_2913 size2913_2916

theorem size2916_2917 : chunk2916.count = 512 := rfl

theorem size2917_2918 : chunk2917.count = 512 := rfl

def tree2916_2918 : PackedTree := .join chunk2916 chunk2917

theorem size2916_2918 : tree2916_2918.count = 1024 := countPair chunk2916 chunk2917 512 512 size2916_2917 size2917_2918

theorem size2918_2919 : chunk2918.count = 512 := rfl

theorem size2919_2920 : chunk2919.count = 512 := rfl

theorem size2920_2921 : chunk2920.count = 512 := rfl

def tree2919_2921 : PackedTree := .join chunk2919 chunk2920

theorem size2919_2921 : tree2919_2921.count = 1024 := countPair chunk2919 chunk2920 512 512 size2919_2920 size2920_2921

def tree2918_2921 : PackedTree := .join chunk2918 tree2919_2921

theorem size2918_2921 : tree2918_2921.count = 1536 := countPair chunk2918 tree2919_2921 512 1024 size2918_2919 size2919_2921

def tree2916_2921 : PackedTree := .join tree2916_2918 tree2918_2921

theorem size2916_2921 : tree2916_2921.count = 2560 := countPair tree2916_2918 tree2918_2921 1024 1536 size2916_2918 size2918_2921

def tree2911_2921 : PackedTree := .join tree2911_2916 tree2916_2921

theorem size2911_2921 : tree2911_2921.count = 5120 := countPair tree2911_2916 tree2916_2921 2560 2560 size2911_2916 size2916_2921

def tree2902_2921 : PackedTree := .join tree2902_2911 tree2911_2921

theorem size2902_2921 : tree2902_2921.count = 9728 := countPair tree2902_2911 tree2911_2921 4608 5120 size2902_2911 size2911_2921

theorem size2921_2922 : chunk2921.count = 512 := rfl

theorem size2922_2923 : chunk2922.count = 512 := rfl

def tree2921_2923 : PackedTree := .join chunk2921 chunk2922

theorem size2921_2923 : tree2921_2923.count = 1024 := countPair chunk2921 chunk2922 512 512 size2921_2922 size2922_2923

theorem size2923_2924 : chunk2923.count = 512 := rfl

theorem size2924_2925 : chunk2924.count = 512 := rfl

def tree2923_2925 : PackedTree := .join chunk2923 chunk2924

theorem size2923_2925 : tree2923_2925.count = 1024 := countPair chunk2923 chunk2924 512 512 size2923_2924 size2924_2925

def tree2921_2925 : PackedTree := .join tree2921_2923 tree2923_2925

theorem size2921_2925 : tree2921_2925.count = 2048 := countPair tree2921_2923 tree2923_2925 1024 1024 size2921_2923 size2923_2925

theorem size2925_2926 : chunk2925.count = 512 := rfl

theorem size2926_2927 : chunk2926.count = 512 := rfl

def tree2925_2927 : PackedTree := .join chunk2925 chunk2926

theorem size2925_2927 : tree2925_2927.count = 1024 := countPair chunk2925 chunk2926 512 512 size2925_2926 size2926_2927

theorem size2927_2928 : chunk2927.count = 512 := rfl

theorem size2928_2929 : chunk2928.count = 512 := rfl

theorem size2929_2930 : chunk2929.count = 512 := rfl

def tree2928_2930 : PackedTree := .join chunk2928 chunk2929

theorem size2928_2930 : tree2928_2930.count = 1024 := countPair chunk2928 chunk2929 512 512 size2928_2929 size2929_2930

def tree2927_2930 : PackedTree := .join chunk2927 tree2928_2930

theorem size2927_2930 : tree2927_2930.count = 1536 := countPair chunk2927 tree2928_2930 512 1024 size2927_2928 size2928_2930

def tree2925_2930 : PackedTree := .join tree2925_2927 tree2927_2930

theorem size2925_2930 : tree2925_2930.count = 2560 := countPair tree2925_2927 tree2927_2930 1024 1536 size2925_2927 size2927_2930

def tree2921_2930 : PackedTree := .join tree2921_2925 tree2925_2930

theorem size2921_2930 : tree2921_2930.count = 4608 := countPair tree2921_2925 tree2925_2930 2048 2560 size2921_2925 size2925_2930

theorem size2930_2931 : chunk2930.count = 512 := rfl

theorem size2931_2932 : chunk2931.count = 512 := rfl

def tree2930_2932 : PackedTree := .join chunk2930 chunk2931

theorem size2930_2932 : tree2930_2932.count = 1024 := countPair chunk2930 chunk2931 512 512 size2930_2931 size2931_2932

theorem size2932_2933 : chunk2932.count = 512 := rfl

theorem size2933_2934 : chunk2933.count = 512 := rfl

theorem size2934_2935 : chunk2934.count = 512 := rfl

def tree2933_2935 : PackedTree := .join chunk2933 chunk2934

theorem size2933_2935 : tree2933_2935.count = 1024 := countPair chunk2933 chunk2934 512 512 size2933_2934 size2934_2935

def tree2932_2935 : PackedTree := .join chunk2932 tree2933_2935

theorem size2932_2935 : tree2932_2935.count = 1536 := countPair chunk2932 tree2933_2935 512 1024 size2932_2933 size2933_2935

def tree2930_2935 : PackedTree := .join tree2930_2932 tree2932_2935

theorem size2930_2935 : tree2930_2935.count = 2560 := countPair tree2930_2932 tree2932_2935 1024 1536 size2930_2932 size2932_2935

theorem size2935_2936 : chunk2935.count = 512 := rfl

theorem size2936_2937 : chunk2936.count = 512 := rfl

def tree2935_2937 : PackedTree := .join chunk2935 chunk2936

theorem size2935_2937 : tree2935_2937.count = 1024 := countPair chunk2935 chunk2936 512 512 size2935_2936 size2936_2937

theorem size2937_2938 : chunk2937.count = 512 := rfl

theorem size2938_2939 : chunk2938.count = 512 := rfl

theorem size2939_2940 : chunk2939.count = 512 := rfl

def tree2938_2940 : PackedTree := .join chunk2938 chunk2939

theorem size2938_2940 : tree2938_2940.count = 1024 := countPair chunk2938 chunk2939 512 512 size2938_2939 size2939_2940

def tree2937_2940 : PackedTree := .join chunk2937 tree2938_2940

theorem size2937_2940 : tree2937_2940.count = 1536 := countPair chunk2937 tree2938_2940 512 1024 size2937_2938 size2938_2940

def tree2935_2940 : PackedTree := .join tree2935_2937 tree2937_2940

theorem size2935_2940 : tree2935_2940.count = 2560 := countPair tree2935_2937 tree2937_2940 1024 1536 size2935_2937 size2937_2940

def tree2930_2940 : PackedTree := .join tree2930_2935 tree2935_2940

theorem size2930_2940 : tree2930_2940.count = 5120 := countPair tree2930_2935 tree2935_2940 2560 2560 size2930_2935 size2935_2940

def tree2921_2940 : PackedTree := .join tree2921_2930 tree2930_2940

theorem size2921_2940 : tree2921_2940.count = 9728 := countPair tree2921_2930 tree2930_2940 4608 5120 size2921_2930 size2930_2940

def tree2902_2940 : PackedTree := .join tree2902_2921 tree2921_2940

theorem size2902_2940 : tree2902_2940.count = 19456 := countPair tree2902_2921 tree2921_2940 9728 9728 size2902_2921 size2921_2940

def tree2865_2940 : PackedTree := .join tree2865_2902 tree2902_2940

theorem size2865_2940 : tree2865_2940.count = 38400 := countPair tree2865_2902 tree2902_2940 18944 19456 size2865_2902 size2902_2940

def tree2791_2940 : PackedTree := .join tree2791_2865 tree2865_2940

theorem size2791_2940 : tree2791_2940.count = 76288 := countPair tree2791_2865 tree2865_2940 37888 38400 size2791_2865 size2865_2940

theorem size2940_2941 : chunk2940.count = 512 := rfl

theorem size2941_2942 : chunk2941.count = 512 := rfl

def tree2940_2942 : PackedTree := .join chunk2940 chunk2941

theorem size2940_2942 : tree2940_2942.count = 1024 := countPair chunk2940 chunk2941 512 512 size2940_2941 size2941_2942

theorem size2942_2943 : chunk2942.count = 512 := rfl

theorem size2943_2944 : chunk2943.count = 512 := rfl

def tree2942_2944 : PackedTree := .join chunk2942 chunk2943

theorem size2942_2944 : tree2942_2944.count = 1024 := countPair chunk2942 chunk2943 512 512 size2942_2943 size2943_2944

def tree2940_2944 : PackedTree := .join tree2940_2942 tree2942_2944

theorem size2940_2944 : tree2940_2944.count = 2048 := countPair tree2940_2942 tree2942_2944 1024 1024 size2940_2942 size2942_2944

theorem size2944_2945 : chunk2944.count = 512 := rfl

theorem size2945_2946 : chunk2945.count = 512 := rfl

def tree2944_2946 : PackedTree := .join chunk2944 chunk2945

theorem size2944_2946 : tree2944_2946.count = 1024 := countPair chunk2944 chunk2945 512 512 size2944_2945 size2945_2946

theorem size2946_2947 : chunk2946.count = 512 := rfl

theorem size2947_2948 : chunk2947.count = 512 := rfl

theorem size2948_2949 : chunk2948.count = 512 := rfl

def tree2947_2949 : PackedTree := .join chunk2947 chunk2948

theorem size2947_2949 : tree2947_2949.count = 1024 := countPair chunk2947 chunk2948 512 512 size2947_2948 size2948_2949

def tree2946_2949 : PackedTree := .join chunk2946 tree2947_2949

theorem size2946_2949 : tree2946_2949.count = 1536 := countPair chunk2946 tree2947_2949 512 1024 size2946_2947 size2947_2949

def tree2944_2949 : PackedTree := .join tree2944_2946 tree2946_2949

theorem size2944_2949 : tree2944_2949.count = 2560 := countPair tree2944_2946 tree2946_2949 1024 1536 size2944_2946 size2946_2949

def tree2940_2949 : PackedTree := .join tree2940_2944 tree2944_2949

theorem size2940_2949 : tree2940_2949.count = 4608 := countPair tree2940_2944 tree2944_2949 2048 2560 size2940_2944 size2944_2949

theorem size2949_2950 : chunk2949.count = 512 := rfl

theorem size2950_2951 : chunk2950.count = 512 := rfl

def tree2949_2951 : PackedTree := .join chunk2949 chunk2950

theorem size2949_2951 : tree2949_2951.count = 1024 := countPair chunk2949 chunk2950 512 512 size2949_2950 size2950_2951

theorem size2951_2952 : chunk2951.count = 512 := rfl

theorem size2952_2953 : chunk2952.count = 512 := rfl

def tree2951_2953 : PackedTree := .join chunk2951 chunk2952

theorem size2951_2953 : tree2951_2953.count = 1024 := countPair chunk2951 chunk2952 512 512 size2951_2952 size2952_2953

def tree2949_2953 : PackedTree := .join tree2949_2951 tree2951_2953

theorem size2949_2953 : tree2949_2953.count = 2048 := countPair tree2949_2951 tree2951_2953 1024 1024 size2949_2951 size2951_2953

theorem size2953_2954 : chunk2953.count = 512 := rfl

theorem size2954_2955 : chunk2954.count = 512 := rfl

def tree2953_2955 : PackedTree := .join chunk2953 chunk2954

theorem size2953_2955 : tree2953_2955.count = 1024 := countPair chunk2953 chunk2954 512 512 size2953_2954 size2954_2955

theorem size2955_2956 : chunk2955.count = 512 := rfl

theorem size2956_2957 : chunk2956.count = 512 := rfl

theorem size2957_2958 : chunk2957.count = 512 := rfl

def tree2956_2958 : PackedTree := .join chunk2956 chunk2957

theorem size2956_2958 : tree2956_2958.count = 1024 := countPair chunk2956 chunk2957 512 512 size2956_2957 size2957_2958

def tree2955_2958 : PackedTree := .join chunk2955 tree2956_2958

theorem size2955_2958 : tree2955_2958.count = 1536 := countPair chunk2955 tree2956_2958 512 1024 size2955_2956 size2956_2958

def tree2953_2958 : PackedTree := .join tree2953_2955 tree2955_2958

theorem size2953_2958 : tree2953_2958.count = 2560 := countPair tree2953_2955 tree2955_2958 1024 1536 size2953_2955 size2955_2958

def tree2949_2958 : PackedTree := .join tree2949_2953 tree2953_2958

theorem size2949_2958 : tree2949_2958.count = 4608 := countPair tree2949_2953 tree2953_2958 2048 2560 size2949_2953 size2953_2958

def tree2940_2958 : PackedTree := .join tree2940_2949 tree2949_2958

theorem size2940_2958 : tree2940_2958.count = 9216 := countPair tree2940_2949 tree2949_2958 4608 4608 size2940_2949 size2949_2958

theorem size2958_2959 : chunk2958.count = 512 := rfl

theorem size2959_2960 : chunk2959.count = 512 := rfl

def tree2958_2960 : PackedTree := .join chunk2958 chunk2959

theorem size2958_2960 : tree2958_2960.count = 1024 := countPair chunk2958 chunk2959 512 512 size2958_2959 size2959_2960

theorem size2960_2961 : chunk2960.count = 512 := rfl

theorem size2961_2962 : chunk2961.count = 512 := rfl

def tree2960_2962 : PackedTree := .join chunk2960 chunk2961

theorem size2960_2962 : tree2960_2962.count = 1024 := countPair chunk2960 chunk2961 512 512 size2960_2961 size2961_2962

def tree2958_2962 : PackedTree := .join tree2958_2960 tree2960_2962

theorem size2958_2962 : tree2958_2962.count = 2048 := countPair tree2958_2960 tree2960_2962 1024 1024 size2958_2960 size2960_2962

theorem size2962_2963 : chunk2962.count = 512 := rfl

theorem size2963_2964 : chunk2963.count = 512 := rfl

def tree2962_2964 : PackedTree := .join chunk2962 chunk2963

theorem size2962_2964 : tree2962_2964.count = 1024 := countPair chunk2962 chunk2963 512 512 size2962_2963 size2963_2964

theorem size2964_2965 : chunk2964.count = 512 := rfl

theorem size2965_2966 : chunk2965.count = 512 := rfl

theorem size2966_2967 : chunk2966.count = 512 := rfl

def tree2965_2967 : PackedTree := .join chunk2965 chunk2966

theorem size2965_2967 : tree2965_2967.count = 1024 := countPair chunk2965 chunk2966 512 512 size2965_2966 size2966_2967

def tree2964_2967 : PackedTree := .join chunk2964 tree2965_2967

theorem size2964_2967 : tree2964_2967.count = 1536 := countPair chunk2964 tree2965_2967 512 1024 size2964_2965 size2965_2967

def tree2962_2967 : PackedTree := .join tree2962_2964 tree2964_2967

theorem size2962_2967 : tree2962_2967.count = 2560 := countPair tree2962_2964 tree2964_2967 1024 1536 size2962_2964 size2964_2967

def tree2958_2967 : PackedTree := .join tree2958_2962 tree2962_2967

theorem size2958_2967 : tree2958_2967.count = 4608 := countPair tree2958_2962 tree2962_2967 2048 2560 size2958_2962 size2962_2967

theorem size2967_2968 : chunk2967.count = 512 := rfl

theorem size2968_2969 : chunk2968.count = 512 := rfl

def tree2967_2969 : PackedTree := .join chunk2967 chunk2968

theorem size2967_2969 : tree2967_2969.count = 1024 := countPair chunk2967 chunk2968 512 512 size2967_2968 size2968_2969

theorem size2969_2970 : chunk2969.count = 512 := rfl

theorem size2970_2971 : chunk2970.count = 512 := rfl

theorem size2971_2972 : chunk2971.count = 512 := rfl

def tree2970_2972 : PackedTree := .join chunk2970 chunk2971

theorem size2970_2972 : tree2970_2972.count = 1024 := countPair chunk2970 chunk2971 512 512 size2970_2971 size2971_2972

def tree2969_2972 : PackedTree := .join chunk2969 tree2970_2972

theorem size2969_2972 : tree2969_2972.count = 1536 := countPair chunk2969 tree2970_2972 512 1024 size2969_2970 size2970_2972

def tree2967_2972 : PackedTree := .join tree2967_2969 tree2969_2972

theorem size2967_2972 : tree2967_2972.count = 2560 := countPair tree2967_2969 tree2969_2972 1024 1536 size2967_2969 size2969_2972

theorem size2972_2973 : chunk2972.count = 512 := rfl

theorem size2973_2974 : chunk2973.count = 512 := rfl

def tree2972_2974 : PackedTree := .join chunk2972 chunk2973

theorem size2972_2974 : tree2972_2974.count = 1024 := countPair chunk2972 chunk2973 512 512 size2972_2973 size2973_2974

theorem size2974_2975 : chunk2974.count = 512 := rfl

theorem size2975_2976 : chunk2975.count = 512 := rfl

theorem size2976_2977 : chunk2976.count = 512 := rfl

def tree2975_2977 : PackedTree := .join chunk2975 chunk2976

theorem size2975_2977 : tree2975_2977.count = 1024 := countPair chunk2975 chunk2976 512 512 size2975_2976 size2976_2977

def tree2974_2977 : PackedTree := .join chunk2974 tree2975_2977

theorem size2974_2977 : tree2974_2977.count = 1536 := countPair chunk2974 tree2975_2977 512 1024 size2974_2975 size2975_2977

def tree2972_2977 : PackedTree := .join tree2972_2974 tree2974_2977

theorem size2972_2977 : tree2972_2977.count = 2560 := countPair tree2972_2974 tree2974_2977 1024 1536 size2972_2974 size2974_2977

def tree2967_2977 : PackedTree := .join tree2967_2972 tree2972_2977

theorem size2967_2977 : tree2967_2977.count = 5120 := countPair tree2967_2972 tree2972_2977 2560 2560 size2967_2972 size2972_2977

def tree2958_2977 : PackedTree := .join tree2958_2967 tree2967_2977

theorem size2958_2977 : tree2958_2977.count = 9728 := countPair tree2958_2967 tree2967_2977 4608 5120 size2958_2967 size2967_2977

def tree2940_2977 : PackedTree := .join tree2940_2958 tree2958_2977

theorem size2940_2977 : tree2940_2977.count = 18944 := countPair tree2940_2958 tree2958_2977 9216 9728 size2940_2958 size2958_2977

theorem size2977_2978 : chunk2977.count = 512 := rfl

theorem size2978_2979 : chunk2978.count = 512 := rfl

def tree2977_2979 : PackedTree := .join chunk2977 chunk2978

theorem size2977_2979 : tree2977_2979.count = 1024 := countPair chunk2977 chunk2978 512 512 size2977_2978 size2978_2979

theorem size2979_2980 : chunk2979.count = 512 := rfl

theorem size2980_2981 : chunk2980.count = 512 := rfl

def tree2979_2981 : PackedTree := .join chunk2979 chunk2980

theorem size2979_2981 : tree2979_2981.count = 1024 := countPair chunk2979 chunk2980 512 512 size2979_2980 size2980_2981

def tree2977_2981 : PackedTree := .join tree2977_2979 tree2979_2981

theorem size2977_2981 : tree2977_2981.count = 2048 := countPair tree2977_2979 tree2979_2981 1024 1024 size2977_2979 size2979_2981

theorem size2981_2982 : chunk2981.count = 512 := rfl

theorem size2982_2983 : chunk2982.count = 512 := rfl

def tree2981_2983 : PackedTree := .join chunk2981 chunk2982

theorem size2981_2983 : tree2981_2983.count = 1024 := countPair chunk2981 chunk2982 512 512 size2981_2982 size2982_2983

theorem size2983_2984 : chunk2983.count = 512 := rfl

theorem size2984_2985 : chunk2984.count = 512 := rfl

theorem size2985_2986 : chunk2985.count = 512 := rfl

def tree2984_2986 : PackedTree := .join chunk2984 chunk2985

theorem size2984_2986 : tree2984_2986.count = 1024 := countPair chunk2984 chunk2985 512 512 size2984_2985 size2985_2986

def tree2983_2986 : PackedTree := .join chunk2983 tree2984_2986

theorem size2983_2986 : tree2983_2986.count = 1536 := countPair chunk2983 tree2984_2986 512 1024 size2983_2984 size2984_2986

def tree2981_2986 : PackedTree := .join tree2981_2983 tree2983_2986

theorem size2981_2986 : tree2981_2986.count = 2560 := countPair tree2981_2983 tree2983_2986 1024 1536 size2981_2983 size2983_2986

def tree2977_2986 : PackedTree := .join tree2977_2981 tree2981_2986

theorem size2977_2986 : tree2977_2986.count = 4608 := countPair tree2977_2981 tree2981_2986 2048 2560 size2977_2981 size2981_2986

theorem size2986_2987 : chunk2986.count = 512 := rfl

theorem size2987_2988 : chunk2987.count = 512 := rfl

def tree2986_2988 : PackedTree := .join chunk2986 chunk2987

theorem size2986_2988 : tree2986_2988.count = 1024 := countPair chunk2986 chunk2987 512 512 size2986_2987 size2987_2988

theorem size2988_2989 : chunk2988.count = 512 := rfl

theorem size2989_2990 : chunk2989.count = 512 := rfl

theorem size2990_2991 : chunk2990.count = 512 := rfl

def tree2989_2991 : PackedTree := .join chunk2989 chunk2990

theorem size2989_2991 : tree2989_2991.count = 1024 := countPair chunk2989 chunk2990 512 512 size2989_2990 size2990_2991

def tree2988_2991 : PackedTree := .join chunk2988 tree2989_2991

theorem size2988_2991 : tree2988_2991.count = 1536 := countPair chunk2988 tree2989_2991 512 1024 size2988_2989 size2989_2991

def tree2986_2991 : PackedTree := .join tree2986_2988 tree2988_2991

theorem size2986_2991 : tree2986_2991.count = 2560 := countPair tree2986_2988 tree2988_2991 1024 1536 size2986_2988 size2988_2991

theorem size2991_2992 : chunk2991.count = 512 := rfl

theorem size2992_2993 : chunk2992.count = 512 := rfl

def tree2991_2993 : PackedTree := .join chunk2991 chunk2992

theorem size2991_2993 : tree2991_2993.count = 1024 := countPair chunk2991 chunk2992 512 512 size2991_2992 size2992_2993

theorem size2993_2994 : chunk2993.count = 512 := rfl

theorem size2994_2995 : chunk2994.count = 512 := rfl

theorem size2995_2996 : chunk2995.count = 512 := rfl

def tree2994_2996 : PackedTree := .join chunk2994 chunk2995

theorem size2994_2996 : tree2994_2996.count = 1024 := countPair chunk2994 chunk2995 512 512 size2994_2995 size2995_2996

def tree2993_2996 : PackedTree := .join chunk2993 tree2994_2996

theorem size2993_2996 : tree2993_2996.count = 1536 := countPair chunk2993 tree2994_2996 512 1024 size2993_2994 size2994_2996

def tree2991_2996 : PackedTree := .join tree2991_2993 tree2993_2996

theorem size2991_2996 : tree2991_2996.count = 2560 := countPair tree2991_2993 tree2993_2996 1024 1536 size2991_2993 size2993_2996

def tree2986_2996 : PackedTree := .join tree2986_2991 tree2991_2996

theorem size2986_2996 : tree2986_2996.count = 5120 := countPair tree2986_2991 tree2991_2996 2560 2560 size2986_2991 size2991_2996

def tree2977_2996 : PackedTree := .join tree2977_2986 tree2986_2996

theorem size2977_2996 : tree2977_2996.count = 9728 := countPair tree2977_2986 tree2986_2996 4608 5120 size2977_2986 size2986_2996

theorem size2996_2997 : chunk2996.count = 512 := rfl

theorem size2997_2998 : chunk2997.count = 512 := rfl

def tree2996_2998 : PackedTree := .join chunk2996 chunk2997

theorem size2996_2998 : tree2996_2998.count = 1024 := countPair chunk2996 chunk2997 512 512 size2996_2997 size2997_2998

theorem size2998_2999 : chunk2998.count = 512 := rfl

theorem size2999_3000 : chunk2999.count = 512 := rfl

def tree2998_3000 : PackedTree := .join chunk2998 chunk2999

theorem size2998_3000 : tree2998_3000.count = 1024 := countPair chunk2998 chunk2999 512 512 size2998_2999 size2999_3000

def tree2996_3000 : PackedTree := .join tree2996_2998 tree2998_3000

theorem size2996_3000 : tree2996_3000.count = 2048 := countPair tree2996_2998 tree2998_3000 1024 1024 size2996_2998 size2998_3000

theorem size3000_3001 : chunk3000.count = 512 := rfl

theorem size3001_3002 : chunk3001.count = 512 := rfl

def tree3000_3002 : PackedTree := .join chunk3000 chunk3001

theorem size3000_3002 : tree3000_3002.count = 1024 := countPair chunk3000 chunk3001 512 512 size3000_3001 size3001_3002

theorem size3002_3003 : chunk3002.count = 512 := rfl

theorem size3003_3004 : chunk3003.count = 512 := rfl

theorem size3004_3005 : chunk3004.count = 512 := rfl

def tree3003_3005 : PackedTree := .join chunk3003 chunk3004

theorem size3003_3005 : tree3003_3005.count = 1024 := countPair chunk3003 chunk3004 512 512 size3003_3004 size3004_3005

def tree3002_3005 : PackedTree := .join chunk3002 tree3003_3005

theorem size3002_3005 : tree3002_3005.count = 1536 := countPair chunk3002 tree3003_3005 512 1024 size3002_3003 size3003_3005

def tree3000_3005 : PackedTree := .join tree3000_3002 tree3002_3005

theorem size3000_3005 : tree3000_3005.count = 2560 := countPair tree3000_3002 tree3002_3005 1024 1536 size3000_3002 size3002_3005

def tree2996_3005 : PackedTree := .join tree2996_3000 tree3000_3005

end ZiminF37.Lower
