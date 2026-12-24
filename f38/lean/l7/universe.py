"""Exhaustive cross-check. No input files or imports from the proof pipeline."""
from collections import Counter
import hashlib
from itertools import permutations, product
import json

if not __debug__:
    raise RuntimeError("Enable assertions")


def main():
    # Binary strings use a one for a repeated interior letter.
    weights = {"000100": 14, "111111": 12,
               "010101": 28, "011000": 28, "100110": 28, "101000": 28,
               "000111": 42, "110111": 42, "111001": 42, "111010": 42}
    counts = Counter()
    seen = set()
    digest = hashlib.sha256()
    base = bonus = budget = floors = tuples = reversed_differences = 0
    profiles = list(product((1, 2), repeat=6))
    for letters in permutations("abcdefgh", 7):
        tuples += 1
        subtotal = 0
        for e in profiles:
            label = letters[0]+"".join(c*n for c, n in zip(letters[1:], e))+letters[0]
            assert label not in seen
            seen.add(label)
            digest.update((label+"\n").encode("ascii"))
            # Reconstruct the address and the two triples from the spelling.
            recovered = "".join(str(label.count(c)-1) for c in letters[1:])
            assert int(recovered, 2) < 64
            counts[recovered] += 1
            b = sum(label.count(c) for c in letters[2:5]+letters[3:6])
            g = weights.get(recovered, 7)
            reversed_differences += g != weights.get(recovered[::-1], 7)
            base += b
            bonus += g
            floors += g//14
            subtotal += 14*b+g
        assert subtotal == 8748
        budget += subtotal
    assert len(seen) == 2580480 and tuples == 40320
    assert len(counts) == 64 and set(counts.values()) == {40320}
    assert (base, bonus) == (23224320, 27578880)
    assert 14*base+bonus == budget == 352719360
    assert divmod(budget, 14) == (25194240, 0)
    assert base+floors == 24071040 < budget//14
    assert reversed_differences == 40320*18
    print(json.dumps(dict(verdict="PASS", letters=tuples, labels=len(seen), counts=counts,
        base=base, premium=bonus, scaled=budget, thirds=budget//14, early_floor=base+floors,
        reversal_changes=reversed_differences, spelling_sha256=digest.hexdigest()), sort_keys=True))


if __name__ == "__main__":
    main()
