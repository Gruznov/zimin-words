"""L6 reference, using literal runs, distinct suffixes and independent bit strings."""
from collections import Counter
import hashlib
from itertools import product
import json
from pathlib import Path
import re
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")

# Sparse transcription. All unspecified addresses are at the base rate.
G = [7]*64
G[4], G[63] = 14, 12
for i in [21, 24, 38, 40]:
    G[i] = 28
for i in [7, 55, 57, 58]:
    G[i] = 42


def bits(x):
    return int(''.join(str(j-1) for j in x), 2)


def price(e):
    r = len(e)
    if r < 4:
        return 6, 48-12*r+3*sum(e)
    if r == 4:
        return 6, 3*sum(e)+4-e[0]-e[3]
    triples = [sum(e[j:j+3]) for j in range(3)]
    return triples[2], sum(triples[r-5:])


def csv(*x):
    return ','.join(map(str, x))


def catalog(lines):
    assert len(G) == 64 and min(G) == 7 and sum(G) == 684
    total, gaps, controls = 0, Counter(), Counter()
    for i, e in enumerate(product([1, 2], repeat=6)):
        cost = 14*price(e)[1]+G[i]
        total += cost
        assert bits(e) == i
        lines.append(f'E|{i}|{bits(e)}|{G[i]}|{cost}')
        controls['reversed_bits'] += G[bits(e[::-1])] != G[i]
    assert total == 8748
    for v, u in enumerate(product([1, 2], repeat=7)):
        ring = u+u
        codes = [bits(ring[i+1:i+7]) for i in range(7)]
        incident = sum(G[c] for c in codes)
        triples = [sum(ring[i:i+3]) for i in range(7)]
        for i, c in enumerate(codes):
            assert incident >= 14*triples[i]
            lines.append(f'V|{v}|{i}|{c}|{G[c]}|{incident}|{14*triples[i]}')
            controls['wrong_phase'] += triples[i] != triples[(i+1) % 7]
            # Omit the preceding coordinate, with the same read origin.
            controls['wrong_omission'] += bits(ring[i+1:i+6]+(ring[i],)) != c
            controls['wrong_end'] += 2*triples[i] != triples[i]+triples[(i-1)%7]
        gaps[incident-14*max(triples)] += 1
    assert gaps == {0: 120, 5: 7, 7: 1}
    bad = G.copy()
    bad[63] = 11
    u = (2,)*14
    lhs = sum(bad[bits(u[i+1:i+7])] for i in range(7))
    rhs = 14*sum(u[:3])
    assert lhs == 77 < rhs == 84
    # A uniform rotation preserves the sum, so also check individual projections.
    assert G[bits((1,1,1,2,1,1))] == 14 != G[bits((1,1,2,1,1,1))]
    assert all(controls.values())
    return dict(minimum=min(G), total=sum(G), costs=total, slacks=gaps,
                mutant=[lhs,rhs], detections=controls)


