"""Read the actual interval proof in order, directly from the two L2 kernel inputs.
No generator, project Python parser or source-level index is used. Python 3.11+.
Run with the kernel directory as the sole argument.
"""
import hashlib
import json
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('assertions required')
Z = 'ZiminF37.'
L = Z+'Lower.'
N = 1735692
OLD = {0,1,14,2789,3389}


def inspect(path, mode="full"):
    names = ['']
    terms, decl, kind = [], {}, {}
    digest = hashlib.sha256()
    with open(path,'rb') as src:
        for line in src:
            digest.update(line)
            row = json.loads(line)
            if 'in' in row:
                assert row.pop('in') == len(names)
                (_,v), = row.items()
                names.append((names[v['pre']]+'.'+str(v.get('i',v.get('str')))).lstrip('.'))
            elif 'ie' in row:
                assert row.pop('ie') == len(terms)
                (expr,) = row.items()
                terms.append(expr)
            elif 'thm' in row or 'def' in row:
                (k,v), = row.items()
                name = names[v['name']]
                assert name not in decl
                decl[name] = v
                kind[name] = k

    def c(i):
        k,v = terms[i]
        assert k=='const',(i,k)
        return names[v['name']]

    def spine(i, name=None, length=None):
        args=[]
        while terms[i][0]=='app':
            node=terms[i][1]
            args.append(node['arg'])
            i=node['fn']
        op=c(i)
        if name is not None:
            assert name==op,(name,op)
        if length is not None:
            assert length==len(args),(op,length,len(args))
        return op,args[::-1]

    def call(i,name,n):
        return spine(i,name,n)[1]

    def nat(i):
        ty,num,inst=call(i,'OfNat.ofNat',3)
        assert c(ty)=='Nat' and call(inst,'instOfNatNat',1)==[num]
        k,v=terms[num]
        assert k=='natVal' and str(int(v))==v and int(v)>=0
        return int(v)

    def refs(i):
        stack,done,found=[i],set(),set()
        while stack:
            t=stack.pop()
            if t in done:
                continue
            done.add(t)
            k,v=terms[t]
            if k=='const':
                found.add(c(t))
            elif isinstance(v,dict):
                stack.extend(v[key] for key in ('body','type','value','fn','arg','struct') if key in v)
        return found

    def value(name):
        assert kind[name]=='thm',name
        return decl[name]['value']

    parts=[Z+f'chunk{i:04d}' for i in range(3390)]
    # The independent literal decoder verifies all chunk contents and the true tree.
    # Check that the alias tree used in position proofs has precisely the same shape.
    def tree(t):
        if terms[t][0]=='const':
            sym=c(t)
            if sym in partset:return sym
            assert sym.startswith((Z+'span',L+'tree')) and kind[sym]=='def'
            return tree(decl[sym]['value'])
        a,b=call(t,Z+'PackedTree.join',2)
        return (tree(a),tree(b))
    partset=set(parts)
    sizes,places={},{}
    def size(name):
        if name in sizes:return sizes[name]
        ty,x,n=call(decl[name]['type'],'Eq',3)
        assert c(ty)=='Nat'
        t=c(call(x,Z+'PackedTree.count',1)[0])
        width=nat(n)
        if t in partset:
            assert width==(524 if t==parts[-1] else 512)
        else:
            a,b,u,v,ha,hb=call(value(name),L+'countPair',6)
            assert call(decl[t]['value'],Z+'PackedTree.join',2)==[a,b]
            assert size(c(ha))==(c(a),nat(u)) and size(c(hb))==(c(b),nat(v))
            assert width==nat(u)+nat(v)
        sizes[name]=(t,width)
        return sizes[name]

    def placed(name):
        if name in places:return places[name]
        start,t=call(decl[name]['type'],L+'Placed',2)
        pos,sub=nat(start),c(t)
        op,args=spine(value(name))
        if op==L+'origin':
            assert len(args)==2 and pos==0 and args[0]==t
            assert tree(t)==tree(decl[Z+'literalTree']['value'])
        else:
            i,parent=placed(c(args[-1]))
            a,b=call(decl[parent]['value'],Z+'PackedTree.join',2)
            assert nat(args[0])==i
            if op==L+'leftAt':
                assert args[1:-1]==[a,b] and t==a and pos==i
            else:
                assert op==L+'rightAt' and args[2:-2]==[a,b] and t==b
                assert size(c(args[-2]))==(c(a),nat(args[1])) and pos==i+nat(args[1])
        places[name]=(pos,sub)
        return places[name]

    def header(args):
        assert c(args[0])==Z+'Letter'
        assert nat(call(args[1],'instDecidableEqFin',1)[0])==7
        assert c(args[2])==Z+'anchor'

    def eqtrue(name,checker='coveredStarts'):
        ty,v,yes=call(decl[name]['type'],'Eq',3)
        assert c(ty)=='Bool' and c(yes)=='Bool.true'
        args=call(v,Z+checker,6)
        header(args)
        return nat(args[4]),nat(args[3]),args[5]

    def global_span(name):
        start,width,w=eqtrue(name)
        ty,num,word=call(w,'List.drop',3)
        assert c(ty)==Z+'Letter' and nat(num)==start and c(word)==Z+'witness'
        assert width>0 and 0<=start<start+width<=N
        return start,width

    def one_piece(t):
        return c(call(t,Z+'PackedTree.word',1)[0])

    checked, joins, leaves, buffers = set(), [], [], []
    def leaf(name,i,n):
        idx=i//512
        assert i==512*idx and n==(524 if idx==3389 else 512)
        expect=Z+f'pilot{idx}' if idx in OLD else L+f'range{idx:04d}'
        assert name==expect,(name,expect)
        if idx in OLD:
            direct=refs(value(name))
            assert Z+f'witness_drop_{idx:04d}' in direct
            tail=Z+('terminal' if idx==3389 else f'buffered{idx}')
            (buf,)=[s for s in direct if s.startswith('_private.') and s.endswith('.'+tail)]
            if idx!=3389:
                assert Z+'coveredStarts_of_strict' in direct
        else:
            a=call(value(name),L+'ofBuffer',7)
            assert nat(a[0])==i and [c(a[1]),c(a[2])]==parts[idx:idx+2]
            assert placed(c(a[3]))==(i,parts[idx])
            assert placed(c(a[4]))==(i+512,parts[idx+1])
            assert size(c(a[5]))==(parts[idx],512)
            buf=c(a[6])
            assert buf.endswith('.'+L+f'buffer{idx:04d}')
        start,width,t=eqtrue(buf,'coveredStarts' if idx==3389 else 'strictStarts')
        assert (start,width)==(i,n)
        if idx==3389:
            assert one_piece(t)==parts[-1]
        else:
            args=call(t,'HAppend.hAppend',6)
            assert list(map(one_piece,args[-2:]))==parts[idx:idx+2]
        reflected=c(value(buf))
        assert decl[reflected]['type']==decl[buf]['type']
        x=call(value(reflected),'of_decide_eq_true',3)
        assert x[0]==decl[buf]['type']
        buffers.append(reflected)
        leaves.append((i,i+n,name))

    def traverse(name,depth):
        assert name not in checked,('duplicate',name)
        checked.add(name)
        i,n=global_span(name)
        body=value(name)
        if terms[body][0]=='app' and spine(body)[0]==L+'join':
            a=call(body,L+'join',5)
            start,x,y=map(nat,a[:3])
            left,right=map(c,a[3:])
        else:
            leaf(name,i,n)
            return depth
        assert start==i and x+y==n
        assert global_span(left)==(i,x) and global_span(right)==(i+x,y),(name,left,right)
        joins.append((name,i,x,y,left,right))
        return max(traverse(left,depth+1),traverse(right,depth+1))

    if mode=='l1':
        for k in sorted(OLD):traverse(Z+f'pilot{k}',0)
        return dict(sha256=digest.hexdigest(),pilots=len(leaves),starts=sum(y-x for x,y,_ in leaves))
    assert {L+'stepAt',Z+'coveredStarts_of_strict'} <= refs(value(L+'ofBuffer'))
    assert Z+'coveredStarts_compose' in refs(value(L+'join'))
    if mode=='pilot':
        for k in (2,1694,3385):
            name=L+f'span{k:04d}_{k+4:04d}'
            assert global_span(name)==(512*k,2048)
            traverse(name,0)
        assert len(leaves)==len(set(buffers))==12 and len(joins)==9
        return dict(sha256=digest.hexdigest(),leaves=leaves,joins=joins,places=len(places))
    # Start at the proof value. The type alone would not show how it was proved.
    f=call(value(Z+'witness_free'),Z+'free_of_covered',5)
    assert list(map(c,f[-3:]))==[Z+'witness',Z+'anchor',Z+'witness_checked']
    a=call(value(c(f[-1])),Z+'covered_of_starts',8)
    header(a)
    assert nat(a[3])==N and nat(a[4])==0 and c(a[5])==Z+'witness'
    assert c(a[6])==Z+'witness_all_starts'
    assert Z+'witness_exhausted' in refs(a[7])
    assert Z+'coverage_length' in refs(value(Z+'witness_exhausted'))
    assert Z+'witness_length' in refs(value(Z+'coverage_length'))
    _,end,empty=call(decl[Z+'witness_exhausted']['type'],'Eq',3)
    alpha,num,w=call(end,'List.drop',3)
    assert c(alpha)==Z+'Letter' and nat(num)==N and c(w)==Z+'witness'
    assert call(empty,'List.nil',1)==[alpha]
    root=c(value(Z+'witness_all_starts'))
    assert global_span(root)==(0,N)
    depth=traverse(root,0)
    assert len(joins)==3389 and len(leaves)==len(set(buffers))==3390
    assert sum(b-a for a,b,_ in leaves)==N and leaves[-1][1]==N
    assert all(x[1]==y[0] for x,y in zip(leaves,leaves[1:]))
    for k in ('lower_bound','lower_bound_morphic','free_prefix'):
        assert Z+'witness_free' in refs(value(Z+k))
    for k in ('lower_bound','lower_bound_morphic'):
        assert c(call(value(Z+k),'Exists.intro',4)[2])==Z+'witness'
    assert depth==12
    return dict(sha256=digest.hexdigest(),root=root,first=leaves[0],last=leaves[-1],
                ordered_leaves=len(leaves),actual_starts=sum(b-a for a,b,_ in leaves),
                strict_pairs=len(leaves)-1,true_tail=1,joins=len(joins),max_depth=depth,
                sequence_length=len(parts),positions=len(places),lengths=len(sizes),reflected_proofs=len(set(buffers)),
                order_sha256=hashlib.sha256(json.dumps([leaves,joins,buffers],separators=(',',':')).encode()).hexdigest())


if __name__=='__main__':
    folder,mode=Path(sys.argv[1]),sys.argv[2]
    raw,checked=[inspect(folder/k/'full.ndjson',mode) for k in ('raw','checked')]
    assert {**raw,'sha256':None}=={**checked,'sha256':None}
    print(json.dumps(dict(raw=raw,checked=checked),indent=2))
