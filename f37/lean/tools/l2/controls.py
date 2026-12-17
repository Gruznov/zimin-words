"""Read the emitted proof text without the generator. These are engineering checks only."""
from pathlib import Path
import hashlib,json,re,sys

ROOT=Path(__file__).resolve().parents[2]
BASE=ROOT/'ZiminF37'
SRC=ROOT.parent/'phase-01-last/candidate/witness.txt'
def check(b,why):
    if not b:raise ValueError(why)
def parse():
    text='\n'.join(p.read_text() for p in sorted((BASE/'Lower').glob('*.lean')))
    spans={}
    for name,n,i,j,body in re.findall(r'theorem ((?:span|range)\w+) : coveredStarts anchor (\d+) (\d+) \(witness.drop (\d+)\) = true :=\n  ([^\n]+)',text):
        check(i==j and name not in spans,'suffix/duplicate')
        spans[name]=(int(i),int(n),body.split())
    buf={int(k):(int(i),int(a),int(b)) for k,i,a,b in re.findall(
        r'private theorem buffer(\d+) : strictStarts anchor 512 (\d+) \(chunk(\d+).word \+\+ chunk(\d+).word\) = true := by\n  decide \+kernel',text)}
    check(len(buf)==3385,'buffers')
    seen=set()
    def walk(name,depth=0):
        check(name not in seen and depth<=12,'duplicate/depth')
        seen.add(name)
        if name.startswith('pilot'):
            k=int(name[5:])
            check(k in [0,1,14,2789,3389],'unknown pilot')
            return [(k,k*512,524 if k==3389 else 512,k+1,'anchor',k==3389)]
        i,n,argv=spans[name]
        if argv[0]=='join':
            a,x,y=map(int,argv[1:4])
            l,r=walk(argv[4],depth+1),walk(argv[5],depth+1)
            check(i==a==l[0][1] and r[0][1]==i+x and n==x+y and x==sum(t[2] for t in l)
                  and y==sum(t[2] for t in r),'join operands')
            return l+r
        k=int(name[5:])
        pair=f'{k:04d}_{k+1:04d}'
        check(argv==['ofBuffer',str(i),f'chunk{k:04d}',f'chunk{k+1:04d}','at'+pair,
                     f'at{k+1:04d}_{k+2:04d}','size'+pair,f'buffer{k:04d}'],'leaf operands')
        check(buf[k]==(i,k,k+1),'buffer')
        return [(k,i,n,k+1,'anchor',False)]
    return walk('span0000_3390')

def validate(rows):
    for j,(k,i,n,b,anchor,terminal) in enumerate(rows):
        check(k==j,'order')
        check(i==j*512,'offset')
        check(n==(524 if j==3389 else 512),'width')
        check(b==k+1,'next buffer')
        check(anchor=='anchor','anchor')
        check(terminal==(j==3389),'terminal')
    check(len(rows)==3390 and sum(x[2] for x in rows)==1735692,'total')

def main():
    rows=parse()
    validate(rows)
    cases={'missing':rows[:21]+rows[22:],'duplicate':rows[:21]+[rows[20]]+rows[22:],
           'swap':rows[:21]+rows[21:23][::-1]+rows[23:]}
    for label,i,j,val in [('offset',20,1,10241),('width',20,2,511),('truncated',20,3,None),
                          ('anchor',20,4,'badAnchor'),('tail',3389,5,False),('length',3389,2,523)]:
        bad=list(rows)
        item=list(rows[i])
        item[j]=val
        bad[i]=tuple(item)
        cases[label]=bad
    rejected={}
    for name,items in cases.items():
        try:validate(items)
        except ValueError as e:rejected[name]=str(e)
        else:raise RuntimeError('accepted '+name)
    sys.path.insert(0,str(ROOT.parent/'lean-l0'))
    import preflight
    word=SRC.read_bytes()
    preflight.validate(word)
    try:preflight.validate(bytes([97+(word[0]-96)%7])+word[1:])
    except ValueError as e:
        check(str(e)=='SHA-256','wrong rejection')
        rejected['letter']='identity only'
    else:raise RuntimeError('word mutation accepted')
    print(json.dumps(dict(ranges=len(rows),starts=sum(x[2] for x in rows),rejected=rejected,
          ordered_sha256=hashlib.sha256(json.dumps(rows).encode()).hexdigest()),indent=2))
if __name__=='__main__':main()
