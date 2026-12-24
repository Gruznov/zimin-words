"""L7 regression oracle. Use the pinned L6 scanner, rebuild whole-row accounting."""
from collections import Counter
import hashlib
from itertools import product
import json
from pathlib import Path
import runpy
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")

ref = runpy.run_path("l6/finite.py")
abc = "abcdefgh"
bounds = [4536, 44352, 342720, 2042880, 8709120, 25194240, 46448640]


def cost(e):
    i = sum((x-1) << (5-j) for j, x in enumerate(e))
    b = e[1] + 2*e[2] + 2*e[3] + e[4]
    g = ref["G"][i]
    return i, b, g, 14*b+g


def csv(*vals, sep="|"):
    return sep.join(map(str, vals))


def catalog():
    for a in range(8):
        names = (abc+abc)[a:a+7]
        for i, e in enumerate(product((1, 2), repeat=6)):
            literal = names[0] + "".join(c*n for c, n in zip(names[1:], e)) + names[0]
            vals = cost(e)
            assert vals[0] == i
            yield csv("M", a, i, literal, i, *vals)


def words():
    for _, w in ref["examples"]():
        yield w
    def block(j):
        return "".join(abc[(i-j) % 8]*2 for i in range(8))
    # The eight sharp L4 gate examples (799f59e4).
    base = block(0)+"".join(block(j)[:2]+block(j) for j in range(1, 9))
    yield base
    for i in range(1, 8):
        yield abc[i]*2+base
    for e in product((1, 2), repeat=6):
        label = "a"+"".join(c*n for c, n in zip("bcdefg", e))+"a"
        for bridge in ["h", "hhh"]:
            yield "h"+label+bridge+"gfedcbag"
            yield "h"+label+bridge+label


def trace(w, stats):
    good = ref["free"](w)
    rows = [0]*7
    visits = []
    groups = []
    prev = None
    for pid, j, rank, label, e, paid in ref["scan"](w):
        rows[rank-1] += paid
        if rank != 6:
            continue
        if prev != (pid, j-1):
            groups.append({})
        value = cost(e)[-1]
        visits.append((label, value))
        groups[-1][label] = value
        prev = (pid, j)
    unique = dict(visits)
    paid = rows[5]
    chain_keys = sum(map(len, groups))
    chain_cost = sum(sum(g.values()) for g in groups)
    once = sum(unique.values())
    per_visit = sum(v for _, v in visits)
    loss = 480+sum(rows)-3*len(w)
    stats["free" if good else "nonfree"] += 1
    stats["different_chains_same_key"] += chain_keys > len(unique)
    stats["nonfree_overdraft"] += 14*paid > once
    if good:
        assert chain_keys == len(unique) and chain_cost == once
        assert 14*paid <= once <= 352719360
        assert loss >= 0 and all(r <= b for r, b in zip(rows, bounds))
        assert 3*len(w)+loss <= 57592728+paid <= 82786968
        stats["multiple_chains"] += len(groups) > 1
        stats["visit_overcount"] += per_visit > once
        stats["tight_used_nonempty"] += bool(visits) and once == 14*paid
        if len(w) >= 160:
            assert loss == 0 and sum(rows) == 3*len(w)-480
            stats["zero_loss"] += 1
    return csv("W", w, loss, csv(*rows, sep=","), len(visits), len(groups), chain_keys,
               len(unique), paid, chain_cost, once, per_visit)


def main():
    stats = Counter()
    labels = list(catalog())
    words_in = list(dict.fromkeys(words()))
    lines = labels + [trace(w, stats) for w in words_in]
    assert len(labels) == 512 and stats["zero_loss"] == 8
    assert min(stats.values()) > 0 and len(stats) == 8
    assert 480+sum(bounds[:5])+bounds[6] == 57592728
    assert 480+sum(bounds) == 82786968 == 3*27595656 < 3*27595657
    data = ("\n".join(lines)+"\n").encode()
    source = ("\n".join(words_in)+"\n").encode()
    if len(sys.argv) > 1:
        for name, blob in [("words", source), ("vectors", data)]:
            with (Path(sys.argv[1])/name).open("xb") as f:
                f.write(blob)
    print(json.dumps(dict(verdict="PASS", stats=stats, labels=len(labels),
        words=len(words_in), vectors=len(lines), bytes=len(data),
        sha256=hashlib.sha256(data).hexdigest(),
        input_sha256=hashlib.sha256(source).hexdigest()), sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
