"""Independent exact arithmetic and word vectors for L4. No Lean inputs."""
from collections import Counter
from fractions import Fraction
import hashlib
from itertools import groupby, product
import json
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")

ABC = "abcdefgh"


def potential(v):
    # Evaluate by marginal gains, then compare with the direct formula.
    gain = sum(2 if j < 4 else 2 - Fraction((j-3)*(2-x), 3) if j < 6 else x
               for j, x in enumerate(v, 1))
    v4, v5 = (v + (2,)*5)[3:5]
    direct = 6*min(len(v), 4) + 3*sum(v[4:]) + v4 - v5
    assert 0 <= gain <= 2*len(v) and 3*gain == direct
    return direct


def prices(e):
    r = len(e)
    assert 1 <= r <= 7
    if r < 4:
        return 6, 3*(16-4*r+sum(e))
    if r == 4:
        return 6, 3*sum(e)+4-e[0]-e[-1]
    avgs = [sum(e[j-2:j+1]) for j in range(2, 5)]
    return avgs[-1], sum(avgs[r-5:])


def runs(w):
    return [(x, len(list(g))) for x, g in groupby(w)]


def cut(w):
    if not w:
        return [], 0
    pieces, start, pos, loss = [], 0, 0, 0
    for _, n in runs(w):
        if n >= 3:
            pieces.append(w[start:pos+2])
            start = pos+n-min(2, n-2)
            loss += max(0, n-4)
        pos += n
    pieces.append(w[start:])
    assert loss+sum(map(len, pieces)) == len(w)
    return pieces, loss


def free(w):
    # Literal ABACABA test with independent, nonempty A, B and C.
    n = len(w)
    for i in range(n):
        for a in range(1, (n-i-3)//4 + 1):
            for m in range(2*a+1, (n-i-1)//2 + 1):
                if w[i:i+a] == w[i+m-a:i+m] and w.find(w[i:i+m], i+m+1) >= 0:
                    return False
    return True


def suffix(rs):
    # Reconstruct the maximal distinct suffix directly at each step.
    letters = set()
    for x, _ in reversed(rs):
        if x in letters:
            break
        letters.add(x)
    return rs[len(rs)-len(letters):]


def encode(w):
    assert set(w) <= set(ABC)
    pieces, deleted = cut(w)
    records, rows, end, loss = [], [0]*7, 0, 0
    for pid, part in enumerate(pieces):
        rs = runs(part)
        assert all(1 <= t <= 2 for _, t in rs)
        previous, value = 0, 0
        for j, (x, t) in enumerate(rs):
            before, after = suffix(rs[:j]), suffix(rs[:j+1])
            v = tuple(y for _, y in before)
            u = tuple(y for _, y in after)
            net = 3*t+potential(v)-potential(u)
            value += net
            if x not in [c for c, _ in before]:
                assert u == v+(t,) and net <= 0
                loss -= net
                previous = 0
                continue
            index = [c for c, _ in before].index(x)
            e = v[index+1:]
            r = len(e)
            assert u == e+(t,)
            alpha, beta = prices(e)
            later = r == previous
            assert not later or index == 0
            limit = alpha if later else beta
            assert net <= limit and net <= beta
            previous = r
            rows[r-1] += net
            label = x+''.join(c*q for c, q in before[index+1:])+x
            records.append((pid, j, label, len(v), t, net, alpha, beta, limit))
        term = potential(tuple(y for _, y in suffix(rs)))
        assert value+term == 3*len(part)
        end += 48-term
    losses = [3*(16-deleted), 48*(9-len(pieces)), end, loss]
    assert 3*len(w)+sum(losses) == 480+sum(rows)
    if free(w):
        assert min(losses) >= 0 and 3*len(w) <= 480+sum(rows)
    parts = [w, ','.join(map(str, losses)), ','.join(map(str, rows)),
             '/'.join(','.join(map(str, a)) for a in records)]
    return '|'.join(parts), records


def main():
    counts = Counter()
    by_rank = Counter()
    shape = set()
    entry_max, later_max = {}, {}
    lines = []
    def add(w, group):
        line, rec = encode(w)
        lines.append(line)
        counts[group] += 1
        return rec

    for s in range(9):
        for v in product((1, 2), repeat=s):
            prefix = ''.join(x*k for x, k in zip(ABC, v))
            counts['states'] += 1
            for t in (1, 2):
                if s < 8:
                    assert not add(prefix+ABC[s]*t, 'fresh')
                for i in range(s-1):
                    r = s-i-1
                    shape.add((s, r))
                    by_rank[r] += 1
                    w = prefix+ABC[i]*t
                    a, = add(w, 'returns')
                    assert a[3:5] == (s, t) and a[-1] == a[-2]
                    expected = 3*t+potential(v)-potential(v[i+1:]+(t,))
                    assert expected == a[5]
                    e = v[i+1:]
                    entry_max[e] = max(expected, entry_max.get(e, expected))
                    if i == 0:
                        _, b = add(ABC[s-1]+w, 'later')
                        assert b[5] == expected and b[-1] == b[-3]
                        later_max[e] = max(expected, later_max.get(e, expected))
                        counts['later_beta_differs'] += b[-3] != b[-2]
    assert len(shape) == 28 and counts['states'] == 511
    assert (counts['fresh'], counts['returns'], counts['later']) == (510, 6152, 1016)

    # Compare row allowances with the maximum over every incoming context
    # and both possible closing widths for each fixed ordered interior.
    assert len(entry_max) == len(later_max) == 254
    gaps = {}
    for r in range(1, 8):
        c = Counter()
        for e in product((1, 2), repeat=r):
            alpha, beta = prices(e)
            assert beta == entry_max[e]
            gap = alpha-later_max[e]
            exact = (2-e[2]) if r == 3 else (4-e[2]-e[3]) if r == 4 else 0
            assert gap == exact
            c[str(gap)] += 1
        gaps[str(r)] = dict(c)

    for w in ('', 'aaaaaa', 'aaaaaaa', 'hhhaaaa', 'ahhhha', 'hhhhhhbbbbbbcc',
              'habcdefgab', 'hahbhah', 'hahah', 'hahhah', ''.join(x*6 for x in ABC),
              ''.join(x*2 for x in ABC*2+'a'), 'fabccdeeffabccdeeffaab', 'ababaab'):
        rec = add(w, 'boundaries')
        if w == 'ababaab':
            assert free(w) and [a[2] for a in rec] == ['aba', 'bab', 'aba', 'baab']
        if w == 'fabccdeeffabccdeeffaab':
            assert free(w) and rec[1][2] == rec[7][2] and rec[2][2] != rec[8][2]
    for q, nmax in ((2, 10), (3, 7)):
        for n in range(nmax+1):
            for xs in product(ABC[:q], repeat=n):
                add(''.join(xs), 'short')
    data = ('\n'.join(lines)+'\n').encode()
    words = ('\n'.join(x.split('|')[0] for x in lines)+'\n').encode()
    if len(sys.argv) > 1:
        target = Path(sys.argv[1])
        for name, blob in [('words', words), ('vectors', data)]:
            with (target/name).open('xb') as f:
                f.write(blob)
    print(json.dumps(dict(verdict='PASS', counts=counts, by_rank=by_rank, entry_tight=len(entry_max), later_gaps=gaps,
        shapes=len(shape), vectors=len(lines), bytes=len(data),
        sha256=hashlib.sha256(data).hexdigest(),
        input_sha256=hashlib.sha256(words).hexdigest()), sort_keys=True, indent=2))


if __name__ == '__main__':
    main()
