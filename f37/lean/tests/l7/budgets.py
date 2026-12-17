"""Reconstruct the L7 controls without invoking Lean or importing project code."""
from collections import Counter
from copy import deepcopy
from itertools import groupby, product
import json
from pathlib import Path
import sys


def require(ok, message):
    if not ok:
        raise ValueError(message)


def premium(x):
    # COMPATIBILITY.md gives a half-unit on every edge, plus a unit on one
    # marked edge at each odd vertex containing consecutive doubled widths.
    # Rotate the omitted coordinate through all six positions of the cycle.
    odd = (2 - x.count(2) % 2, *x)
    extra = 0
    if any(odd[i-1] == odd[i] == 2 for i in range(6)):
        for i in range(6):
            vertex = sum((d-1) << ((j+i) % 6) for j,d in enumerate(odd))
            if {7:2, 11:2, 14:3, 35:1, 41:1}.get(vertex, 0) == i:
                extra += 1
    return 3 + extra


def phase(x):
    _, b, c, d, _ = x
    return 3 * (b + 2*c + d)


def tables(stats):
    rows = []
    for n,x in enumerate(product((1,2), repeat=5)):
        g, u = premium(x), phase(x)
        rows.append([n, x, n, g, u, 2*u+g, 2*u+g, True])
    require(sum(r[3] for r in rows) == 120 and sum(r[5] for r in rows) == 1272, 'row sums')
    stars = []
    for n,x in enumerate(product((1,2), repeat=6)):
        projections = [premium((x+x)[i+1:i+6]) for i in range(6)]
        edges = [6*(x[i]+x[(i+1)%6]) for i in range(6)]
        require(sum(projections) >= max(edges), x)
        stats['adjacent_pairs'] += len(edges)
        stars.append([n, x, projections, edges, True])
    stats.update(rows=len(rows), vertices=len(stars))
    return rows, stars


