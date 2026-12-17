"""Recompute the L6 controls from literal words without importing Lean or project code."""
from collections import Counter
from copy import deepcopy
from itertools import groupby, product
import json
from pathlib import Path
import sys


def require(ok, message):
    if not ok:
        raise ValueError(message)


def words():
    yield []
    yield [0, 1, 2]
    for mask, lengths in enumerate(product((1, 2), repeat=5)):
        x = list(reversed(lengths))
        for n in (1, 2, 7, 8, 12):
            sizes = ([1] + x) * 3
            if n == 8:
                sizes[7] = 3-x[0]
            w = [i % 6 for i in range(6+n) for _ in range(sizes[i])]
            for mode in (range(4) if n == 1 else [mask % 4]):
                yield [6]*(mode % 2) + w + [6]*(mode // 2)
            if n == 7:
                yield [1, 0, 1, 0, 0] + w
                yield w + [0, 0, 3, 2, 3]
        mid = [i for i, size in enumerate(x, 1) for _ in range(size)]
        cut = [0]*(3 + mask % 4)
        yield [0]*3 + mid + [0]
        yield [0] + mid + [0]*3
        yield [1, 0, 1] + cut + mid + [0]
        yield [0] + mid + cut + [3, 2, 3]
        yield [0] + mid + [0, 6] + mid + [6]
        yield [0] + mid + cut + [6, 5, 4, 3, 2, 0]
        yield [1, 0, 1, 0, 0, 0] + mid + [0, 1, 1, 1, 3, 2, 3]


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
        current.append([d, pos, min(n, 2)])
        pos += n
        if n >= 3:
            yield current
            kept = min(2, n-2)
            current = [[d, pos-kept, kept]]
    if current:
        yield current


def phi(tail):
    require(len(tail) in (6, 7), tail)
    return 8 - sum(n for _, _, n in tail[3:])


def scan(w):
    require(free(w), w)
    parts = list(pieces(w))
    chains = []
    for pid, runs in enumerate(parts):
        last = -1
        for i in range(6, len(runs)):
            d, end, size = runs[i]
            window = runs[i-6:i]
            if d != window[0][0] or len({letter for letter, _, _ in window}) != 6:
                continue
            # Reconstruct the real old tail in this reading, including any seventh run.
            old = runs[i-7:i] if i > 6 and runs[i-7][0] not in {r[0] for r in window} else window
            begin = window[1][1]-1
            label = w[begin:end+1]
            x = [len(list(g)) for _, g in groupby(label[1:-1])]
            net = size + phi(runs[i-5:i+1]) - phi(old)
            if i != last+1:
                chains.append([])
            require(len(old) == 6 or not chains[-1], label)
            require(net == x[2] + (x[1] if len(old) == 7 else 0), label)
            chains[-1].append([None, i, begin, end, old, label, x, net])
            last = i
        # The piece identifier belongs to the physical chain, including after a cut.
        for chain in reversed(chains):
            if chain[0][0] is not None:
                break
            for row in chain:
                row[0] = [pid, 5, chain[0][1], chain[-1][1]]
    charges = [a for chain in chains for a in chain]
    return [True, parts, sum(a[7] for a in charges), charges], chains


def pair(w, parts, xs, ys, stats, profiles):
    k, h = xs[0][0], ys[0][0]
    pid, _, first, last = k
    n = len(parts[pid])
    require(h == [len(parts)-1-pid, 5, n+5-last, n+5-first], (k, h))
    require(len(xs) == len(ys) == last-first+1, k)
    links = []
    for a, b in zip(xs, reversed(ys)):
        require(a[1] + b[1] == n+5, (a, b))
        require(a[2] + b[3] == a[3] + b[2] == len(w)-1, (a, b))
        require(a[5][::-1] == b[5] and a[6][::-1] == b[6], (a, b))
        links.append([a[1], h[0], b[1], b[2], b[3], b[5]])
    f, r = len(xs[0][4]), len(ys[0][4])
    b1, c1 = xs[0][6][1:3]
    cn, dn = xs[-1][6][2:4]
    u, v = b1*(f == 7), dn*(r == 7)
    left, right = sum(a[7] for a in xs), sum(a[7] for a in ys)
    q = left + right
    base = 2*sum(a[6][2] for a in xs)
    phases = [3*(b+2*c+d) for _, b, c, d, _ in (a[6] for a in xs)]
    edge = 3*(b1+c1+cn+dn)
    require(q == base+u+v and left == base//2+u and right == base//2+v, k)
    require(6*q <= 6*(base+b1+dn) == sum(phases)+edge and edge <= 24, k)
    if len(xs) == 1:
        require(phases[0] == edge, k)
        profiles.add((tuple(xs[0][6]), f, r))
        stats['singletons'] += 1
    keys = [tuple(a[5]) for a in xs]
    doubled = {m for m, number in Counter(keys).items() if number == 2}
    stats['doubled'] += len(doubled)
    stats['later_only'] += int(bool(doubled) and keys[0] not in doubled)
    stats['repeated_after_cut'] += int(bool(doubled) and pid > 0)
    stats['chains'] += 1
    stats['postcut'] += int(pid > 0)
    stats['charges'] += len(xs)
    stats['tight'] += int(6*q == sum(phases)+edge)
    return [k, h, True, len(xs), links, u, v, left, right, q, base, phases, edge, 6*q]


def reference(w, stats, profiles):
    forward, xs = scan(w)
    backward, ys = scan(w[::-1])
    require(len(xs) == len(ys), w)
    pairs = [pair(w, forward[1], x, y, stats, profiles) for x, y in zip(xs, reversed(ys))]
    require(sum(p[9] for p in pairs) == forward[2] + backward[2], w)
    stats['words'] += 1
    stats['multiple_chains'] += int(len(pairs) > 1)
    stats['double_cut'] += int(len(forward[1]) == 3)
    stats['triple'] += int(any(len(list(g)) == 3 for _, g in groupby(w)))
    return [w, forward, backward, pairs]


def compare(ref, row):
    # Compare JSON types too (in Python, True == 1).
    if json.dumps(ref) != json.dumps(row):
        raise ValueError(f'pair mismatch on {ref[0]}: {ref[1:]} versus {row[1:]}')


def mutations(ref, row):
    paths = [(1,0), (1,1,1,0,2), (1,2), (2,2), (1,3,0,2), (2,3,0,4,0,2),
             (1,3,0,5,0), (1,3,0,6,2), (2,3,0,7), (3,0,0,0), (3,0,1,2),
             (3,0,2), (3,0,3), (3,0,4,0,2), (3,0,4,0,5,0), (3,0,11,0)]
    paths += [(3,0,j) for j in (5, 6, 7, 8, 9, 10, 12, 13)]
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
    lines = Path(sys.argv[1]).read_text().splitlines()
    prefix = 'L6_PAIR '
    require(all(line.startswith(prefix) for line in lines), 'unexpected diagnostics')
    actual = [json.loads(line[len(prefix):]) for line in lines]
    stats, profiles = Counter(), set()
    expected = [reference(w, stats, profiles) for w in words()]
    cases = {''.join(chr(97+d) for d in v[0]) for v in expected}
    require(len(cases) == len(expected) == len(actual) == 546, 'missing or duplicated cases')
    require({'aaabcdefa', 'gabcdefa', 'gabcdefag'} <= cases, 'missing boundary cases')
    for ref, row in zip(expected, actual):
        compare(ref, row)
    require(profiles == set(product(product((1, 2), repeat=5), (6, 7), (6, 7))), profiles)
    stats['singleton_profiles'] = len(profiles)
    require(all(stats[k] for k in ('later_only', 'repeated_after_cut', 'double_cut', 'tight')),
            'missing cut, repeat or tight cases')
    index = next(i for i, v in enumerate(expected) if v[3] and v[3][0][0][0] and v[3][0][3] > 6)
    stats['rejected_output_mutations'] = mutations(expected[index], actual[index])
    print(json.dumps(dict(stats, verdict='PAIRS_MATCH'), sort_keys=True))


if __name__ == '__main__':
    main()
