"""Atomic journal for a serial chain. Failed commands never produce a completion marker."""
from pathlib import Path
import os,json,time,uuid,hashlib,fcntl

def sha(p):
    h=hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda:f.read(1024**2),b''):h.update(b)
    return h.hexdigest()
def manifest(paths):
    result={}
    for path in paths:
        path=Path(path).absolute()
        if path.is_symlink() or not path.exists():raise ValueError(str(path))
        for p in (sorted(path.rglob('*')) if path.is_dir() else [path]):
            if p.is_symlink():raise ValueError(str(p))
            if p.is_file():result[str(p)]=[p.stat().st_size,sha(p)]
    return result
def atomic(path,data):
    tmp=path.with_name(path.name+'.'+uuid.uuid4().hex)
    with tmp.open('x') as out:
        json.dump(data,out,sort_keys=True,indent=2)
        out.write('\n')
        out.flush()
        os.fsync(out.fileno())
    tmp.replace(path)
    d=os.open(path.parent,os.O_RDONLY)
    try:os.fsync(d)
    finally:os.close(d)
def read(p):return json.loads(p.read_bytes())
def lock(p):
    fd=p.open('a+')
    try:fcntl.flock(fd,fcntl.LOCK_EX|fcntl.LOCK_NB)
    except BlockingIOError:
        fd.close()
        raise
    return fd

class Journal:
    def __init__(self,state,identity,verify=False):
        self.state=state
        self.verify=verify
        self.done=state/'done'
        self.done.mkdir(exist_ok=True)
        self.binding=sha(identity)
        self.labels=[]
    def step(self,label,act,extra=()):
        if label in self.labels:raise ValueError('repeated step '+label)
        self.labels.append(label)
        marker=self.done/(f'{len(self.labels):04d}-'+label+'.json')
        if marker.is_file():
            rec=read(marker)
            directory=Path(rec['attempt'])
            if rec['input']!=self.binding or rec['files']!=manifest([directory,*extra]):
                raise RuntimeError('checkpoint incompatible: '+label)
        else:
            if self.verify:raise RuntimeError('first incomplete step: '+label)
            if (self.state/'STOP').exists():raise InterruptedError('stop')
            directory=self.state/'attempts'/(label+'-'+uuid.uuid4().hex[:12])
            directory.mkdir(parents=True)
            progress=dict(step=label,attempt=str(directory),input=self.binding,start=time.time())
            atomic(self.state/'current.json',progress)
            atomic(directory/'begin.json',progress)
            try:
                act(directory)
                files=manifest([directory,*extra])
                atomic(marker,dict(progress,end=time.time(),files=files))
            except BaseException as e:
                atomic(directory/'interrupted.json',dict(error=repr(e),utc=time.time()))
                raise
        self.binding=sha(marker)
        return directory
