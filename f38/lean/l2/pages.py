"""Generate L2 in constructor order. A page is local to one walk."""
import hashlib
import json
from pathlib import Path
import sys
from collections import Counter

root=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(root/'tools/generator'))
import pack
assert __debug__
out=root/'ZiminF38/L2/Data'
def sha(data):
    return hashlib.sha256(data).hexdigest()

def packet(data,first,n,tag):
    rows=data[first:first+n]
    buf=bytearray()
    bits=[0,0,0]
    weight=0
    count=0
    work=0
    for i,row in enumerate(rows,first):
        s,t,r,d=row
        assert i==first or data[i-1][3]==s
        assert (i<31440)==(first<31440)
        weight+=(56 if i<31440 else 1)*pack.width(t)
        buf.extend(pack.packed(i,row).to_bytes(19,'little'))
        keys=pack.keys(row)
        count+=len(keys)
        work+=sum(map(len,keys.values()))**2
        for k in keys:
            loc=pack.code(k)
            if i<31440:
                assert not bits[0]>>loc&1
                bits[0]|=1<<loc
            else:
                j=pack.exact(k)
                assert not bits[1]>>j&1
                bits[1]|=1<<j
                bits[2]|=1<<loc
    assert len(buf)==19*n
    entry=dict(tag=tag,n=n,first=first,sha256=sha(buf),
               bits=[sha(x.to_bytes(20000,'little')) for x in bits],
               start=pack.encode(rows[0][0]),end=pack.encode(rows[-1][3]),
               weight=weight,groups=count,pairs=work)
    return entry,bytes(buf),bits

def layout(data):
    yield 0,31440,16
    i=31440
    while i<len(data):
        r=data[i][2]
        n={1:112,2:1344,3:384,6:8}[r]
        assert all(x[2]==r for x in data[i:i+n])
        assert data[i][0]==data[i+n-1][3]
        yield i,n,8 if r==6 else 32
        i+=n
    assert i==len(data)==52096

def main():
    data=pack.rows()
    out.mkdir(parents=True,exist_ok=False)
    pages=[]
    walks=[]
    blocks=[]
    stream=hashlib.sha256()
    full=[0,0,0]
    lines=[]
    def flush():
        if not lines:
            return
        mod=f'B{len(blocks):04d}'
        text='''import ZiminF38.Packet
namespace ZiminF38.L2
open Pilot Packed Bridge
set_option maxHeartbeats 0
set_option maxRecDepth 8192
'''+'\n'.join(lines)+'\nend ZiminF38.L2\n'
        path=out/(mod+'.lean')
        path.write_text(text, encoding='utf-8', newline='\n')
        block=pages[len(pages)-len(lines):]
        for x in block:
            x['module']=mod
        blocks.append(dict(module=mod,sha256=sha(path.read_bytes()),
                           tags=[x['tag'] for x in block],pairs=sum(x['pairs'] for x in block)))
        lines.clear()
    for pos,length,size in layout(data):
        begin=len(pages)
        for i in range(pos,pos+length,size):
            n=min(size,pos+length-i)
            tag=f'{len(pages):04d}'
            p,buf,bits=packet(data,i,n,tag)
            assert all(not(full[j]&bits[j]) for j in (0,1))
            for j in range(3):
                full[j]|=bits[j]
            stream.update(buf)
            body=f'''def v{tag} : Nat := {int.from_bytes(buf,"little"):#x}
def o{tag} : Inventory := ⟨{','.join(map(hex,bits))}⟩
theorem p{tag} : check (page {n} v{tag}) o{tag} = true := by decide +kernel
theorem g{tag} : guardPage {n} v{tag} = true := by decide +kernel
theorem c{tag} : Certified (rows {n} v{tag}) o{tag} := certify_page p{tag} g{tag}
'''
            pages.append(p)
            lines.append(body)
            if len(lines)==12:
                flush()
        walks.append([begin,len(pages)])
    flush()
    assert len(walks)==758 and sum(x['n'] for x in pages)==52096
    assert [x.bit_count() for x in full]==[150960,55216,986]
    assert not full[0]&full[2] and sum(x['weight'] for x in pages)==27595496
    assert stream.hexdigest()=='373b142b3583ea34cd01f274a8f054effff76ab66228274943d4a9e122c5607d'
    info=dict(pages=pages,walks=walks,blocks=blocks,rows_sha256=stream.hexdigest())
    path=root/'layout.json'
    path.write_text(json.dumps(info,sort_keys=True,separators=(',',':'))+'\n',encoding='utf-8',newline='\n')
    print('PASS data',len(blocks),'blocks',len(pages),'pages',sorted(Counter(x['n'] for x in pages).items()),
          'walks',len(walks),'layout',sha(path.read_bytes()),flush=True)
if __name__=='__main__':
    main()
