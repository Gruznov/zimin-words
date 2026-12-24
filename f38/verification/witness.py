"""Direct check of the ASCII example, independent of the Lean construction."""
from array import array
from hashlib import sha256
from itertools import product
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")


def minima(word):
    # For each right endpoint, only its latest equal letter at distance >= 2
    # can begin an inclusion-minimal interval. Earlier left boundaries or ties
    # would contain a previous interval, hence only strict records survive.
    left = -1
    pos = [-1]*8
    for j in range(2, len(word)):
        pos[word[j-2]] = j-2
        i = pos[word[j]]
        if i > left:
            yield i, j
            left = i


def scan(word):
    # Bucket positions by first letter. Exact bytes are dictionary keys.
    buckets = [array('I') for _ in range(8)]
    for i, j in minima(word):
        assert j-i < 32 and i < 2**27
        buckets[word[i]].append((i << 5) | (j-i))
    distinct = touching = 0
    for bucket in buckets:
        first = {}
        for record in bucket:
            i, delta = divmod(record, 32)
            text = word[i:i+1+delta]
            gap = i - first.setdefault(text, i) - len(text)
            if gap > 0:
                return False
            touching += gap == 0
        distinct += len(first)
    if len(word) > 10000:
        print("literal minimal Z2 intervals", sum(map(len, buckets)), "distinct", distinct, "touching", touching)
    return True


def brute(w):
    # One-letter endpoints suffice for the repeated block of a Z3 instance.
    return not any(w[i] == w[j] and w.find(w[i:j+1], j+2) != -1
                   for i in range(len(w)) for j in range(i+2, len(w)))


for n in range(12):
    for letters in product(range(2), repeat=n):
        word = bytes(letters)
        assert brute(word) == scan(word)
assert scan(bytes([0,1,0]*2)) and not scan(bytes([0,1,0,2,0,1,0]))
print("short scanner controls 4095 + 2 PASS")
raw = Path(sys.argv[1]).read_bytes()
assert len(raw) == 27595656 and set(raw) == set(b"abcdefgh")
assert sha256(raw).hexdigest() == "30acacbfb59f5f5aa7869b848b554f6dc53981dfabf73ef0d95f73054a1eb4c2"
witness = raw.translate(bytes.maketrans(b"abcdefgh", bytes(range(8))))
assert sha256(witness).hexdigest() == "d1100868da6665f8b66e964c04f35d2f291f1f7db2c40e3433a925e659946727"
assert scan(witness)
for i in range(8):
    longer = witness + bytes([i])
    j = longer.rfind(bytes([i]), 0, len(witness)-1)
    block = longer[j:]
    a = longer.find(block, 0, j-1)
    assert a >= 0 and a+len(block) < j and len(block) >= 3 and block[0] == block[-1]
    print('right', i, 'repeated block', block.hex(), 'starts', a, j)
for i in range(8):
    longer = bytes([i]) + witness
    j = longer.find(bytes([i]), 2)
    block = longer[:j+1]
    a = longer.find(block, len(block)+1)
    assert a > len(block) and len(block) >= 3 and block[0] == block[-1]
    print('left', i, 'repeated block', block.hex(), 'starts', 0, a)
print("explicit word free and all sixteen one-letter extensions forbidden PASS")
