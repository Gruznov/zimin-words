"""Serial L8 cycle, adapted from tools/l2/worker.py. Use verification/run.sh."""
import os,platform,re,shutil,sys,subprocess,time,json
from pathlib import Path
import hashlib
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'l2'))
from checkpoint import Journal,atomic,read,sha,manifest
from supervise import guard
from measure import summary
from generate import sources
from export8 import PROJECT,streams,verify_log,config,PLAN,ROOTS
from audit8 import suite, ALLOW
from roots_l2 import ROOTS as LOW, HELPERS
from controls8 import upper
import psutil

if not __debug__:raise SystemExit('Python optimization forbidden')
action,state=sys.argv[1],Path(sys.argv[2])
record=read(state/'run.json')
mode=record['mode']
assert mode in ('full','smoke') and action in ('start','resume','verify')
verify=action=='verify'
assert PROJECT==Path.cwd()==state/'snapshot/lean-f37'
SRC=PROJECT.parent/'phase-01-last/candidate/witness.txt'
OBJ=PROJECT/'.lake/build/lib/lean'
PY=[sys.executable,'-B']
LEAN=['lean','-j1','-s','262144','-DElab.async=false']
CHECKER=Path(os.environ['LEAN4CHECKER']).resolve()
NANODA=Path(os.environ['NANODA']).resolve()
TOOLS=Path(os.environ['ZIMIN_KERNEL_TOOLS']).resolve()
def output(*args):return subprocess.check_output(args,text=True).strip()
def originals():
    root=PROJECT.parent
    orig=read(state/'original.json')
    paths=[root/p for p in orig]
    assert manifest(paths)=={str(root/p):v for p,v in orig.items()},'changed input'
    generated={'lean-f37/ZiminF37/'+s+'.lean' for s in ('Data','Spelling','Anchors')}
    actual={str(p.relative_to(root)) for p in root.rglob('*') if p.is_file() and '.lake' not in p.parts}
    assert set(orig)<=actual<=set(orig)|generated
    return sha(state/'original.json')
def environment():
    paths=[str(OBJ)]
    packages={}
    for pkg in read(PROJECT/'lake-manifest.json')['packages']:
        repo=Path(os.environ['F37_PACKAGES'])/pkg['name']
        assert output('git','-C',repo,'rev-parse','HEAD')==pkg['rev']
        assert not output('git','-C',repo,'status','--porcelain','--untracked-files=no')
        packages[pkg['name']]=pkg['rev']
        paths.append(str(repo/'.lake/build/lib/lean'))
    assert packages['mathlib']=='c44e0c8ee63ca166450922a373c7409c5d26b00b'
    paths.append(output('lean','--print-prefix')+'/lib/lean')
    os.environ['LEAN_PATH']=os.pathsep.join(paths)
    assert not any((Path(p)/m).exists() for p in paths[1:] for m in ['ZiminF37','ZiminF37.olean'])
    pins=read(TOOLS/'tools.json')
    assert pins['revisions']==dict(lean4checker='e11f65c651edd58d68ba260015d2bfde5102cd7f',
        lean4export='bae5a4a9c1cddec1fd97a82907cb5be9da884b2d',nanoda_lib='0da9f98feadd3a0a2ef4b3dbcf52a298a6fef929')
    for tool,rev in pins['revisions'].items():
        assert output('git','-C',TOOLS/tool,'rev-parse','HEAD')==rev
        assert not output('git','-C',TOOLS/tool,'status','--porcelain')
    assert pins['lean']['sha256']=='92c3d35b5bfaa5e0fea413a775d504cf46cd95e1345df61c2274f76779e7e023'
    assert pins['binaries']['checker']['sha256']=='4265f596843b1f2e9cce8bcd0a3d2015f1f6dbe4ef578b40fc6489317e2eabf9'
    assert pins['binaries']['exporter']['sha256']=='54cb92b81c853b1c59a78483dc3534b9b977df7041536242e498d5cf08b22176'
    assert Path(os.environ['LEAN4EXPORT']).resolve()==TOOLS/pins['binaries']['exporter']['path']
    assert all(sha(TOOLS/rec['path'])==rec['sha256'] for rec in pins['binaries'].values())
    assert CHECKER==TOOLS/pins['binaries']['checker']['path'] and NANODA==TOOLS/pins['binaries']['nanoda']['path']
    assert output('lean','--githash')=='6caaee842e9495688c1567e78c0e68dbb96942aa'
    assert sha(shutil.which('lean'))==pins['lean']['sha256']
    external=manifest(p for folder in paths[1:] for p in Path(folder).rglob('*.olean'))
    relative={str(Path(p).relative_to(TOOLS.parent)):v for p,v in external.items()}
    digest=hashlib.sha256(json.dumps(relative,sort_keys=True).encode()).hexdigest()
    assert len(external)==2361 and digest=='655ef1f60dcf65504a4bedeb729661eb53788669ee6a48df489976d9a783d801'
    return dict(external_sha256=digest,original=originals(),run=record,mode=mode,tools=pins,paths=paths,packages=packages,
                external=external,lean=LEAN,python=sys.version,interpreter=sha(sys.executable),
                psutil=psutil.__version__,platform=platform.platform())
