"""Lean term rejections against real L2 trial certificates, outside the proof closure."""
from pathlib import Path
import json,sys,subprocess,os
dest=Path(sys.argv[1]).resolve()
dest.mkdir()
local='--init' in sys.argv
header=('import Calibration\n' if local else 'import ZiminF37.Lower.Calibration\n')+'open ZiminF37 ZiminF37.Lower\n'
cases={
'good':(1024,1024,'join 1024 512 512 range0002 range0003'),
'omission':(1024,1024,'join 1024 512 512 range0002 range0004'),
'duplicate':(1024,1024,'join 1024 512 512 range0002 range0002'),
'swap':(1024,1024,'join 1024 512 512 range0003 range0002'),
'offset':(1025,512,'range0002'),
'width':(1024,511,'range0002')}
if not local:
    cases.update(tail=(1735168,512,'pilot3389'),length=(0,1735691,'witness_all_starts'),
                 repeatL1=(0,1024,'join 0 512 512 pilot0 pilot0'))
    header=header.replace('ZiminF37.Lower.Calibration','ZiminF37.L2')
for name,(i,n,term) in cases.items():
    p=dest/(name+'.lean')
    p.write_text(header+f'example : coveredStarts anchor {n} {i} (witness.drop {i}) = true := by\n  with_reducible exact {term}\n')
    cmd=['lean','-j1','-s','262144','-DElab.async=false',str(p)]
    proc=subprocess.run(cmd,capture_output=True,timeout=90)
    log=proc.stdout+proc.stderr
    (dest/(name+'.log')).write_bytes(log)
    print(json.dumps(dict(name=name,rc=proc.returncode,command=cmd)))
    if name=='good':
        assert proc.returncode==0,log[-600:]
    else:
        assert proc.returncode==1 and b'type mismatch' in log.lower() and b'error:' in log,log[-600:]
