import ZiminF37.Lower.Trial0002
import ZiminF37.Lower.Trial1694
import ZiminF37.Lower.Trial3385

namespace ZiminF37.Lower

set_option maxRecDepth 8192

theorem span0002_0004 : coveredStarts anchor 1024 1024 (witness.drop 1024) = true :=
  join 1024 512 512 range0002 range0003

theorem span0004_0006 : coveredStarts anchor 1024 2048 (witness.drop 2048) = true :=
  join 2048 512 512 range0004 range0005

theorem span0002_0006 : coveredStarts anchor 2048 1024 (witness.drop 1024) = true :=
  join 1024 1024 1024 span0002_0004 span0004_0006

theorem span1694_1696 : coveredStarts anchor 1024 867328 (witness.drop 867328) = true :=
  join 867328 512 512 range1694 range1695

theorem span1696_1698 : coveredStarts anchor 1024 868352 (witness.drop 868352) = true :=
  join 868352 512 512 range1696 range1697

theorem span1694_1698 : coveredStarts anchor 2048 867328 (witness.drop 867328) = true :=
  join 867328 1024 1024 span1694_1696 span1696_1698

theorem span3385_3387 : coveredStarts anchor 1024 1733120 (witness.drop 1733120) = true :=
  join 1733120 512 512 range3385 range3386

theorem span3387_3389 : coveredStarts anchor 1024 1734144 (witness.drop 1734144) = true :=
  join 1734144 512 512 range3387 range3388

theorem span3385_3389 : coveredStarts anchor 2048 1733120 (witness.drop 1733120) = true :=
  join 1733120 1024 1024 span3385_3387 span3387_3389

end ZiminF37.Lower
