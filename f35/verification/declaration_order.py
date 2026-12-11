"""Check that each theorem/definition uses only previous declarations in a real NDJSON export."""
import argparse
from array import array
from collections import Counter
import gzip
import json
from pathlib import Path


def require(ok, message):
    if not ok:
        raise ValueError(message)


def records(path, declarations_only=False):
    handle = gzip.open(path, 'rb') if path.suffix == '.gz' else path.open('rb')
    with handle:
        next(handle)
        for line in handle:
            if declarations_only and any(key in line for key in (b'"ie":', b'"in":', b'"il":')):
                continue
            yield json.loads(line)


def group(row):
    (tag, data), = row.items()
    return [entry for entries in data.values() for entry in entries] if tag == 'inductive' else [data]


def check(path):
    # A mutual inductive block and its generated constructors and eliminators form one declaration group.
    order = {}
    for pos, row in enumerate(records(path, True), 1):
        for declaration in group(row):
            name = declaration['name']
            require(name not in order, f'Repeated declaration name index {name}')
            order[name] = pos
    maxima = array('I')
    counters = Counter()
    pos = 0
    for row in records(path):
        if 'ie' in row:
            index = row.pop('ie')
            require(index == len(maxima), 'Expression order differs')
            (kind, value), = row.items()
            if kind == 'const':
                bound = order[value['name']]
            elif kind == 'app':
                bound = max(maxima[value['fn']], maxima[value['arg']])
            elif kind in ('forallE', 'lam'):
                bound = max(maxima[value['type']], maxima[value['body']])
            elif kind == 'letE':
                bound = max(maxima[value['type']], maxima[value['value']], maxima[value['body']])
            elif kind == 'proj':
                bound = max(order[value['typeName']], maxima[value['struct']])
            else:
                require(kind in ('sort', 'bvar', 'natVal', 'strVal'), 'Unknown expression ' + kind)
                bound = 0
            maxima.append(bound)
        elif 'in' not in row and 'il' not in row:
            pos += 1
            (kind, _), = row.items()
            for entry in group(row):
                require(order[entry['name']] == pos, 'Declaration order changed')
                bounds = [maxima[entry[field]] for field in ('type', 'value') if field in entry]
                bounds.extend(maxima[rule['rhs']] for rule in entry.get('rules', []))
                bound = max(bounds)
                eligible = bound <= pos if kind == 'inductive' else bound < pos
                require(eligible, f'Forward or circular dependency of {kind} at declaration {pos}')
                counters[kind] += 1
    return dict(groups=pos, expressions=len(maxima), declarations=len(order), by_kind=dict(counters),
                verdict='PASS')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('export', type=Path)
    print(json.dumps(check(parser.parse_args().export), indent=2, sort_keys=True))
