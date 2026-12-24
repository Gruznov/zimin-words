"""Generate a balanced proof of the schedule using the exact certified page suffixes."""
from dataclasses import dataclass
from itertools import count
from pathlib import Path
import json
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from pages import root, pack, sha, packet

dest=root/'ZiminF38/L2'
modules=[]
numbers=count()
header='''
namespace ZiminF38.L2
open Pilot Bridge
set_option maxHeartbeats 0
set_option maxRecDepth 8192
'''
kernel='(by decide +kernel)'

class Unit:
    def __init__(self,name):
        self.name=name
        self.imports={'ZiminF38.L2.Finish'}
        self.code=[]

    def write(self,tail=''):
        text='\n'.join('import '+x for x in sorted(self.imports))+header
        text+='\n'.join(self.code)+'\nend ZiminF38.L2\n'+tail
        path=dest/(self.name+'.lean')
        with path.open('x',encoding='utf-8',newline='\n') as stream:
            stream.write(text)
        modules.append(dict(name=self.name,sha256=sha(path.read_bytes())))

@dataclass
class Node:
    id:str
    inv:str
    bits:list
    s:int
    t:int
    w:int
    b:str
    parent:object=None

def balanced(xs,combine):
    if len(xs)==1:
        return xs[0]
    assert xs
    k=len(xs)//2
    return combine(balanced(xs[:k],combine),balanced(xs[k:],combine))

def merge(unit,x,y):
    assert not (x.bits[0]&y.bits[0] or x.bits[1]&y.bits[1])
    bits=[a|b for a,b in zip(x.bits,y.bits)]
    assert not (bits[0]&bits[2] or (bits[0]|bits[1])&1)
    name='N'+str(next(numbers))
    inv='o'+name
    unit.code.append(f'def {inv} : Packed.Inventory := ⟨{",".join(map(hex,bits))}⟩')
    return Node(name,inv,bits,x.s,y.t,x.w+y.w,x.b)

def join(unit,x,y):
    z=merge(unit,x,y)
    assert x.b==y.b and x.t==y.s
    x.parent=(z,'left',y)
    y.parent=(z,'right',x)
    unit.code.append(f'''def x{z.id} : List Nat := x{x.id} ++ x{y.id}
theorem l{z.id} : Leg x{z.id} {z.inv} {z.b} {z.s} {z.t} {z.w} :=
  leg_join (inv := {z.inv}) l{x.id} l{y.id} {kernel}''')
    return z

def leaf(unit,data,page):
    tag,n=page['tag'],page['n']
    entry,_,bits=packet(data,page['first'],n,tag)
    assert page==dict(entry,module=page['module'])
    unit.imports.add('ZiminF38.L2.Data.'+page['module'])
    b='true' if page['first']<31440 else 'false'
    s,t,w=page['start'],page['end'],page['weight']
    unit.code.append(f'''def x{tag} : List Nat := Packed.rows {n} v{tag}
theorem l{tag} : Leg x{tag} o{tag} {b} {s} {t} {w} :=
  leg_page (b := {b}) (s := {s}) (t := {t}) (w := {w}) c{tag} {kernel}''')
    return Node(tag,'o'+tag,bits,s,t,w,b)

def witness(unit,data,leaves,main,i):
    a,j=divmod(i,16)
    s=pack.encode(data[i][0])
    x=leaves[a]
    proof=f'has_page (n := 16) (v := v{x.id}) (i := {j}) (s := {s}) {kernel} {kernel}'
    while x.parent is not None:
        x,side,other=x.parent
        arg='ys' if side=='left' else 'xs'
        proof=f'has_{side} ({arg} := x{other.id}) ({proof})'
    assert x is main
    unit.code.append(f'theorem h{i} : Has x{x.id} {s} :=\n  {proof}')

