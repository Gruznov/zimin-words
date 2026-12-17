"""Exhaust UPPER.md §§1–2 on literal labels, independently of the Lean sources."""
import json
from functools import lru_cache
from itertools import groupby, permutations, product


# Count, sum of each individual width, sum of alpha, sum of beta, sum of alpha + beta.
EXPECTED = (
    (84, 126, 126, 966, 1092),
    (840, 1260, 1260, 7560, 8820),
    (6720, 10080, 10080, 43680, 53760),
    (40320, 60480, 60480, 181440, 241920),
    (161280, 241920, 241920, 483840, 725760),
    (322560, 483840, 483840, 483840, 967680),
)


def phi(tail):
    k = len(tail)
    if k <= 4:
        return 16 - 2*k - tail[-1]
    return 8 - sum(tail[3:])


@lru_cache(maxsize=None)
def prices(widths):
    """Run every possible old tail and new length for this internal length type."""
    r = len(widths)
    a, b, c = (widths + (0, 0))[:3]
    alpha = (a, b, c, c, c, c)[r-1]
    beta = (10+a, 6+a+b, 2+a+b+c, a+b+c, b+c, c)[r-1]
    for k in range(r+1, 8):
        charges = set()
        # The last run in prefix is the match. The new tail drops it too.
        for prefix in product((1, 2), repeat=k-r):
            old = prefix + widths
            for t in (1, 2):
                charge = t - phi(old) + phi(widths + (t,))
                charges.add(charge)
                if k == 7:
                    v4, v5, v6 = old[3:6]
                    full = (4+v4+v5+v6+a, 2+v4+v5+a+b, v4+a+b+c, a+b+c, b+c, c)
                    if charge != full[r-1]:
                        raise ValueError(f"full entry mismatch for {old}, rank {r}, t={t}")
        if k == r+1 and charges != {alpha}:
            raise ValueError(f"base mismatch for {widths}: {charges}")
        if min(charges) < alpha or max(charges) > beta or (max(charges) == beta) != (k == 7):
            raise ValueError(f"payment range mismatch for {widths}, k={k}: {charges}")
    return alpha, beta


def check_rank(rank, expected, seen):
    count = alpha = beta = ab = 0
    sums = [0] * rank
    for order in permutations(range(7), rank+1):
        outer = bytes([order[0]])
        for lengths in product((1, 2), repeat=rank):
            inside = b"".join(bytes([x])*n for x, n in zip(order[1:], lengths))
            word = outer + inside + outer
            if word in seen:
                raise ValueError(f"duplicate literal label {word!r}")
            seen.add(word)
            runs = [(x, len(list(g))) for x, g in groupby(word)]
            widths = tuple(n for _, n in runs[1:-1])
            if (runs[0] != runs[-1] or runs[0][1] != 1
                    or tuple(x for x, _ in runs[:-1]) != order or widths != lengths):
                raise ValueError(f"label failed to round-trip: {order}, {lengths}, {word!r}")
            for i, n in enumerate(widths):
                sums[i] += n
            base, maximum = prices(widths)
            count += 1
            alpha += base
            beta += maximum
            ab += base + maximum
    if (count, sums[0], alpha, beta, ab) != expected or sums != [expected[1]] * rank:
        raise ValueError(f"rank {rank} mismatch: {count}, {sums}, {alpha}, {beta}, {ab}")
    return dict(rank=rank, count=count, widths=sums, alpha=alpha, beta=beta, ab=ab)


def main():
    seen = set()
    rows = [check_rank(r, row, seen) for r, row in enumerate(EXPECTED, 1)]
    bound = 14 + 8*14 + sum(row["ab"] for row in rows)
    if len(seen) != 531804 or bound != 1999158:
        raise ValueError(f"totals mismatch: {len(seen)} labels, bound {bound}")
    print(json.dumps(dict(verdict="LABELS_MATCH", labels=len(seen), rows=rows,
                          ordinary_bound=bound), sort_keys=True))


if __name__ == "__main__":
    main()
