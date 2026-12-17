import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer1920 : strictStarts anchor 512 983040 (chunk1920.word ++ chunk1921.word) = true := by
  decide +kernel

theorem range1920 : coveredStarts anchor 512 983040 (witness.drop 983040) = true :=
  ofBuffer 983040 chunk1920 chunk1921 at1920_1921 at1921_1922 size1920_1921 buffer1920

private theorem buffer1921 : strictStarts anchor 512 983552 (chunk1921.word ++ chunk1922.word) = true := by
  decide +kernel

theorem range1921 : coveredStarts anchor 512 983552 (witness.drop 983552) = true :=
  ofBuffer 983552 chunk1921 chunk1922 at1921_1922 at1922_1923 size1921_1922 buffer1921

private theorem buffer1922 : strictStarts anchor 512 984064 (chunk1922.word ++ chunk1923.word) = true := by
  decide +kernel

theorem range1922 : coveredStarts anchor 512 984064 (witness.drop 984064) = true :=
  ofBuffer 984064 chunk1922 chunk1923 at1922_1923 at1923_1924 size1922_1923 buffer1922

private theorem buffer1923 : strictStarts anchor 512 984576 (chunk1923.word ++ chunk1924.word) = true := by
  decide +kernel

theorem range1923 : coveredStarts anchor 512 984576 (witness.drop 984576) = true :=
  ofBuffer 984576 chunk1923 chunk1924 at1923_1924 at1924_1925 size1923_1924 buffer1923

private theorem buffer1924 : strictStarts anchor 512 985088 (chunk1924.word ++ chunk1925.word) = true := by
  decide +kernel

theorem range1924 : coveredStarts anchor 512 985088 (witness.drop 985088) = true :=
  ofBuffer 985088 chunk1924 chunk1925 at1924_1925 at1925_1926 size1924_1925 buffer1924

private theorem buffer1925 : strictStarts anchor 512 985600 (chunk1925.word ++ chunk1926.word) = true := by
  decide +kernel

theorem range1925 : coveredStarts anchor 512 985600 (witness.drop 985600) = true :=
  ofBuffer 985600 chunk1925 chunk1926 at1925_1926 at1926_1927 size1925_1926 buffer1925

private theorem buffer1926 : strictStarts anchor 512 986112 (chunk1926.word ++ chunk1927.word) = true := by
  decide +kernel

theorem range1926 : coveredStarts anchor 512 986112 (witness.drop 986112) = true :=
  ofBuffer 986112 chunk1926 chunk1927 at1926_1927 at1927_1928 size1926_1927 buffer1926

private theorem buffer1927 : strictStarts anchor 512 986624 (chunk1927.word ++ chunk1928.word) = true := by
  decide +kernel

theorem range1927 : coveredStarts anchor 512 986624 (witness.drop 986624) = true :=
  ofBuffer 986624 chunk1927 chunk1928 at1927_1928 at1928_1929 size1927_1928 buffer1927

private theorem buffer1928 : strictStarts anchor 512 987136 (chunk1928.word ++ chunk1929.word) = true := by
  decide +kernel

theorem range1928 : coveredStarts anchor 512 987136 (witness.drop 987136) = true :=
  ofBuffer 987136 chunk1928 chunk1929 at1928_1929 at1929_1930 size1928_1929 buffer1928

private theorem buffer1929 : strictStarts anchor 512 987648 (chunk1929.word ++ chunk1930.word) = true := by
  decide +kernel

theorem range1929 : coveredStarts anchor 512 987648 (witness.drop 987648) = true :=
  ofBuffer 987648 chunk1929 chunk1930 at1929_1930 at1930_1931 size1929_1930 buffer1929

private theorem buffer1930 : strictStarts anchor 512 988160 (chunk1930.word ++ chunk1931.word) = true := by
  decide +kernel

theorem range1930 : coveredStarts anchor 512 988160 (witness.drop 988160) = true :=
  ofBuffer 988160 chunk1930 chunk1931 at1930_1931 at1931_1932 size1930_1931 buffer1930

private theorem buffer1931 : strictStarts anchor 512 988672 (chunk1931.word ++ chunk1932.word) = true := by
  decide +kernel

theorem range1931 : coveredStarts anchor 512 988672 (witness.drop 988672) = true :=
  ofBuffer 988672 chunk1931 chunk1932 at1931_1932 at1932_1933 size1931_1932 buffer1931

private theorem buffer1932 : strictStarts anchor 512 989184 (chunk1932.word ++ chunk1933.word) = true := by
  decide +kernel

theorem range1932 : coveredStarts anchor 512 989184 (witness.drop 989184) = true :=
  ofBuffer 989184 chunk1932 chunk1933 at1932_1933 at1933_1934 size1932_1933 buffer1932

private theorem buffer1933 : strictStarts anchor 512 989696 (chunk1933.word ++ chunk1934.word) = true := by
  decide +kernel

theorem range1933 : coveredStarts anchor 512 989696 (witness.drop 989696) = true :=
  ofBuffer 989696 chunk1933 chunk1934 at1933_1934 at1934_1935 size1933_1934 buffer1933

private theorem buffer1934 : strictStarts anchor 512 990208 (chunk1934.word ++ chunk1935.word) = true := by
  decide +kernel

theorem range1934 : coveredStarts anchor 512 990208 (witness.drop 990208) = true :=
  ofBuffer 990208 chunk1934 chunk1935 at1934_1935 at1935_1936 size1934_1935 buffer1934

private theorem buffer1935 : strictStarts anchor 512 990720 (chunk1935.word ++ chunk1936.word) = true := by
  decide +kernel

theorem range1935 : coveredStarts anchor 512 990720 (witness.drop 990720) = true :=
  ofBuffer 990720 chunk1935 chunk1936 at1935_1936 at1936_1937 size1935_1936 buffer1935

end ZiminF37.Lower
