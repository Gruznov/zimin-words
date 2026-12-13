"""Compare native NDJSON declarations to a separately exported, precommitted reference, independently of Lean."""
import argparse
from collections import Counter
import gzip
import hashlib
import json
from pathlib import Path
import struct

META={'format':{'version':'3.1.0'},'exporter':{'name':'lean4export','version':'3.1.0'},
      'lean':{'version':'4.19.0','githash':'6caaee842e9495688c1567e78c0e68dbb96942aa'}}
AXIOMS={'propext','Classical.choice','Quot.sound'}
# Every name that nanoda 0da9f98f treats specially (src/util.rs, mk_name_cache), plus Bool and String.mk.
PRIMITIVES=set('''eagerReduce Quot Quot.mk Quot.lift Quot.ind String String.ofList String.mk Nat Nat.zero Nat.succ
Nat.add Nat.sub Nat.mul Nat.pow Nat.mod Nat.div Nat.beq Nat.ble Nat.gcd Nat.xor Nat.land Nat.lor Nat.shiftLeft
Nat.shiftRight Bool Bool.true Bool.false Char Char.ofNat List List.nil List.cons'''.split())


def require(b,msg):
    if not b: raise ValueError(msg)


def hash_node(tag,*children):
    # Field lengths make boundaries unambiguous for names, numbers, constructors, and nested terms.
    h=hashlib.sha256(tag.encode()+b'\0')
    for child in children:
        if not isinstance(child,bytes):
            child=str(child).encode()
        h.update(struct.pack('>I',len(child)));h.update(child)
    return h.digest()