identity=state/'inputs.json'
env=environment()
if not identity.exists() and not verify:atomic(identity,env)
assert read(identity)==env,'dependency or source fingerprint changed'
journal=Journal(state,identity,verify)
def step(label,cmd,timeout=1800,extra=(),cwd=PROJECT,check=None,expected=None):
    def act(d):
        args=[str(a).replace('@OUT@',str(d)) for a in cmd]
        os.chdir(cwd)
        try:guard(d,'task',args,timeout=timeout,expected=expected)
        finally:os.chdir(PROJECT)
        receipt=read(d/'task.json')
        assert receipt['rc']==(1 if expected else 0) and receipt['residual']==0
        if check:check(d)
    return journal.step(label,act,extra)
def stdout(d):return (d/'task.stdout').read_text()
def equal(d,p):
    if (d/'task.stdout').read_bytes()!=p.read_bytes():raise ValueError('output mismatch')
step('stop-controls',PY+['tools/l8/probe8.py','@OUT@'],timeout=60)
step('journal-controls',PY+['tools/l2/test_journal.py'])
l0=step('preflight',PY+['../lean-l0/preflight.py'],check=lambda d:equal(d,PROJECT.parent/'lean-l0/report.json'))
generated=[PROJECT/'ZiminF37'/(s+'.lean') for s in ['Data','Spelling','Anchors']]
g=step('generate',PY+['tools/generate.py'],extra=generated)
step('regenerate',PY+['tools/generate.py','--check'],check=lambda d:equal(d,g/'task.stdout'))
step('regenerate-l2',PY+['tools/l2/generate.py','--check'])
step('source-controls',PY+['tools/l2/controls.py'])
for p in [PROJECT/'ZiminF37.lean',*(PROJECT/'ZiminF37').rglob('*.lean')]:
    assert not re.search(r'\b(sorry|admit|sorryAx|axiom|native_decide|unsafe|partial|implemented_by|opaque)\b|decide\s*\+native',p.read_text()),p
mods=[]
objects=[]
def build(module):
    p=Path(module.replace('.','/'))
    obj=OBJ/p.with_suffix('.olean')
    obj.parent.mkdir(exist_ok=True,parents=True)
    label='build-'+module
    def act(d):
        staged=d/'new.olean'
        guard(d,'task',LEAN+['-o',staged,p.with_suffix('.lean')],timeout=1800)
        assert staged.stat().st_size>0
        assert not (d/'task.stderr').read_bytes(),module
        if 'warning:' in stdout(d):
            # Accepted L1 Literal.lean, unnecessarySeqFocus at line 22.
            assert module=='ZiminF37.Literal' and sha(d/'task.stdout')==(
                'f2e5c5ebaaf409a054ed8390587392d6712ca019bd215ba4decfb2a1f279b39c'),module
        staged.replace(obj)
    journal.step(label,act,[obj])
    mods.append(module)
    objects.append(obj)
