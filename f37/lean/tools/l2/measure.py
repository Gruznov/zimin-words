"""Use only outer receipts. Development estimates are planning scenarios, not bounds."""
import json
from pathlib import Path
from checkpoint import read

def summary(state):
    all_runs=list((state/'attempts').iterdir())
    successes={Path(read(p)['attempt']) for p in (state/'done').glob('*.json')}
    incomplete=[]
    attempts=[]
    for d in sorted(all_runs):
        if not (d/'task.json').exists():
            incomplete.append(d.name)
            continue
        r=read(d/'task.json')
        attempts.append(dict(attempt=d.name,completed=d in successes,**{k:r[k] for k in
            ('cpu_s','wall','rss','min_free','min_available','rc','residual','kernel_maxrss') if k in r}))
    return dict(cpu_s=sum(r['cpu_s'] for r in attempts),wall_s=sum(r['wall'] for r in attempts),
        peak_rss=max(r['rss'] for r in attempts),min_disk_free=min(r['min_free'] for r in attempts),
        total_incomplete=bool(incomplete),missing_receipts=incomplete,attempts=attempts)
def estimate(report,streams):
    t={r['attempt'].rsplit('-',1)[0]:max(r['cpu_s'],r['wall']) for r in report['attempts'] if r['completed']}
    trials=sum(v for k,v in t.items() if k.startswith('build-ZiminF37.Lower.Trial'))
    joins=t['build-ZiminF37.Lower.Calibration']
    fixed=sum(t.values())-trials-joins-t['fresh']-t['raw']-t['checked']
    # Pilot includes fixed replay/export cost. Use F37 L1 measurements for slopes.
    scale=max(1,(trials/12)/4.3,t['fresh']/500,t['raw']/75,t['checked']/75)
    stages=dict(fixed_s=fixed,build_s=trials*3385/12,joins_s=joins*3389/9,
                fresh_s=t['fresh']+3373*5.1*scale,raw_s=t['raw']+3373*3.14*scale,
                checked_s=t['checked']+3373*3.14*scale)
    return dict(stages=stages,per_range=trials/12,scale=scale,streams=streams,
          hours_with_reserve=sum(stages.values())*1.25/3600,
          feasible=max(stages['raw_s'],stages['checked_s'])*1.25<25200 and stages['fresh_s']*1.25<36000
          and report['peak_rss']<6*1024**3 and not report['total_incomplete'])
