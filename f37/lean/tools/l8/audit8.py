"""Cross-check a separate inventory, axiom traversal and public-client controls."""
from collections import Counter
import hashlib
import json
from pathlib import Path
import re

ALLOW = {'propext', 'Classical.choice', 'Quot.sound'}
TEST = Path('tests/l8')


def printed(log, names):
    rows = re.findall(r"^'(\S+)' depends on axioms: \[(.*)\]$", log, re.M)
    assert len(rows) == len(names) and set(dict(rows)) == set(names)
    assert all(set(axes.split(', ')) <= ALLOW for _, axes in rows)
    return dict(rows)


def review(imports, inventory, audit, modules, paths, plan):
    lines = imports.splitlines()
    names = [s.split()[1] for s in lines if s.startswith('L8_IMPORT ')]
    assert len(names) == len(lines) == len(set(names)) and names[-1] == 'ZiminF37.Exact'
    assert {m for m in names if m.startswith('Zimin')} == set(modules)
    assert len(modules) == 323
    for m in set(names) - set(modules):
        assert sum((Path(p) / (m.replace('.', '/') + '.olean')).is_file() for p in paths) == 1, m

    kinds = {}
    for line in inventory.splitlines():
        tag, visibility, kind, n = line.split()
        assert tag == 'L8_DECL' and n not in kinds
        assert visibility in ('public', 'private', 'internal')
        assert kind in ('theorem', 'def', 'inductive', 'ctor', 'rec', 'AXIOM'), (n, kind)
        kinds[n] = kind
    headers, special, owners, unions = [], [], {}, {}
    counts = Counter()
    for line in audit.splitlines():
        if line.startswith('L8_IMPORT '):
            headers.append(line.split()[1])
            continue
        if line.startswith('L8_UNION '):
            _, kind, count, value = line.split(' ', 3)
            assert kind not in unions and value[0] == '[' and value[-1] == ']'
            deps = set(filter(None, value[1:-1].split(', ')))
            assert int(count) == counts[kind]
            if kind == 'STAGE':
                # Compiler lowering alone uses primitives outside the logical allowlist.
                assert hashlib.sha256((line + '\n').encode()).hexdigest() == (
                    '1d91146324e7f7caa77c0235a9a214f5925c9b3ab7b3b3915fc36e312e9b0920')
            else:
                assert deps <= ALLOW, (kind, deps)
            unions[kind] = sorted(deps)
            continue
        tag, module, n = line.split()
        assert module in modules and n not in owners
        owners[n] = module
        assert kinds[n] == {'L8_THM': 'theorem', 'L8_DEF': 'def', 'L8_DECL_AXIOM': 'AXIOM'}[tag]
        if tag == 'L8_DECL_AXIOM':
            assert re.search(r'\._at\..*\._spec_\d+$', n), n
            special.append(line + '\n')
        elif tag == 'L8_THM':
            counts['THM'] += 1
        else:
            counts['STAGE' if re.search(r'\._cstage[12]$', n) else 'DEF'] += 1
    assert len(headers) == len(modules) and set(headers) == set(modules)
    assert set(owners) == {n for n, k in kinds.items() if k in ('def', 'theorem', 'AXIOM')}
    assert set(unions) == {'THM', 'DEF', 'STAGE'}
    assert hashlib.sha256(''.join(special).encode()).hexdigest() == (
        'caeb18dc643e0022dbba28039c5c70d5f25d88bc1f66d2677e9e65e60fd1f7b8')
    assert all(kinds[n] == 'theorem' for n in plan)
    assert {n for n, mod in owners.items() if mod == 'ZiminF37.Exact' and kinds[n] == 'theorem'} >= set(plan[-4:])
    assert owners['ZiminF37.upper_bound'] == 'ZiminF37.L7.Final'
    assert owners['ZiminF37.free_prefix'] == 'ZiminF37.L2'
    return dict(imports=len(names), own=len(modules), kinds=dict(Counter(kinds.values())),
                logical_theorems=counts['THM'], definitions=counts['DEF'], compiler_stages=counts['STAGE'],
                axioms=unions, public_modules={n: owners[n] for n in plan})


def suite(step, flags, modules, paths, plan):
    def lean(name, rejection=None):
        d = step('l8-' + Path(name).stem, flags + [TEST / (name + '.lean')], expected=rejection)
        text = (d / 'task.stdout').read_text() + (d / 'task.stderr').read_text()
        assert 'warning:' not in text and text.count('error:') == int(bool(rejection)), name
        if rejection:
            assert rejection in text
        return text
    report = review(lean('Imports'), lean('Inventory'), lean('Audit'), modules, paths, plan)
    contract = lean('Contract')
    assert re.findall('^L8_TYPE_OK (.*)$', contract, re.M) == plan
    for token, count in [('L8_PATH_OK ', 21), ('L8_EDGE_OK ', 4)]:
        rows = [s for s in contract.splitlines() if s.startswith(token)]
        assert len(rows) == len(set(rows)) == count
    report['public_axioms'] = printed(contract, plan)
    extra = re.findall(r'^#print axioms (\S+)$', (TEST / 'Semantics.lean').read_text(), re.M)
    report['semantic_axioms'] = printed(lean('Semantics'), extra)
    assert len(extra) == 8
    negative = TEST / 'negative'
    cases = json.loads((negative / 'description.json').read_text())
    assert len(cases) == 12 and set(cases) == {p.name for p in negative.glob('*.lean')}
    for name in sorted(cases):
        hyp = name == 'ExtraHypothesis.lean'
        reject = 'error: type mismatch' if hyp else "error: tactic 'decide' proved that the proposition"
        log = lean('negative/' + Path(name).stem, reject)
        if hyp:
            assert 'l8ConditionalBound' in log and 'UnavoidableAt 1735693' in log
        else:
            assert log.rstrip().endswith('is false')
    return dict(report, rejected=sorted(cases))
