"""Compare stdout from tests/l3/Vectors.lean with the pinned L3 design vectors."""
import argparse
import hashlib
import json
from pathlib import Path


PREFIX = "L3_VECTOR "
EXPECTED_SHA256 = "a71e281fb054f9b75321ad113ace45e179da5c3c043d40876b35055e4c3397ed"


def unique_keys(items):
    result = dict(items)
    if len(result) != len(items):
        raise ValueError("duplicate JSON key")
    return result


def compare(expected, actual):
    if len(actual) != len(expected):
        raise ValueError(f"received {len(actual)} rows, expected {len(expected)}")
    for pos, (ref, obs) in enumerate(zip(expected, actual)):
        # Canonical serialization distinguishes JSON booleans from integers.
        if json.dumps(ref, sort_keys=True) != json.dumps(obs, sort_keys=True):
            raise ValueError(f"row {pos}, word {ref['w']!r}: expected {ref}, got {obs}")


def check_mutations(expected, actual):
    index = {row["w"]: i for i, row in enumerate(actual)}
    # Every substitution changes an observed value, leaving the oracle untouched.
    changes = [
        ("aaa", ("pieces",), [[0, 3]]),
        ("aaaaaa", ("del",), [2]),
        ("abacaba", ("free",), True),
        ("gabcdefab", ("charges", 0, 3), 6),  # incorrect six-letter entry bound
        ("gabcdefab", ("charges", 1, 3), 7),  # second return cannot retain the full tail
        ("abcdefga", ("charges", 0, 2), 5),
        ("aabbacdab", ("charges", 0, 4), 0),  # first instead of last opening letter
        ("aabbacdab", ("charges", 0, 7), "1"),
        ("abaaaca", ("charges", 1, 0), 0),
        ("abacada", ("charges", 0, 9), 6),  # merge across intervening new letters
        ("abaaba", ("charges", 2, 1), 2),  # charge index in place of run index
        ("abaaba", ("charges", 2, 4), 2),
        ("abaaba", ("charges", 2, 5), 4),
        ("abaaba", ("charges", 2, 6), "abb"),
        ("abaaba", ("charges", 2, 8), 3),
    ]
    for word, path, value in changes:
        rows = list(actual)
        i = index[word]
        rows[i] = json.loads(json.dumps(actual[i]))
        node = rows[i]
        for k in path[:-1]:
            node = node[k]
        node[path[-1]] = value
        try:
            compare(expected, rows)
        except ValueError:
            continue
        raise ValueError(f"undetected mutation {word!r} {path!r}")
    return len(changes)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stdout", type=Path)
    parser.add_argument("cases", type=Path, nargs="?", default=Path(__file__).with_name("cases.jsonl"))
    args = parser.parse_args()
    data = args.cases.read_bytes()
    if hashlib.sha256(data).hexdigest() != EXPECTED_SHA256:
        raise ValueError("case file differs from the pinned design snapshot")
    expected = [json.loads(line, object_pairs_hook=unique_keys) for line in data.splitlines()]
    lines = args.stdout.read_text(encoding="utf-8").splitlines()
    actual = [json.loads(line[len(PREFIX):], object_pairs_hook=unique_keys)
              for line in lines if line.startswith(PREFIX)]
    compare(expected, actual)
    controls = check_mutations(expected, actual)
    charges = [a for row in actual for a in row.get("charges", [])]
    print(json.dumps(dict(verdict="VECTORS_MATCH", words=len(actual),
                          free=sum(row["free"] for row in actual), charges=len(charges),
                          entry_pairs=len({(a[2], a[3]) for a in charges if a[1] == a[8]}),
                          rejected_output_mutations=controls), sort_keys=True))


if __name__ == "__main__":
    main()
