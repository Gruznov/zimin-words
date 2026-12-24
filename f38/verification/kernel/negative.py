"""Inject errors in memory into the export indexes or the layout. No file edits."""
from pathlib import Path
import json
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
import readback as rb
import route_check as rc

assert __debug__
layout=json.loads(Path('layout.json').read_text())
pages=layout['pages']
with Path('Exact.raw.ndjson').open('rb') as f:
    t=rb.Export(f)
    reachable=t.dependencies(t.get(rb.ROOT)[1])
    rb.statement(t,t.get(rb.ROOT)[0])
    rb.page(t,pages[0],reachable)
    def reject(name,fun):
        try:
            fun()
        except (ValueError, AssertionError) as e:
            print('correctly rejected',name,str(e)[:120])
            return
        raise RuntimeError('accepted '+name)
    reject('conditional theorem',lambda:rb.statement(t,t.get(rb.LOWER)[0]))
    reject('missing guard',lambda:rb.page(t,pages[0],reachable-{rb.L2+'g0000'}))
    bad=dict(pages[0],bits=pages[1]['bits'])
    reject('wrong inventory',lambda:rb.page(t,bad,reachable))
    for prefix in ('v','o','c'):
        name=rb.L2+prefix+'0000'
        original=t.decls[name]
        t.decls[name]=t.decls[rb.L2+prefix+'0001']
        reject('wrong '+name,lambda:rb.page(t,pages[0],reachable))
        t.decls[name]=original
    reject('swapped pages',lambda:rc.check(t,dict(layout,pages=[pages[1],pages[0]]+pages[2:])))
    reject('wrong total for first page',lambda:rc.check(t,dict(layout,pages=[
        dict(pages[0],weight=pages[0]['weight']+1)]+pages[1:])))
    reject('lost first insertion',lambda:rc.check(t,dict(layout,
          walks=layout['walks'][:1]+layout['walks'][2:])))
    assert rc.check(t,layout)['verdict']=='PASS'
    print('PASS 9 negative controls and restored route',t.sha256)
