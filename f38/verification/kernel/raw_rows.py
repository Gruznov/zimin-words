"""Literal minima on 19-byte records, independent of the pilot key generator."""
from itertools import permutations, groupby

def verify_bits(data,check_row=None):
    # Rebuild bit sets from the raw words. No L0 generator, table or Lean code.
    def mul(a,x):
        z=0
        while a:
            if a&1:
                z^=x
            a>>=1
            x=(x<<1) ^ (11 if x>=4 else 0)
        return z

    normal={}
    for a in range(1,8):
        for b in range(8):
            p=[mul(a,x)^b for x in range(8)]
            normal[p.index(0),p.index(1)]=p
    assert len(normal)==56
    perm=[{p:i for i,p in enumerate(permutations(range(2,8),n))} for n in range(7)]
    offsets=[1]
    for j in range(7):
        offsets.append(offsets[-1]+len(perm[j])*(2**(j+1)))
    assert offsets[-1]==151947
    def runs(i,m):
        return [(i>>(4*j))&15 for j in range(m)]
    bits=[0,0,0]
    pairs=hits=0
    for offset in range(0,len(data),19):
        v=int.from_bytes(data[offset:offset+19],'little')
        rank=(v>>16)&7
        main=(v&65535)<31440
        s=runs(v>>24,8)
        t=runs(v>>56,(v>>19)&31)
        assert (s+t)[-8:]==runs(v>>120,8)
        assert len({x%8 for x in s})==len({x%8 for x in (s+t)[-8:]})==8
        w=[x%8 for x in s+t for _ in range(1+(x>>3))]
        stop=sum(1+(x>>3) for x in s)
        # Inclusion-minimal equal endpoints with distance at least two.
        seen={}
        end=len(w)
        for i in reversed(range(len(w)-2)):
            js=[j for j in range(i+2,end) if w[i]==w[j]]
            if not js:
                continue
            end=js[0]
            if end>=stop:
                seen.setdefault(tuple(w[i:end+1]),[]).append(i)
        if check_row is not None:
            check_row(v,seen)
        count=sum(map(len,seen.values()))
        hits+=count
        pairs+=count*count
        for word,pos in seen.items():
            assert max(pos)-min(pos)<=len(word)
            key=[(x,len(list(g))) for x,g in groupby(word[:-1])]
            assert len(key)==rank+1 and key[0][1]==1 and all(n<=2 for _,n in key)
            a,b=key[0][0],key[1][0]
            p=normal[a,b]
            order=perm[rank-1][tuple(p[x] for x,_ in key[2:])]
            signs=sum((n-1)<<j for j,(_,n) in enumerate(key[1:]))
            tag=offsets[rank-1]+(order<<rank)+signs
            if main:
                assert not bits[0]>>tag&1
                bits[0]|=1<<tag
            else:
                assert rank<=3 or (rank==6 and signs==63)
                raw=64*((267+order if rank==6 else tag)-1)+a+8*b+1
                assert not bits[1]>>raw&1
                bits[1]|=1<<raw
                bits[2]|=1<<tag
    print('Decoded literal minima:',hits,'ordered pairs:',pairs)
    return bits