def loop(unit,main,x,i,g,idx):
    tag=f'{idx:04d}'
    assert x.b=='false' and x.s==x.t
    unit.code.append(f'''def y{tag} : List (List Nat) := [x{x.id}]
theorem r{tag} : Loops x{main.id} y{tag} {x.inv} {x.w} :=
  one_loop l{x.id} {kernel} (attachment (t := {x.s}) h{i} {g} {kernel})''')
    return Node(tag,x.inv,x.bits,x.s,x.t,x.w,x.b)

def loops(unit,main,x,y):
    z=merge(unit,x,y)
    unit.code.append(f'''def y{z.id} : List (List Nat) := y{x.id} ++ y{y.id}
theorem r{z.id} : Loops x{main.id} y{z.id} {z.inv} {z.w} :=
  loops_join (inv := {z.inv}) r{x.id} r{y.id} {kernel}''')
    return z

def main():
    assert __debug__
    (dest/'Chains').mkdir(exist_ok=False)
    data=pack.rows()
    layout=json.loads((root/'layout.json').read_text())
    pages=layout['pages']
    (a,b),*extras=layout['walks']
    assert (a,b)==(0,1965)
    seats={}
    for i,(s,_,_,_) in enumerate(data[:31440]):
        if s.isupper():
            for g,tr in enumerate(pack.TRANS):
                seats.setdefault(s.translate(tr),(i,g))
    attach=[seats[data[pages[l]['first']][0]] for l,r in extras]
    assert len(attach)==757 and len(set(attach))==752
    witnesses={i for i,g in attach}|{13,1522,247,1975,7736}
    leaves=[]
    primary=[]
    head=Unit('Chains/Main')
    for i in range(0,b,48):
        part=Unit(f'Chains/P{i//48:03d}')
        xs=[leaf(part,data,p) for p in pages[i:min(i+48,b)]]
        leaves.extend(xs)
        primary.append(balanced(xs,lambda x,y:join(part,x,y)))
        part.write()
        head.imports.add('ZiminF38.L2.'+part.name.replace('/','.'))
    path=balanced(primary,lambda x,y:join(head,x,y))
    for i in sorted(witnesses):
        witness(head,data,leaves,path,i)
    head.write()
    end=Unit('Final')
    extra=[]
    for i in range(0,len(extras),24):
        part=Unit(f'Chains/E{i//24:03d}')
        part.imports.add('ZiminF38.L2.Chains.Main')
        xs=[]
        for j,(l,r) in enumerate(extras[i:i+24],i):
            assert l==b
            b=r
            leg=balanced([leaf(part,data,p) for p in pages[l:r]],lambda x,y:join(part,x,y))
            xs.append(loop(part,path,leg,*attach[j],j))
        extra.append(balanced(xs,lambda x,y:loops(part,path,x,y)))
        part.write()
        end.imports.add('ZiminF38.L2.'+part.name.replace('/','.'))
    assert b==len(pages)
    bundle=balanced(extra,lambda x,y:loops(end,path,x,y))
    total=merge(end,path,bundle)
    assert total.w==27595496
    assert [b.bit_count() for b in total.bits]==[150960,55216,986]
    end.write(f'''
namespace ZiminF38
open L2
set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem lower_bound : ∃ w : List (Fin 8), w.length = 27595656 ∧ Free 3 w :=
  finish (inv := {total.inv}) l{path.id} r{bundle.id} {kernel} {kernel}
    (both_overlaps (overlap h13 h1522 43 {kernel}) (overlap h247 h1975 23 {kernel}))
    (cut_at h7736 {kernel}) {kernel}

#print axioms ZiminF38.lower_bound
end ZiminF38
''')
    manifest=root/'chains.json'
    with manifest.open('x',encoding='utf-8',newline='\n') as f:
        print(json.dumps(modules,sort_keys=True),file=f)
    print('PASS generated',len(modules),'modules',len(witnesses),'witnesses',
          path.w,bundle.w,total.w,sha(manifest.read_bytes()))
if __name__=='__main__':
    main()
