import ZiminF37.Lower.Merge06

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem span1786_1800 : coveredStarts anchor 7168 914432 (witness.drop 914432) = true :=
  join 914432 3584 3584 span1786_1793 span1793_1800

theorem span1773_1800 : coveredStarts anchor 13824 907776 (witness.drop 907776) = true :=
  join 907776 6656 7168 span1773_1786 span1786_1800

theorem span1747_1800 : coveredStarts anchor 27136 894464 (witness.drop 894464) = true :=
  join 894464 13312 13824 span1747_1773 span1773_1800

theorem span1695_1800 : coveredStarts anchor 53760 867840 (witness.drop 867840) = true :=
  join 867840 26624 27136 span1695_1747 span1747_1800

theorem span1801_1803 : coveredStarts anchor 1024 922112 (witness.drop 922112) = true :=
  join 922112 512 512 range1801 range1802

theorem span1800_1803 : coveredStarts anchor 1536 921600 (witness.drop 921600) = true :=
  join 921600 512 1024 range1800 span1801_1803

theorem span1804_1806 : coveredStarts anchor 1024 923648 (witness.drop 923648) = true :=
  join 923648 512 512 range1804 range1805

theorem span1803_1806 : coveredStarts anchor 1536 923136 (witness.drop 923136) = true :=
  join 923136 512 1024 range1803 span1804_1806

theorem span1800_1806 : coveredStarts anchor 3072 921600 (witness.drop 921600) = true :=
  join 921600 1536 1536 span1800_1803 span1803_1806

theorem span1807_1809 : coveredStarts anchor 1024 925184 (witness.drop 925184) = true :=
  join 925184 512 512 range1807 range1808

theorem span1806_1809 : coveredStarts anchor 1536 924672 (witness.drop 924672) = true :=
  join 924672 512 1024 range1806 span1807_1809

theorem span1809_1811 : coveredStarts anchor 1024 926208 (witness.drop 926208) = true :=
  join 926208 512 512 range1809 range1810

theorem span1811_1813 : coveredStarts anchor 1024 927232 (witness.drop 927232) = true :=
  join 927232 512 512 range1811 range1812

theorem span1809_1813 : coveredStarts anchor 2048 926208 (witness.drop 926208) = true :=
  join 926208 1024 1024 span1809_1811 span1811_1813

theorem span1806_1813 : coveredStarts anchor 3584 924672 (witness.drop 924672) = true :=
  join 924672 1536 2048 span1806_1809 span1809_1813

theorem span1800_1813 : coveredStarts anchor 6656 921600 (witness.drop 921600) = true :=
  join 921600 3072 3584 span1800_1806 span1806_1813

theorem span1814_1816 : coveredStarts anchor 1024 928768 (witness.drop 928768) = true :=
  join 928768 512 512 range1814 range1815

theorem span1813_1816 : coveredStarts anchor 1536 928256 (witness.drop 928256) = true :=
  join 928256 512 1024 range1813 span1814_1816

theorem span1817_1819 : coveredStarts anchor 1024 930304 (witness.drop 930304) = true :=
  join 930304 512 512 range1817 range1818

theorem span1816_1819 : coveredStarts anchor 1536 929792 (witness.drop 929792) = true :=
  join 929792 512 1024 range1816 span1817_1819

theorem span1813_1819 : coveredStarts anchor 3072 928256 (witness.drop 928256) = true :=
  join 928256 1536 1536 span1813_1816 span1816_1819

theorem span1820_1822 : coveredStarts anchor 1024 931840 (witness.drop 931840) = true :=
  join 931840 512 512 range1820 range1821

theorem span1819_1822 : coveredStarts anchor 1536 931328 (witness.drop 931328) = true :=
  join 931328 512 1024 range1819 span1820_1822

theorem span1822_1824 : coveredStarts anchor 1024 932864 (witness.drop 932864) = true :=
  join 932864 512 512 range1822 range1823

theorem span1824_1826 : coveredStarts anchor 1024 933888 (witness.drop 933888) = true :=
  join 933888 512 512 range1824 range1825

theorem span1822_1826 : coveredStarts anchor 2048 932864 (witness.drop 932864) = true :=
  join 932864 1024 1024 span1822_1824 span1824_1826

theorem span1819_1826 : coveredStarts anchor 3584 931328 (witness.drop 931328) = true :=
  join 931328 1536 2048 span1819_1822 span1822_1826

theorem span1813_1826 : coveredStarts anchor 6656 928256 (witness.drop 928256) = true :=
  join 928256 3072 3584 span1813_1819 span1819_1826

theorem span1800_1826 : coveredStarts anchor 13312 921600 (witness.drop 921600) = true :=
  join 921600 6656 6656 span1800_1813 span1813_1826

theorem span1827_1829 : coveredStarts anchor 1024 935424 (witness.drop 935424) = true :=
  join 935424 512 512 range1827 range1828

theorem span1826_1829 : coveredStarts anchor 1536 934912 (witness.drop 934912) = true :=
  join 934912 512 1024 range1826 span1827_1829

theorem span1830_1832 : coveredStarts anchor 1024 936960 (witness.drop 936960) = true :=
  join 936960 512 512 range1830 range1831

