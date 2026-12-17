import ZiminF37.Lower.Merge10

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem span2823_2826 : coveredStarts anchor 1536 1445376 (witness.drop 1445376) = true :=
  join 1445376 512 1024 range2823 span2824_2826

theorem span2820_2826 : coveredStarts anchor 3072 1443840 (witness.drop 1443840) = true :=
  join 1443840 1536 1536 span2820_2823 span2823_2826

theorem span2827_2829 : coveredStarts anchor 1024 1447424 (witness.drop 1447424) = true :=
  join 1447424 512 512 range2827 range2828

theorem span2826_2829 : coveredStarts anchor 1536 1446912 (witness.drop 1446912) = true :=
  join 1446912 512 1024 range2826 span2827_2829

theorem span2829_2831 : coveredStarts anchor 1024 1448448 (witness.drop 1448448) = true :=
  join 1448448 512 512 range2829 range2830

theorem span2831_2833 : coveredStarts anchor 1024 1449472 (witness.drop 1449472) = true :=
  join 1449472 512 512 range2831 range2832

theorem span2829_2833 : coveredStarts anchor 2048 1448448 (witness.drop 1448448) = true :=
  join 1448448 1024 1024 span2829_2831 span2831_2833

theorem span2826_2833 : coveredStarts anchor 3584 1446912 (witness.drop 1446912) = true :=
  join 1446912 1536 2048 span2826_2829 span2829_2833

theorem span2820_2833 : coveredStarts anchor 6656 1443840 (witness.drop 1443840) = true :=
  join 1443840 3072 3584 span2820_2826 span2826_2833

theorem span2807_2833 : coveredStarts anchor 13312 1437184 (witness.drop 1437184) = true :=
  join 1437184 6656 6656 span2807_2820 span2820_2833

theorem span2834_2836 : coveredStarts anchor 1024 1451008 (witness.drop 1451008) = true :=
  join 1451008 512 512 range2834 range2835

theorem span2833_2836 : coveredStarts anchor 1536 1450496 (witness.drop 1450496) = true :=
  join 1450496 512 1024 range2833 span2834_2836

theorem span2837_2839 : coveredStarts anchor 1024 1452544 (witness.drop 1452544) = true :=
  join 1452544 512 512 range2837 range2838

theorem span2836_2839 : coveredStarts anchor 1536 1452032 (witness.drop 1452032) = true :=
  join 1452032 512 1024 range2836 span2837_2839

theorem span2833_2839 : coveredStarts anchor 3072 1450496 (witness.drop 1450496) = true :=
  join 1450496 1536 1536 span2833_2836 span2836_2839

theorem span2840_2842 : coveredStarts anchor 1024 1454080 (witness.drop 1454080) = true :=
  join 1454080 512 512 range2840 range2841

theorem span2839_2842 : coveredStarts anchor 1536 1453568 (witness.drop 1453568) = true :=
  join 1453568 512 1024 range2839 span2840_2842

theorem span2842_2844 : coveredStarts anchor 1024 1455104 (witness.drop 1455104) = true :=
  join 1455104 512 512 range2842 range2843

theorem span2844_2846 : coveredStarts anchor 1024 1456128 (witness.drop 1456128) = true :=
  join 1456128 512 512 range2844 range2845

theorem span2842_2846 : coveredStarts anchor 2048 1455104 (witness.drop 1455104) = true :=
  join 1455104 1024 1024 span2842_2844 span2844_2846

theorem span2839_2846 : coveredStarts anchor 3584 1453568 (witness.drop 1453568) = true :=
  join 1453568 1536 2048 span2839_2842 span2842_2846

theorem span2833_2846 : coveredStarts anchor 6656 1450496 (witness.drop 1450496) = true :=
  join 1450496 3072 3584 span2833_2839 span2839_2846

theorem span2847_2849 : coveredStarts anchor 1024 1457664 (witness.drop 1457664) = true :=
  join 1457664 512 512 range2847 range2848

theorem span2846_2849 : coveredStarts anchor 1536 1457152 (witness.drop 1457152) = true :=
  join 1457152 512 1024 range2846 span2847_2849

theorem span2849_2851 : coveredStarts anchor 1024 1458688 (witness.drop 1458688) = true :=
  join 1458688 512 512 range2849 range2850

theorem span2851_2853 : coveredStarts anchor 1024 1459712 (witness.drop 1459712) = true :=
  join 1459712 512 512 range2851 range2852

theorem span2849_2853 : coveredStarts anchor 2048 1458688 (witness.drop 1458688) = true :=
  join 1458688 1024 1024 span2849_2851 span2851_2853

theorem span2846_2853 : coveredStarts anchor 3584 1457152 (witness.drop 1457152) = true :=
  join 1457152 1536 2048 span2846_2849 span2849_2853

theorem span2854_2856 : coveredStarts anchor 1024 1461248 (witness.drop 1461248) = true :=
  join 1461248 512 512 range2854 range2855

theorem span2853_2856 : coveredStarts anchor 1536 1460736 (witness.drop 1460736) = true :=
  join 1460736 512 1024 range2853 span2854_2856

theorem span2856_2858 : coveredStarts anchor 1024 1462272 (witness.drop 1462272) = true :=
  join 1462272 512 512 range2856 range2857

theorem span2858_2860 : coveredStarts anchor 1024 1463296 (witness.drop 1463296) = true :=
  join 1463296 512 512 range2858 range2859

