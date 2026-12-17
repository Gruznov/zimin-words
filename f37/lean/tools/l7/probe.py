"""Exercise subreaping and termination of a detached descendant before compilation."""
import json
from pathlib import Path
import sys
from supervise import guard


def probe(out):
    base = out / 'stop-test'
    base.mkdir()
    pidfile = base / 'detached.pid'
    child = ("import os,subprocess,sys,time; "
             "p=subprocess.Popen([sys.executable,'-c','import time; time.sleep(120)'],"
             "start_new_session=True); "
             "open(sys.argv[1],'w').write(str(p.pid)); time.sleep(120)")
    try:
        guard(base, 'forced', [sys.executable, '-B', '-c', child, str(pidfile)], timeout=2)
    except RuntimeError as err:
        assert str(err) == 'stop: memory, disk or wall limit'
    else:
        raise RuntimeError("guard did not stop the child")
    data = json.loads((base / 'forced.json').read_text())
    assert data['residual'] == 0 and data['wall'] >= 2
    assert not Path('/proc', pidfile.read_text()).exists()
    print('STOP_TEST_OK', flush=True)
