import ZiminF37.Lower.Places4

namespace ZiminF37.Lower

set_option maxRecDepth 8192

private theorem buffer2000 : strictStarts anchor 512 1024000 (chunk2000.word ++ chunk2001.word) = true := by
  decide +kernel

theorem range2000 : coveredStarts anchor 512 1024000 (witness.drop 1024000) = true :=
  ofBuffer 1024000 chunk2000 chunk2001 at2000_2001 at2001_2002 size2000_2001 buffer2000

private theorem buffer2001 : strictStarts anchor 512 1024512 (chunk2001.word ++ chunk2002.word) = true := by
  decide +kernel

theorem range2001 : coveredStarts anchor 512 1024512 (witness.drop 1024512) = true :=
  ofBuffer 1024512 chunk2001 chunk2002 at2001_2002 at2002_2003 size2001_2002 buffer2001

private theorem buffer2002 : strictStarts anchor 512 1025024 (chunk2002.word ++ chunk2003.word) = true := by
  decide +kernel

theorem range2002 : coveredStarts anchor 512 1025024 (witness.drop 1025024) = true :=
  ofBuffer 1025024 chunk2002 chunk2003 at2002_2003 at2003_2004 size2002_2003 buffer2002

private theorem buffer2003 : strictStarts anchor 512 1025536 (chunk2003.word ++ chunk2004.word) = true := by
  decide +kernel

theorem range2003 : coveredStarts anchor 512 1025536 (witness.drop 1025536) = true :=
  ofBuffer 1025536 chunk2003 chunk2004 at2003_2004 at2004_2005 size2003_2004 buffer2003

private theorem buffer2004 : strictStarts anchor 512 1026048 (chunk2004.word ++ chunk2005.word) = true := by
  decide +kernel

theorem range2004 : coveredStarts anchor 512 1026048 (witness.drop 1026048) = true :=
  ofBuffer 1026048 chunk2004 chunk2005 at2004_2005 at2005_2006 size2004_2005 buffer2004

private theorem buffer2005 : strictStarts anchor 512 1026560 (chunk2005.word ++ chunk2006.word) = true := by
  decide +kernel

theorem range2005 : coveredStarts anchor 512 1026560 (witness.drop 1026560) = true :=
  ofBuffer 1026560 chunk2005 chunk2006 at2005_2006 at2006_2007 size2005_2006 buffer2005

private theorem buffer2006 : strictStarts anchor 512 1027072 (chunk2006.word ++ chunk2007.word) = true := by
  decide +kernel

theorem range2006 : coveredStarts anchor 512 1027072 (witness.drop 1027072) = true :=
  ofBuffer 1027072 chunk2006 chunk2007 at2006_2007 at2007_2008 size2006_2007 buffer2006

private theorem buffer2007 : strictStarts anchor 512 1027584 (chunk2007.word ++ chunk2008.word) = true := by
  decide +kernel

theorem range2007 : coveredStarts anchor 512 1027584 (witness.drop 1027584) = true :=
  ofBuffer 1027584 chunk2007 chunk2008 at2007_2008 at2008_2009 size2007_2008 buffer2007

private theorem buffer2008 : strictStarts anchor 512 1028096 (chunk2008.word ++ chunk2009.word) = true := by
  decide +kernel

theorem range2008 : coveredStarts anchor 512 1028096 (witness.drop 1028096) = true :=
  ofBuffer 1028096 chunk2008 chunk2009 at2008_2009 at2009_2010 size2008_2009 buffer2008

private theorem buffer2009 : strictStarts anchor 512 1028608 (chunk2009.word ++ chunk2010.word) = true := by
  decide +kernel

theorem range2009 : coveredStarts anchor 512 1028608 (witness.drop 1028608) = true :=
  ofBuffer 1028608 chunk2009 chunk2010 at2009_2010 at2010_2011 size2009_2010 buffer2009

private theorem buffer2010 : strictStarts anchor 512 1029120 (chunk2010.word ++ chunk2011.word) = true := by
  decide +kernel

theorem range2010 : coveredStarts anchor 512 1029120 (witness.drop 1029120) = true :=
  ofBuffer 1029120 chunk2010 chunk2011 at2010_2011 at2011_2012 size2010_2011 buffer2010

private theorem buffer2011 : strictStarts anchor 512 1029632 (chunk2011.word ++ chunk2012.word) = true := by
  decide +kernel

theorem range2011 : coveredStarts anchor 512 1029632 (witness.drop 1029632) = true :=
  ofBuffer 1029632 chunk2011 chunk2012 at2011_2012 at2012_2013 size2011_2012 buffer2011

private theorem buffer2012 : strictStarts anchor 512 1030144 (chunk2012.word ++ chunk2013.word) = true := by
  decide +kernel

theorem range2012 : coveredStarts anchor 512 1030144 (witness.drop 1030144) = true :=
  ofBuffer 1030144 chunk2012 chunk2013 at2012_2013 at2013_2014 size2012_2013 buffer2012

private theorem buffer2013 : strictStarts anchor 512 1030656 (chunk2013.word ++ chunk2014.word) = true := by
  decide +kernel

theorem range2013 : coveredStarts anchor 512 1030656 (witness.drop 1030656) = true :=
  ofBuffer 1030656 chunk2013 chunk2014 at2013_2014 at2014_2015 size2013_2014 buffer2013

private theorem buffer2014 : strictStarts anchor 512 1031168 (chunk2014.word ++ chunk2015.word) = true := by
  decide +kernel

theorem range2014 : coveredStarts anchor 512 1031168 (witness.drop 1031168) = true :=
  ofBuffer 1031168 chunk2014 chunk2015 at2014_2015 at2015_2016 size2014_2015 buffer2014

private theorem buffer2015 : strictStarts anchor 512 1031680 (chunk2015.word ++ chunk2016.word) = true := by
  decide +kernel

theorem range2015 : coveredStarts anchor 512 1031680 (witness.drop 1031680) = true :=
  ofBuffer 1031680 chunk2015 chunk2016 at2015_2016 at2016_2017 size2015_2016 buffer2015

end ZiminF37.Lower