theorem span2856_2860 : coveredStarts anchor 2048 1462272 (witness.drop 1462272) = true :=
  join 1462272 1024 1024 span2856_2858 span2858_2860

theorem span2853_2860 : coveredStarts anchor 3584 1460736 (witness.drop 1460736) = true :=
  join 1460736 1536 2048 span2853_2856 span2856_2860

theorem span2846_2860 : coveredStarts anchor 7168 1457152 (witness.drop 1457152) = true :=
  join 1457152 3584 3584 span2846_2853 span2853_2860

theorem span2833_2860 : coveredStarts anchor 13824 1450496 (witness.drop 1450496) = true :=
  join 1450496 6656 7168 span2833_2846 span2846_2860

theorem span2807_2860 : coveredStarts anchor 27136 1437184 (witness.drop 1437184) = true :=
  join 1437184 13312 13824 span2807_2833 span2833_2860

theorem span2754_2860 : coveredStarts anchor 54272 1410048 (witness.drop 1410048) = true :=
  join 1410048 27136 27136 span2754_2807 span2807_2860

theorem span2861_2863 : coveredStarts anchor 1024 1464832 (witness.drop 1464832) = true :=
  join 1464832 512 512 range2861 range2862

theorem span2860_2863 : coveredStarts anchor 1536 1464320 (witness.drop 1464320) = true :=
  join 1464320 512 1024 range2860 span2861_2863

theorem span2864_2866 : coveredStarts anchor 1024 1466368 (witness.drop 1466368) = true :=
  join 1466368 512 512 range2864 range2865

theorem span2863_2866 : coveredStarts anchor 1536 1465856 (witness.drop 1465856) = true :=
  join 1465856 512 1024 range2863 span2864_2866

theorem span2860_2866 : coveredStarts anchor 3072 1464320 (witness.drop 1464320) = true :=
  join 1464320 1536 1536 span2860_2863 span2863_2866

theorem span2867_2869 : coveredStarts anchor 1024 1467904 (witness.drop 1467904) = true :=
  join 1467904 512 512 range2867 range2868

theorem span2866_2869 : coveredStarts anchor 1536 1467392 (witness.drop 1467392) = true :=
  join 1467392 512 1024 range2866 span2867_2869

theorem span2869_2871 : coveredStarts anchor 1024 1468928 (witness.drop 1468928) = true :=
  join 1468928 512 512 range2869 range2870

theorem span2871_2873 : coveredStarts anchor 1024 1469952 (witness.drop 1469952) = true :=
  join 1469952 512 512 range2871 range2872

theorem span2869_2873 : coveredStarts anchor 2048 1468928 (witness.drop 1468928) = true :=
  join 1468928 1024 1024 span2869_2871 span2871_2873

theorem span2866_2873 : coveredStarts anchor 3584 1467392 (witness.drop 1467392) = true :=
  join 1467392 1536 2048 span2866_2869 span2869_2873

theorem span2860_2873 : coveredStarts anchor 6656 1464320 (witness.drop 1464320) = true :=
  join 1464320 3072 3584 span2860_2866 span2866_2873

theorem span2874_2876 : coveredStarts anchor 1024 1471488 (witness.drop 1471488) = true :=
  join 1471488 512 512 range2874 range2875

theorem span2873_2876 : coveredStarts anchor 1536 1470976 (witness.drop 1470976) = true :=
  join 1470976 512 1024 range2873 span2874_2876

theorem span2877_2879 : coveredStarts anchor 1024 1473024 (witness.drop 1473024) = true :=
  join 1473024 512 512 range2877 range2878

theorem span2876_2879 : coveredStarts anchor 1536 1472512 (witness.drop 1472512) = true :=
  join 1472512 512 1024 range2876 span2877_2879

theorem span2873_2879 : coveredStarts anchor 3072 1470976 (witness.drop 1470976) = true :=
  join 1470976 1536 1536 span2873_2876 span2876_2879

theorem span2880_2882 : coveredStarts anchor 1024 1474560 (witness.drop 1474560) = true :=
  join 1474560 512 512 range2880 range2881

theorem span2879_2882 : coveredStarts anchor 1536 1474048 (witness.drop 1474048) = true :=
  join 1474048 512 1024 range2879 span2880_2882

theorem span2882_2884 : coveredStarts anchor 1024 1475584 (witness.drop 1475584) = true :=
  join 1475584 512 512 range2882 range2883

theorem span2884_2886 : coveredStarts anchor 1024 1476608 (witness.drop 1476608) = true :=
  join 1476608 512 512 range2884 range2885

theorem span2882_2886 : coveredStarts anchor 2048 1475584 (witness.drop 1475584) = true :=
  join 1475584 1024 1024 span2882_2884 span2884_2886

theorem span2879_2886 : coveredStarts anchor 3584 1474048 (witness.drop 1474048) = true :=
  join 1474048 1536 2048 span2879_2882 span2882_2886

theorem span2873_2886 : coveredStarts anchor 6656 1470976 (witness.drop 1470976) = true :=
  join 1470976 3072 3584 span2873_2879 span2879_2886

theorem span2860_2886 : coveredStarts anchor 13312 1464320 (witness.drop 1464320) = true :=
  join 1464320 6656 6656 span2860_2873 span2873_2886

theorem span2887_2889 : coveredStarts anchor 1024 1478144 (witness.drop 1478144) = true :=
  join 1478144 512 512 range2887 range2888

