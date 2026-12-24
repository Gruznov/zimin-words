from sectors import *


def bits(n):
    return [format(i, "0%db" % n) for i in range(1 << n)]


def rev(p):
    return norm(p[0] + p[:0:-1])


def six(path="trade.txt", mode=0):
    shifts = {}
    from pathlib import Path

    for line in (Path(__file__).resolve().parent / path).read_text(encoding="ascii").splitlines():
        p, d = line.split()
        assert p in P and not parity(p)
        d = int(d)
        w = {-1: "0101100", 2: "0001101"}[d]
        shifts[p, w] = d
        shifts[rev(p), w[::-1]] = -d
    assert len(shifts) == 80
    for p in P:
        ws = [
            "0001000",
            "0011100",
            "0101100",
            "0001101",
            ["1001100", "0011001"][mode % 2],
            ["0010101", "1010100"][mode // 2 % 2],
            ["0111110", "0011111", "1111100"][mode // 4 % 3],
            ["1011110", "0111101"][mode // 12 % 2],
            "1011101",
        ]
        for w in ws:
            if parity(p):
                w = w[::-1]
            d = shifts.get((p, w), 0)
            yield tail(p, d), rot(w, d)


def topkey(e, w):
    return min((e ^ (i % 2), rot(w, i)) for i in range(8))


T = [(e, w) for e in range(2) for w in bits(8) if w.count("1") % 2]


# An incoming port has a prefix, a departing port a suffix.
def ports(mode=0):
    a, b = [], []
    for p in P:
        for r in (4, 5):
            for target, side in [(a, 0), (b, 1)]:
                q = orders(p, 1, 7 - r) if not side else orders(p, 7 - r, 1)
                if q[0] == p:
                    for w in bits(r):
                        target.append(
                            (
                                r,
                                tuple(q),
                                w + "1" * (5 - r) if not side else "1" * (5 - r) + w,
                                None,
                            )
                        )
    for p, w in six(mode=mode):
        a.append((6, (R(p),), w[:-1], (p, w)))
        b.append((6, (p,), w[1:], (p, w)))
    return a, b


def options(a, b):
    by = defaultdict(list)
    for j, (r, ps, w, _) in enumerate(b):
        for p in ps:
            by[p, w[-5:-3]].append((j, w, r))
    for i, (r, ps, w, _) in enumerate(a):
        for p in ps:
            for j, u, t in by[p, w[3:5]]:
                n = len(u) + len(w) - 8
                if w[-n:] == u[:n] and min(r, t) < 7:
                    yield i, j, p, w + u[n:]


def top(a, b, p, w):
    key = (parity(p), w)
    a.append((7, (p,), w[:-1], key))
    b.append((7, (p,), w[1:], key))