def words():
    yield []
    yield [0,1,2]
    for mask, lengths in enumerate(product((1,2), repeat=6)):
        x = list(lengths)
        def framed(sizes, mode=mask%4):
            w = [i%6 for i,d in enumerate(sizes) for _ in range(d)]
            return [6]*(mode%2) + w + [6]*(mode//2)
        for mode in range(4):
            yield framed(x+x[:1], mode)
            yield framed(x*3, mode)
        for n in (2,6,7,11):
            yield framed((x*3)[:6+n])
        for n, positions in [(8,(7,)), (12,()), (14,(13,14)), (24,(17,18,23,24,29))]:
            sizes = [x[i%6] for i in range(6+n)]
            for j in positions:
                sizes[j] = 3-sizes[j]
            if n == 12:
                yield [1,0,1,0,0] + framed(sizes, 0) + [5,5,3,2,3]
            else:
                yield framed(sizes)
        if x[0] == 1:
            mid = [i for i in range(1,6) for _ in range(x[i])]
            yield [0] + mid + [0,6] + mid + [6]
            yield [0] + mid + [0,0,0,6,5,4,3,2,0]


def free(w):
    # A repeated factor ABA with a positive gap gives a Zimin-3 occurrence.
    s = bytes(w)
    for i in range(len(s)):
        for n in range(3, (len(s)-i-1)//2+1):
            u = s[i:i+n]
            if u in s[i+n+1:] and any(u[:a] == u[-a:] for a in range(1, (n+1)//2)):
                return False
    return True


def pieces(w):
    pos, current = 0, []
    for d, g in groupby(w):
        n = len(list(g))
        current.append((d, pos, min(n,2)))
        pos += n
        if n >= 3:
            yield current
            kept = min(2, n-2)
            current = [(d, pos-kept, kept)]
    if current:
        yield current


def scan(w):
    # Simulate the maximal distinct-letter suffix. Compute each payment by
    # change of potential so neither G nor the paired estimate enters the scan.
    def phi(tail):
        return 8 - sum(n for _,_,n in tail[3:])
    for pid, runs in enumerate(pieces(w)):
        tail, chain = [], []
        for j,run in enumerate(runs):
            d, end, size = run
            old = tail
            start = next((i for i,r in enumerate(old) if r[0] == d), -1)
            tail = old[start+1:] + [run]
            if start == -1 or len(tail) != 6:
                if chain:
                    yield pid, j-len(chain), chain
                    chain = []
                continue
            begin = old[start][1]+old[start][2]-1
            label = w[begin:end+1]
            x = [len(list(g)) for _,g in groupby(label[1:-1])]
            net = size + phi(tail) - phi(old)
            require(len(old) == 6 or (len(old) == 7 and not chain), label)
            require(net == x[2] + (x[1] if len(old) == 7 else 0), label)
            chain.append([begin,end,label,x,net,len(old)])
        if chain:
            yield pid, len(runs)-len(chain), chain


def chain_data(w, forward, reverse, stats, profiles, covered):
    pid, first, xs = forward
    ys = reverse[2]
    n = len(xs)
    require(n == len(ys), w)
    labels = [tuple(a[2]) for a in xs]
    mult = Counter(labels)
    distinct = len(mult)
    require(not (covered & mult.keys()), 'duplicate ownership')
    covered.update(labels)
    f,r = xs[0][5], ys[0][5]
    left, right = sum(a[4] for a in xs), sum(a[4] for a in ys)
    q = left + right
    b,c = xs[0][3][1:3]
    z,d = xs[-1][3][2:4]
    edge = 3*(b+c+z+d)
    items, used = [], {}
    for a,h in zip(xs,reversed(ys)):
        lo,hi,label,x,paid,_ = a
        require(label[::-1] == h[2] and lo+h[1] == hi+h[0] == len(w)-1, w)
        m = tuple(label)
        u,g = phase(x), premium(x)
        require(1 <= mult[m] <= 2 and u >= 12 and g >= 3, m)
        items.append([lo,hi,label,x,paid,mult[m],u,g,2*u+g])
        used[m] = u,g
    total = sum(2*u+g for u,g in used.values())
    spare = sum((2-mult[m])*u for m,(u,g) in used.items())
    premiums = sum(g for u,g in used.values())
    transformed = sum(item[6] for item in items) + edge
    require(6*q <= transformed <= total and total-transformed == spare+premiums-edge, w)
    require(edge <= 24 and (6*q == transformed) == (f == r == 7), w)
    if n == 1:
        require(edge == spare and n == distinct, w)
        stats['singletons'] += 1
    elif n == distinct:
        require(spare >= edge, w)
        stats['distinct_only'] += 1
    else:
        require(distinct >= 6 and all(labels.index(m)+6 == n-1-labels[::-1].index(m)
                                      for m in mult if mult[m] == 2), w)
        if n != 2*distinct:
            require(spare >= 12 and premiums >= 18, w)
            stats['partial'] += 1
            stats['fourteen'] += int(n == 14)
        elif distinct >= 8:
            require(premiums >= 24 and n == 24 and distinct == 12, w)
            stats['large_doubled'] += 1
        else:
            require(n == 12 and labels[:6] == labels[6:], w)
            x = tuple(xs[0][3]+[xs[1][3][-1]])
            require(all(tuple(a[3]) == (x+x)[i%6:i%6+5] for i,a in enumerate(xs)), w)
            require(edge == 6*(x[1]+x[2]) <= premiums, w)
            profiles.add((x,f,r))
            stats['stars'] += 1
    stats['chains'] += 1
    stats['charges'] += n
    stats['postcut'] += int(pid > 0)
    stats['tight'] += int(6*q == total)
    return [pid,first,first+n-1,f,r,left,right,q,edge,distinct,total,items]


def reference(w, stats, profiles):
    require(free(w), w)
    forward, reverse = list(scan(w)), list(scan(w[::-1]))
    require(len(forward) == len(reverse), w)
    covered = set()
    chains = [chain_data(w, a, b, stats, profiles, covered)
              for a,b in zip(forward,reversed(reverse))]
    stats['words'] += 1
    stats['multiple_chains'] += int(len(chains) > 1)
    return [w,True,sum(k[5] for k in chains),sum(k[6] for k in chains),chains]


def compare(ref, row):
    if json.dumps(ref) != json.dumps(row):
        raise ValueError(f'budget mismatch on {ref[0]}: {ref[1:]} versus {row[1:]}')


def mutations(ref, row, paths):
    for path in paths:
        changed = deepcopy(row)
        target = changed
        for j in path[:-1]:
            target = target[j]
        old = target[path[-1]]
        target[path[-1]] = not old if isinstance(old, bool) else old+1
        try:
            compare(ref, changed)
        except ValueError:
            continue
        raise ValueError(f'undetected mutation: {path}')
    return len(paths)


def main():
    stats, profiles = Counter(), set()
    rows, stars = tables(stats)
    samples = [reference(w, stats, profiles) for w in words()]
    require(profiles == set(product(product((1,2), repeat=6), (6,7), (6,7))), 'star coverage')
    stats['star_profiles'] = len(profiles)
    cases = {''.join(chr(97+d) for d in row[0]):row for row in samples}
    require(len(cases) == len(samples) == 1090, 'missing or duplicated cases')
    trap = cases['gabcdefabcdefabcdef'][4][0]
    require(trap[5] == 13 and trap[9] == 6 and trap[10] >= 6*trap[7], 'one-way counterexample')
    lines = Path(sys.argv[1]).read_text().splitlines()
    tags = ['L7_ROW']*len(rows) + ['L7_VERTEX']*len(stars) + ['L7_WORD']*len(samples)
    require(len(tags) == len(lines), 'missing or extra output')
    expected = rows + stars + samples
    actual = []
    for tag,line,ref in zip(tags,lines,expected):
        prefix = tag + ' '
        require(line.startswith(prefix), 'unexpected diagnostics')
        actual.append(json.loads(line[len(prefix):]))
        compare(ref,actual[-1])
    i = next(i for i,row in enumerate(expected) if i >= 96 and row[4] and row[4][0][0] > 0)
    paths = [(1,), (2,), (3,)] + [(4,0,j) for j in range(11)]
    paths += [(4,0,11,0,j) for j in (0,1,4,5,6,7,8)] + [(4,0,11,0,2,0),(4,0,11,0,3,0)]
    stats['rejected_output_mutations'] = (
        mutations(expected[i], actual[i], paths)
        + mutations(rows[3], actual[3], [(2,), (3,), (5,)])
        + mutations(stars[7], actual[39], [(2,0), (3,1), (4,)]))
    print(json.dumps(dict(stats, verdict='BUDGETS_MATCH'), sort_keys=True))


if __name__ == '__main__':
    main()