theorem span2886_2889 : coveredStarts anchor 1536 1477632 (witness.drop 1477632) = true :=
  join 1477632 512 1024 range2886 span2887_2889

theorem span2890_2892 : coveredStarts anchor 1024 1479680 (witness.drop 1479680) = true :=
  join 1479680 512 512 range2890 range2891

theorem span2889_2892 : coveredStarts anchor 1536 1479168 (witness.drop 1479168) = true :=
  join 1479168 512 1024 range2889 span2890_2892

theorem span2886_2892 : coveredStarts anchor 3072 1477632 (witness.drop 1477632) = true :=
  join 1477632 1536 1536 span2886_2889 span2889_2892

theorem span2893_2895 : coveredStarts anchor 1024 1481216 (witness.drop 1481216) = true :=
  join 1481216 512 512 range2893 range2894

theorem span2892_2895 : coveredStarts anchor 1536 1480704 (witness.drop 1480704) = true :=
  join 1480704 512 1024 range2892 span2893_2895

theorem span2895_2897 : coveredStarts anchor 1024 1482240 (witness.drop 1482240) = true :=
  join 1482240 512 512 range2895 range2896

theorem span2897_2899 : coveredStarts anchor 1024 1483264 (witness.drop 1483264) = true :=
  join 1483264 512 512 range2897 range2898

theorem span2895_2899 : coveredStarts anchor 2048 1482240 (witness.drop 1482240) = true :=
  join 1482240 1024 1024 span2895_2897 span2897_2899

theorem span2892_2899 : coveredStarts anchor 3584 1480704 (witness.drop 1480704) = true :=
  join 1480704 1536 2048 span2892_2895 span2895_2899

theorem span2886_2899 : coveredStarts anchor 6656 1477632 (witness.drop 1477632) = true :=
  join 1477632 3072 3584 span2886_2892 span2892_2899

theorem span2900_2902 : coveredStarts anchor 1024 1484800 (witness.drop 1484800) = true :=
  join 1484800 512 512 range2900 range2901

theorem span2899_2902 : coveredStarts anchor 1536 1484288 (witness.drop 1484288) = true :=
  join 1484288 512 1024 range2899 span2900_2902

theorem span2902_2904 : coveredStarts anchor 1024 1485824 (witness.drop 1485824) = true :=
  join 1485824 512 512 range2902 range2903

theorem span2904_2906 : coveredStarts anchor 1024 1486848 (witness.drop 1486848) = true :=
  join 1486848 512 512 range2904 range2905

theorem span2902_2906 : coveredStarts anchor 2048 1485824 (witness.drop 1485824) = true :=
  join 1485824 1024 1024 span2902_2904 span2904_2906

theorem span2899_2906 : coveredStarts anchor 3584 1484288 (witness.drop 1484288) = true :=
  join 1484288 1536 2048 span2899_2902 span2902_2906

theorem span2907_2909 : coveredStarts anchor 1024 1488384 (witness.drop 1488384) = true :=
  join 1488384 512 512 range2907 range2908

theorem span2906_2909 : coveredStarts anchor 1536 1487872 (witness.drop 1487872) = true :=
  join 1487872 512 1024 range2906 span2907_2909

theorem span2909_2911 : coveredStarts anchor 1024 1489408 (witness.drop 1489408) = true :=
  join 1489408 512 512 range2909 range2910

theorem span2911_2913 : coveredStarts anchor 1024 1490432 (witness.drop 1490432) = true :=
  join 1490432 512 512 range2911 range2912

theorem span2909_2913 : coveredStarts anchor 2048 1489408 (witness.drop 1489408) = true :=
  join 1489408 1024 1024 span2909_2911 span2911_2913

theorem span2906_2913 : coveredStarts anchor 3584 1487872 (witness.drop 1487872) = true :=
  join 1487872 1536 2048 span2906_2909 span2909_2913

theorem span2899_2913 : coveredStarts anchor 7168 1484288 (witness.drop 1484288) = true :=
  join 1484288 3584 3584 span2899_2906 span2906_2913

theorem span2886_2913 : coveredStarts anchor 13824 1477632 (witness.drop 1477632) = true :=
  join 1477632 6656 7168 span2886_2899 span2899_2913

theorem span2860_2913 : coveredStarts anchor 27136 1464320 (witness.drop 1464320) = true :=
  join 1464320 13312 13824 span2860_2886 span2886_2913

theorem span2914_2916 : coveredStarts anchor 1024 1491968 (witness.drop 1491968) = true :=
  join 1491968 512 512 range2914 range2915

theorem span2913_2916 : coveredStarts anchor 1536 1491456 (witness.drop 1491456) = true :=
  join 1491456 512 1024 range2913 span2914_2916

theorem span2917_2919 : coveredStarts anchor 1024 1493504 (witness.drop 1493504) = true :=
  join 1493504 512 512 range2917 range2918

theorem span2916_2919 : coveredStarts anchor 1536 1492992 (witness.drop 1492992) = true :=
  join 1492992 512 1024 range2916 span2917_2919

theorem span2913_2919 : coveredStarts anchor 3072 1491456 (witness.drop 1491456) = true :=
  join 1491456 1536 1536 span2913_2916 span2916_2919

theorem span2920_2922 : coveredStarts anchor 1024 1495040 (witness.drop 1495040) = true :=
  join 1495040 512 512 range2920 range2921

