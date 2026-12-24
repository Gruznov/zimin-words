"""Enumerate the records and compute their packed words and key masks."""
from collections import defaultdict
from itertools import permutations

from build import G, sign, tables, additions

assert __debug__
AZ = 'abcdefgh'
M = [sign(g, '0'*8) for g in G]
TRANS = [str.maketrans(AZ+AZ.upper(), m+m.upper()) for m in M]
NORMAL = {m[:2]: str.maketrans(m+m.upper(), AZ+AZ.upper()) for m in M}

def norm(k):
    return k.translate(NORMAL[k[:2].lower()])

def width(w):
    return len(w) + sum(c.isupper() for c in w)

def encode(w):
    return sum((AZ.index(c.lower()) + 8*c.isupper()) << (4*i) for i,c in enumerate(w))

def rows():
    data, succ, _ = tables()
    head = 0
    main, extra = [], []
    for _ in range(31440):
        g, j = divmod(head, 31440)
        s, t, r = data[j]
        head = succ[head]
        h,k = divmod(head,31440)
        main.append((s.translate(TRANS[g]),t.translate(TRANS[g]),r,data[k][0].translate(TRANS[h])))
    assert head == 6*31440
    seats = {s.translate(tr) for s,_,_,_ in main if s.isupper() for tr in TRANS}
    for s, walks in additions(seats).items():
        for w in walks:
            a = s
            while w:
                r = 7-a.lower().index(w[0].lower())
                n = 15 if r == 6 else 8-r
                b,w = w[:n],w[n:]
                extra.append((a,b,r,(a+b)[-8:]))
                a = extra[-1][-1]
            assert a == s
    assert len(extra) == 20656
    return main + extra

def keys(row):
    # Examine all run intervals, independently of the packed shape optimisation.
    s,t,r,d = row
    w = s+t
    a = w.lower()
    assert len(set(s.lower())) == len(set(d.lower())) == 8 and w[-8:] == d
    assert all(x != y for x,y in zip(a,a[1:]))
    seen = defaultdict(list)
    for j in range(8,len(w)):
        for i in range(max(j-8,0), j-1):
            if a[i] == a[j] and len(set(a[i:j])) == j-i:
                assert j-i-1 == r
                seen[a[i]+w[i+1:j]].append(width(w[:i+1])-1)
    assert len(seen) == (r+1 if r >= 6 else 1)
    for k,p in seen.items():
        assert len(p) == 1+(r>=6) and p[-1]-p[0] <= width(k)+1
    return dict(seen)

ORD = [{p:i for i,p in enumerate(permutations('cdefgh',r))} for r in range(7)]
OFF = [1]
for r in range(1,8):
    OFF.append(OFF[-1] + (len(ORD[r-1]) << r))
assert OFF[-1] == 151947

def code(k):
    m = norm(k)
    j = len(k)-2
    r = j+1
    p = ORD[j][tuple(m[2:].lower())]
    bits = sum(c.isupper()<<i for i,c in enumerate(k[1:]))
    return OFF[j] + (p<<r) + bits

def exact(k):
    m = norm(k)
    if len(k)==7:
        assert k[1:].isupper()
        n = 267+ORD[5][tuple(m[2:].lower())]
    else:
        assert len(k)<=4
        n = code(k)
    return (n-1)*64 + 1 + AZ.index(k[0]) + 8*AZ.index(k[1].lower())

def packed(i,row):
    s,t,r,d = row
    return i + (r<<16) + (len(t)<<19) + (encode(s)<<24) + (encode(t)<<56) + (encode(d)<<120)