theorem span1829_1832 : coveredStarts anchor 1536 936448 (witness.drop 936448) = true :=
  join 936448 512 1024 range1829 span1830_1832

theorem span1826_1832 : coveredStarts anchor 3072 934912 (witness.drop 934912) = true :=
  join 934912 1536 1536 span1826_1829 span1829_1832

theorem span1833_1835 : coveredStarts anchor 1024 938496 (witness.drop 938496) = true :=
  join 938496 512 512 range1833 range1834

theorem span1832_1835 : coveredStarts anchor 1536 937984 (witness.drop 937984) = true :=
  join 937984 512 1024 range1832 span1833_1835

theorem span1835_1837 : coveredStarts anchor 1024 939520 (witness.drop 939520) = true :=
  join 939520 512 512 range1835 range1836

theorem span1837_1839 : coveredStarts anchor 1024 940544 (witness.drop 940544) = true :=
  join 940544 512 512 range1837 range1838

theorem span1835_1839 : coveredStarts anchor 2048 939520 (witness.drop 939520) = true :=
  join 939520 1024 1024 span1835_1837 span1837_1839

theorem span1832_1839 : coveredStarts anchor 3584 937984 (witness.drop 937984) = true :=
  join 937984 1536 2048 span1832_1835 span1835_1839

theorem span1826_1839 : coveredStarts anchor 6656 934912 (witness.drop 934912) = true :=
  join 934912 3072 3584 span1826_1832 span1832_1839

theorem span1840_1842 : coveredStarts anchor 1024 942080 (witness.drop 942080) = true :=
  join 942080 512 512 range1840 range1841

theorem span1839_1842 : coveredStarts anchor 1536 941568 (witness.drop 941568) = true :=
  join 941568 512 1024 range1839 span1840_1842

theorem span1842_1844 : coveredStarts anchor 1024 943104 (witness.drop 943104) = true :=
  join 943104 512 512 range1842 range1843

theorem span1844_1846 : coveredStarts anchor 1024 944128 (witness.drop 944128) = true :=
  join 944128 512 512 range1844 range1845

theorem span1842_1846 : coveredStarts anchor 2048 943104 (witness.drop 943104) = true :=
  join 943104 1024 1024 span1842_1844 span1844_1846

theorem span1839_1846 : coveredStarts anchor 3584 941568 (witness.drop 941568) = true :=
  join 941568 1536 2048 span1839_1842 span1842_1846

theorem span1847_1849 : coveredStarts anchor 1024 945664 (witness.drop 945664) = true :=
  join 945664 512 512 range1847 range1848

theorem span1846_1849 : coveredStarts anchor 1536 945152 (witness.drop 945152) = true :=
  join 945152 512 1024 range1846 span1847_1849

theorem span1849_1851 : coveredStarts anchor 1024 946688 (witness.drop 946688) = true :=
  join 946688 512 512 range1849 range1850

theorem span1851_1853 : coveredStarts anchor 1024 947712 (witness.drop 947712) = true :=
  join 947712 512 512 range1851 range1852

theorem span1849_1853 : coveredStarts anchor 2048 946688 (witness.drop 946688) = true :=
  join 946688 1024 1024 span1849_1851 span1851_1853

theorem span1846_1853 : coveredStarts anchor 3584 945152 (witness.drop 945152) = true :=
  join 945152 1536 2048 span1846_1849 span1849_1853

theorem span1839_1853 : coveredStarts anchor 7168 941568 (witness.drop 941568) = true :=
  join 941568 3584 3584 span1839_1846 span1846_1853

theorem span1826_1853 : coveredStarts anchor 13824 934912 (witness.drop 934912) = true :=
  join 934912 6656 7168 span1826_1839 span1839_1853

theorem span1800_1853 : coveredStarts anchor 27136 921600 (witness.drop 921600) = true :=
  join 921600 13312 13824 span1800_1826 span1826_1853

theorem span1854_1856 : coveredStarts anchor 1024 949248 (witness.drop 949248) = true :=
  join 949248 512 512 range1854 range1855

theorem span1853_1856 : coveredStarts anchor 1536 948736 (witness.drop 948736) = true :=
  join 948736 512 1024 range1853 span1854_1856

theorem span1857_1859 : coveredStarts anchor 1024 950784 (witness.drop 950784) = true :=
  join 950784 512 512 range1857 range1858

theorem span1856_1859 : coveredStarts anchor 1536 950272 (witness.drop 950272) = true :=
  join 950272 512 1024 range1856 span1857_1859

theorem span1853_1859 : coveredStarts anchor 3072 948736 (witness.drop 948736) = true :=
  join 948736 1536 1536 span1853_1856 span1856_1859

theorem span1860_1862 : coveredStarts anchor 1024 952320 (witness.drop 952320) = true :=
  join 952320 512 512 range1860 range1861

theorem span1859_1862 : coveredStarts anchor 1536 951808 (witness.drop 951808) = true :=
  join 951808 512 1024 range1859 span1860_1862

theorem span1862_1864 : coveredStarts anchor 1024 953344 (witness.drop 953344) = true :=
  join 953344 512 512 range1862 range1863

theorem span1864_1866 : coveredStarts anchor 1024 954368 (witness.drop 954368) = true :=
  join 954368 512 512 range1864 range1865