theorem span2919_2922 : coveredStarts anchor 1536 1494528 (witness.drop 1494528) = true :=
  join 1494528 512 1024 range2919 span2920_2922

theorem span2922_2924 : coveredStarts anchor 1024 1496064 (witness.drop 1496064) = true :=
  join 1496064 512 512 range2922 range2923

theorem span2924_2926 : coveredStarts anchor 1024 1497088 (witness.drop 1497088) = true :=
  join 1497088 512 512 range2924 range2925

theorem span2922_2926 : coveredStarts anchor 2048 1496064 (witness.drop 1496064) = true :=
  join 1496064 1024 1024 span2922_2924 span2924_2926

theorem span2919_2926 : coveredStarts anchor 3584 1494528 (witness.drop 1494528) = true :=
  join 1494528 1536 2048 span2919_2922 span2922_2926

theorem span2913_2926 : coveredStarts anchor 6656 1491456 (witness.drop 1491456) = true :=
  join 1491456 3072 3584 span2913_2919 span2919_2926

theorem span2927_2929 : coveredStarts anchor 1024 1498624 (witness.drop 1498624) = true :=
  join 1498624 512 512 range2927 range2928

theorem span2926_2929 : coveredStarts anchor 1536 1498112 (witness.drop 1498112) = true :=
  join 1498112 512 1024 range2926 span2927_2929

theorem span2930_2932 : coveredStarts anchor 1024 1500160 (witness.drop 1500160) = true :=
  join 1500160 512 512 range2930 range2931

theorem span2929_2932 : coveredStarts anchor 1536 1499648 (witness.drop 1499648) = true :=
  join 1499648 512 1024 range2929 span2930_2932

theorem span2926_2932 : coveredStarts anchor 3072 1498112 (witness.drop 1498112) = true :=
  join 1498112 1536 1536 span2926_2929 span2929_2932

theorem span2933_2935 : coveredStarts anchor 1024 1501696 (witness.drop 1501696) = true :=
  join 1501696 512 512 range2933 range2934

theorem span2932_2935 : coveredStarts anchor 1536 1501184 (witness.drop 1501184) = true :=
  join 1501184 512 1024 range2932 span2933_2935

theorem span2935_2937 : coveredStarts anchor 1024 1502720 (witness.drop 1502720) = true :=
  join 1502720 512 512 range2935 range2936

theorem span2937_2939 : coveredStarts anchor 1024 1503744 (witness.drop 1503744) = true :=
  join 1503744 512 512 range2937 range2938

theorem span2935_2939 : coveredStarts anchor 2048 1502720 (witness.drop 1502720) = true :=
  join 1502720 1024 1024 span2935_2937 span2937_2939

theorem span2932_2939 : coveredStarts anchor 3584 1501184 (witness.drop 1501184) = true :=
  join 1501184 1536 2048 span2932_2935 span2935_2939

theorem span2926_2939 : coveredStarts anchor 6656 1498112 (witness.drop 1498112) = true :=
  join 1498112 3072 3584 span2926_2932 span2932_2939

theorem span2913_2939 : coveredStarts anchor 13312 1491456 (witness.drop 1491456) = true :=
  join 1491456 6656 6656 span2913_2926 span2926_2939

theorem span2940_2942 : coveredStarts anchor 1024 1505280 (witness.drop 1505280) = true :=
  join 1505280 512 512 range2940 range2941

theorem span2939_2942 : coveredStarts anchor 1536 1504768 (witness.drop 1504768) = true :=
  join 1504768 512 1024 range2939 span2940_2942

theorem span2943_2945 : coveredStarts anchor 1024 1506816 (witness.drop 1506816) = true :=
  join 1506816 512 512 range2943 range2944

theorem span2942_2945 : coveredStarts anchor 1536 1506304 (witness.drop 1506304) = true :=
  join 1506304 512 1024 range2942 span2943_2945

theorem span2939_2945 : coveredStarts anchor 3072 1504768 (witness.drop 1504768) = true :=
  join 1504768 1536 1536 span2939_2942 span2942_2945

theorem span2946_2948 : coveredStarts anchor 1024 1508352 (witness.drop 1508352) = true :=
  join 1508352 512 512 range2946 range2947

theorem span2945_2948 : coveredStarts anchor 1536 1507840 (witness.drop 1507840) = true :=
  join 1507840 512 1024 range2945 span2946_2948

theorem span2948_2950 : coveredStarts anchor 1024 1509376 (witness.drop 1509376) = true :=
  join 1509376 512 512 range2948 range2949

theorem span2950_2952 : coveredStarts anchor 1024 1510400 (witness.drop 1510400) = true :=
  join 1510400 512 512 range2950 range2951

theorem span2948_2952 : coveredStarts anchor 2048 1509376 (witness.drop 1509376) = true :=
  join 1509376 1024 1024 span2948_2950 span2950_2952

theorem span2945_2952 : coveredStarts anchor 3584 1507840 (witness.drop 1507840) = true :=
  join 1507840 1536 2048 span2945_2948 span2948_2952

theorem span2939_2952 : coveredStarts anchor 6656 1504768 (witness.drop 1504768) = true :=
  join 1504768 3072 3584 span2939_2945 span2945_2952

theorem span2953_2955 : coveredStarts anchor 1024 1511936 (witness.drop 1511936) = true :=
  join 1511936 512 512 range2953 range2954

