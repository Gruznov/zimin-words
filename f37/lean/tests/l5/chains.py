"""Recompute the L5 controls from the literal words, without importing Lean or project code."""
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
    for r in range(1, 5):
        p = r + 1
        for k in range(p, 8):
            for mask, lengths in enumerate(product((1, 2), repeat=r)):
                x = list(reversed(lengths))
                for mode in range(5):
                    m = 1 + (r + k + mask) % 2
                    cycle = [m] + x
                    # A second lap with an altered first inner run destroys the first
                    # match, but can leave the next one intact five steps later at r=4.
                    sizes = cycle * 3
                    if mode in (2, 3):
                        sizes[p+1] = 3-x[0]
                    n = [p+1, 2*p+1, 2*p+2, 2*p+1, 3*p][mode]
                    if mode in (1, 2, 3):
                        sizes[n-1] = 1
                    runs = [(d, 1 + (mask + mode) % 2) for d in range(p, k)]
                    runs += [(i % p, sizes[i]) for i in range(n)]
                    w = [d for d, length in runs for _ in range(length)]
                    yield w
                    d, width = runs[0]
                    a, b = (d+1) % 7, (d+2) % 7
                    yield [a, b, a] + [d] * (4 if width == 2 and mask % 3 == 0 else 2) + w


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
    pos = 0
    current = []
    for d, g in groupby(w):
        n = len(list(g))
        current.append((d, pos, min(n, 2)))
        pos += n
        if n >= 3:
            yield current
            kept = min(2, n-2)
            current = [(d, pos-kept, kept)]
    yield current


def phi(tail):
    if not tail:
        return 14
    if len(tail) <= 4:
        return 16 - 2*len(tail) - tail[-1][2]
    return 8 - sum(n for _, _, n in tail[3:])


def label_info(label):
    x = [len(list(g)) for _, g in groupby(label[1:-1])]
    r = len(x)
    a, b, c = (x + [0, 0])[:3]
    return x, x[min(r-1, 2)], (10+a, 6+a+b, 2+a+b+c, a+b+c)[r-1]


def account(chain, stats):
    keys = [tuple(row[6]) for row in chain]
    count = Counter(keys)
    rank = chain[0][4]
    first = keys[0]
    info = {m: label_info(m) for m in count}
    twice = {m for m in count if count[m] == 2}
    for i, (row, key) in enumerate(zip(chain, keys)):
        widths, a, b = info[key]
        require(len(widths) == rank and a <= row[7] <= b, row)
        require(not i or a == row[7], row)
        require(count[key] in (1, 2), key)
        if i and key in keys[:i]:
            require(i - keys.index(key) == rank+1, row)
        row.extend([a, b, count[key], key in count, key in twice])
    budget = sum(b for _, _, b in info.values())
    paid = sum(row[7] for row in chain)
    off = info[first][2] - chain[0][7]
    other = sum(b-a for m, (_, a, b) in info.items() if m != first)
    extra = sum(info[m][1] for m in twice)
    gap = budget - paid
    require(gap == off + other - extra and gap >= 0, chain)
    if twice:
        require(len(count) >= rank+1, chain)
    if rank <= 3:
        delta = (10, 7, 4)[rank-1]
        require(gap >= delta*(len(count)-1) - 2*len(twice), chain)
    else:
        require(all(b >= 2*a for _, a, b in info.values()), chain)
        if first in twice:
            # The actual second and third labels preserve the overlapping runs.
            m, n = keys[1:3]
            x, y, z = (info[q][0] for q in (first, m, n))
            require(len({first, m, n}) == 3 and x[1:] == y[:-1] and y[1:] == z[:-1], keys)
            cover = sum(info[q][2] - 2*info[q][1] for q in (m, n))
            require(cover == x[1] + 2*x[2] - y[3] and cover >= x[2], keys)
            stats['compensations'] += 1
            stats['tight_compensations'] += int(cover == x[2])
    if first in twice:
        stats['entry_doubled'] += 1
        stats['all_doubled'] += int(len(twice) == len(count))
    elif twice:
        stats['later_only'] += 1
        stats['rank4_later_only'] += int(rank == 4)
    else:
        stats['no_repeats'] += 1
    stats['doubled'] += len(twice)
    return [chain[0][1], chain[-1][1], len(count), len(twice), budget, paid,
            gap, off, other, extra]


