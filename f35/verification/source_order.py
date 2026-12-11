"""List the complete project in dependency order, or its direct Mathlib imports."""
import argparse
from pathlib import Path
import re

root = Path(__file__).resolve().parents[1] / 'lean'
files = sorted((root / 'ZiminF35').rglob('*.lean')) + [root / 'ZiminF35.lean']
modules = {str(p.relative_to(root).with_suffix('')).replace('/', '.'): p for p in files}
if len(modules) != 80:
    raise SystemExit(f'Expected 80 project modules, found {len(modules)}')
imports = {}
for name, path in modules.items():
    imports[name] = [item for row in re.findall(r'^import\s+([^\n]+)', path.read_text(), re.M)
                     for item in row.split() if item and not item.startswith('--')]
    for item in imports[name]:
        if item.startswith('ZiminF35') and item not in modules:
            raise SystemExit(f'Missing local import {item} from {name}')
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--mathlib', action='store_true')
args = parser.parse_args()
if args.mathlib:
    print('\n'.join(sorted({x for values in imports.values() for x in values if x.startswith('Mathlib.')})))
else:
    done, active, order = set(), set(), []
    def visit(name):
        if name in active:
            raise SystemExit(f'Import cycle at {name}')
        if name in done:
            return
        active.add(name)
        for item in imports[name]:
            if item in modules:
                visit(item)
        active.remove(name)
        done.add(name)
        order.append(name)
    for name in sorted(modules):
        visit(name)
    print('\n'.join(order))