for name in 'Words Semantics Window Normal CheckFree Cover Context SemanticControls Literal Data Anchors Spelling Pilot0 Pilot1 Pilot14 Pilot2789 Pilot3389 Ranges L1 Lower.Address'.split():
    build('ZiminF37.'+name)
def check_dump(d):
    assert (d/'letters').read_bytes()==(d/'chars').read_bytes()==SRC.read_bytes()
    assert sha(d/'table.pages')==json.loads(stdout(l0))['table']['packed_sha256']
dump=step('dump',LEAN+['--run','Dump.lean','@OUT@'],check=check_dump)
keys=step('keys',PY+['tools/keys.py',SRC])/'task.stdout'
def key_count(d):assert stdout(d).strip()=='1032687'
step('all-keys',LEAN+['--run','Access.lean',keys],check=key_count)
step('independent-keys',PY+['../review-lean-l1/anchors.py',SRC,dump/'table.pages',keys])
if mode == 'smoke':
    assert len(mods) == 20 and len(journal.labels) == 31
    assert environment() == env
    print('SMOKE PASS', len(journal.labels), journal.binding, flush=True)
    sys.exit(0)
for name in sources():
    build('ZiminF37.Lower.'+name)
build('ZiminF37.L2')

# Same upper topological order as the accepted L7 verifier. The intersection
# consists of just Words, Semantics and Window, already compiled above.
BASE = ["Words", "Semantics", "Window"]
UPSTREAM = """Occurrences Cut CutShort CutGeometry LabelCounts
Scan ScanTransition ScanSound ScanEndpoints ChainInterval
RepeatPiece ScanSpec ChainsPeriodic ChainStructure ChainAlignment Chains ChainLabels
Certified Windows Tails Repeats ReturnIndex WindowCharge Interface Final""".split()


PREVIOUS = "Potential Telescope Balance Marks Prices Sums Chains RankSix Coarse Final".split()
PRIOR = "Repeats Account Budgets Rows Final".split()
PAIRED = "Reverse Blocks Views Pieces Mirror Window Interval Reading Correspondence Payment Shift Final".split()
ORDER = "Table Vertex Space Doubles Star Reserve Final".split()
MODULES = (['ZiminF37.' + m for m in BASE] + ['ZiminF37.L3.' + m for m in UPSTREAM]
           + ['ZiminF37.L4.' + m for m in PREVIOUS] + ['ZiminF37.L5.' + m for m in PRIOR]
           + ['ZiminF37.L6.' + m for m in PAIRED] + ['ZiminF37.L7.' + m for m in ORDER])
assert set(mods)&set(MODULES)=={'ZiminF37.'+n for n in BASE}
for module in MODULES[3:]:
    build(module)
assert len(mods)==len(set(mods))==322

def own():
    return {str(p.relative_to(OBJ)):[p.stat().st_size,sha(p)] for p in OBJ.rglob('*.olean')}

def digest(items):
    return hashlib.sha256(json.dumps(items,sort_keys=True,separators=(',',':')).encode()).hexdigest()

# Compare every upstream object with the archived L2 + L7 receipts.
upstream=own()
new={'ZiminF37/Exact.olean','ZiminF37.olean'}
prior={n:v for n,v in upstream.items() if n not in new}
assert len(prior)==322 and digest(prior)=='e0def74e6381866a3d9584afae20fcbf9f9ed4df1a6098b09beb6da84df40661'
module='ZiminF37.Exact'
build(module)
build('ZiminF37')
installed=own()
assert set(OBJ.rglob('*.olean'))==set(objects) and len(installed)==324
assert set(installed)==set(prior)|new
assert {str(p.relative_to(PROJECT).with_suffix('')).replace('/','.') for p in
        (PROJECT/'ZiminF37').rglob('*.lean')}==set(mods[:-1])