theorem span1862_1866 : coveredStarts anchor 2048 953344 (witness.drop 953344) = true :=
  join 953344 1024 1024 span1862_1864 span1864_1866

theorem span1859_1866 : coveredStarts anchor 3584 951808 (witness.drop 951808) = true :=
  join 951808 1536 2048 span1859_1862 span1862_1866

theorem span1853_1866 : coveredStarts anchor 6656 948736 (witness.drop 948736) = true :=
  join 948736 3072 3584 span1853_1859 span1859_1866

theorem span1867_1869 : coveredStarts anchor 1024 955904 (witness.drop 955904) = true :=
  join 955904 512 512 range1867 range1868

theorem span1866_1869 : coveredStarts anchor 1536 955392 (witness.drop 955392) = true :=
  join 955392 512 1024 range1866 span1867_1869

theorem span1870_1872 : coveredStarts anchor 1024 957440 (witness.drop 957440) = true :=
  join 957440 512 512 range1870 range1871

theorem span1869_1872 : coveredStarts anchor 1536 956928 (witness.drop 956928) = true :=
  join 956928 512 1024 range1869 span1870_1872

theorem span1866_1872 : coveredStarts anchor 3072 955392 (witness.drop 955392) = true :=
  join 955392 1536 1536 span1866_1869 span1869_1872

theorem span1873_1875 : coveredStarts anchor 1024 958976 (witness.drop 958976) = true :=
  join 958976 512 512 range1873 range1874

theorem span1872_1875 : coveredStarts anchor 1536 958464 (witness.drop 958464) = true :=
  join 958464 512 1024 range1872 span1873_1875

theorem span1875_1877 : coveredStarts anchor 1024 960000 (witness.drop 960000) = true :=
  join 960000 512 512 range1875 range1876

theorem span1877_1879 : coveredStarts anchor 1024 961024 (witness.drop 961024) = true :=
  join 961024 512 512 range1877 range1878

theorem span1875_1879 : coveredStarts anchor 2048 960000 (witness.drop 960000) = true :=
  join 960000 1024 1024 span1875_1877 span1877_1879

theorem span1872_1879 : coveredStarts anchor 3584 958464 (witness.drop 958464) = true :=
  join 958464 1536 2048 span1872_1875 span1875_1879

theorem span1866_1879 : coveredStarts anchor 6656 955392 (witness.drop 955392) = true :=
  join 955392 3072 3584 span1866_1872 span1872_1879

theorem span1853_1879 : coveredStarts anchor 13312 948736 (witness.drop 948736) = true :=
  join 948736 6656 6656 span1853_1866 span1866_1879

theorem span1880_1882 : coveredStarts anchor 1024 962560 (witness.drop 962560) = true :=
  join 962560 512 512 range1880 range1881

theorem span1879_1882 : coveredStarts anchor 1536 962048 (witness.drop 962048) = true :=
  join 962048 512 1024 range1879 span1880_1882

theorem span1883_1885 : coveredStarts anchor 1024 964096 (witness.drop 964096) = true :=
  join 964096 512 512 range1883 range1884

theorem span1882_1885 : coveredStarts anchor 1536 963584 (witness.drop 963584) = true :=
  join 963584 512 1024 range1882 span1883_1885

theorem span1879_1885 : coveredStarts anchor 3072 962048 (witness.drop 962048) = true :=
  join 962048 1536 1536 span1879_1882 span1882_1885

theorem span1886_1888 : coveredStarts anchor 1024 965632 (witness.drop 965632) = true :=
  join 965632 512 512 range1886 range1887

theorem span1885_1888 : coveredStarts anchor 1536 965120 (witness.drop 965120) = true :=
  join 965120 512 1024 range1885 span1886_1888

theorem span1888_1890 : coveredStarts anchor 1024 966656 (witness.drop 966656) = true :=
  join 966656 512 512 range1888 range1889

theorem span1890_1892 : coveredStarts anchor 1024 967680 (witness.drop 967680) = true :=
  join 967680 512 512 range1890 range1891

theorem span1888_1892 : coveredStarts anchor 2048 966656 (witness.drop 966656) = true :=
  join 966656 1024 1024 span1888_1890 span1890_1892

theorem span1885_1892 : coveredStarts anchor 3584 965120 (witness.drop 965120) = true :=
  join 965120 1536 2048 span1885_1888 span1888_1892

theorem span1879_1892 : coveredStarts anchor 6656 962048 (witness.drop 962048) = true :=
  join 962048 3072 3584 span1879_1885 span1885_1892

theorem span1893_1895 : coveredStarts anchor 1024 969216 (witness.drop 969216) = true :=
  join 969216 512 512 range1893 range1894

theorem span1892_1895 : coveredStarts anchor 1536 968704 (witness.drop 968704) = true :=
  join 968704 512 1024 range1892 span1893_1895

theorem span1895_1897 : coveredStarts anchor 1024 970240 (witness.drop 970240) = true :=
  join 970240 512 512 range1895 range1896

theorem span1897_1899 : coveredStarts anchor 1024 971264 (witness.drop 971264) = true :=
  join 971264 512 512 range1897 range1898

theorem span1895_1899 : coveredStarts anchor 2048 970240 (witness.drop 970240) = true :=
  join 970240 1024 1024 span1895_1897 span1897_1899

