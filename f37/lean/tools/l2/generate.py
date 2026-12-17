"""Generate the shared count/address DAG and a balanced composition over the L1 literal."""
from pathlib import Path
import sys
import hashlib

DEST = Path(__file__).resolve().parents[2]/'ZiminF37/Lower'
OLD = {0, 1, 14, 2789, 3389}
SAMPLE = (2, 1694, 3385)
TEST = {i for k in SAMPLE for i in range(k,k+4)}
N = 3390

def pos(i):
    return i*512 if i<N else 1735692

def interval(i,j):
    return f'{i:04d}_{j:04d}'

def chunk(i):
    return f'chunk{i:04d}'

def module(deps, lines):
    return ('\n'.join('import ZiminF37.Lower.'+s for s in deps)+
            '\n\nnamespace ZiminF37.Lower\n\nset_option maxRecDepth 8192\n\n'+
            '\n\n'.join(lines)+'\n\nend ZiminF37.Lower\n')

def address(files):
    # Mirror the already accepted binary joins, including the eight singleton cuts.
    sizes, links = [], []
    def build(parts):
        if len(parts)==1:
            i,j=parts[0]
            if j-i==1:
                name=chunk(i)
                proof='rfl'
            else:
                return build([(k,k+1) for k in range(i,j)])
        else:
            mid=len(parts)//2
            i,k,a=build(parts[:mid])
            k2,j,b=build(parts[mid:])
            assert k2==k
            name='tree'+interval(i,j)
            sizes.append(f'def {name} : PackedTree := .join {a} {b}')
            sa,sb=interval(i,k),interval(k,j)
            proof=f'countPair {a} {b} {pos(k)-pos(i)} {pos(j)-pos(k)} size{sa} size{sb}'
            parent='at'+interval(i,j)
            links.append(f'theorem at{sa} : Placed {pos(i)} {a} := leftAt {pos(i)} {a} {b} {parent}\n'
                         f'theorem at{sb} : Placed {pos(k)} {b} := rightAt {pos(i)} {pos(k)-pos(i)} {a} {b} size{sa} {parent}')
        sizes.append(f'theorem size{interval(i,j)} : {name}.count = {pos(j)-pos(i)} := {proof}')
        return i,j,name
    cuts=[0,1,2,3,14,15,16,2789,2790,2791,3389,3390]
    i,j,name=build(list(zip(cuts,cuts[1:])))
    assert (i,j)==(0,N) and len(links)==N-1
    prev='Address'
    for k in range(0,len(sizes),1500):
        label=f'Counts{k//1500}'
        files[label]=module([prev],sizes[k:k+1500])
        prev=label
    root=f'set_option maxHeartbeats 4000000 in\ntheorem at0000_3390 : Placed 0 {name} := origin {name} rfl'
    lines=[root,*reversed(links)]
    for k in range(0,len(lines),750):
        label=f'Places{k//750}'
        files[label]=module([prev],lines[k:k+750])
        prev=label
    return prev

def leaf(i):
    return f'pilot{i}' if i in OLD else f'range{i:04d}'

def goal(name,i,j,proof):
    return f'theorem {name} : coveredStarts anchor {pos(j)-pos(i)} {pos(i)} (witness.drop {pos(i)}) = true :=\n  {proof}'

def new(i):
    x=chunk(i)
    y=chunk(i+1)
    a,b=interval(i,i+1),interval(i+1,i+2)
    buf=f'buffer{i:04d}'
    return (f'private theorem {buf} : strictStarts anchor 512 {pos(i)} ({x}.word ++ {y}.word) = true := by\n'
            '  decide +kernel\n\n'+goal(leaf(i),i,i+1,f'ofBuffer {pos(i)} {x} {y} at{a} at{b} size{a} {buf}'))

def compose(lines, i, j):
    if i+1==j:
        return leaf(i)
    k=(i+j)//2
    a,b=compose(lines,i,k),compose(lines,k,j)
    name='span'+interval(i,j)
    lines.append(goal(name,i,j,f'join {pos(i)} {pos(k)-pos(i)} {pos(j)-pos(k)} {a} {b}'))
    return name

def sources():
    files={}
    dep=address(files)
    batches=[]
    for k in SAMPLE:
        name=f'Trial{k:04d}'
        files[name]=module([dep],[new(i) for i in range(k,k+4)])
        batches.append(name)
    lines=[]
    for k in SAMPLE:compose(lines,k,k+4)
    files['Calibration']=module(batches,lines)
    deps=['Calibration']
    generated=set(TEST)
    for k in range(0,N,16):
        items=sorted(set(range(k,min(k+16,N)))-TEST-OLD)
        if not items:continue
        name=f'Group{k:04d}'
        files[name]=module([dep],[new(i) for i in items])
        deps.append(name)
        generated.update(items)
    assert generated==set(range(N))-OLD
    lines=[]
    assert compose(lines,0,N)=='span0000_3390' and len(lines)==3389
    # Calibration joins may also be exact subtrees of the final balanced proof.
    trial=files['Calibration']
    rest=[s for s in lines if s not in trial]
    for k in range(0,len(rest),256):
        name='Assembly' if k+256>=len(rest) else f'Merge{k//256:02d}'
        files[name]=module(deps,rest[k:k+256])
        deps=[name]
    return files

if __name__=='__main__':
    files=sources()
    if sys.argv[1:]==['--check']:
        assert set(p.stem for p in DEST.glob('*.lean'))==set(files)|{'Address'}
    elif sys.argv[1:]:raise SystemExit('usage: generate.py [--check]')
    h=hashlib.sha256()
    for name,value in files.items():
        path=DEST/(name+'.lean')
        if len(sys.argv)==1:path.write_bytes(value.encode())
        if path.read_bytes()!=value.encode():raise ValueError(name)
        h.update(name.encode()+b'\0'+hashlib.sha256(value.encode()).digest())
    print(len(files),sum(len(s.encode()) for s in files.values()),h.hexdigest())