details=suite(step,LEAN,mods[:-1],env['paths'][1:],PLAN)
regression=stdout(step('l8-Lower',LEAN+['tests/l8/Lower.lean']))
assert 'warning:' not in regression
lower={n:ax.split(', ') for n,ax in re.findall(r"^'([^']+)' depends on axioms: \[([^\]]+)\]$",regression,re.M)}
lower.update({n:[] for n in re.findall(r"^'([^']+)' does not depend on any axioms$",regression,re.M)})
assert set(lower)==set(LOW+HELPERS) and all(set(v)<=ALLOW for v in lower.values())
details['lower']=lower
step('negative-l2',PY+['tools/l2/negative.py','@OUT@/cases'])
controls=upper(step,LEAN,PY)
audit=dict(upper_controls=controls,review=details,modules=mods,objects=installed,upstream=digest(prior))
if not verify and not (state/'audit.json').exists():
    atomic(state/'audit.json',audit)
assert read(state/'audit.json')==audit

def replay(d):
    assert stdout(d).splitlines()==[f'replaying {module} with --fresh']
    assert not (d/'task.stderr').read_bytes()

assert own()==installed and environment()==env
fresh=step('fresh',[CHECKER,'--verbose','--fresh',module],timeout=39000,check=replay)
replay(fresh)
assert own()==installed
export=PY+['-I','tools/l8/export8.py']
out=step('prepare',export+['prepare',mode,'@OUT@/kernel'],timeout=5400)/'kernel'
logs={}
for rep in ('raw','checked'):
    assert streams(out)==read(out/'streams.json')
    assert read(out/rep/'full.nanoda.json')==config(rep)
    def ok(d):
        verify_log(out,rep,d/'task.stdout')
        assert not (d/'task.stderr').read_bytes()
    receipt=step(rep,[NANODA,'full.nanoda.json'],timeout=27000,cwd=out/rep,check=ok)
    ok(receipt)
    logs[rep]=dict(sha256=sha(out/rep/'full.ndjson'),declarations=read(out/(rep+'-pre.json'))['counts']['declarations'],
                   stdout=sha(receipt/'task.stdout'))
report=step('readback',export+['finish',mode,'@OUT@/report',out,dump],timeout=5400)/'report'
assert streams(out)==read(out/'streams.json')
assert read(report/'public.json')==read(out/'plan.json') and set(read(report/'public.json'))==set(PLAN)
assert own()==installed and environment()==env
assert len(journal.labels)==len(list(journal.done.glob('*.json')))==457
receipts=[read(Path(read(p)['attempt'])/'task.json') for p in sorted(journal.done.glob('*.json'))]
assert all(r['residual']==0 and r['rc']==int(bool(r['expected'])) and 'stop' not in r for r in receipts)
# Walk the entire chain again after the last command, including all stream files.
seal=Journal(state,identity,True)
for label in journal.labels:
    extra=[]
    if label=='generate':
        extra=generated
    elif label.startswith('build-'):
        extra=[OBJ/Path(label[6:].replace('.','/')).with_suffix('.olean')]
    seal.step(label,None,extra)
assert seal.binding==journal.binding
bound=dict(tree=record['tree'],revision=record['commit'],proof_module=module,
           public=sorted(PLAN),roots=sorted(ROOTS),fresh=True,modules=len(installed),
           chain=journal.binding,steps=len(journal.labels),audit=sha(state/'audit.json'),
           object_digest=digest(installed),object_bytes=sum(v[0] for v in installed.values()),
           nanoda=logs,streams=streams(out))
if not verify:
    resources=summary(state)
    result=dict(bound,verdict='VERIFIED',resources=resources,
                elapsed=time.time()-record['start'],completion=time.time())
    atomic(state/'result.json',result)
else:
    result=read(state/'result.json')
    assert all(result[k]==v for k,v in bound.items()) and result['resources']==summary(state)
print('VERIFIED CHECKPOINTS',len(journal.labels),journal.binding,flush=True)
