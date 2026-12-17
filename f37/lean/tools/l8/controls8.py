"""Upper-branch regression suite for the clean L8 object tree.

Each invocation is a separate journalled command. The only paths passed between
commands are the logs produced by the Lean vector programs. CheckFree and Normal
are already available from the fresh lower build. Nothing is compiled to disk.
"""
import json
from pathlib import Path
import re


ALLOWED = {'propext', 'Classical.choice', 'Quot.sound'}
# Counts and vector statistics from the accepted L3 through L7 runs.
CASES = {
    3: (29, 59, 10, 'Vectors', 'compare.py'),
    4: (22, 52, 13, 'PaymentVectors', 'payments.py'),
    5: (18, 43, 14, 'ChainVectors', 'chains.py'),
    6: (17, 33, 16, 'PairVectors', 'pairs.py'),
    7: (19, 33, 16, 'BudgetVectors', 'budgets.py'),
}
VECTORS = {
    3: dict(words=110, free=107, charges=240, entry_pairs=21, rejected_output_mutations=15,
            verdict='VECTORS_MATCH'),
    4: dict(words=2822, free=2822, first=2, new=252, returns=2568, entry_pairs=21,
            profiles=126, rejected_output_mutations=11, verdict='PAYMENTS_MATCH'),
    5: dict(words=1120, entry_pairs=18, chains=1680, charges=6200, postcut=560,
            doubled=1352, all_doubled=224, entry_doubled=448, later_only=224,
            rank4_later_only=96, no_repeats=1008, compensations=192, tight_compensations=24,
            rejected_output_mutations=17, verdict='CHAINS_MATCH'),
    6: dict(words=546, chains=608, charges=1824, double_cut=32, doubled=320,
            later_only=32, multiple_chains=64, postcut=160, repeated_after_cut=32,
            singleton_profiles=128, singletons=384, tight=64, triple=184,
            rejected_output_mutations=24, verdict='PAIRS_MATCH'),
    7: dict(words=1090, chains=1152, charges=8832, rows=32, vertices=64,
            adjacent_pairs=384, singletons=384, stars=320, star_profiles=256,
            partial=256, distinct_only=128, postcut=96, multiple_chains=64,
            fourteen=64, large_doubled=64, tight=24, rejected_output_mutations=29,
            verdict='BUDGETS_MATCH'),
}


def axioms(source, text, n, count):
    wanted = re.findall(r'^#print axioms (\S+)$', source.read_text(), re.M)
    if source.stem == 'Refute':
        wanted = [f'ZiminF37.L{n}Tests.' + s for s in wanted]
    rows = re.findall(r"^'(\S+)' depends on axioms: \[(.*)\]$", text, re.M)
    assert len(set(wanted)) == len(wanted) == count, source
    assert sorted(wanted) == sorted(name for name, _ in rows), source
    assert all(set(deps.split(', ')) <= ALLOWED for _, deps in rows), source
    assert 'does not depend on any axioms' not in text, source


def upper(step, LEAN, PY):
    """Run all five upper suites against the current LEAN_PATH, including SharpL2."""
    if not __debug__:
        raise RuntimeError('Python optimization forbidden')
    report = {}
    python = [PY[0], '-I', '-B']
    for n, (contracts, semantics, negatives, vectors, compare) in CASES.items():
        key = f'l{n}'
        test = Path('tests') / key

        def invoke(name, cmd, expected=None, validate=None):
            label = key + '-' + name

            def check(d):
                receipt = json.loads((d / 'task.json').read_text())
                assert receipt['rc'] == (1 if expected else 0) and receipt['residual'] == 0, label
                text = (d / 'task.stdout').read_text() + (d / 'task.stderr').read_text()
                assert 'warning:' not in text and "declaration uses 'sorry'" not in text, label
                assert text.count('error:') == int(bool(expected)), label
                if expected:
                    assert expected in text and (n == 3 or text.rstrip().endswith('is false')), label
                if validate:
                    validate(text)

            directory = step(label, list(map(str, cmd)), timeout=300, check=check, expected=expected)
            return directory / 'task.stdout'

        def lean(name, count=None):
            source = test / (name + '.lean')
            validator = None if count is None else lambda text: axioms(source, text, n, count)
            return invoke(name, LEAN + [source], validate=validator)

        positive = {'Contract': contracts, 'Semantics': semantics}
        if n == 3:
            positive['Positive'] = 10
        for name, number in positive.items():
            src = (test / (name + '.lean')).read_text()
            assert len(re.findall(r'^example ', src, re.M)) == number, (key, name)
            lean(name, (1 if n == 3 else 5) if name == 'Contract' else None)
        negative = test / 'negative'
        cases = json.loads((negative / 'description.json').read_text())
        assert len(cases) == negatives and set(cases) == {p.name for p in negative.glob('*.lean')}
        expected = 'error: type mismatch' if n == 3 else "error: tactic 'decide' proved that the proposition"
        for name in sorted(cases):
            invoke('reject-' + Path(name).stem, LEAN + [negative / name], expected=expected)
        refutations = 7 if n == 3 else 3
        lean('Refute', refutations)
        result = dict(positive=positive, negative=len(cases), refutations_and_examples=refutations)
        if n == 3:
            cases_log = invoke('enumerate', python + [test / 'check_cases.py'])
            assert cases_log.read_text().strip() == '110 cases, 107 free, 21 entry pairs, 12 repeat pairs'
        if n == 4:
            labels = json.loads(invoke('labels', python + [test / 'labels.py']).read_text())
            assert labels['verdict'] == 'LABELS_MATCH' and labels['labels'] == 531804
            assert labels['ordinary_bound'] == 1999158
            result['labels'] = labels
        output = lean(vectors)
        checked = json.loads(invoke('compare', python + [test / compare, output]).read_text())
        assert checked == VECTORS[n], key
        result['vectors'] = checked
        if n == 7:
            sharp = lean('SharpL2', 1).read_text().strip()
            assert sharp == "'ZiminF37.excludes_shorter_upper' depends on axioms: [propext, Quot.sound]"
            result['excluded_upper'] = 1735691
        report[key] = result
    return report
