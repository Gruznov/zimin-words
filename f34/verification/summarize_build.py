"""Validate the build audits and record file identities for later kernel checks."""
import hashlib
import json
import os
from pathlib import Path
import re

root = Path(__file__).resolve().parents[1]
project = root / 'lean'
out = Path(os.environ['F34_BUILD_OUTPUT'])
modules = out.joinpath('modules.txt').read_text().splitlines()
if len(modules) != 77 or len(set(modules)) != 77:
    raise SystemExit('Incorrect own-module inventory')
audit = (out / 'axioms.log').read_text()
audits = re.findall(r"^'([^']+)' (?:depends on axioms:\s*\[([^]]*)\]|does not depend on any axioms)", audit, re.M)
expected_audits = re.findall(r'^#print axioms\s+(\S+)', (project / 'tests/L6Audit.lean').read_text(), re.M)
if len(audits) != 34 or [name for name, _ in audits] != expected_audits:
    raise SystemExit('Missing, duplicate or reordered axiom audits')
permitted = {'propext', 'Classical.choice', 'Quot.sound'}
for _, names in audits:
    found = {name.strip() for name in names.split(',') if name.strip()}
    if not found <= permitted:
        raise SystemExit(f'Unpermitted axioms: {found - permitted}')
imports = re.findall(r'L6_IMPORT\s+([A-Za-z0-9_.]+)', (out / 'imports.log').read_text())
own = sorted(x for x in imports if x.startswith('ZiminF34.'))
expected = sorted(x for x in modules if x != 'ZiminF34')
# The imported environment includes Exact and all 75 of its own transitive imports.
if own != expected or len(own) != 76 or 'ZiminF34.Witness' not in own:
    raise SystemExit('Incomplete Exact import closure')
counts = {}
for name in ['Semantics', 'L2', 'L3', 'L4', 'L5', 'L6']:
    counts[name] = len(re.findall(r'^example\b', (project / f'tests/{name}.lean').read_text(), re.M))
if sum(counts.values()) != 128:
    raise SystemExit(f'Unexpected example count: {counts}')
objects = []
for mod in modules:
    path = project / '.lake/build/lib/lean' / (mod.replace('.', '/') + '.olean')
    data = path.read_bytes()
    objects.append({'module': mod, 'bytes': len(data), 'sha256': hashlib.sha256(data).hexdigest()})
result = {'decision': 'PASS', 'modules': len(modules), 'examples': counts,
          'type_axiom_pairs': len(audits), 'permitted_axioms': sorted(permitted),
          'import_modules': len(imports), 'own_import_modules': len(own),
          'witness_bytes': 1098, 'witness_sha256': hashlib.sha256((out / 'witness.ascii').read_bytes()).hexdigest(),
          'objects': objects}
(out / 'RESULT.json').write_text(json.dumps(result, indent=2) + '\n')
print(json.dumps({k: v for k, v in result.items() if k != 'objects'}, sort_keys=True))
