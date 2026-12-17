"""Generate Lean data from the accepted literal and L0 packing, with no search."""
import hashlib
import sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parent/'lean-l0'))
import preflight as l0

def tree(xs, fn='.join'):
    if len(xs) == 1:
        return xs[0]
    m = len(xs)//2
    return f'({fn} {tree(xs[:m], fn)} {tree(xs[m:], fn)})'

def chunk(i):
    return f'chunk{i:04d}'

def assemble():
    # Keep whole subtrees opaque to append reassociation at the five cuts.
    data, proof, top = [], [], []
    special = {0, 1, 2, 14, 15, 2789, 2790, 3389}
    def node(lo, hi):
        if hi-lo == 1:
            return chunk(lo)
        mid = (lo+hi)//2
        value = f'(.join {node(lo,mid)} {node(mid,hi)})'
        if hi-lo < 32:
            return value
        name = f'span{lo}_{hi}'
        data.append(f'def {name} : PackedTree := {value}')
        return name
    i=0
    while i<3390:
        end = i+1 if i in special else min(j for j in special if j>i)
        top.append(node(i,end))
        i=end
    data.extend(['def literalTree : PackedTree := '+tree(top),
                 'def witness : List Letter := literalTree.word',
                 'def source : String := String.mk literalTree.chars'])
    for i in sorted(special):
        n = chunk(i)
        proof.append(f'''theorem {n}_length : {n}.word.length = {524 if i==3389 else 512} := by
  rw [PackedTree.word_length]
  rfl''')
    for i in l0.PILOTS:
        j = top.index(chunk(i))
        left = top[:j]
        right = top[j+2:]
        def word(xs):
            return tree(xs,'PackedTree.join')+'.word' if xs else '([] : List Letter)'
        stmt = f'witness.drop {512*i} = {chunk(i)}.word'
        intro = ''
        if i!=3389:
            stmt = f'∃ rest : List Letter, {stmt} ++ ({chunk(i+1)}.word ++ rest)'
            intro = f'  refine ⟨{word(right)}, ?_⟩\n'
        size = 'rw [PackedTree.word_length]\n    rfl' if left else 'rfl'
        proof.append(f'''theorem witness_drop_{i:04d} : {stmt} := by
{intro}  apply drop_prefix (p := {word(left)})
  · simp only [witness, literalTree, PackedTree.word_join, List.append_assoc, List.nil_append]
  · {size}''')
    return data,proof

def table(label,pages):
    defs = []
    # Combine four consecutive L0 pages per numeral, retaining the padded high zeros.
    groups = [sum(x << (672*j) for j,x in enumerate(pages[i:i+4])) for i in range(0,len(pages),4)]
    def emit(lo,hi):
        if hi == lo+1:
            return f'(.page {groups[lo]})'
        mid=(lo+hi)//2
        value=f'(.branch {mid} {emit(lo,mid)} {emit(mid,hi)})'
        if hi-lo<24:
            return value
        name=f'{label}_{lo}_{hi}'
        defs.append(f'def {name} : AnchorPages := {value}')
        return name
    root=emit(0,len(groups))
    defs.append(f'def {label} : AnchorPages := {root}')
    return defs

def write(name,imports,body):
    target=ROOT/'ZiminF37'/(name+'.lean')
    header=''.join('import ZiminF37.'+m+'\n' for m in imports)
    s=header+'\nnamespace ZiminF37\n\n-- Generated from PHASE-01-LAST by tools/generate.py.\n\n'
    s+='\n\n'.join(body)+'\n\nend ZiminF37\n'
    if '--check' in sys.argv:
        l0.require(target.read_bytes()==s.encode(),name+' differs')
    else:
        target.write_bytes(s.encode())
    print(name,len(s.encode()),hashlib.sha256(s.encode()).hexdigest(),flush=True)

def main():
    w=(ROOT.parent/'phase-01-last/candidate/witness.txt').read_bytes()
    l0.validate(w)
    defs=[]
    for i in range(3390):
        part=w[512*i:512*(i+1) if i<3389 else None]
        body=tree([f'(.leaf {n} {v})' for n,v in l0.pack_literal(part)])
        defs.append(f'def {chunk(i)} : PackedTree := {body}')
    topology,cut_proofs=assemble()
    write('Data',['Literal'],defs+topology)
    write('Spelling',['Data'],['''set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

theorem witness_spelling : witness.map encodeLetter = source.toList :=
  literalTree.spelling

theorem witness_length : witness.length = 1735692 := by
  change literalTree.word.length = 1735692
  rw [PackedTree.word_length]
  rfl

theorem literal_canonical : literalTree.canonical = true := by
  decide +kernel

private theorem drop_prefix {n : Nat} {w p tail : List Letter}
    (hw : w = p ++ tail) (hp : p.length = n) : w.drop n = tail := by
  rw [hw]
  exact List.drop_left' hp''']+cut_proofs)
    first,stats=l0.scan(w)
    seeds,positions=l0.table({l0.key(b):a for b,a in first.items()},262133,1376923)
    print(stats)
    write('Anchors',['Semantics'],['''inductive AnchorPages where
  | page (data : Nat)
  | branch (cut : Nat) (left right : AnchorPages)

def AnchorPages.pageAt (i : Nat) : AnchorPages → Nat
  | .page data => data
  | .branch cut left right => if i < cut then left.pageAt i else right.pageAt i

def AnchorPages.get (t : AnchorPages) (i : Nat) : Nat :=
  (t.pageAt (i / 128) >>> (21 * (i % 128))) % 2097152''']+
          table('seeds',l0.pages(seeds))+table('positions',l0.pages(positions))+['''def lookupAnchor (seeds positions : AnchorPages) (block : List Letter) : Nat :=
  let key := block.foldl (fun k x => 7 * k + x.val) 1
  let seed := seeds.get (key % 262133)
  positions.get (key * (1 + 11400714819323198485 * seed) % 170141183460469231731687303715884105727 % 1376923)

def anchor (block : List Letter) : Nat :=
  lookupAnchor seeds positions block'''])

if __name__=='__main__':
    main()