theorem span2952_2955 : coveredStarts anchor 1536 1511424 (witness.drop 1511424) = true :=
  join 1511424 512 1024 range2952 span2953_2955

theorem span2955_2957 : coveredStarts anchor 1024 1512960 (witness.drop 1512960) = true :=
  join 1512960 512 512 range2955 range2956

theorem span2957_2959 : coveredStarts anchor 1024 1513984 (witness.drop 1513984) = true :=
  join 1513984 512 512 range2957 range2958

theorem span2955_2959 : coveredStarts anchor 2048 1512960 (witness.drop 1512960) = true :=
  join 1512960 1024 1024 span2955_2957 span2957_2959

theorem span2952_2959 : coveredStarts anchor 3584 1511424 (witness.drop 1511424) = true :=
  join 1511424 1536 2048 span2952_2955 span2955_2959

theorem span2960_2962 : coveredStarts anchor 1024 1515520 (witness.drop 1515520) = true :=
  join 1515520 512 512 range2960 range2961

theorem span2959_2962 : coveredStarts anchor 1536 1515008 (witness.drop 1515008) = true :=
  join 1515008 512 1024 range2959 span2960_2962

theorem span2962_2964 : coveredStarts anchor 1024 1516544 (witness.drop 1516544) = true :=
  join 1516544 512 512 range2962 range2963

theorem span2964_2966 : coveredStarts anchor 1024 1517568 (witness.drop 1517568) = true :=
  join 1517568 512 512 range2964 range2965

theorem span2962_2966 : coveredStarts anchor 2048 1516544 (witness.drop 1516544) = true :=
  join 1516544 1024 1024 span2962_2964 span2964_2966

theorem span2959_2966 : coveredStarts anchor 3584 1515008 (witness.drop 1515008) = true :=
  join 1515008 1536 2048 span2959_2962 span2962_2966

theorem span2952_2966 : coveredStarts anchor 7168 1511424 (witness.drop 1511424) = true :=
  join 1511424 3584 3584 span2952_2959 span2959_2966

theorem span2939_2966 : coveredStarts anchor 13824 1504768 (witness.drop 1504768) = true :=
  join 1504768 6656 7168 span2939_2952 span2952_2966

theorem span2913_2966 : coveredStarts anchor 27136 1491456 (witness.drop 1491456) = true :=
  join 1491456 13312 13824 span2913_2939 span2939_2966

theorem span2860_2966 : coveredStarts anchor 54272 1464320 (witness.drop 1464320) = true :=
  join 1464320 27136 27136 span2860_2913 span2913_2966

theorem span2754_2966 : coveredStarts anchor 108544 1410048 (witness.drop 1410048) = true :=
  join 1410048 54272 54272 span2754_2860 span2860_2966

theorem span2542_2966 : coveredStarts anchor 217088 1301504 (witness.drop 1301504) = true :=
  join 1301504 108544 108544 span2542_2754 span2754_2966

theorem span2967_2969 : coveredStarts anchor 1024 1519104 (witness.drop 1519104) = true :=
  join 1519104 512 512 range2967 range2968

theorem span2966_2969 : coveredStarts anchor 1536 1518592 (witness.drop 1518592) = true :=
  join 1518592 512 1024 range2966 span2967_2969

theorem span2970_2972 : coveredStarts anchor 1024 1520640 (witness.drop 1520640) = true :=
  join 1520640 512 512 range2970 range2971

theorem span2969_2972 : coveredStarts anchor 1536 1520128 (witness.drop 1520128) = true :=
  join 1520128 512 1024 range2969 span2970_2972

theorem span2966_2972 : coveredStarts anchor 3072 1518592 (witness.drop 1518592) = true :=
  join 1518592 1536 1536 span2966_2969 span2969_2972

theorem span2973_2975 : coveredStarts anchor 1024 1522176 (witness.drop 1522176) = true :=
  join 1522176 512 512 range2973 range2974

theorem span2972_2975 : coveredStarts anchor 1536 1521664 (witness.drop 1521664) = true :=
  join 1521664 512 1024 range2972 span2973_2975

theorem span2975_2977 : coveredStarts anchor 1024 1523200 (witness.drop 1523200) = true :=
  join 1523200 512 512 range2975 range2976

theorem span2977_2979 : coveredStarts anchor 1024 1524224 (witness.drop 1524224) = true :=
  join 1524224 512 512 range2977 range2978

theorem span2975_2979 : coveredStarts anchor 2048 1523200 (witness.drop 1523200) = true :=
  join 1523200 1024 1024 span2975_2977 span2977_2979

theorem span2972_2979 : coveredStarts anchor 3584 1521664 (witness.drop 1521664) = true :=
  join 1521664 1536 2048 span2972_2975 span2975_2979

theorem span2966_2979 : coveredStarts anchor 6656 1518592 (witness.drop 1518592) = true :=
  join 1518592 3072 3584 span2966_2972 span2972_2979

theorem span2980_2982 : coveredStarts anchor 1024 1525760 (witness.drop 1525760) = true :=
  join 1525760 512 512 range2980 range2981

theorem span2979_2982 : coveredStarts anchor 1536 1525248 (witness.drop 1525248) = true :=
  join 1525248 512 1024 range2979 span2980_2982

theorem span2983_2985 : coveredStarts anchor 1024 1527296 (witness.drop 1527296) = true :=
  join 1527296 512 512 range2983 range2984

