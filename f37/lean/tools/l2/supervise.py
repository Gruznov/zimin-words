"""One Linux subreaper per command. Include reparented and setsid descendants."""
import ctypes, json, os, platform, resource, signal, sys, time, subprocess, shutil
from pathlib import Path
import psutil

GiB=1024**3
def memory_available():
    memory=psutil.virtual_memory().available
    cap=limit('memory.max','max')
    if cap!='max':
        # The kernel can reclaim inactive file-backed pages under cgroup pressure.
        stats=dict(x.split() for x in limit('memory.stat','').splitlines())
        memory=min(memory, int(cap)-int(limit('memory.current','0'))+int(stats.get('inactive_file',0)))
    return memory

def limit(file,default):
    p=Path('/sys/fs/cgroup')/file
    return p.read_text().strip() if p.exists() else default

def guard(out, label, cmd, timeout=1800, expected=None, stdout=None):
    if platform.system()!='Linux' or sys.flags.optimize:
        raise RuntimeError('Linux without -O required')
    if ctypes.CDLL(None).prctl(36,1,0,0,0):
        raise RuntimeError('subreaper unavailable')
    self=psutil.Process()
    out.mkdir(exist_ok=True,parents=True)
    rss0=memory_available()
    cap=limit('memory.max','max')
    available=rss0
    stop=Path(os.environ['F37_STOP']) if 'F37_STOP' in os.environ else None
    rss_limit=min(7*GiB,available*4//5)
    free=shutil.disk_usage(out).free
    left=int(os.getenv('F37_DEADLINE','0'))-time.time()
    if 'F37_DEADLINE' in os.environ:
        timeout=min(timeout,left)
    start=time.monotonic()
    record=dict(label=label,command=list(map(str,cmd)),cpu=sorted(os.sched_getaffinity(0)),
                quota=limit('cpu.max','unknown'),mem_available=available,rss_limit=rss_limit,
                free=free,stack=resource.getrlimit(resource.RLIMIT_STACK),wall_limit=timeout,
                system=platform.platform(),utc=time.time(),cwd=os.getcwd())
    print('START',label,flush=True)
    (out/(label+'.start.json')).write_text(json.dumps(record)+'\n')
    assert free>2304*1024**2 and timeout>0 and rss_limit>1024**3
    def abort(sig,frame):
        raise InterruptedError(sig)
    signals=[signal.SIGTERM,signal.SIGINT,signal.SIGHUP]
    previous={s:signal.signal(s,abort) for s in signals}
    cpu_limit=timeout*1.1
    record.update(cpu_limit=cpu_limit,min_available=available,cgroup_cap=cap)
    peak=0
    cpu=0
    last=start-11
    before=resource.getrusage(resource.RUSAGE_CHILDREN)
    log=stdout or out/(label+'.stdout')
    err=out/(label+'.stderr')
    rc=None
    def descendants():
        return self.children(recursive=True)
    try:
        with log.open('xb') as a,err.open('xb') as b:
            p=subprocess.Popen(cmd,stdout=a,stderr=b)
            while True:
                rss=0
                active=0
                for c in descendants():
                    try:
                        rss+=c.memory_info().rss
                        active+=sum(c.cpu_times()[:4])
                    except psutil.NoSuchProcess: pass
                peak=max(peak,rss)
                cpu=max(cpu,active)
                wall=time.monotonic()-start
                remaining=memory_available()
                record['min_available']=min(remaining,record['min_available'])
                if time.monotonic()-last>=10:
                    last=time.monotonic()
                    tmp=out/(label+'.heartbeat.tmp')
                    tmp.write_text(json.dumps(dict(pid=p.pid,utc=time.time(),wall=wall,cpu=cpu,rss=rss,
                                                   peak=peak,free=free,available=remaining))+'\n')
                    tmp.replace(out/(label+'.heartbeat.json'))
                if stop and stop.exists():raise InterruptedError('stop requested')
                if remaining<GiB or cpu>cpu_limit:raise RuntimeError('available RAM or CPU limit')
                free=min(free,shutil.disk_usage(out).free)
                if rss>rss_limit or free<2304*1024**2 or time.monotonic()-start>timeout:
                    raise RuntimeError('stop: memory, disk or wall limit')
                pid,status,usage=os.wait4(p.pid,os.WNOHANG)
                if pid:
                    rc=p.returncode=os.waitstatus_to_exitcode(status)
                    record['kernel_maxrss']=usage.ru_maxrss*1024
                    break
                time.sleep(.25)
            # Reap already exited workers reparented to this subreaper (e.g. Git).
            record['adopted']=[]
            while True:
                try: child,code=os.waitpid(-1,os.WNOHANG)
                except ChildProcessError: break
                if child==0: raise RuntimeError('live residual descendants')
                record['adopted'].append([child,os.waitstatus_to_exitcode(code)])
            if any(code for _,code in record['adopted']):
                raise RuntimeError('failed orphan worker')
            if expected:
                assert rc>0 and expected in log.read_text()+err.read_text(), 'missing controlled failure'
            elif rc!=0:
                if not stdout: print(log.read_text(errors='replace')[-1600:])
                print(err.read_text(errors='replace')[-1600:])
                raise RuntimeError(f'{label} failed, rc={rc}')
    except BaseException as e:
        record['stop']=repr(e)
        raise
    finally:
        for s in signals: signal.signal(s,signal.SIG_IGN)
        while True:
            for c in descendants():
                try: c.kill()
                except psutil.NoSuchProcess: pass
            try:
                if os.waitpid(-1,os.WNOHANG)[0]==0: time.sleep(.02)
            except ChildProcessError: break
        for s,v in previous.items(): signal.signal(s,v)
        after=resource.getrusage(resource.RUSAGE_CHILDREN)
        record.update(rc=rc,wall=time.monotonic()-start,rss=peak,min_free=free,
                      cpu_s=after.ru_utime+after.ru_stime-before.ru_utime-before.ru_stime,
                      residual=len(descendants()),expected=expected)
        (out/(label+'.json')).write_text(json.dumps(record)+'\n')
        print('END',label,rc,round(record['wall'],2),peak,flush=True)
if __name__=='__main__':
    guard(Path(sys.argv[1]),sys.argv[2],sys.argv[3:])