def free(w):
    # A repeated block with a gap and a proper non-overlapping border
    # with a gap is exactly a factor ABACABA.
    for n in range(3, (len(w)-1)//2+1):
        for i in range(len(w)-2*n):
            x = w[i:i+n]
            if x in w[i+n+1:] and any(x[:a] == x[-a:] for a in range(1, (n-1)//2+1)):
                return False
    return True


def pieces(w):
    start = 0
    for hit in re.finditer(r'(.)\1{2,}', w):
        yield w[start:hit.start()+2]
        start = max(hit.start()+2, hit.end()-2)
    if w:
        yield w[start:]


def potential(e):
    return 6*len(e)-sum(min(3, max(0, j-2))*(2-t) for j, t in enumerate(e))


def scan(w):
    for pid, part in enumerate(pieces(w)):
        runs = re.findall(r'(?:a+|b+|c+|d+|e+|f+|g+|h+)', part)
        names = [x[0] for x in runs]
        for j, x in enumerate(names):
            # Directly find the longest suffix on pairwise distinct letters.
            l = next(i for i in range(j+1) if len(set(names[i:j])) == j-i)
            if x not in names[l:j]:
                continue
            b = names.index(x, l, j)
            r = j-b-1
            label = x+''.join(runs[b+1:j])+x
            e = tuple(map(len, runs[b+1:j]))
            pay = 3*len(runs[j])+potential(list(map(len, runs[l:j])))-potential(e+(len(runs[j]),))
            yield pid, j, r, label, e, pay


def trace(w, stats, cases):
    groups, visits, totals = [], [], []
    good = free(w)
    stats['free'] += good
    for a in scan(w):
        p, j, r = a[:3]
        if not groups or groups[-1][-1][:3] != (p, j-1, r):
            groups.append([])
        groups[-1].append(a)
    seen = set()
    for group in groups:
        pid, start, r = group[0][:3]
        end, n = group[-1][1], len(group)
        positions = {}
        for i, a in enumerate(group):
            positions.setdefault(a[3], []).append(i)
        if good:
            assert seen.isdisjoint(positions)
            seen.update(positions)
            assert all(len(q) == 1 or (len(q) == 2 and q[1]-q[0] == r+1)
                       for q in positions.values())
        paid, allowance, beta, premium = 0, 0, 0, 0
        bs, cs, widths = [], [], []
        for i, (_, j, _, label, e, pay) in enumerate(group):
            a, b = price(e)
            limit = b if i == 0 else a
            assert pay <= limit
            paid += pay
            allowance += limit
            first = positions[label][0] == i
            beta += b*first
            extra = []
            if r == 6:
                bs.append(sum(e[1:4]))
                cs.append(sum(e[2:5]))
                widths.append(e)
                code = bits(e)
                extra = [code, bs[-1], cs[-1], G[code]]
                premium += G[code]*first
            visits.append(csv(pid, j, r, start, end, label, pay, limit, len(positions[label]), *extra))
        stats['visits'] += n
        stats['chains'] += 1
        distinct = len(positions)
        doubled = sum(len(q) == 2 for q in positions.values())
        extra = []
        if r == 6:
            stats['rank6'] += 1
            assert bs[1:] == cs[:-1] and paid <= bs[0]+sum(cs) == allowance
            assert 2*allowance == sum(bs)+sum(cs)+bs[0]+cs[-1]
            stats['end_change'] += bs[0] != cs[-1]
            stats['wrong_last_B'] += 2*allowance != sum(bs)+sum(cs)+bs[0]+bs[-1]
            stats['wrong_shift'] += cs[1:] != bs[:-1]
            extra = [premium, 14*beta+premium]
            if good:
                assert 14*paid <= 14*beta+premium
                if doubled == 0:
                    cases['no_repeat'] += 1
                    assert paid <= beta
                elif doubled < distinct:
                    cases['mixed'] += 1
                    stats['single_entry'] += len(positions[group[0][3]]) == 1
                    assert distinct >= 7 and 14*paid < 14*beta+premium
                elif n >= 28:
                    cases['long'] += 1
                    assert distinct >= 14 and 14*paid < 14*beta+premium
                else:
                    cases['critical'] += 1
                    assert n == 14 and widths[:7] == widths[7:]
                    x = widths[0]+tuple(v[-1] for v in widths[1:])
                    assert len(x) == 19 and x[:12] == x[7:]
                    assert bs[0] == cs[-1] == sum(x[1:4])
                    assert premium >= 14*bs[0]
                    assert sum(G[bits(e)] for e in widths) == 2*premium != premium
                    stats['tight'] += 14*paid == 14*beta+premium
                    stats['extra_premium_detected'] += 14*beta+premium != 14*beta+2*premium
            else:
                stats['nonfree_overdraft'] += 14*paid > 14*beta+premium
        totals.append(csv(n, distinct, doubled, paid, allowance, beta, *extra))
    return '|'.join(['W', w, '/'.join(visits), '/'.join(totals)])


def runs(widths):
    return ''.join('abcdefg'[i%7]*t for i, t in enumerate(widths))


def examples():
    yield 'boundary', 'ababaab'
    yield 'boundary', 'abbabab'
    for w in ['abcdefgabcdefg', 'abcdeffgabcdefg', 'habcdefgah', 'hhabcdefgag',
              'abcdeffgabcdefga', 'aaaabcdefga', 'habcdefgaaaabcdefga', 'h'*6+'abcdefga']:
        yield 'boundary', w
    for u in product((1, 2), repeat=7):
        for i in range(7):
            yield 'star', 'h'+runs((u[i:]+u[:i])*3)
        yield 'two_returns', 'h'+runs(u+u[:2])
        yield 'changed_exterior', 'h'+runs((3-u[0],)+u[1:]+u+u[:-1]+(3-u[-1],))
        # Flip the second width in the middle block.
        yield 'mixed', 'h'+runs(u+(u[0], 3-u[1])+u[2:]+u)
    for n in range(1, 31):
        yield 'length', 'h'+runs([1]*(7+n))
    # The second set of seven pairs changes two consecutive widths.
    for i in range(1, 8):
        u = [1]*35
        for j in (20, 21, 27, 28):
            u[j] = 2
        u[0] = 1+(i%2)
        u[-1] = 1+((i//2)%2)
        yield 'long', 'h'*(1+i//4)+runs(u)
    for n in range(8):
        for chars in product('ab', repeat=n):
            yield 'short', ''.join(chars)


def main():
    lines, words, stats, kinds, cases = [], [], Counter(), Counter(), Counter()
    table = catalog(lines)
    assert len(lines) == 64+896
    for k, w in examples():
        kinds[k] += 1
        words.append(w)
        line = trace(w, stats, cases)
        if k in ('star', 'changed_exterior'):
            assert free(w) and line.split('|')[-1].startswith('14,7,7,')
        if k == 'long':
            assert free(w) and line.split('|')[-1].startswith('28,14,14,')
        if w == 'h'+'abcdefg'*3:
            assert line.endswith('|14,7,7,45,45,42,49,637')
        if w == 'h'+'aabbccddeeffgg'*3:
            assert line.endswith('|14,7,7,90,90,84,84,1260')
        lines.append(line)
    assert kinds['star'] == 896 and len(cases) == 4 and stats['single_entry'] > 0
    assert stats['end_change'] and stats['wrong_shift'] and stats['nonfree_overdraft']
    assert stats['extra_premium_detected'] == cases['critical'] and stats['tight']
    source = ('\n'.join(words)+'\n').encode()
    data = ('\n'.join(lines)+'\n').encode()
    if len(sys.argv) > 1:
        for name, blob in [('words', source), ('vectors', data)]:
            with (Path(sys.argv[1])/name).open('xb') as f:
                f.write(blob)
    print(json.dumps(dict(verdict='PASS', table=table, stats=stats, cases=cases, kinds=kinds,
        words=len(words), distinct=len(set(words)), vectors=len(lines), bytes=len(data),
        sha256=hashlib.sha256(data).hexdigest(),
        input_sha256=hashlib.sha256(source).hexdigest()), sort_keys=True, indent=2))


if __name__ == '__main__':
    main()
