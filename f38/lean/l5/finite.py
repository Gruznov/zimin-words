"""L5 regression oracle. Reuse the pinned L4 scanner, group returns afresh."""
from collections import Counter
import hashlib
from itertools import product
import json
from math import perm
from pathlib import Path
import runpy
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")
l4 = runpy.run_path("l4/finite.py")
abc = "abcdefgh"
bounds = [4536, 44352, 342720, 2042880, 8709120, 34836480, 46448640]
minimum = [27, 18, 9, 2, 2, -1, -6]


def catalog():
    table = []
    for r in range(1, 8):
        prices = [l4["prices"](e) for e in product((1, 2), repeat=r)]
        gap = Counter(b-2*a for a, b in prices)
        names = perm(8, r+1)
        cost = names*sum(b if r < 6 else a+b for a, b in prices)
        assert cost == bounds[r-1] and min(gap) == minimum[r-1]
        assert all(0 <= a <= 6 and a <= b for a, b in prices)
        if r < 6:
            assert r*min(gap) > 6
        if r == 7:
            assert all(a == b for a, b in prices)
        table.append(dict(rank=r, labels=names*len(prices), thirds=cost, gaps=gap))
    assert 480+sum(bounds)-bounds[5] == 57592728
    assert 480+sum(bounds) == 3*30809736
    return table


def examples():
    # Sharp examples from the independent L4 gate (799f59e4).
    def block(j):
        return ''.join(abc[(k-j) % 8]*2 for k in range(8))
    base = block(0)+''.join(block(j)[:2]+block(j) for j in range(1, 9))
    yield 'sharp', base
    for r in range(1, 8):
        yield 'sharp', abc[r]*2+base
    for w in ('', 'aaaaaa', 'aaaaaaa', 'ababaab', 'fabccdeeffabccdeeffaab',
              'abcda', 'abcdaa', 'habcdefgah', 'abcabdebd', 'abacccabad'):
        yield 'boundary', w
    for r in range(1, 8):
        for widths in product((1, 2), repeat=r+1):
            cycle = ''.join(c*k for c, k in zip(abc, widths))
            yield 'one_extra', cycle*2+'a'
            yield 'all_twice', cycle*3
            # Change an interior width of the second window.
            yield 'changed', cycle+'a'*widths[0]+'b'*(3-widths[1])+cycle[sum(widths[:2]):]+cycle
    for q, nmax in ((2, 10), (3, 7)):
        for n in range(nmax+1):
            for xs in product(abc[:q], repeat=n):
                yield 'short', ''.join(xs)


def csv(xs):
    return ','.join(map(str, xs))


def trace(w, stats, repeats, sharp):
    _, events = l4["encode"](w)
    free = l4["free"](w)
    stats['free'] += int(free)
    groups = []
    for event in events:
        pid, j, label = event[:3]
        r = len(l4["runs"](label))-2
        if not groups or groups[-1][0] != (pid, r) or groups[-1][1][-1][1]+1 != j:
            groups.append(((pid, r), []))
        groups[-1][1].append(event)
    seen, lines, totals, rows = set(), [], [], [0]*7
    for (pid, r), group in groups:
        first, last = group[0][1], group[-1][1]
        keys = Counter(a[2] for a in group)
        twice = sum(n == 2 for n in keys.values())
        stats['chains'] += 1
        stats['visits'] += len(group)
        price = {}
        for _, j, label, _, _, pay, a, b, allowed in group:
            assert allowed == (b if j == first else a)
            assert price.setdefault(label, (a, b)) == (a, b)
            lines.append(csv([pid, j, r, first, last, label, pay, a, b, allowed, keys[label]]))
        paid, reserved = sum(x[5] for x in group), sum(x[8] for x in group)
        sa, sb = map(sum, zip(*price.values()))
        a0, b0 = price[group[0][2]]
        assert paid <= reserved == sum(n*price[m][0] for m, n in keys.items())+b0-a0
        if free:
            assert seen.isdisjoint(keys) and max(keys.values()) <= 2
            seen.update(keys)
            if twice:
                assert len(keys) >= r+1
                repeats[r] += 1
                stats['repeat_entry_single'] += int(keys[group[0][2]] == 1)
            if r <= 5:
                assert reserved+(r*minimum[r-1]-6 if twice else 0) <= sb
            else:
                assert reserved <= sa+sb
        rows[r-1] += paid
        totals.append(csv([len(group), len(keys), twice, paid, reserved, sb, sa]))
    loss = 480+sum(rows)-3*len(w)
    if sharp:
        assert free and loss == 0 and len(w) in (160, 162)
        assert rows == [6*int(len(w) == 162 and w[0] == c) for c in abc[1:]]
    return '|'.join([w, str(loss), csv(rows), '/'.join(lines), '/'.join(totals)])


def main():
    stats, kinds, repeats = Counter(), Counter(), Counter()
    words, lines = [], []
    for kind, w in examples():
        kinds[kind] += 1
        words.append(w)
        lines.append(trace(w, stats, repeats, kind == 'sharp'))
    assert stats['repeat_entry_single'] > 0 and set(repeats) == set(range(1, 8))
    assert kinds['all_twice'] == 508 and kinds['sharp'] == 8
    data = ('\n'.join(lines)+'\n').encode()
    source = ('\n'.join(words)+'\n').encode()
    if len(sys.argv) > 1:
        for name, blob in [('words', source), ('vectors', data)]:
            with (Path(sys.argv[1])/name).open('xb') as f:
                f.write(blob)
    print(json.dumps(dict(verdict='PASS', kinds=kinds, stats=stats, repeats=repeats,
        table=catalog(), distinct=len(set(words)), vectors=len(lines), bytes=len(data),
        sha256=hashlib.sha256(data).hexdigest(),
        input_sha256=hashlib.sha256(source).hexdigest()), sort_keys=True, indent=2))


if __name__ == '__main__':
    main()
