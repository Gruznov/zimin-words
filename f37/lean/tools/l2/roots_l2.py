from roots import CURRENT, DEFINITIONS, PLAN, DATA, fq
PUBLIC = fq('witness_free lower_bound lower_bound_morphic free_prefix')
EXTRA = fq('witness_all_starts coverage_length witness_exhausted witness_checked excludes_shorter_upper')
TRIAL = fq('Lower.span0002_0006 Lower.span1694_1698 Lower.span3385_3389')
ROOTS = CURRENT + PUBLIC + EXTRA
HELPERS = fq('Lower.countPair Lower.origin Lower.leftAt Lower.stepAt Lower.rightAt Lower.ofBuffer Lower.join')