theorem span1892_1899 : coveredStarts anchor 3584 968704 (witness.drop 968704) = true :=
  join 968704 1536 2048 span1892_1895 span1895_1899

theorem span1900_1902 : coveredStarts anchor 1024 972800 (witness.drop 972800) = true :=
  join 972800 512 512 range1900 range1901

theorem span1899_1902 : coveredStarts anchor 1536 972288 (witness.drop 972288) = true :=
  join 972288 512 1024 range1899 span1900_1902

theorem span1902_1904 : coveredStarts anchor 1024 973824 (witness.drop 973824) = true :=
  join 973824 512 512 range1902 range1903

theorem span1904_1906 : coveredStarts anchor 1024 974848 (witness.drop 974848) = true :=
  join 974848 512 512 range1904 range1905

theorem span1902_1906 : coveredStarts anchor 2048 973824 (witness.drop 973824) = true :=
  join 973824 1024 1024 span1902_1904 span1904_1906

theorem span1899_1906 : coveredStarts anchor 3584 972288 (witness.drop 972288) = true :=
  join 972288 1536 2048 span1899_1902 span1902_1906

theorem span1892_1906 : coveredStarts anchor 7168 968704 (witness.drop 968704) = true :=
  join 968704 3584 3584 span1892_1899 span1899_1906

theorem span1879_1906 : coveredStarts anchor 13824 962048 (witness.drop 962048) = true :=
  join 962048 6656 7168 span1879_1892 span1892_1906

theorem span1853_1906 : coveredStarts anchor 27136 948736 (witness.drop 948736) = true :=
  join 948736 13312 13824 span1853_1879 span1879_1906

theorem span1800_1906 : coveredStarts anchor 54272 921600 (witness.drop 921600) = true :=
  join 921600 27136 27136 span1800_1853 span1853_1906

theorem span1695_1906 : coveredStarts anchor 108032 867840 (witness.drop 867840) = true :=
  join 867840 53760 54272 span1695_1800 span1800_1906

theorem span1907_1909 : coveredStarts anchor 1024 976384 (witness.drop 976384) = true :=
  join 976384 512 512 range1907 range1908

theorem span1906_1909 : coveredStarts anchor 1536 975872 (witness.drop 975872) = true :=
  join 975872 512 1024 range1906 span1907_1909

theorem span1910_1912 : coveredStarts anchor 1024 977920 (witness.drop 977920) = true :=
  join 977920 512 512 range1910 range1911

theorem span1909_1912 : coveredStarts anchor 1536 977408 (witness.drop 977408) = true :=
  join 977408 512 1024 range1909 span1910_1912

theorem span1906_1912 : coveredStarts anchor 3072 975872 (witness.drop 975872) = true :=
  join 975872 1536 1536 span1906_1909 span1909_1912

theorem span1913_1915 : coveredStarts anchor 1024 979456 (witness.drop 979456) = true :=
  join 979456 512 512 range1913 range1914

theorem span1912_1915 : coveredStarts anchor 1536 978944 (witness.drop 978944) = true :=
  join 978944 512 1024 range1912 span1913_1915

theorem span1915_1917 : coveredStarts anchor 1024 980480 (witness.drop 980480) = true :=
  join 980480 512 512 range1915 range1916

theorem span1917_1919 : coveredStarts anchor 1024 981504 (witness.drop 981504) = true :=
  join 981504 512 512 range1917 range1918

theorem span1915_1919 : coveredStarts anchor 2048 980480 (witness.drop 980480) = true :=
  join 980480 1024 1024 span1915_1917 span1917_1919

theorem span1912_1919 : coveredStarts anchor 3584 978944 (witness.drop 978944) = true :=
  join 978944 1536 2048 span1912_1915 span1915_1919

theorem span1906_1919 : coveredStarts anchor 6656 975872 (witness.drop 975872) = true :=
  join 975872 3072 3584 span1906_1912 span1912_1919

theorem span1920_1922 : coveredStarts anchor 1024 983040 (witness.drop 983040) = true :=
  join 983040 512 512 range1920 range1921

theorem span1919_1922 : coveredStarts anchor 1536 982528 (witness.drop 982528) = true :=
  join 982528 512 1024 range1919 span1920_1922

theorem span1923_1925 : coveredStarts anchor 1024 984576 (witness.drop 984576) = true :=
  join 984576 512 512 range1923 range1924

theorem span1922_1925 : coveredStarts anchor 1536 984064 (witness.drop 984064) = true :=
  join 984064 512 1024 range1922 span1923_1925

theorem span1919_1925 : coveredStarts anchor 3072 982528 (witness.drop 982528) = true :=
  join 982528 1536 1536 span1919_1922 span1922_1925

theorem span1926_1928 : coveredStarts anchor 1024 986112 (witness.drop 986112) = true :=
  join 986112 512 512 range1926 range1927

theorem span1925_1928 : coveredStarts anchor 1536 985600 (witness.drop 985600) = true :=
  join 985600 512 1024 range1925 span1926_1928

theorem span1928_1930 : coveredStarts anchor 1024 987136 (witness.drop 987136) = true :=
  join 987136 512 512 range1928 range1929

