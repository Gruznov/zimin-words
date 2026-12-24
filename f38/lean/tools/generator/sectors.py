from itertools import permutations, product
from collections import Counter, defaultdict

A = "01234567"


def mul(x, y):
    return 0 if not y else ((x if y & 1 else 0) ^ mul((x << 1) ^ (11 if x & 4 else 0), y >> 1))


G = ["".join(str(mul(a, x) ^ b) for x in range(8)) for a in range(1, 8) for b in range(8)]


def rename(p, g):
    return p.translate(str.maketrans(A, g))


N = {g[:2]: str.maketrans(g, A) for g in G}


def norm(p):
    return p.translate(N[p[:2]])


def rot(p, i=1):
    return p[i:] + p[:i]


def tail(p, i):
    return norm(p[0] + rot(p[1:], i))


def R(p, i=1):
    return norm(rot(p, i))


def parity(p):
    return sum(x > y for i, x in enumerate(p) for y in p[i + 1 :]) % 2


P = ["01" + "".join(p) for p in permutations(A[2:])]


def orders(p, l=2, r=2):
    return sorted(
        {
            norm("".join(a) + p[l:-r] + "".join(b))
            for a in permutations(p[:l])
            for b in permutations(p[-r:])
        }
    )


S = {p: orders(p)[0] for p in P}
E = sorted(set(S.values()))
I = {p: orders(p, 2, 3)[0] for p in P}
O = {p: orders(p, 3, 2)[0] for p in P}
