"""Re-create the source tar outside a fresh f36 directory."""
import hashlib
import io
import json
from pathlib import Path
import re
import sys
import tarfile

root = Path(__file__).resolve().parents[1]
manifest = 'provenance/RELEASE.json'


def check(ok, reason):
    if not ok:
        raise ValueError(reason)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def pack(dest):
    check(dest.is_dir() and not dest.is_relative_to(root), 'Choose an existing external directory')
    rows = json.loads((root/manifest).read_text())['files']
    names = [r['path'] for r in rows] + [manifest]
    check(len(set(n.casefold() for n in names)) == len(names), 'Duplicate name')
    paths = list(root.rglob('*'))
    check(all(not p.is_symlink() and (p.is_dir() or p.is_file()) for p in paths), 'Link or special file')
    check({str(p.relative_to(root)) for p in paths if p.is_file()} == set(names), 'Unexpected or missing input')
    check({p for p in paths if p.is_dir()} ==
          {q for n in names for q in (root/n).parents if q.is_relative_to(root) and q != root},
          'Unexpected directory')
    blobs = {}
    for n in sorted(names):
        check(re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9_.-]*(/[A-Za-z0-9][A-Za-z0-9_.-]*)*', n), n)
        blobs['f36/'+n] = (root/n).read_bytes()
    for row in rows:
        b = blobs['f36/'+row['path']]
        check(len(b) == row['bytes'] and digest(b) == row['sha256'], row['path'])
    out = dest/'f36-lean-v1.0.tar'
    with tarfile.open(out, 'x', format=tarfile.USTAR_FORMAT) as tar:
        for name, data in blobs.items():
            item = tarfile.TarInfo(name)
            item.size, item.mode, item.mtime = len(data), 0o644, 0
            tar.addfile(item, io.BytesIO(data))
    with tarfile.open(out,'r:') as tar:
        check(tar.getnames() == list(blobs), 'Archive inventory differs')
        for f in tar:
            check(f.isfile() and tar.extractfile(f).read() == blobs[f.name], f.name)
    line = digest(out.read_bytes())+'  '+out.name+'\n'
    with out.with_suffix('.tar.sha256').open('x') as stream:
        stream.write(line)
    print(line,end='')


if __name__ == '__main__':
    pack(Path(sys.argv[1]).resolve())