theorem span2982_2985 : coveredStarts anchor 1536 1526784 (witness.drop 1526784) = true :=
  join 1526784 512 1024 range2982 span2983_2985

theorem span2979_2985 : coveredStarts anchor 3072 1525248 (witness.drop 1525248) = true :=
  join 1525248 1536 1536 span2979_2982 span2982_2985

theorem span2986_2988 : coveredStarts anchor 1024 1528832 (witness.drop 1528832) = true :=
  join 1528832 512 512 range2986 range2987

theorem span2985_2988 : coveredStarts anchor 1536 1528320 (witness.drop 1528320) = true :=
  join 1528320 512 1024 range2985 span2986_2988

theorem span2988_2990 : coveredStarts anchor 1024 1529856 (witness.drop 1529856) = true :=
  join 1529856 512 512 range2988 range2989

theorem span2990_2992 : coveredStarts anchor 1024 1530880 (witness.drop 1530880) = true :=
  join 1530880 512 512 range2990 range2991

theorem span2988_2992 : coveredStarts anchor 2048 1529856 (witness.drop 1529856) = true :=
  join 1529856 1024 1024 span2988_2990 span2990_2992

theorem span2985_2992 : coveredStarts anchor 3584 1528320 (witness.drop 1528320) = true :=
  join 1528320 1536 2048 span2985_2988 span2988_2992

theorem span2979_2992 : coveredStarts anchor 6656 1525248 (witness.drop 1525248) = true :=
  join 1525248 3072 3584 span2979_2985 span2985_2992

theorem span2966_2992 : coveredStarts anchor 13312 1518592 (witness.drop 1518592) = true :=
  join 1518592 6656 6656 span2966_2979 span2979_2992

theorem span2993_2995 : coveredStarts anchor 1024 1532416 (witness.drop 1532416) = true :=
  join 1532416 512 512 range2993 range2994

theorem span2992_2995 : coveredStarts anchor 1536 1531904 (witness.drop 1531904) = true :=
  join 1531904 512 1024 range2992 span2993_2995

theorem span2996_2998 : coveredStarts anchor 1024 1533952 (witness.drop 1533952) = true :=
  join 1533952 512 512 range2996 range2997

theorem span2995_2998 : coveredStarts anchor 1536 1533440 (witness.drop 1533440) = true :=
  join 1533440 512 1024 range2995 span2996_2998

theorem span2992_2998 : coveredStarts anchor 3072 1531904 (witness.drop 1531904) = true :=
  join 1531904 1536 1536 span2992_2995 span2995_2998

theorem span2999_3001 : coveredStarts anchor 1024 1535488 (witness.drop 1535488) = true :=
  join 1535488 512 512 range2999 range3000

theorem span2998_3001 : coveredStarts anchor 1536 1534976 (witness.drop 1534976) = true :=
  join 1534976 512 1024 range2998 span2999_3001

theorem span3001_3003 : coveredStarts anchor 1024 1536512 (witness.drop 1536512) = true :=
  join 1536512 512 512 range3001 range3002

theorem span3003_3005 : coveredStarts anchor 1024 1537536 (witness.drop 1537536) = true :=
  join 1537536 512 512 range3003 range3004

theorem span3001_3005 : coveredStarts anchor 2048 1536512 (witness.drop 1536512) = true :=
  join 1536512 1024 1024 span3001_3003 span3003_3005

theorem span2998_3005 : coveredStarts anchor 3584 1534976 (witness.drop 1534976) = true :=
  join 1534976 1536 2048 span2998_3001 span3001_3005

theorem span2992_3005 : coveredStarts anchor 6656 1531904 (witness.drop 1531904) = true :=
  join 1531904 3072 3584 span2992_2998 span2998_3005

theorem span3006_3008 : coveredStarts anchor 1024 1539072 (witness.drop 1539072) = true :=
  join 1539072 512 512 range3006 range3007

theorem span3005_3008 : coveredStarts anchor 1536 1538560 (witness.drop 1538560) = true :=
  join 1538560 512 1024 range3005 span3006_3008

theorem span3008_3010 : coveredStarts anchor 1024 1540096 (witness.drop 1540096) = true :=
  join 1540096 512 512 range3008 range3009

theorem span3010_3012 : coveredStarts anchor 1024 1541120 (witness.drop 1541120) = true :=
  join 1541120 512 512 range3010 range3011

theorem span3008_3012 : coveredStarts anchor 2048 1540096 (witness.drop 1540096) = true :=
  join 1540096 1024 1024 span3008_3010 span3010_3012

theorem span3005_3012 : coveredStarts anchor 3584 1538560 (witness.drop 1538560) = true :=
  join 1538560 1536 2048 span3005_3008 span3008_3012

theorem span3013_3015 : coveredStarts anchor 1024 1542656 (witness.drop 1542656) = true :=
  join 1542656 512 512 range3013 range3014

theorem span3012_3015 : coveredStarts anchor 1536 1542144 (witness.drop 1542144) = true :=
  join 1542144 512 1024 range3012 span3013_3015

theorem span3015_3017 : coveredStarts anchor 1024 1543680 (witness.drop 1543680) = true :=
  join 1543680 512 512 range3015 range3016

theorem span3017_3019 : coveredStarts anchor 1024 1544704 (witness.drop 1544704) = true :=
  join 1544704 512 512 range3017 range3018

