"""Construct the quotient walk, its lifts and the additional cycles."""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
if not __debug__:
    raise RuntimeError("Enable assertions")
from assemble import *
from array import array


def sign(p, w):
    return "".join(chr((65 if c == "1" else 97) + int(x)) for x, c in zip(p, w))


def tables():
    rows = maincycle()
    n = len(rows)
    step = []
    factor = []
    records = []
    for i, ((p, s), (r, _, suffix, key), j) in enumerate(rows):
        t, u = rows[j][0]
        if r <= 5:
            x = p[-1 - r :]
            y = t[r] + t[:r]
            assert norm(x) == norm(y)
            h = next(h for h in G if rename(y, h) == x)
            z = rename(t, h)
            assert z[:r] == p[-r:] and z[r] == p[-1 - r] and s[-r:] == u[:r]
            extra = sign(z[r:], u[r:])
        else:
            z = rot(p, 7 - r)
            h = next(h for h in G if rename(t, h) == z)
            w = key[1]
            assert s[-r:] == w[1:] and u[:r] == w[:-1]
            extra = sign(p[7 - r :], w) + sign(z, u)
        start = sign(p, s)
        assert (start + extra)[-8:] == sign(z, u)
        step.append(j)
        factor.append(G.index(h))
        records.append((start, extra, r))
    trans = [[G.index(rename(h, g)) for h in G] for g in G]
    succ = array("i", (n * tr[factor[i]] + step[i] for tr in trans for i in range(n)))
    # Split by concrete cycle, then join by swapping continuations at equal seams.
    comp = array("i", [-1]) * len(succ)
    sizes = []
    for i in range(len(succ)):
        if comp[i] != -1:
            continue
        j = i
        size = 0
        while comp[j] < 0:
            comp[j] = len(sizes)
            size += 1
            j = succ[j]
        assert i == j
        sizes.append(size)
    print("lift", Counter(sizes))
    groups = list(range(len(sizes)))

    def root(x):
        while x != groups[x]:
            x = groups[x]
        return x

    # Change outgoing arcs, retaining a pointer to the full appended string.
    swaps = {}
    prev = {}
    for i, (s, extra, r) in enumerate(records):
        key = s, r == 7
        if key in prev:
            k = prev[key]
            for f in range(56):
                x, y = f * n + i, f * n + k
                a, b = root(comp[x]), root(comp[y])
                if a != b:
                    groups[a] = b
                    swaps[x], swaps[y] = swaps.get(y, y), swaps.get(x, x)
        else:
            prev[key] = i
    assert len(sizes) == 28 and set(sizes) == {62880}
    print("lifted components after swaps", len(set(map(root, groups))), len(swaps))
    assert len(set(map(root, groups))) == 1
    return records, succ, swaps


def additions(seats):
    import math

    az = "ABCDEFGH"
    ins = defaultdict(list)
    owners = set()
    for q in permutations(az[1:]):
        if sum(i for i in range(1, 7) if q[i - 1] > q[i]) % 7:
            continue
        p = "A" + "".join(q)
        s = next(rot(p, i) for i in range(8) if rot(p, i) in seats)
        walk = ""
        for i in range(8):
            z = rot(s, i)
            t = z[1:]
            k = z[0] + min(rot(t, j) for j in range(7))
            assert k not in owners
            owners.add(k)
            walk += t + t + z[0]
        assert walk[-8:] == s
        ins[s].append(walk)
    assert len(owners) == 5760
    print("constant cycles", len(owners) // 8)
    for r in (1, 2, 3):
        keys = defaultdict(list)
        for t in permutations(az, r + 1):
            for w in bits(r):
                keys["".join(sorted(t))].append(
                    t[0] + "".join(x if c == "1" else x.lower() for x, c in zip(t[1:], w))
                )

        def find(path, left):
            if not left:
                return path if set(path[-1]).isdisjoint(path[0]) else None
            opts = [x for x in left if set(x).isdisjoint(path[-1])]
            for x in sorted(opts, key=lambda x: (sum(set(x).isdisjoint(y) for y in left), x)):
                ans = find(path + [x], left - {x})
                if ans:
                    return ans

        if r == 3:
            routes = [[x, "".join(c for c in az if c not in x)] for x in keys if x.startswith("A")]
        else:
            routes = [find([min(keys)], set(keys) - {min(keys)})]
        for route in routes:
            for s in sorted(seats):
                x = "".join(sorted(s[: r + 1]))
                y = "".join(sorted(s[-r - 1 :]))
                if x in route and route[(route.index(x) + 1) % len(route)] == y:
                    break
            else:
                raise ValueError(("no low seat", route))
            for z, k in [(x, s[r] + s[:r]), (y, s[-r - 1 :])]:
                h = keys[z]
                j = h.index(k)
                h[j], h[0] = h[0], h[j]
            seq = [keys[z][j] for j in range(math.factorial(r + 1) * 2**r) for z in route]
            seq = rot(seq, route.index(x))
            # The closing edge of a support route crosses into the next round.
            if route.index(x) == len(route) - 1:
                seq[1], seq[1 - len(route)] = seq[1 - len(route)], seq[1]
            states = [s]
            for a, b in zip(seq[1:], seq[2:] + seq[:1]):
                mid = "".join(c for c in az if c not in (a + b).upper())
                states.append(a[1:] + a[0] + mid + b)
            walk = ""
            for u, v, k in zip(states, states[1:] + states[:1], seq[1:] + seq[:1]):
                assert u[-r - 1 :] == k and v[r] + v[:r] == k
                walk += v[r:]
            assert walk[-8:] == s
            ins[s].append(walk)
        print("low rank", r, len(routes))
    return ins