class Terms:
    def __init__(self):
        self.raw=bytearray()

    def __getitem__(self,i):
        require(type(i) is int and 0<=i<len(self.raw)//32,'Dangling expression index')
        return bytes(self.raw[32*i:32*i+32])

    def append(self,i,h):
        require(i==len(self.raw)//32,'Duplicate or unordered expression')
        self.raw.extend(h)


def normalize(path, selected=None):
    names=[('',hash_node('anonymous'))];levels=[hash_node('level-zero')];expr=Terms()
    declarations={};axioms=set();counts=Counter()
    def expr_node(tag,v):
        if tag=='sort': return hash_node(tag,levels[v])
        if tag in ('bvar','natVal','strVal'):return hash_node(tag,v)
        if tag=='const':return hash_node(tag,names[v['name']][1],*(levels[i] for i in v['us']))
        if tag=='app':return hash_node(tag,expr[v['fn']],expr[v['arg']])
        if tag in ('lam','forallE'):
            # The de Bruijn body and binder visibility carry meaning; binder spelling is irrelevant.
            return hash_node(tag,v['binderInfo'],expr[v['type']],expr[v['body']])
        if tag=='letE':return hash_node(tag,expr[v['type']],expr[v['value']],expr[v['body']])
        if tag=='proj':return hash_node(tag,names[v['typeName']][1],v['idx'],expr[v['struct']])
        raise ValueError('Unsupported expression '+tag)

    def formal(obj):
        out={}
        for k,v in obj.items():
            if k in ('name','induct','ctor'): out[k]=names[v][1].hex()
            elif k in ('levelParams','all','ctors'): out[k]=[names[i][1].hex() for i in v]
            elif k in ('type','value','rhs'): out[k]=expr[v].hex()
            elif k=='rules':out[k]=[formal(rule) for rule in v]
            else:out[k]=v
        return out

    def add(tag,rec):
        n=names[rec['name']][0]
        counts['declarations']+=1
        if tag=='axiom':axioms.add(n)
        if selected is None or n in selected or tag=='axiom':
            require(n not in declarations,'Duplicate declaration '+n)
            declarations[n]=(tag,formal(rec))

    stream = gzip.open(path, 'rb') if path.suffix == '.gz' else path.open('rb')
    with stream as f:
        require(json.loads(next(f))=={'meta':META},'Unexpected NDJSON header')
        for raw in f:
            d=json.loads(raw)
            if 'ie' in d:
                i=d.pop('ie'); (tag,v),=d.items()
                expr.append(i,expr_node(tag,v));counts['expressions']+=1
            elif 'in' in d:
                i=d.pop('in');(tag,v),=d.items();par=names[v['pre']]
                require(i==len(names) and tag in ('num','str'),'Invalid name')
                atom=v['i'] if tag=='num' else v['str']
                disp=('#'+str(atom) if tag=='num' else
                      (atom if atom and '.' not in atom and '#' not in atom and '\\' not in atom
                       else '\\'+json.dumps(atom,ensure_ascii=False)))
                names.append(((par[0]+'.' if par[0] else '')+disp,hash_node(tag,par[1],atom)))
            elif 'il' in d:
                i=d.pop('il'); (tag,v),=d.items();require(i==len(levels),'Invalid level')
                if tag=='param':lh=hash_node(tag,names[v][1])
                elif tag=='succ':lh=hash_node(tag,levels[v])
                elif tag in ('imax','max'):lh=hash_node(tag,*(levels[j] for j in v))
                else:raise ValueError('Unknown universe '+tag)
                levels.append(lh)
            else:
                (tag,rec),=d.items()
                if tag=='inductive':
                    require(set(rec)=={'types','ctors','recs'},'Unexpected inductive fields')
                    for kind,group in rec.items():
                        for r in group:add(kind,r)
                else:
                    require(tag in ('def','opaque','thm','axiom','quot'),'Unknown declaration '+tag)
                    add(tag,rec)
    return declarations,axioms,dict(counts,names=len(names),levels=len(levels))


def compare(reference,axiom_reference,primitive_reference,actual,roots, data_roots=frozenset()):
    """`reference` fixes the statements, the other two come from an isolated Lean 4.19 `Init`."""
    decl,placeholders,_=normalize(reference)
    require(placeholders-AXIOMS==roots|data_roots,'The reference does not hold exactly the requested roots')
    core,allowed,_=normalize(axiom_reference)
    require(allowed==AXIOMS,'Unrecognized standard axiom reference')
    init,init_axioms,_=normalize(primitive_reference) if primitive_reference else ({},set(),{})
    require(init_axioms<=AXIOMS,'Axiom in the primitive reference')
    combined={}
    for part in (decl,core,init):
        for name,record in part.items():
            require(combined.setdefault(name,record)==record,'Conflicting independent references: '+name)
    actuals,found,stats=normalize(actual,set(combined)|PRIMITIVES)
    require(found<=AXIOMS,'Unexpected axioms: '+repr(found-AXIOMS))
    live=PRIMITIVES&set(actuals)
    if primitive_reference:
        require(live<=set(init),'Primitive missing from the isolated Init export: '+repr(sorted(live-set(init))))
        require(PRIMITIVES&set(init)==live,'Primitive of the Init export absent from the proof: '
                +repr(sorted((PRIMITIVES&set(init))-live)))
    checked=[]
    for n,(kind,entry) in sorted(combined.items()):
        # The axiom file supplies types of the three standard axioms; a proof may use fewer of them.
        if n not in decl and n not in init and n not in actuals:continue
        require(n in actuals,'Missing declaration from reference '+n)
        k,record=actuals[n]
        if n in roots or n in data_roots:
            wanted_kind = 'def' if n in data_roots else 'thm'
            require(kind=='axiom' and k==wanted_kind and 'value' in record and entry['type']==record['type']
                    and entry['levelParams']==record['levelParams'] and entry['name']==record['name'],
                    'Actual theorem type differs: '+n)
        else:
            require(k==kind and entry==record,'Changed declaration '+n+': '+str((kind,k,
                    [key for key in (entry.keys()|record.keys()) if entry.get(key)!=record.get(key)])))
        checked.append(n)
    require(roots<=set(checked),'Missing root')
    return dict(verdict='PASS',roots={n:actuals[n][1]['type'] for n in sorted(roots)},
                project_definitions=sorted(n for n in checked if n.startswith('ZiminF36.') and n not in roots),
                declarations_compared=len(checked),reference_size=len(decl),init_primitive_closure=len(init),
                primitives_in_proof=sorted(live),primitives_absent=sorted(PRIMITIVES-live),
                axioms=sorted(found),counts=stats)


