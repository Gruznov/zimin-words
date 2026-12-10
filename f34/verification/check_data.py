"""Check every witness byte against the fixed accepted digest and optional Lean export."""
import argparse
import hashlib
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DIGEST = '7196230b0aa1ddbc93968b54d5d3b831a82ae720eeafd8abac17cfd5b479a3ab'

def verify(word, exported=None):
    if len(word) != 1098 or set(word) != set(b'abcd'):
        raise ValueError('Witness must contain exactly 1098 ASCII letters a,b,c,d, without a trailing newline')
    if hashlib.sha256(word).hexdigest() != DIGEST:
        raise ValueError('Witness differs from the accepted bytes')
    if exported is not None and exported != word:
        raise ValueError('Lean export differs from the embedded witness')

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--export', type=Path)
    parser.add_argument('--self-test', action='store_true')
    args = parser.parse_args()
    word = (ROOT / 'lean/ZiminF34/word1098.txt').read_bytes()
    exported = args.export.read_bytes() if args.export else None
    verify(word, exported)
    print(f'PASS: all 1098 witness bytes, SHA-256 {DIGEST}')
    if args.self_test:
        changed = (b'a' if word[:1] != b'a' else b'b') + word[1:]
        for label, inputs in [('short word', (word[:-1], None)),
                              ('same-length substitution', (changed, None)),
                              ('changed export', (word, changed)),
                              ('matching change in word and export', (changed, changed))]:
            try:
                verify(*inputs)
            except ValueError as exc:
                print(f'Rejected {label}: {exc}')
            else:
                raise SystemExit(f'Undetected mutation: {label}')

if __name__ == '__main__':
    main()
