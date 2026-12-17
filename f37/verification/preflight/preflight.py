"""Read the pinned F37 literal. No search, dependencies, Git or network."""
import hashlib
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
N, STEP, END = 1735692, 512, 1735168
SHA = "9650c842b9ebb1496e92cee8539eb9b79ef3d80a374c42084c3d537b121f1d0c"
BLOB = "0ce49acb67424b80219a5c8534234cdfd54be6b8"
PILOTS = (0, 1, 14, 2789, 3389)
MULT = 11400714819323198485


def require(test, reason):
    if not test:
        raise ValueError(reason)


def validate(w):
    require(len(w) == N, "length")
    require(set(w) == set(b"abcdefg"), "alphabet")
    require(hashlib.sha256(w).hexdigest() == SHA, "SHA-256")
    require(hashlib.sha1(b"blob 1735692\0" + w).hexdigest() == BLOB, "Git blob")


def key(b):
    k = 1
    for x in b:
        k = k * 7 + x - 97
    return k


def slot(k, seed, n):
    return k * (1 + MULT * seed) % (2**127 - 1) % n


def table(anchors, count, size):
    buckets = [[] for _ in range(count)]
    for k in anchors:
        buckets[k % count].append(k)
    seeds, positions = [0] * count, [0] * size
    used = bytearray(size)
    for j in sorted(range(count), key=lambda x: -len(buckets[x])):
        keys = buckets[j]
        if not keys:
            continue
        for seed in range(1, 2**21):
            indexes = [slot(k, seed, size) for k in keys]
            if len(set(indexes)) != len(keys) or any(used[p] for p in indexes):
                continue
            seeds[j] = seed
            for k, p in zip(keys, indexes):
                positions[p] = anchors[k]
                used[p] = 1
            break
        else:
            raise ValueError(f"unassigned bucket {j}")
    require(sum(used) == len(anchors), "collision")
    return seeds, positions


def pages(values):
    require(min(values) >= 0 and max(values) < 2**21, "overflow")
    return [sum(x << (21 * j) for j, x in enumerate(values[i:i+32]))
            for i in range(0, len(values), 32)]


