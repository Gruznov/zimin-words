"""Finite L3 regressions only. Uses neither Lean outputs nor the lower witness."""
from collections import Counter, defaultdict
from itertools import groupby, product
import json
from pathlib import Path

if not __debug__:
    raise RuntimeError("Enable assertions")

ABC = "abcdefgh"
vectors = []


def free(w):
    # Enumerate A and B literally. Any later copy of ABA after at least
    # one intervening letter gives a possible nonempty C.
    n = len(w)
    for i in range(n):
        for a in range(1, (n - i - 3) // 4 + 1):
            for m in range(2 * a + 1, (n - i - 1) // 2 + 1):
                if w[i:i+a] == w[i+m-a:i+m] and w.find(w[i:i+m], i+m+1) >= 0:
                    return False
    return True


def minima(w):
    # All inclusion-minimal equal endpoints at distance >= 2. Intervals
    # with a longer A contain one of these by using A's first letter.
    candidates = [(i, j) for j in range(len(w)) for i in range(j-1) if w[i] == w[j]]
    return [(w[i:j+1], i) for i, j in candidates
            if not any(i <= a and b <= j and b-a < j-i for a, b in candidates)]


def runs(w, lo, hi):
    for x, g in groupby(w[lo:hi]):
        n = len(list(g))
        yield x, lo, n
        lo += n
    assert lo == hi


def check(w, counts, expected=None):
    counts['words'] += 1
    minimal = minima(w)
    starts = defaultdict(list)
    for m, i in minimal:
        starts[m].append(i)
    valid = free(w)
    assert valid == all(S[-1] - S[0] <= len(m) for m, S in starts.items()), w
    if expected is not None:
        assert valid == expected, w
    if not valid:
        return
    counts['free'] += 1

    long = [(x, i, n) for x, i, n in runs(w, 0, len(w)) if n >= 3]
    assert all(n <= 6 for _, _, n in long)
    assert len({x for x, _, _ in long}) == len(long) <= 8
    spans, erased, left = [], [], 0
    for _, i, n in long:
        spans.append((left, i+2))
        left = i+n-min(2, n-2)
        erased.extend(range(i+2, left))
    if w:
        spans.append((left, len(w)))
    assert len(spans) == len(long) + bool(w) <= 9 and len(erased) <= 16
    assert sorted(erased + [u for a, b in spans for u in range(a, b)]) == list(range(len(w)))
    counts['max_cuts'] = max(counts['max_cuts'], len(long))
    counts['max_erasures'] = max(counts['max_erasures'], len(erased))
    emitted, traces = [], defaultdict(list)
    charges = []
    for pid, (a, b) in enumerate(spans):
        assert a < b
        R = list(runs(w, a, b))
        names = [x for x, _, _ in R]
        assert all(n in (1, 2) for _, _, n in R)
        tail, previous, first = [], 0, None
        for j, (x, right, _) in enumerate(R):
            # Compare a moving state to a fresh search over every possible run window.
            assert len(tail) <= 8 and tail == names[j-len(tail):j]
            assert len(tail) == len(set(tail))
            assert j == len(tail) or names[j-len(tail)-1] in tail
            matches = [i for i in range(j) if names[i] == x and len(set(names[i:j])) == j-i]
            if x not in tail:
                assert not matches
                previous = 0
                tail.append(x)
                continue
            before = len(tail)
            k = tail.index(x)
            i = j - len(tail) + k
            assert matches == [i]
            r = j - i - 1
            assert 1 <= r <= 7
            if previous != r:
                first = j
            else:
                assert k == 0
            previous = r
            tail = tail[k+1:] + [x]
            start = R[i][1] + R[i][2] - 1
            m = x + ''.join(y * h for y, _, h in R[i+1:j]) + x
            assert a <= start < right < b and m == w[start:right+1]
            sizes = tuple(n for _, _, n in R[i+1:j])
            traces[m].append((len(emitted), pid, first, j, sizes))
            emitted.append((m, start))
            charges.append((pid, j, start, right, before, r, first, ''.join(map(str, sizes)), m))
    ends = {(pid, first):j for pid, j, _, _, _, _, first, _, _ in charges}
    rows = [','.join(map(str, (pid,j,start,right,before,r,first,ends[pid,first],widths,m)))
            for pid,j,start,right,before,r,first,widths,m in charges]
    intervals = ','.join(f'{a}-{b-a}' for a,b in spans)
    vectors.append('|'.join((w, intervals, ','.join(map(str, erased)), '/'.join(rows))))
    assert emitted == [(m, i) for m, i in minimal if m != m[0]*3]
    counts['returns'] += len(emitted)
    for m, entries in traces.items():
        assert starts[m] == [i for i in range(len(w)) if w.startswith(m, i)]
        assert len(entries) == len(starts[m]) <= 2
        if len(entries) == 1:
            continue
        (u, pid, first, j, sizes), (v, qid, other, k, end_sizes) = entries
        p = len(sizes) + 1
        assert pid == qid and first == other and sizes == end_sizes
        assert v-u == k-j == p
        gap = starts[m][1] - starts[m][0]
        assert gap in (len(m)-1, len(m))
        counts['touch' if gap == len(m) else 'overlap'] += 1
        counts['rank_' + str(p-1)] += 1
        phases = emitted[u:v]
        assert len({label[0] for label, _ in phases}) == p
        cycle = sizes + (gap - sum(sizes),)
        assert all(h in (1, 2) for h in cycle)
        for t, (label, _) in enumerate(phases):
            actual = tuple(len(list(g)) for _, g in groupby(label[1:-1]))
            assert actual == tuple(cycle[(t+i) % p] for i in range(p-1))
            if actual != tuple(cycle[(t-i) % p] for i in range(p-1)):
                counts['direction_sensitive'] += 1


def main():
    report = {}
    for q, limit in ((2, 11), (3, 8)):
        c = Counter()
        for n in range(limit+1):
            for xs in product(ABC[:q], repeat=n):
                check(''.join(xs), c)
        assert c['words'] == (q**(limit+1)-1)//(q-1)
        report[f'q{q}_through_{limit}'] = dict(c)
    c = Counter()
    for w in ('', 'h'*6, 'hahah', 'hahhah', 'hhhaaah', ''.join(x*3 for x in ABC),
              ''.join(x*6 for x in ABC), 'abbba', 'ahhhha', 'abaccccccde'):
        check(w, c, True)
    for w in ('h'*7, 'hahbhah', 'hhhahhh'):
        check(w, c, False)
    assert (c['max_cuts'], c['max_erasures']) == (8, 16)
    report['boundaries'] = dict(c)
    c = Counter()
    # Every singleton/double pattern of every period, including eight doubled letters.
    for p in range(2, 9):
        for sizes in product((1, 2), repeat=p):
            word = ''.join(x*h for x, h in zip(ABC, sizes))
            check(word*2 + word[:sizes[0]], c, True)
        assert c['rank_' + str(p-1)] == 2**p
    assert c['direction_sensitive'] > 0 and c['touch'] == c['overlap'] == 254
    report['cyclic'] = dict(c)
    with Path('tmp/vectors').open('x') as out, Path('tmp/words').open('x') as words:
        for record in vectors:
            print(record, file=out)
            print(record.split('|',1)[0], file=words)
    print(json.dumps(dict(verdict='PASS', tests=report, vectors=len(vectors)), sort_keys=True))


if __name__ == '__main__':
    main()
