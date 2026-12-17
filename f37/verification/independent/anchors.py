"""Independent anchor check. Group by endpoint letter and read unaligned packed fields."""
from hashlib import sha256
import json
from pathlib import Path
import sys

W = '9650c842b9ebb1496e92cee8539eb9b79ef3d80a374c42084c3d537b121f1d0c'
T = '6519b575e889681f077c7f23b992000070dfe166d7e0fd027473c4865524d560'
DIGITS = bytes.maketrans(b'abcdefg', b'0123456')
PILOT = (0, 1, 14, 2789, 3389)


def field(buf, index):
    offset, shift = divmod(21 * index, 8)
    return (int.from_bytes(buf[offset:offset+4], 'little') >> shift) & 0x1fffff


def verify(word, data, direct):
    assert len(word) == 1735692 and sha256(word).hexdigest() == W
    assert len(data) == 4302564
    seeds, slots = data[:8192*84], data[8192*84:]
    occupied = bytearray(1376923)
    buckets = bytearray(262133)
    missing, controls = [], {}
    pilots = {i:dict(crossings=0, earlier=0, equality=0, empty=0, starts=0) for i in PILOT}
    pkeys, first = set(), {}
    count = cross = earlier = equality = bits = 0
    # For each letter use the first or second successor occurrence as endpoint.
    # A real key identifies its initial letter, so it is visited in increasing start order.
    for letter in b'abcdefg':
        positions = [i for i, c in enumerate(word) if c == letter]
        for r, i in enumerate(positions):
            count += 1
            piece = min(i // 512, 3389)
            lo, hi = 512 * piece, (512 * (piece+1) if piece < 3389 else len(word))
            p = pilots.get(piece)
            if p is not None:
                p['starts'] += 1
            k = r + 1
            if k < len(positions) and positions[k] == i + 1:
                k += 1
            if k == len(positions):
                missing.append(i)
                assert p is not None and piece == 3389
                p['empty'] += 1
                continue
            j = positions[k]
            assert i+2 <= j < min(hi + (524 if piece == 3388 else 512), len(word))
            block = word[i:j+1]
            key = int(b'1' + block.translate(DIGITS), 7)
            if block not in first:
                first[block] = i
                bits = max(bits, key.bit_length())
                bucket = key % len(buckets)
                buckets[bucket] = 1
                param = field(seeds, bucket)
                assert param > 0
                address = (key + key * 11400714819323198485 * param) % (2**127 - 1) % len(occupied)
                assert not occupied[address], ('collision', i)
                occupied[address] = 1
                assert field(slots, address) == i, ('incorrect anchor', i, address)
            anchor = first[block]
            assert anchor <= i <= anchor + len(block)
            cross += j >= hi
            earlier += anchor < lo
            equality += i == anchor + len(block)
            if p is not None:
                pkeys.add(block)
                p['crossings'] += j >= hi
                p['earlier'] += anchor < lo
                p['equality'] += i == anchor + len(block)
            if i in (508, 518, 7381, 1428479, 1735175):
                controls[i] = (block.decode(), anchor, j+1-hi)
    assert count == len(word) and sorted(missing) == list(range(1735678, 1735692))
    assert len(first) == sum(occupied) == 1032687 and bits == 105
    assert (cross, earlier, equality) == (35378, 13850, 241927)
    assert controls[508][:2] == controls[518][:2] == ('bbfcgeaaddb', 508)
    assert len(controls[7381][0]) == 37 and controls[1428479][2] == 35
    assert controls[1735175][1] == 1735164 and len(controls[1735175][0]) == 11
    assert sum(p['starts'] for p in pilots.values()) == 2572
    assert len(pkeys) == 1580
    for packed, used in ((seeds, buckets), (slots, occupied)):
        for idx in range(len(packed)*8//21):
            if idx >= len(used) or not used[idx]:
                assert field(packed, idx) == 0, ('nonzero unused field', idx)
    assert sha256(data).hexdigest() == T
    # Access.lean exercised exactly these (block, earliest start) pairs.
    prior = -1
    with direct.open('rb') as f:
        for row in f:
            b, start = row.split()
            assert int(start) == first.pop(b) > prior
            prior = int(start)
    assert not first
    return dict(letters=count, absent=len(missing), first_absent=min(missing), keys=sum(occupied),
                max_key_bits=bits, nonempty_buckets=sum(buckets), crossings=cross,
                earlier=earlier, equality=equality, controls=controls, pilots=pilots,
                distinct_pilot_blocks=len(pkeys), direct_list_exact=True, unused_zero=True,
                word_sha256=W, pages_sha256=T)


if __name__ == '__main__':
    assert not sys.flags.optimize
    witness, pages, keys = map(Path, sys.argv[1:])
    print(json.dumps(verify(witness.read_bytes(), pages.read_bytes(), keys), indent=2))
