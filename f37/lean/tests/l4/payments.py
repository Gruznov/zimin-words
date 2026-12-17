"""Cross-check PaymentVectors.lean using UPPER.md §§2–4 and a direct Z3 search."""
import argparse
import json
from collections import Counter, defaultdict
from itertools import product
from pathlib import Path


PREFIX = "L4_PAYMENT "


def free(word):
    # Literal ABA C ABA, with positive |A|, |B| and at least one letter for C.
    w = bytes(word)
    for i in range(len(w)):
        for length in range(3, (len(w) - i - 1) // 2 + 1):
            u = w[i:i + length]
            for a in range(1, (length - 1) // 2 + 1):
                if u[:a] == u[-a:] and u in w[i + length + 1:]:
                    return False
    return True


def phi(v):
    if not v:
        return 14
    if len(v) < 4:
        return 16 - 2 * len(v) - v[-1]
    return 8 - sum(v[3:])


def payment(v, r):
    # The 21 entry cases grouped by rank. No call to phi or to the Lean code.
    k = len(v)
    if r <= 3:
        # Last internal length plus the prefix bonus, saturated at k=4,
        # then augmented by all earlier lengths from position four.
        return v[-1] + 2 * (min(k, 4) - r - 1) + sum(v[3:-1])
    if r == 4:
        return sum(v[3:k-1])
    if r == 5:
        return sum(v[3:k-2])
    if r == 6:
        return v[3]
    raise ValueError(f"unsupported rank {r}")


def limits(x):
    r = len(x)
    a, b, c = (x + (0, 0))[:3]
    return [x[min(2, r-1)], (10+a, 6+a+b, 2+a+b+c, a+b+c, b+c, c)[r-1]]


def cases():
    for k in range(8):
        for reversed_tail in product((1, 2), repeat=k):
            v = reversed_tail[::-1]
            old = [i for i, n in enumerate(v) for _ in range(n)]
            for t in (1, 2):
                # Empty tail admits only the first step; a full one admits only returns.
                for r in range(int(k == 7), max(k, 1)):
                    w = old + [k - 1 - r if r else k] * t
                    if not free(w):
                        raise ValueError(f"non-free test word {w}")
                    kind = "return" if r else ("new" if k else "first")
                    after = (v[-r:] if r else v) + (t,)
                    price = payment(v, r) if r else 0
                    slack = 2 - v[-1] if not r and 1 <= k <= 3 else 0
                    # Each word has one piece, no deletions, and no earlier return.
                    loss = 14 + 14 * 7 + phi(after) + sum(2-n for n in v[:-1][:3]) + slack
                    if len(w) + loss != 126 + price or t - phi(v) + phi(after) != price - slack:
                        raise ValueError(f"inconsistent reference for {w}")
                    yield [w, True, kind, r, list(v), list(after), phi(v), phi(after),
                           price - slack, slack, [price] if r else [],
                           [price if i == r else 0 for i in range(1, 7)], price, loss,
                           [limits(v[-r:])] if r else []]


def compare(ref, obs):
    # JSON serialization also distinguishes booleans from integers.
    if json.dumps(ref) != json.dumps(obs):
        raise ValueError(f"word {ref[0]}: expected {ref}, received {obs}")


def mutations(expected, actual):
    index = {bytes(row[0]): i for i, row in enumerate(actual)}
    # Edit one observed column per control, preserving the reference.
    changes = [
        ("a", 6, 12),                      # wrong initial potential
        ("ab", 8, 0),                      # truncated subtraction
        ("ab", 9, 0),                      # missing extension loss
        ("abcdefgf", 10, [11]),            # maximum instead of actual rank-1 price
        ("abcdefge", 10, [8]),             # likewise for rank 2
        ("abcdefgd", 10, [5]),             # likewise for rank 3
        ("abcdefgc", 10, [2]),             # dropped first internal length
        ("abcdefgb", 10, [1]),             # missing rank-5 bonus
        ("abcdeefga", 10, [2]),            # rank 6: fourth instead of third length
        ("abcdefga", 13, 0),               # lost H
        ("abcdefga", 14, [[1, 2]]),        # spurious rank-6 bonus
    ]
    for word, column, replacement in changes:
        i = index[bytes(ord(c) - ord("a") for c in word)]
        row = actual[i].copy()
        row[column] = replacement
        try:
            compare(expected[i], row)
        except ValueError:
            continue
        raise ValueError(f"undetected mutation {word!r} in column {column}")
    return len(changes)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stdout", type=Path)
    lines = parser.parse_args().stdout.read_text(encoding="utf-8").splitlines()
    actual = [json.loads(s[len(PREFIX):]) for s in lines if s.startswith(PREFIX)]
    expected = list(cases())
    if len(actual) != len(expected):
        raise ValueError(f"expected {len(expected)} payments, received {len(actual)}")
    pairs = set()
    profiles = defaultdict(list)
    kinds = Counter()
    for ref, row in zip(expected, actual):
        compare(ref, row)
        kinds[row[2]] += 1
        r, v = row[3:5]
        if r:
            pairs.add((r, len(v)))
            x = tuple(v[-r:])
            price = row[10][0]
            profiles[x].append(price)
            at_max = len(v) == 7 and all(n == 2 for n in v[3:7-r])
            if (price == limits(x)[1]) != at_max:
                raise ValueError(f"incorrect full-price criterion for {row[0]}")
    if kinds != {"first": 2, "new": 252, "return": 2568} or len(pairs) != 21 or len(profiles) != 126:
        raise ValueError("incomplete coverage")
    for x, prices in profiles.items():
        if [min(prices), max(prices)] != limits(x):
            raise ValueError(f"incorrect extrema for {x}")
    print(json.dumps(dict(verdict="PAYMENTS_MATCH", words=len(actual), free=len(actual),
                          first=kinds["first"], new=kinds["new"], returns=kinds["return"],
                          entry_pairs=len(pairs), profiles=len(profiles),
                          rejected_output_mutations=mutations(expected, actual)), sort_keys=True))


if __name__ == "__main__":
    main()