theorem span1930_1932 : coveredStarts anchor 1024 988160 (witness.drop 988160) = true :=
  join 988160 512 512 range1930 range1931

theorem span1928_1932 : coveredStarts anchor 2048 987136 (witness.drop 987136) = true :=
  join 987136 1024 1024 span1928_1930 span1930_1932

theorem span1925_1932 : coveredStarts anchor 3584 985600 (witness.drop 985600) = true :=
  join 985600 1536 2048 span1925_1928 span1928_1932

theorem span1919_1932 : coveredStarts anchor 6656 982528 (witness.drop 982528) = true :=
  join 982528 3072 3584 span1919_1925 span1925_1932

theorem span1906_1932 : coveredStarts anchor 13312 975872 (witness.drop 975872) = true :=
  join 975872 6656 6656 span1906_1919 span1919_1932

theorem span1933_1935 : coveredStarts anchor 1024 989696 (witness.drop 989696) = true :=
  join 989696 512 512 range1933 range1934

theorem span1932_1935 : coveredStarts anchor 1536 989184 (witness.drop 989184) = true :=
  join 989184 512 1024 range1932 span1933_1935

theorem span1936_1938 : coveredStarts anchor 1024 991232 (witness.drop 991232) = true :=
  join 991232 512 512 range1936 range1937

theorem span1935_1938 : coveredStarts anchor 1536 990720 (witness.drop 990720) = true :=
  join 990720 512 1024 range1935 span1936_1938

theorem span1932_1938 : coveredStarts anchor 3072 989184 (witness.drop 989184) = true :=
  join 989184 1536 1536 span1932_1935 span1935_1938

theorem span1939_1941 : coveredStarts anchor 1024 992768 (witness.drop 992768) = true :=
  join 992768 512 512 range1939 range1940

theorem span1938_1941 : coveredStarts anchor 1536 992256 (witness.drop 992256) = true :=
  join 992256 512 1024 range1938 span1939_1941

theorem span1941_1943 : coveredStarts anchor 1024 993792 (witness.drop 993792) = true :=
  join 993792 512 512 range1941 range1942

theorem span1943_1945 : coveredStarts anchor 1024 994816 (witness.drop 994816) = true :=
  join 994816 512 512 range1943 range1944

theorem span1941_1945 : coveredStarts anchor 2048 993792 (witness.drop 993792) = true :=
  join 993792 1024 1024 span1941_1943 span1943_1945

theorem span1938_1945 : coveredStarts anchor 3584 992256 (witness.drop 992256) = true :=
  join 992256 1536 2048 span1938_1941 span1941_1945

theorem span1932_1945 : coveredStarts anchor 6656 989184 (witness.drop 989184) = true :=
  join 989184 3072 3584 span1932_1938 span1938_1945

theorem span1946_1948 : coveredStarts anchor 1024 996352 (witness.drop 996352) = true :=
  join 996352 512 512 range1946 range1947

theorem span1945_1948 : coveredStarts anchor 1536 995840 (witness.drop 995840) = true :=
  join 995840 512 1024 range1945 span1946_1948

theorem span1948_1950 : coveredStarts anchor 1024 997376 (witness.drop 997376) = true :=
  join 997376 512 512 range1948 range1949

theorem span1950_1952 : coveredStarts anchor 1024 998400 (witness.drop 998400) = true :=
  join 998400 512 512 range1950 range1951

theorem span1948_1952 : coveredStarts anchor 2048 997376 (witness.drop 997376) = true :=
  join 997376 1024 1024 span1948_1950 span1950_1952

theorem span1945_1952 : coveredStarts anchor 3584 995840 (witness.drop 995840) = true :=
  join 995840 1536 2048 span1945_1948 span1948_1952

theorem span1953_1955 : coveredStarts anchor 1024 999936 (witness.drop 999936) = true :=
  join 999936 512 512 range1953 range1954

theorem span1952_1955 : coveredStarts anchor 1536 999424 (witness.drop 999424) = true :=
  join 999424 512 1024 range1952 span1953_1955

theorem span1955_1957 : coveredStarts anchor 1024 1000960 (witness.drop 1000960) = true :=
  join 1000960 512 512 range1955 range1956

theorem span1957_1959 : coveredStarts anchor 1024 1001984 (witness.drop 1001984) = true :=
  join 1001984 512 512 range1957 range1958

theorem span1955_1959 : coveredStarts anchor 2048 1000960 (witness.drop 1000960) = true :=
  join 1000960 1024 1024 span1955_1957 span1957_1959

theorem span1952_1959 : coveredStarts anchor 3584 999424 (witness.drop 999424) = true :=
  join 999424 1536 2048 span1952_1955 span1955_1959

theorem span1945_1959 : coveredStarts anchor 7168 995840 (witness.drop 995840) = true :=
  join 995840 3584 3584 span1945_1952 span1952_1959

theorem span1932_1959 : coveredStarts anchor 13824 989184 (witness.drop 989184) = true :=
  join 989184 6656 7168 span1932_1945 span1945_1959

theorem span1906_1959 : coveredStarts anchor 27136 975872 (witness.drop 975872) = true :=
  join 975872 13312 13824 span1906_1932 span1932_1959

