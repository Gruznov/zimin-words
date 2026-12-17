"""Audit proposed test vectors only. No imports from the Lean project."""
import json
from itertools import groupby
from pathlib import Path


def free(w):
    # Enumerate literal nonempty A, B and locate the next ABA after a nonempty C.
    n = len(w)
    for i in range(n):
        for a in range(1, n):
            for b in range(1, n):
                h = 2*a + b
                if i + 2*h + 1 > n:
                    break
                x = w[i:i+h]
                if x[:a] == x[-a:] and x in w[i+h+1:]:
                    return False
    return True


def intervals(w):
    # Independently classify each original position by piece number or deletion.
    bins, deleted = {}, []
    j = offset = 0
    for _, group in groupby(w):
        n = len(list(group))
        for t in range(n):
            pos = offset + t
            if n < 3 or t < 2:
                bins.setdefault(j, []).append(pos)
            elif t >= n-2:
                bins.setdefault(j+1, []).append(pos)
            else:
                deleted.append(pos)
        j += int(n >= 3)
        offset += n
    spans = [[v[0], v[-1]+1] for v in bins.values()]
    assert all(v == list(range(v[0], v[-1]+1)) for v in bins.values())
    return spans, deleted


def windows(w, pid, left, right):
    starts = [i for i in range(left, right) if i == left or w[i] != w[i-1]]
    letters = ''.join(w[i] for i in starts)
    ranks = [0]*len(starts)
    distinct = lambda s: len(set(s)) == len(s)
    for j in range(len(starts)):
        for p in range(2, j+1):
            if distinct(letters[j-p:j]) and letters[j-p] == letters[j]:
                assert ranks[j] == 0
                ranks[j] = p-1
    for j, r in enumerate(ranks):
        if not r:
            continue
        k = max(t for t in range(j+1) if distinct(letters[j-t:j]))
        lo = hi = j
        while lo and ranks[lo-1] == r:
            lo -= 1
        while hi+1 < len(ranks) and ranks[hi+1] == r:
            hi += 1
        s, e = starts[j-r]-1, starts[j]
        sizes = ''.join(str(starts[i+1]-starts[i]) for i in range(j-r, j))
        yield [pid, j, r, k, s, e, w[s:e+1], sizes, lo, hi]


def main():
    if not __debug__:
        raise RuntimeError("Run without -O")
    cases = [json.loads(line) for line in Path(__file__).with_name("cases.jsonl").read_text().splitlines()]
    words = {c['w'] for c in cases}
    assert len(words) == len(cases) and words == {w[::-1] for w in words}
    entries, repeats = set(), set()
    for c in cases:
        w = c['w']
        assert set(w) <= set('abcdefg') and c['free'] == free(w), w
        if not c['free']:
            assert set(c) == {'w', 'free'}
            continue
        spans, deleted = intervals(w)
        assert (spans, deleted) == (c['pieces'], c['del']), w
        assert len(spans) <= 8 and len(deleted) <= 14
        charges = [a for pid, (l, h) in enumerate(spans) for a in windows(w, pid, l, h)]
        assert charges == c['charges'], w
        for i, (pid, j, r, k, s, e, m, sizes, lo, hi) in enumerate(charges):
            if j == lo:
                entries.add((r, k))
            else:
                assert k == r+1
            for t, b in enumerate(charges[:i]):
                if b[6] == m:
                    assert (pid, r, lo, hi) == (b[0], b[2], b[8], b[9])
                    assert i-t == j-b[1] == r+1
                    assert s-b[4] in (len(m)-1, len(m))
                    repeats.add((r, len(m)-(s-b[4])))
    assert entries == {(r, k) for r in range(1, 7) for k in range(r+1, 8)}
    assert repeats == {(r, d) for r in range(1, 7) for d in (0, 1)}
    print(len(cases), "cases,", sum(c['free'] for c in cases), "free,",
          len(entries), "entry pairs,", len(repeats), "repeat pairs")


if __name__ == "__main__":
    main()