theorem span3015_3019 : coveredStarts anchor 2048 1543680 (witness.drop 1543680) = true :=
  join 1543680 1024 1024 span3015_3017 span3017_3019

theorem span3012_3019 : coveredStarts anchor 3584 1542144 (witness.drop 1542144) = true :=
  join 1542144 1536 2048 span3012_3015 span3015_3019

theorem span3005_3019 : coveredStarts anchor 7168 1538560 (witness.drop 1538560) = true :=
  join 1538560 3584 3584 span3005_3012 span3012_3019

theorem span2992_3019 : coveredStarts anchor 13824 1531904 (witness.drop 1531904) = true :=
  join 1531904 6656 7168 span2992_3005 span3005_3019

theorem span2966_3019 : coveredStarts anchor 27136 1518592 (witness.drop 1518592) = true :=
  join 1518592 13312 13824 span2966_2992 span2992_3019

theorem span3020_3022 : coveredStarts anchor 1024 1546240 (witness.drop 1546240) = true :=
  join 1546240 512 512 range3020 range3021

theorem span3019_3022 : coveredStarts anchor 1536 1545728 (witness.drop 1545728) = true :=
  join 1545728 512 1024 range3019 span3020_3022

theorem span3023_3025 : coveredStarts anchor 1024 1547776 (witness.drop 1547776) = true :=
  join 1547776 512 512 range3023 range3024

theorem span3022_3025 : coveredStarts anchor 1536 1547264 (witness.drop 1547264) = true :=
  join 1547264 512 1024 range3022 span3023_3025

theorem span3019_3025 : coveredStarts anchor 3072 1545728 (witness.drop 1545728) = true :=
  join 1545728 1536 1536 span3019_3022 span3022_3025

theorem span3026_3028 : coveredStarts anchor 1024 1549312 (witness.drop 1549312) = true :=
  join 1549312 512 512 range3026 range3027

theorem span3025_3028 : coveredStarts anchor 1536 1548800 (witness.drop 1548800) = true :=
  join 1548800 512 1024 range3025 span3026_3028

theorem span3028_3030 : coveredStarts anchor 1024 1550336 (witness.drop 1550336) = true :=
  join 1550336 512 512 range3028 range3029

theorem span3030_3032 : coveredStarts anchor 1024 1551360 (witness.drop 1551360) = true :=
  join 1551360 512 512 range3030 range3031

theorem span3028_3032 : coveredStarts anchor 2048 1550336 (witness.drop 1550336) = true :=
  join 1550336 1024 1024 span3028_3030 span3030_3032

theorem span3025_3032 : coveredStarts anchor 3584 1548800 (witness.drop 1548800) = true :=
  join 1548800 1536 2048 span3025_3028 span3028_3032

theorem span3019_3032 : coveredStarts anchor 6656 1545728 (witness.drop 1545728) = true :=
  join 1545728 3072 3584 span3019_3025 span3025_3032

theorem span3033_3035 : coveredStarts anchor 1024 1552896 (witness.drop 1552896) = true :=
  join 1552896 512 512 range3033 range3034

theorem span3032_3035 : coveredStarts anchor 1536 1552384 (witness.drop 1552384) = true :=
  join 1552384 512 1024 range3032 span3033_3035

theorem span3036_3038 : coveredStarts anchor 1024 1554432 (witness.drop 1554432) = true :=
  join 1554432 512 512 range3036 range3037

theorem span3035_3038 : coveredStarts anchor 1536 1553920 (witness.drop 1553920) = true :=
  join 1553920 512 1024 range3035 span3036_3038

theorem span3032_3038 : coveredStarts anchor 3072 1552384 (witness.drop 1552384) = true :=
  join 1552384 1536 1536 span3032_3035 span3035_3038

theorem span3039_3041 : coveredStarts anchor 1024 1555968 (witness.drop 1555968) = true :=
  join 1555968 512 512 range3039 range3040

theorem span3038_3041 : coveredStarts anchor 1536 1555456 (witness.drop 1555456) = true :=
  join 1555456 512 1024 range3038 span3039_3041

theorem span3041_3043 : coveredStarts anchor 1024 1556992 (witness.drop 1556992) = true :=
  join 1556992 512 512 range3041 range3042

theorem span3043_3045 : coveredStarts anchor 1024 1558016 (witness.drop 1558016) = true :=
  join 1558016 512 512 range3043 range3044

theorem span3041_3045 : coveredStarts anchor 2048 1556992 (witness.drop 1556992) = true :=
  join 1556992 1024 1024 span3041_3043 span3043_3045

theorem span3038_3045 : coveredStarts anchor 3584 1555456 (witness.drop 1555456) = true :=
  join 1555456 1536 2048 span3038_3041 span3041_3045

theorem span3032_3045 : coveredStarts anchor 6656 1552384 (witness.drop 1552384) = true :=
  join 1552384 3072 3584 span3032_3038 span3038_3045

theorem span3019_3045 : coveredStarts anchor 13312 1545728 (witness.drop 1545728) = true :=
  join 1545728 6656 6656 span3019_3032 span3032_3045

theorem span3046_3048 : coveredStarts anchor 1024 1559552 (witness.drop 1559552) = true :=
  join 1559552 512 512 range3046 range3047

theorem span3045_3048 : coveredStarts anchor 1536 1559040 (witness.drop 1559040) = true :=
  join 1559040 512 1024 range3045 span3046_3048