theorem span1960_1962 : coveredStarts anchor 1024 1003520 (witness.drop 1003520) = true :=
  join 1003520 512 512 range1960 range1961

theorem span1959_1962 : coveredStarts anchor 1536 1003008 (witness.drop 1003008) = true :=
  join 1003008 512 1024 range1959 span1960_1962

theorem span1963_1965 : coveredStarts anchor 1024 1005056 (witness.drop 1005056) = true :=
  join 1005056 512 512 range1963 range1964

theorem span1962_1965 : coveredStarts anchor 1536 1004544 (witness.drop 1004544) = true :=
  join 1004544 512 1024 range1962 span1963_1965

theorem span1959_1965 : coveredStarts anchor 3072 1003008 (witness.drop 1003008) = true :=
  join 1003008 1536 1536 span1959_1962 span1962_1965

theorem span1966_1968 : coveredStarts anchor 1024 1006592 (witness.drop 1006592) = true :=
  join 1006592 512 512 range1966 range1967

theorem span1965_1968 : coveredStarts anchor 1536 1006080 (witness.drop 1006080) = true :=
  join 1006080 512 1024 range1965 span1966_1968

theorem span1968_1970 : coveredStarts anchor 1024 1007616 (witness.drop 1007616) = true :=
  join 1007616 512 512 range1968 range1969

theorem span1970_1972 : coveredStarts anchor 1024 1008640 (witness.drop 1008640) = true :=
  join 1008640 512 512 range1970 range1971

theorem span1968_1972 : coveredStarts anchor 2048 1007616 (witness.drop 1007616) = true :=
  join 1007616 1024 1024 span1968_1970 span1970_1972

theorem span1965_1972 : coveredStarts anchor 3584 1006080 (witness.drop 1006080) = true :=
  join 1006080 1536 2048 span1965_1968 span1968_1972

theorem span1959_1972 : coveredStarts anchor 6656 1003008 (witness.drop 1003008) = true :=
  join 1003008 3072 3584 span1959_1965 span1965_1972

theorem span1973_1975 : coveredStarts anchor 1024 1010176 (witness.drop 1010176) = true :=
  join 1010176 512 512 range1973 range1974

theorem span1972_1975 : coveredStarts anchor 1536 1009664 (witness.drop 1009664) = true :=
  join 1009664 512 1024 range1972 span1973_1975

theorem span1976_1978 : coveredStarts anchor 1024 1011712 (witness.drop 1011712) = true :=
  join 1011712 512 512 range1976 range1977

theorem span1975_1978 : coveredStarts anchor 1536 1011200 (witness.drop 1011200) = true :=
  join 1011200 512 1024 range1975 span1976_1978

theorem span1972_1978 : coveredStarts anchor 3072 1009664 (witness.drop 1009664) = true :=
  join 1009664 1536 1536 span1972_1975 span1975_1978

theorem span1979_1981 : coveredStarts anchor 1024 1013248 (witness.drop 1013248) = true :=
  join 1013248 512 512 range1979 range1980

theorem span1978_1981 : coveredStarts anchor 1536 1012736 (witness.drop 1012736) = true :=
  join 1012736 512 1024 range1978 span1979_1981

theorem span1981_1983 : coveredStarts anchor 1024 1014272 (witness.drop 1014272) = true :=
  join 1014272 512 512 range1981 range1982

theorem span1983_1985 : coveredStarts anchor 1024 1015296 (witness.drop 1015296) = true :=
  join 1015296 512 512 range1983 range1984

theorem span1981_1985 : coveredStarts anchor 2048 1014272 (witness.drop 1014272) = true :=
  join 1014272 1024 1024 span1981_1983 span1983_1985

theorem span1978_1985 : coveredStarts anchor 3584 1012736 (witness.drop 1012736) = true :=
  join 1012736 1536 2048 span1978_1981 span1981_1985

theorem span1972_1985 : coveredStarts anchor 6656 1009664 (witness.drop 1009664) = true :=
  join 1009664 3072 3584 span1972_1978 span1978_1985

theorem span1959_1985 : coveredStarts anchor 13312 1003008 (witness.drop 1003008) = true :=
  join 1003008 6656 6656 span1959_1972 span1972_1985

theorem span1986_1988 : coveredStarts anchor 1024 1016832 (witness.drop 1016832) = true :=
  join 1016832 512 512 range1986 range1987

theorem span1985_1988 : coveredStarts anchor 1536 1016320 (witness.drop 1016320) = true :=
  join 1016320 512 1024 range1985 span1986_1988

theorem span1989_1991 : coveredStarts anchor 1024 1018368 (witness.drop 1018368) = true :=
  join 1018368 512 512 range1989 range1990

theorem span1988_1991 : coveredStarts anchor 1536 1017856 (witness.drop 1017856) = true :=
  join 1017856 512 1024 range1988 span1989_1991

theorem span1985_1991 : coveredStarts anchor 3072 1016320 (witness.drop 1016320) = true :=
  join 1016320 1536 1536 span1985_1988 span1988_1991

theorem span1992_1994 : coveredStarts anchor 1024 1019904 (witness.drop 1019904) = true :=
  join 1019904 512 512 range1992 range1993

theorem span1991_1994 : coveredStarts anchor 1536 1019392 (witness.drop 1019392) = true :=
  join 1019392 512 1024 range1991 span1992_1994

