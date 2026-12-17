"""Verify the archive inventory, then isolate, build and check the proof."""
import fcntl
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import time
import uuid

root = Path(__file__).resolve().parents[1]
manifest = root / 'provenance/RELEASE.json'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def at(name):
    for prefix, destination in [('lean/', 'lean-f37/'),
                                ('verification/preflight/', 'lean-l0/'),
                                ('verification/independent/', 'review-lean-l1/')]:
        if name.startswith(prefix):
            return destination + name[len(prefix):]
    if name == 'witness.txt':
        return 'phase-01-last/candidate/witness.txt'
    return None


def main():
    if not __debug__ or sys.version_info < (3, 11) or sys.platform != 'linux':
        sys.exit('Use Linux and Python 3.11+ with assertions enabled.')
    action, = sys.argv[1:]
    assert action in ('smoke', 'full', 'resume', 'verify')
    if ':' in str(root):
        sys.exit('Remove colons from the installation path.')
    import psutil
    for name in ('F37_INFRA', 'F37_PACKAGES', 'ZIMIN_KERNEL_TOOLS',
                 'LEAN4CHECKER', 'LEAN4EXPORT', 'NANODA'):
        assert Path(os.environ[name]).is_absolute(), name
    top = root / '.verification'
    top.mkdir(exist_ok=True)
    guard = (top / 'lock').open('a+')
    fcntl.flock(guard, fcntl.LOCK_EX | fcntl.LOCK_NB)
    mode = 'smoke' if action == 'smoke' else 'full'
    state = top / mode
    snapshot = state / 'snapshot'
    project = snapshot / 'lean-f37'
    inputs = {}
    for item in read(manifest)['files']:
        name = item['path']
        src = root / name
        assert src.resolve().is_relative_to(root) and not src.is_symlink()
        assert src.stat().st_size == item['bytes'] and sha(src) == item['sha256'], name
        target = at(name)
        if target is not None:
            assert '..' not in Path(target).parts and target not in inputs
            assert Path(target).suffix not in ('.olean', '.so')
            inputs[target] = (src, [item['bytes'], item['sha256']])
    original = {k:v for k, (_,v) in inputs.items()}
    digest = hashlib.sha256(json.dumps(original, sort_keys=True).encode()).hexdigest()
    if action in ('full', 'smoke'):
        if state.exists():
            sys.exit('This run already exists. Use resume for an interrupted full run or a fresh copy.')
        assert shutil.disk_usage(top).free >= 4 * 1024**3
        state.mkdir()
        for name,(src, _) in inputs.items():
            dest = snapshot / name
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(src, dest)
        record = dict(id=uuid.uuid4().hex, mode=mode, start=time.time(), tree=digest,
                      commit='f37-v1.0', source=sha(manifest))
        for name, value in [('original', original), ('run', record)]:
            (state / (name+'.json')).write_text(json.dumps(value, indent=2, sort_keys=True)+'\n')
    record = read(state / 'run.json')
    assert record['source'] == sha(manifest) and record['mode'] == mode
    assert record['tree'] == digest and read(state / 'original.json') == original
    for name, (_, pair) in inputs.items():
        p = snapshot / name
        assert not p.is_symlink() and [p.stat().st_size, sha(p)] == pair, name
    if action == 'resume' and (state / 'result.json').exists():
        sys.exit('Result already present. Use verify.')
    os.environ.update(F37_STOP=str(state/'STOP'), F37_DEADLINE=str(int(time.time())+125400))
    def run(operation):
        subprocess.run([sys.executable, '-B', 'tools/l8/worker.py', operation, state],
                       cwd=project, pass_fds=(guard.fileno(),), check=True)
    if action != 'verify':
        run('resume' if action == 'resume' else 'start')
    if mode == 'smoke':
        assert len(list((state/'done').glob('*.json'))) == 31
        assert not (state/'result.json').exists()
        return
    run('verify')
    actual = read(state/'result.json')
    expected = read(root/'verification/RUN.json')
    assert actual['verdict'] == 'VERIFIED'
    for k in ('steps','proof_module','public','roots','modules','object_digest',
              'object_bytes','fresh','nanoda'):
        assert actual[k] == expected[k], k
    print('F37 FULL PASS', actual['chain'])


if __name__ == '__main__':
    main()
