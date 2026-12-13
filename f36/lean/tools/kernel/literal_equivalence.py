"""Independent check on the two archived NDJSON files. No project code or structural hashes.
Walk corresponding terms from the ordered declaration roots. Decode the target
constructors when the source contains a literal. Indices may change between DAGs.
"""
from array import array
from collections import Counter, deque
import gzip
from hashlib import sha256
import json
from pathlib import Path
import sys

if not __debug__:
    raise SystemExit("Python assertions required")

# Layout of expression edges in Lean export 3.1.
fields = {"app": ("fn","arg"), "lam": ("type","body"), "forallE": ("type","body"),
          "letE": ("type","value","body"), "proj": ("struct",)}
shapes = {"app": (), "lam": ("name","binderInfo"), "forallE": ("name","binderInfo"),
          "letE": ("name","nondep"), "proj": ("typeName","idx")}
def unique(pairs):
    obj=dict(pairs)
    assert len(obj)==len(pairs)
    return obj

def parse(path):
    expr, other = [], []
    names=[()]
    with (gzip.open(path,"rb") if path.suffix==".gz" else path.open("rb")) as f:
        for line in f:
            d=json.loads(line,object_pairs_hook=unique)
            if "ie" not in d:
                other.append(d)
                if "in" in d:
                    assert d["in"]==len(names)
                    r=d.get("str",d.get("num"))
                    names.append(names[r["pre"]]+(r.get("str",r.get("i")),))
                continue
            assert d.pop("ie")==len(expr)
            ((k,v),)=d.items()
            if k in fields:
                assert set(v)==set(fields[k]+shapes[k])
                children=tuple(v[x] for x in fields[k])
                assert all(type(x)==int and 0<=x<len(expr) for x in children)
                expr.append((k,tuple(v[x] for x in shapes[k]),children))
            elif k=="const":
                assert set(v)=={"name","us"}
                expr.append((k,(names[v["name"]],tuple(v["us"])),()))
            else:
                assert k in {"natVal","strVal","bvar","sort"}
                expr.append((k,v,()))
    assert len(set(names))==len(names)
    return expr,other,names

def compare(raw, checked):
    a,ra,ma=parse(raw)
    b,rb,mb=parse(checked)
    assert ma==mb and len(ra)==len(rb)
    assert not any(k=="strVal" for k,_,_ in b)
    pending=[]
    def structure(x,y):
        assert type(x)==type(y)
        if type(x)==list:
            assert len(x)==len(y)
            for u,v in zip(x,y): structure(u,v)
        elif type(x)==dict:
            assert x.keys()==y.keys()
            for k in x:
                if k in {"type","value","rhs"}:
                    assert type(x[k])==type(y[k])==int
                    pending.append((x[k],y[k]))
                else:
                    structure(x[k],y[k])
        else:
            assert x==y
    counts=Counter()
    bodies={}
    axioms=set()
    groups=0
    for x,y in zip(ra,rb):
        structure(x,y)
        if {"meta","in","il"} & x.keys(): continue
        ((kind,d),)=x.items()
        groups+=1
        members=[m for ms in d.values() for m in ms] if kind=="inductive" else [d]
        for m in members:
            counts[kind]+=1
            name=ma[m["name"]]
            if kind=="axiom": axioms.add(name)
            if "value" in m:
                assert name not in bodies
                bodies[name]=m["value"]
    assert axioms<={("propext",),("Quot","sound"),("Classical","choice")}
    seen=bytearray(len(b))
    def read(i,kind):
        seen[i]=1
        k,val,children=b[i]
        assert k==kind
        return val,children
    def const(i,name,us=()):
        assert read(i,"const")[0]==(tuple(name.split(".")),us)
    def app(i): return read(i,"app")[1]
    def decode(i):
        f,xs=app(i)
        const(f,"String.mk")
        out=[]
        while True:
            f,t=app(xs)
            if b[f][0]=="const":
                const(f,"List.nil",(0,))
                const(t,"Char")
                return "".join(out)
            g,head=app(f)
            h,ty=app(g)
            const(h,"List.cons",(0,))
            const(ty,"Char")
            u,n=app(head)
            const(u,"Char.ofNat")
            literal=read(n,"natVal")[0]
            code=int(literal)
            assert literal==str(code) and not 0xd800<=code<=0xdfff
            out.append(chr(code))
            xs=t
    correspondence=array('i',[-1])*len(a)
    literals={}
    roots=len(pending)
    while pending:
        i,j=pending.pop()
        assert 0<=i<len(a) and 0<=j<len(b)
        if correspondence[i]!=-1:
            assert correspondence[i]==j
            continue
        correspondence[i]=j
        seen[j]=1
        k,val,sub=a[i]
        if k=="strVal":
            literals[i]=decode(j)
            assert literals[i]==val
        else:
            assert b[j][:2]==(k,val) and len(sub)==len(b[j][2])
            pending.extend(zip(sub,b[j][2]))
    assert correspondence.count(-1)==0 and seen.count(0)==0
    return dict(groups=groups, declarations=sum(counts.values()), kinds=counts,
                root_expression_pairs=roots, visited_raw=len(a), visited_checked=len(b),
                decoded_strings=len(literals), verdict="PASS")

if __name__=="__main__":
    print(json.dumps(compare(*map(Path,sys.argv[1:])), indent=2))