theorem span1994_1996 : coveredStarts anchor 1024 1020928 (witness.drop 1020928) = true :=
  join 1020928 512 512 range1994 range1995

theorem span1996_1998 : coveredStarts anchor 1024 1021952 (witness.drop 1021952) = true :=
  join 1021952 512 512 range1996 range1997

theorem span1994_1998 : coveredStarts anchor 2048 1020928 (witness.drop 1020928) = true :=
  join 1020928 1024 1024 span1994_1996 span1996_1998

theorem span1991_1998 : coveredStarts anchor 3584 1019392 (witness.drop 1019392) = true :=
  join 1019392 1536 2048 span1991_1994 span1994_1998

theorem span1985_1998 : coveredStarts anchor 6656 1016320 (witness.drop 1016320) = true :=
  join 1016320 3072 3584 span1985_1991 span1991_1998

theorem span1999_2001 : coveredStarts anchor 1024 1023488 (witness.drop 1023488) = true :=
  join 1023488 512 512 range1999 range2000

theorem span1998_2001 : coveredStarts anchor 1536 1022976 (witness.drop 1022976) = true :=
  join 1022976 512 1024 range1998 span1999_2001

theorem span2001_2003 : coveredStarts anchor 1024 1024512 (witness.drop 1024512) = true :=
  join 1024512 512 512 range2001 range2002

theorem span2003_2005 : coveredStarts anchor 1024 1025536 (witness.drop 1025536) = true :=
  join 1025536 512 512 range2003 range2004

theorem span2001_2005 : coveredStarts anchor 2048 1024512 (witness.drop 1024512) = true :=
  join 1024512 1024 1024 span2001_2003 span2003_2005

theorem span1998_2005 : coveredStarts anchor 3584 1022976 (witness.drop 1022976) = true :=
  join 1022976 1536 2048 span1998_2001 span2001_2005

theorem span2006_2008 : coveredStarts anchor 1024 1027072 (witness.drop 1027072) = true :=
  join 1027072 512 512 range2006 range2007

theorem span2005_2008 : coveredStarts anchor 1536 1026560 (witness.drop 1026560) = true :=
  join 1026560 512 1024 range2005 span2006_2008

theorem span2008_2010 : coveredStarts anchor 1024 1028096 (witness.drop 1028096) = true :=
  join 1028096 512 512 range2008 range2009

theorem span2010_2012 : coveredStarts anchor 1024 1029120 (witness.drop 1029120) = true :=
  join 1029120 512 512 range2010 range2011

theorem span2008_2012 : coveredStarts anchor 2048 1028096 (witness.drop 1028096) = true :=
  join 1028096 1024 1024 span2008_2010 span2010_2012

theorem span2005_2012 : coveredStarts anchor 3584 1026560 (witness.drop 1026560) = true :=
  join 1026560 1536 2048 span2005_2008 span2008_2012

theorem span1998_2012 : coveredStarts anchor 7168 1022976 (witness.drop 1022976) = true :=
  join 1022976 3584 3584 span1998_2005 span2005_2012

theorem span1985_2012 : coveredStarts anchor 13824 1016320 (witness.drop 1016320) = true :=
  join 1016320 6656 7168 span1985_1998 span1998_2012

theorem span1959_2012 : coveredStarts anchor 27136 1003008 (witness.drop 1003008) = true :=
  join 1003008 13312 13824 span1959_1985 span1985_2012

theorem span1906_2012 : coveredStarts anchor 54272 975872 (witness.drop 975872) = true :=
  join 975872 27136 27136 span1906_1959 span1959_2012

theorem span2013_2015 : coveredStarts anchor 1024 1030656 (witness.drop 1030656) = true :=
  join 1030656 512 512 range2013 range2014

theorem span2012_2015 : coveredStarts anchor 1536 1030144 (witness.drop 1030144) = true :=
  join 1030144 512 1024 range2012 span2013_2015

theorem span2016_2018 : coveredStarts anchor 1024 1032192 (witness.drop 1032192) = true :=
  join 1032192 512 512 range2016 range2017

theorem span2015_2018 : coveredStarts anchor 1536 1031680 (witness.drop 1031680) = true :=
  join 1031680 512 1024 range2015 span2016_2018

theorem span2012_2018 : coveredStarts anchor 3072 1030144 (witness.drop 1030144) = true :=
  join 1030144 1536 1536 span2012_2015 span2015_2018

theorem span2019_2021 : coveredStarts anchor 1024 1033728 (witness.drop 1033728) = true :=
  join 1033728 512 512 range2019 range2020

theorem span2018_2021 : coveredStarts anchor 1536 1033216 (witness.drop 1033216) = true :=
  join 1033216 512 1024 range2018 span2019_2021

theorem span2021_2023 : coveredStarts anchor 1024 1034752 (witness.drop 1034752) = true :=
  join 1034752 512 512 range2021 range2022

theorem span2023_2025 : coveredStarts anchor 1024 1035776 (witness.drop 1035776) = true :=
  join 1035776 512 512 range2023 range2024

theorem span2021_2025 : coveredStarts anchor 2048 1034752 (witness.drop 1034752) = true :=
  join 1034752 1024 1024 span2021_2023 span2023_2025

