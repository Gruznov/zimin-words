from junction import *
from pathlib import Path


def graph():
    a, b = ports()
    ts = [(int(e), w) for e, w in (x.split() for x in Path(__file__).with_name("top.txt").read_text(encoding="ascii").splitlines())]
    assert all((e, w) in T for e, w in ts)
    assert len(set(topkey(e, w) for e, w in ts)) == len(ts) == 32
    for p in P:
        for e, w in ts:
            if parity(p) == e:
                top(a, b, p, w)
    g = [{} for _ in a]
    for i, j, p, w in options(a, b):
        g[i].setdefault(j, (p, w))
    return a, b, g


def matching(g):
    """Augment in reverse index order, preferring free neighbors."""
    n = len(g)
    l, r = [-1] * n, [-1] * n
    seen = [-1] * n

    def aug(i):
        if seen[i] == s:
            return False
        seen[i] = s
        for j in g[i]:
            if r[j] < 0:
                l[i], r[j] = j, i
                return True
        for j in g[i]:
            if aug(r[j]):
                l[i], r[j] = j, i
                return True
        return False

    for s in reversed(range(n)):
        assert aug(s), s
    return l


def mark(r, p, w, out):
    if out:
        return norm(p[-r - 1 :]), w[-r:]
    return norm(p[r] + p[:r]), w[:r]


def mapping(a, b):
    f = {(r, mark(r, ps[0], w, False)): i for i, (r, ps, w, _) in enumerate(a) if r <= 5}
    return [f[r, mark(r, ps[0], w, True)] if r <= 5 else j for j, (r, ps, w, _) in enumerate(b)]


def cycles(succ):
    seen = set()
    for i in range(len(succ)):
        if i not in seen:
            u = i
            z = []
            while u not in seen:
                seen.add(u)
                z.append(u)
                u = succ[u]
            assert u == i
            yield z


def combine(g, l, d, frozen=()):
    # Switch two compatible successors only across distinct components.
    par = list(range(len(l)))

    def root(i):
        while i != par[i]:
            par[i] = par[par[i]]
            i = par[i]
        return i

    for i, j in enumerate(l):
        par[root(i)] = root(d[j])
    r = [0] * len(l)
    for i, j in enumerate(l):
        r[j] = i
    for i in range(len(l)):
        for v in g[i]:
            k = r[v]
            if i not in frozen and k not in frozen and l[i] in g[k] and root(i) != root(k):
                par[root(i)] = root(k)
                r[v], r[l[i]] = i, k
                l[i], l[k] = v, l[i]


def reserve(g, l):
    opts = defaultdict(list)
    for i, adj in enumerate(g):
        for j, (p, w) in adj.items():
            if w == "11111111":
                opts[min(R(p, k) for k in range(8))].append((i, j))
    frozen = set()
    r = [0] * len(l)
    for i, j in enumerate(l):
        r[j] = i

    def tryset(i, j):
        if i in frozen or r[j] in frozen:
            return False
        if l[i] == j:
            return True
        old = l[i]
        seen = {i}

        def aug(k):
            if k in seen or k in frozen:
                return False
            seen.add(k)
            for x in g[k]:
                if x == old or aug(r[x]):
                    r[x], l[k] = k, x
                    return True
            return False

        if not aug(r[j]):
            return False
        r[j], l[i] = i, j
        return True

    # Prefer less flexible arrivals, then existing edges. The threshold is a tie-break only.
    for p, ls in sorted(opts.items(), key=lambda z: len(z[1])):
        for i, j in sorted(
            ls, key=lambda ij: (ij[0] < 13440 and len(g[ij[0]]) > 40, l[ij[0]] != ij[1])
        ):
            if tryset(i, j):
                frozen.add(i)
                break
        else:
            raise ValueError(("no slot", p))
    print("reserved", len(frozen), "of", len(opts))
    return frozen


def maincycle():
    a, b, g = graph()
    print("quotient vertices per side", len(g), "compatible pairs", sum(map(len, g)))
    l = matching(g)
    d = mapping(a, b)
    print("initial quotient cycles", len(list(cycles([d[j] for j in l]))))
    combine(g, l, d)
    frozen = reserve(g, l)
    combine(g, l, d, frozen)
    assert sorted(l) == list(range(len(l))) and len(list(cycles([d[j] for j in l]))) == 1
    print("final quotient cycles 1")
    return [(g[i][j], b[j], d[j]) for i, j in enumerate(l)]