def reference(w, stats, entries):
    require(free(w), w)
    parts = list(pieces(w))
    removed = len(w) - sum(n for runs in parts for _, _, n in runs)
    loss = 14-removed + 14*(8-len(parts))
    charges, chains = [], []
    rows = [0]*6
    for pid, runs in enumerate(parts):
        tail = []
        last_rank = 0
        for i, run in enumerate(runs):
            d, start, size = run
            old = tail
            pos = next((j for j, v in enumerate(old) if v[0] == d), None)
            rank = 0 if pos is None else len(old)-pos-1
            tail = (old[-rank:] if rank else old) + [run]
            net = size + phi(tail) - phi(old)
            if not rank:
                require(net <= 0, w)
                loss -= net
            else:
                begin = runs[i-rank][1] - 1
                row = [pid, i, begin, start, rank, len(old), w[begin:start+1], net]
                if rank != last_rank:
                    chains.append([])
                    entries.add((rank, len(old)))
                chains[-1].append(row)
                charges.append(row)
                rows[rank-1] += net
            last_rank = rank
        loss += phi(tail)
    summaries = [account(chain, stats) for chain in chains]
    require(sum(s[5] for s in summaries) == sum(rows) == len(w)+loss-126, w)
    require(all(v <= b for v, b in zip(rows, (966, 7560, 43680, 181440))), w)
    stats['words'] += 1
    stats['postcut'] += int(len(parts) == 2 and charges[-1][0] == 1)
    stats['charges'] += len(charges)
    stats['chains'] += len(chains)
    return [w, True, charges, summaries, rows, loss]


def compare(ref, actual):
    if json.dumps(ref) != json.dumps(actual):
        raise ValueError(f'chain mismatch on {ref[0]}: {ref[2:]} versus {actual[2:]}')


def mutations(expected, observed):
    # A rank-four repeated entry after a cut exercises all budget fields.
    idx = next(i for i, v in enumerate(expected) if v[2][-1][4] == 4
               and v[2][-1][0] == 1 and v[2][1][-1])
    paths = [(1,), (2,1,2), (2,1,6,0), (2,1,7), (2,1,10), (2,1,11), (2,1,12),
             (3,1,2), (3,1,3), (3,1,4), (3,1,5), (3,1,6), (3,1,7), (3,1,8), (3,1,9),
             (4,3), (5,)]
    for path in paths:
        changed = deepcopy(observed[idx])
        target = changed
        for j in path[:-1]:
            target = target[j]
        old = target[path[-1]]
        target[path[-1]] = not old if isinstance(old, bool) else old+1
        try:
            compare(expected[idx], changed)
        except ValueError:
            continue
        raise ValueError(f'undetected mutation: {path}')
    return len(paths)


def main():
    lines = Path(sys.argv[1]).read_text().splitlines()
    prefix = 'L5_CHAIN '
    require(all(line.startswith(prefix) for line in lines), 'unexpected diagnostics')
    actual = [json.loads(line[len(prefix):]) for line in lines]
    stats, entries = Counter(), set()
    expected = [reference(w, stats, entries) for w in words()]
    require(len({tuple(v[0]) for v in expected}) == len(expected) == len(actual) == 1120,
            'missing or duplicated cases')
    for ref, row in zip(expected, actual):
        compare(ref, row)
    require(entries == {(r,k) for r in range(1,5) for k in range(r+1,8)}, entries)
    stats['entry_pairs'] = len(entries)
    stats['rejected_output_mutations'] = mutations(expected, actual)
    require(stats['postcut'] == 560 and stats['rank4_later_only'] and stats['tight_compensations'],
            'missing cut or repeat cases')
    print(json.dumps(dict(stats, verdict='CHAINS_MATCH'), sort_keys=True))


if __name__ == '__main__':
    main()