theorem span2018_2025 : coveredStarts anchor 3584 1033216 (witness.drop 1033216) = true :=
  join 1033216 1536 2048 span2018_2021 span2021_2025

theorem span2012_2025 : coveredStarts anchor 6656 1030144 (witness.drop 1030144) = true :=
  join 1030144 3072 3584 span2012_2018 span2018_2025

theorem span2026_2028 : coveredStarts anchor 1024 1037312 (witness.drop 1037312) = true :=
  join 1037312 512 512 range2026 range2027

theorem span2025_2028 : coveredStarts anchor 1536 1036800 (witness.drop 1036800) = true :=
  join 1036800 512 1024 range2025 span2026_2028

theorem span2029_2031 : coveredStarts anchor 1024 1038848 (witness.drop 1038848) = true :=
  join 1038848 512 512 range2029 range2030

theorem span2028_2031 : coveredStarts anchor 1536 1038336 (witness.drop 1038336) = true :=
  join 1038336 512 1024 range2028 span2029_2031

theorem span2025_2031 : coveredStarts anchor 3072 1036800 (witness.drop 1036800) = true :=
  join 1036800 1536 1536 span2025_2028 span2028_2031

theorem span2032_2034 : coveredStarts anchor 1024 1040384 (witness.drop 1040384) = true :=
  join 1040384 512 512 range2032 range2033

theorem span2031_2034 : coveredStarts anchor 1536 1039872 (witness.drop 1039872) = true :=
  join 1039872 512 1024 range2031 span2032_2034

theorem span2034_2036 : coveredStarts anchor 1024 1041408 (witness.drop 1041408) = true :=
  join 1041408 512 512 range2034 range2035

theorem span2036_2038 : coveredStarts anchor 1024 1042432 (witness.drop 1042432) = true :=
  join 1042432 512 512 range2036 range2037

theorem span2034_2038 : coveredStarts anchor 2048 1041408 (witness.drop 1041408) = true :=
  join 1041408 1024 1024 span2034_2036 span2036_2038

theorem span2031_2038 : coveredStarts anchor 3584 1039872 (witness.drop 1039872) = true :=
  join 1039872 1536 2048 span2031_2034 span2034_2038

theorem span2025_2038 : coveredStarts anchor 6656 1036800 (witness.drop 1036800) = true :=
  join 1036800 3072 3584 span2025_2031 span2031_2038

theorem span2012_2038 : coveredStarts anchor 13312 1030144 (witness.drop 1030144) = true :=
  join 1030144 6656 6656 span2012_2025 span2025_2038

theorem span2039_2041 : coveredStarts anchor 1024 1043968 (witness.drop 1043968) = true :=
  join 1043968 512 512 range2039 range2040

theorem span2038_2041 : coveredStarts anchor 1536 1043456 (witness.drop 1043456) = true :=
  join 1043456 512 1024 range2038 span2039_2041

theorem span2042_2044 : coveredStarts anchor 1024 1045504 (witness.drop 1045504) = true :=
  join 1045504 512 512 range2042 range2043

theorem span2041_2044 : coveredStarts anchor 1536 1044992 (witness.drop 1044992) = true :=
  join 1044992 512 1024 range2041 span2042_2044

theorem span2038_2044 : coveredStarts anchor 3072 1043456 (witness.drop 1043456) = true :=
  join 1043456 1536 1536 span2038_2041 span2041_2044

theorem span2045_2047 : coveredStarts anchor 1024 1047040 (witness.drop 1047040) = true :=
  join 1047040 512 512 range2045 range2046

theorem span2044_2047 : coveredStarts anchor 1536 1046528 (witness.drop 1046528) = true :=
  join 1046528 512 1024 range2044 span2045_2047

theorem span2047_2049 : coveredStarts anchor 1024 1048064 (witness.drop 1048064) = true :=
  join 1048064 512 512 range2047 range2048

theorem span2049_2051 : coveredStarts anchor 1024 1049088 (witness.drop 1049088) = true :=
  join 1049088 512 512 range2049 range2050

theorem span2047_2051 : coveredStarts anchor 2048 1048064 (witness.drop 1048064) = true :=
  join 1048064 1024 1024 span2047_2049 span2049_2051

theorem span2044_2051 : coveredStarts anchor 3584 1046528 (witness.drop 1046528) = true :=
  join 1046528 1536 2048 span2044_2047 span2047_2051

theorem span2038_2051 : coveredStarts anchor 6656 1043456 (witness.drop 1043456) = true :=
  join 1043456 3072 3584 span2038_2044 span2044_2051

theorem span2052_2054 : coveredStarts anchor 1024 1050624 (witness.drop 1050624) = true :=
  join 1050624 512 512 range2052 range2053

theorem span2051_2054 : coveredStarts anchor 1536 1050112 (witness.drop 1050112) = true :=
  join 1050112 512 1024 range2051 span2052_2054

theorem span2054_2056 : coveredStarts anchor 1024 1051648 (witness.drop 1051648) = true :=
  join 1051648 512 512 range2054 range2055

theorem span2056_2058 : coveredStarts anchor 1024 1052672 (witness.drop 1052672) = true :=
  join 1052672 512 512 range2056 range2057

end ZiminF37.Lower