theorem span3049_3051 : coveredStarts anchor 1024 1561088 (witness.drop 1561088) = true :=
  join 1561088 512 512 range3049 range3050

theorem span3048_3051 : coveredStarts anchor 1536 1560576 (witness.drop 1560576) = true :=
  join 1560576 512 1024 range3048 span3049_3051

theorem span3045_3051 : coveredStarts anchor 3072 1559040 (witness.drop 1559040) = true :=
  join 1559040 1536 1536 span3045_3048 span3048_3051

theorem span3052_3054 : coveredStarts anchor 1024 1562624 (witness.drop 1562624) = true :=
  join 1562624 512 512 range3052 range3053

theorem span3051_3054 : coveredStarts anchor 1536 1562112 (witness.drop 1562112) = true :=
  join 1562112 512 1024 range3051 span3052_3054

theorem span3054_3056 : coveredStarts anchor 1024 1563648 (witness.drop 1563648) = true :=
  join 1563648 512 512 range3054 range3055

theorem span3056_3058 : coveredStarts anchor 1024 1564672 (witness.drop 1564672) = true :=
  join 1564672 512 512 range3056 range3057

theorem span3054_3058 : coveredStarts anchor 2048 1563648 (witness.drop 1563648) = true :=
  join 1563648 1024 1024 span3054_3056 span3056_3058

theorem span3051_3058 : coveredStarts anchor 3584 1562112 (witness.drop 1562112) = true :=
  join 1562112 1536 2048 span3051_3054 span3054_3058

theorem span3045_3058 : coveredStarts anchor 6656 1559040 (witness.drop 1559040) = true :=
  join 1559040 3072 3584 span3045_3051 span3051_3058

theorem span3059_3061 : coveredStarts anchor 1024 1566208 (witness.drop 1566208) = true :=
  join 1566208 512 512 range3059 range3060

theorem span3058_3061 : coveredStarts anchor 1536 1565696 (witness.drop 1565696) = true :=
  join 1565696 512 1024 range3058 span3059_3061

theorem span3061_3063 : coveredStarts anchor 1024 1567232 (witness.drop 1567232) = true :=
  join 1567232 512 512 range3061 range3062

theorem span3063_3065 : coveredStarts anchor 1024 1568256 (witness.drop 1568256) = true :=
  join 1568256 512 512 range3063 range3064

theorem span3061_3065 : coveredStarts anchor 2048 1567232 (witness.drop 1567232) = true :=
  join 1567232 1024 1024 span3061_3063 span3063_3065

theorem span3058_3065 : coveredStarts anchor 3584 1565696 (witness.drop 1565696) = true :=
  join 1565696 1536 2048 span3058_3061 span3061_3065

theorem span3066_3068 : coveredStarts anchor 1024 1569792 (witness.drop 1569792) = true :=
  join 1569792 512 512 range3066 range3067

theorem span3065_3068 : coveredStarts anchor 1536 1569280 (witness.drop 1569280) = true :=
  join 1569280 512 1024 range3065 span3066_3068

theorem span3068_3070 : coveredStarts anchor 1024 1570816 (witness.drop 1570816) = true :=
  join 1570816 512 512 range3068 range3069

theorem span3070_3072 : coveredStarts anchor 1024 1571840 (witness.drop 1571840) = true :=
  join 1571840 512 512 range3070 range3071

theorem span3068_3072 : coveredStarts anchor 2048 1570816 (witness.drop 1570816) = true :=
  join 1570816 1024 1024 span3068_3070 span3070_3072

theorem span3065_3072 : coveredStarts anchor 3584 1569280 (witness.drop 1569280) = true :=
  join 1569280 1536 2048 span3065_3068 span3068_3072

theorem span3058_3072 : coveredStarts anchor 7168 1565696 (witness.drop 1565696) = true :=
  join 1565696 3584 3584 span3058_3065 span3065_3072

theorem span3045_3072 : coveredStarts anchor 13824 1559040 (witness.drop 1559040) = true :=
  join 1559040 6656 7168 span3045_3058 span3058_3072

theorem span3019_3072 : coveredStarts anchor 27136 1545728 (witness.drop 1545728) = true :=
  join 1545728 13312 13824 span3019_3045 span3045_3072

theorem span2966_3072 : coveredStarts anchor 54272 1518592 (witness.drop 1518592) = true :=
  join 1518592 27136 27136 span2966_3019 span3019_3072

theorem span3073_3075 : coveredStarts anchor 1024 1573376 (witness.drop 1573376) = true :=
  join 1573376 512 512 range3073 range3074

theorem span3072_3075 : coveredStarts anchor 1536 1572864 (witness.drop 1572864) = true :=
  join 1572864 512 1024 range3072 span3073_3075

theorem span3076_3078 : coveredStarts anchor 1024 1574912 (witness.drop 1574912) = true :=
  join 1574912 512 512 range3076 range3077

theorem span3075_3078 : coveredStarts anchor 1536 1574400 (witness.drop 1574400) = true :=
  join 1574400 512 1024 range3075 span3076_3078

theorem span3072_3078 : coveredStarts anchor 3072 1572864 (witness.drop 1572864) = true :=
  join 1572864 1536 1536 span3072_3075 span3075_3078

theorem span3079_3081 : coveredStarts anchor 1024 1576448 (witness.drop 1576448) = true :=
  join 1576448 512 512 range3079 range3080

end ZiminF37.Lower
