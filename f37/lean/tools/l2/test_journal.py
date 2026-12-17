"""Non-Lean fault injection for the same journal used on the long-lived node."""
from pathlib import Path
from tempfile import TemporaryDirectory
from checkpoint import Journal,atomic,lock
def refuses(exc,f):
    try:f()
    except exc:return
    raise AssertionError('unexpected acceptance')
def crash(d):
    (d/'partial').write_text('not a checkpoint')
    raise TimeoutError('simulated interruption')
def write(d):(d/'output').write_text('checked')
def must_skip(d):raise AssertionError('repeated completed work')
with TemporaryDirectory() as temp:
    state=Path(temp)
    identity=state/'inputs.json'
    atomic(identity,{'source':'v1','deps':'pin','flags':['-j1']})
    def begin():return Journal(state,identity)
    with lock(state/'lock'):
        refuses(BlockingIOError,lambda:lock(state/'lock'))
    j=begin()
    first=j.step('first',write)
    refuses(TimeoutError,lambda:j.step('second',crash))
    assert len(list(j.done.iterdir()))==1
    j=begin()
    assert j.step('first',must_skip)==first
    atomic(state/'STOP',{})
    refuses(InterruptedError,lambda:j.step('second',write))
    (state/'STOP').rename(state/'request')
    j=begin()
    j.step('first',must_skip)
    second=j.step('second',write)
    j=Journal(state,identity,True)
    j.step('first',must_skip)
    j.step('second',must_skip)
    refuses(RuntimeError,lambda:j.step('missing',must_skip))
    (second/'output').write_text('damaged')
    j=begin()
    j.step('first',must_skip)
    refuses(RuntimeError,lambda:j.step('second',must_skip))
    for mutation in [dict(deps='changed'),dict(source='v2'),dict(flags=['-j2'])]:
        atomic(identity,dict(dict(source='v1',deps='pin',flags=['-j1']),**mutation))
        refuses(RuntimeError,lambda:begin().step('first',must_skip))
    print('PASS duplicate lock, interrupted attempt, stop, resume, verify, missing step, output corruption, dependency/source/flag changes')