def lookup(packed, i):
    return packed[i // 32] >> (21 * (i % 32)) & (2**21 - 1)


def pack_literal(w):
    parts = []
    check = bytearray()
    for i in range(0, len(w), 32):
        leaf = w[i:i+32]
        v = sum((x - 97) * 7**j for j, x in enumerate(leaf))
        parts.append((len(leaf), v))
        for _ in leaf:
            v, digit = divmod(v, 7)
            check.append(97 + digit)
        require(v == 0, "leaf overflow")
    require(check == w, "spelling")
    return parts


def pilot_data(w, first):
    tail = {}
    for i in range(END, N):
        j = w.find(w[i], i+2)
        if j != -1:
            b = w[i:j+1]
            tail[key(b)] = first[b]
    require(len(tail) == 334 and min(tail.values()) == END - 4, "tail keys")
    seeds, pos = table(tail, 97, 503)
    leaves = " ++\n  ".join(f"unpack {n} {v}" for n, v in pack_literal(w[END:]))
    return (f"def tail : List Letter :=\n  {leaves}\n\n"
            f"def seeds : List Nat :=\n  {pages(seeds)}\n\n"
            f"def positions : List Nat :=\n  {pages(pos)}\n")


def inside(a, i, b):
    return a <= i <= a + len(b)


def controls(w):
    for changed, expected in ((w + b"\n", "length"), (w[:-1], "length"),
                              (b"h" + w[1:], "alphabet"), (w[:-1]+b"b", "SHA-256"),
                              (w[512:1024]+w[:512]+w[1024:], "SHA-256")):
        try:
            validate(changed)
        except ValueError as exc:
            require(str(exc) == expected, "wrong error")
        else:
            raise ValueError("accepted mutation")
    for example, expected in ((b"aaaaaa", True), (b"aaaaaaa", False),
                              (b"abaaba", True), (b"abacaba", False)):
        first = {}
        ok = True
        for i, x in enumerate(example):
            j = example.find(x, i+2)
            if j != -1:
                b = example[i:j+1]
                ok &= inside(first.setdefault(b, i), i, b)
        require(ok == expected, "gap control")


def scan(w):
    # Unbounded first returns by a backwards sweep. Forward reads below
    # independently find the same returns in the proposed two-piece buffers.
    next_at = {}
    first = {}
    widths = bytearray(N)
    missing = []
    for i in reversed(range(N)):
        if i+2 < N:
            next_at[w[i+2]] = i+2
        if w[i] in next_at:
            widths[i] = next_at[w[i]] + 1 - i
            first[w[i:i+widths[i]]] = i
        else:
            missing.append(i)
    require(missing == list(reversed(range(N-14, N))), "terminal starts")
    require(w[508:519] == w[518:529] == b"bbfcgeaaddb"
            and widths[508] == widths[518] == 11, "seam block")
    require(w.find(w[508], 510, 512) == -1, "truncation control")
    require(not inside(509, 508, w[508:519]), "wrong anchor")
    require(not inside(END-4, END+8, w[END+7:END+18]), "wrong position")
    boundaries = list(range(0, END+1, STEP)) + [N]
    crossings, pilots = [], []
    longest = overhang = right = cross_anchor = 0
    for part, (lo, hi) in enumerate(zip(boundaries, boundaries[1:])):
        last = hi == N
        limit = N if last else boundaries[part+2]
        crossed = absent = spill = 0
        for i in range(lo, hi):
            j = w.find(w[i], i+2, limit)
            if j == -1:
                require(last and i >= N-14, "truncated buffer")
                absent += 1
                continue
            b = w[i:j+1]
            require(len(b) == widths[i], "different first returns")
            a = first[b]
            require(inside(a, i, b), f"bad interval at {i}")
            right += i == a + len(b)
            cross_anchor += a < lo
            crossed += j >= hi
            if len(b) > longest:
                longest, long_start = len(b), i
            spill = max(spill, j+1-hi)
            if j+1-hi > overhang:
                overhang, over_start = j+1-hi, i
        crossings.append(crossed)
        if part in PILOTS:
            pilots.append(dict(index=part, start=lo, size=hi-lo,
                               crossings=crossed, missing=absent, max_overhang=spill))
    require(len(first) == 1032687 and min(crossings[:-1]) > 0, "coverage")
    return first, dict(starts=N-len(missing), keys=len(first), missing_from=min(missing),
                       pieces=len(crossings), crossings=sum(crossings),
                       max_overhang=overhang, overhang_start=over_start,
                       longest=longest, longest_start=long_start, right_end=right,
                       anchor_before_piece=cross_anchor, pilots=pilots)


def packed_check(first):
    anchors = {key(b): a for b, a in first.items()}
    require(len(anchors) == len(first), "noninjective key")
    seeds, pos = table(anchors, 262133, 1376923)
    s, p = pages(seeds), pages(pos)
    for k, a in anchors.items():
        i = slot(k, lookup(s, k % len(seeds)), len(pos))
        require(lookup(p, i) == a, "packed readback")
    packed = b"".join(v.to_bytes(84, "little") for v in s + p)
    return dict(max_key_bits=max(anchors).bit_length(), max_seed=max(seeds),
                seed_pages=len(s), position_pages=len(p), packed_bytes=len(packed),
                packed_sha256=hashlib.sha256(packed).hexdigest())


def main(path):
    w = path.read_bytes()
    validate(w)
    controls(w)
    parts = pack_literal(w)
    first, report = scan(w)
    lean = (HERE / "Tail.lean").read_bytes()
    section = b"-- BEGIN preflight.py\n" + pilot_data(w, first).encode() + b"-- END preflight.py\n"
    require(lean.count(section) == 1, "Lean pilot data mismatch")
    require(hashlib.sha256(lean).hexdigest() ==
            "3cac2eb2b3abe726722be45ce2e6de7728e3ccb7d01796ca0fa7a1fd98df204b",
            "Tail.lean differs from tested pilot")
    report.update(literal_sha256=SHA, git_blob=BLOB, letters=N, leaves=len(parts),
                  pilot_sha256=hashlib.sha256(lean).hexdigest(), table=packed_check(first))
    print(json.dumps(report, indent=2, sort_keys=True))


if __name__ == "__main__":
    main(Path(sys.argv[1]) if len(sys.argv) > 1 else
         HERE.parent / "phase-01-last/candidate/witness.txt")
