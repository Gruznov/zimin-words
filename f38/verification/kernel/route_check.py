"""Follow the actual arguments of finish in the raw export, independently of chains.py.
Usage: python3 -IB route_check.py file.raw.ndjson layout.json
The kernel checks typing. This audit checks which routes and witnesses were used.
"""
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from readback import APP, CONST, Export, FINISH, L2, NS, PACKED, ROOT, ROWS, ROWS_SHA256, statement


def acted(g, window):
    """Apply the affine permutation in GF(8) without changing the eight sign bits."""
    assert 0 <= g < 56
    result = window & 0x88888888
    for i in range(0, 32, 4):
        a, b, y = 1 + g // 8, (window >> i) & 7, g % 8
        while b:
            if b & 1:
                y ^= a
            b >>= 1
            a = (2 * a) ^ (11 if a >= 4 else 0)
        result |= y << i
    return result


def check(t, layout):
    assert __debug__ and layout['rows_sha256'] == ROWS_SHA256
    pages, walks = layout['pages'], layout['walks']
    stream = sha256()
    position = count = 0
    sources, seats = {}, Counter()
    overlaps = []
    sizes = Counter()
    nat = t.nat

    def unfold(i):
        # Only the named list definitions, never expand arithmetic.
        if t.kind[i] == CONST and t.const(i).startswith(L2):
            return t.get(t.const(i), 'def')[1]
        return i

    def split(xs):
        return t.args(unfold(xs), 'HAppend.hAppend')[-2:]

    def same_path(xs, ys):
        # A nested has_left/right can infer a literal append instead of
        # the name of the child. Compare the chosen branch after expansion.
        if xs == ys or unfold(xs) == unfold(ys):
            return True
        a, b = split(xs)
        c, d = split(ys)
        return same_path(a, c) and same_path(b, d)

    def call(i):
        # Lean may factor out a closed subproof under a private name.
        while t.kind[i] == CONST:
            i = t.get(t.const(i))[1]
        head = i
        while t.kind[head] == APP:
            head = t.x[head]
        name = t.const(head)
        assert name.startswith(L2), name
        return name[len(L2):], t.args(i, name)

    def group(i):
        ty, v, inst = t.args(i, 'OfNat.ofNat')
        size, _, num = t.args(inst, 'Fin.instOfNat')
        assert t.const(ty) == NS + 'Pilot.Group.G' and nat(size) == 56 and v == num
        g = nat(v)
        assert g < 56
        return g

    def leaf(n, v, inv, cert, primary, s, end, weight):
        nonlocal position, count
        p = pages[position]
        tag = p['tag']
        assert t.const(cert) == L2 + 'c' + tag
        assert t.const(v) == L2 + 'v' + tag and t.const(inv) == L2 + 'o' + tag
        assert [p['first'], p['n'], p['start'], p['end'], p['weight']] == [count, nat(n), s, end, weight]
        data = nat(t.get(t.const(v), 'def')[1])
        stream.update(data.to_bytes(nat(n) * 19, 'little'))
        charge = 0
        for offset in range(nat(n)):
            assert data & 65535 == count and (count < 31440) == primary
            assert (data >> 24) & 0xffffffff == s
            if primary:
                sources[v, offset] = (count, s)
            length = (data >> 19) & 31
            charge += length + sum((data >> (59 + 4*i)) & 1 for i in range(length))
            s = (data >> 120) & 0xffffffff
            data >>= 152
            count += 1
        assert s == end and charge * (56 if primary else 1) == weight
        position += 1

    def leg(proof, primary):
        ty, value = t.get(t.const(proof))
        xs, inv, b, s, end, w = t.args(ty, L2 + 'Leg')
        assert t.const(b) == ('Bool.true' if primary else 'Bool.false')
        op, args = call(value)
        if op == 'leg_page':
            n, v, out, mode, a, z, weight, cert, _ = args
            assert [out, mode, a, z, weight] == [inv, b, s, end, w]
            assert t.args(unfold(xs), PACKED + 'rows') == [n, v]
            leaf(n, v, inv, cert, primary, nat(s), nat(end), nat(w))
        else:
            assert op == 'leg_join'
            left, right, i, j, out, mode, a, mid, z, u, v, l, r, _ = args
            assert [left, right] == split(xs) and [out, mode, a, z] == [inv, b, s, end]
            assert leg(l, primary) == (left, i, a, mid, u)
            assert leg(r, primary) == (right, j, mid, z, v)
            assert nat(u) + nat(v) == nat(w)
        return xs, inv, s, end, w

    def witness(h, expected):
        xs = main
        while True:
            op, args = call(h)
            if op == 'has_page':
                n, v, i, s, _, _ = args
                assert t.args(unfold(xs), PACKED + 'rows') == [n, v] and nat(i) < nat(n)
                row, source = sources[v, nat(i)]
                assert source == nat(s) == nat(expected)
                return row
            assert op in ('has_left', 'has_right')
            left, right, s, h = args
            a, b = split(xs)
            assert same_path(a, left) and same_path(b, right) and nat(s) == nat(expected)
            xs = left if op == 'has_left' else right

    def loops(proof):
        ty, value = t.get(t.const(proof))
        anchor, ys, inv, w = t.args(ty, L2 + 'Loops')
        assert anchor == main
        op, args = call(value)
        if op == 'one_loop':
            m, xs, out, s, weight, l, _, att = args
            assert [m, out, weight] == [main, inv, w]
            _, hd, tl = t.args(unfold(ys), 'List.cons')
            assert hd == xs and len(t.args(tl, 'List.nil')) == 1
            start, before = position, count
            assert leg(l, False) == (xs, inv, s, s, w)
            assert walks[1 + sum(sizes.values())] == [start, position]
            sizes[count - before] += 1
            name, a = call(att)
            root, src, dest, h, g, _ = a
            assert name == 'attachment' and root == main and dest == s
            witness(h, src)
            assert acted(group(g), nat(src)) == nat(s)
            seats[nat(s)] += 1
        else:
            assert op == 'loops_join'
            m, left, right, i, j, out, u, v, l, r, _ = args
            assert m == main and out == inv and split(ys) == [left, right]
            assert loops(l) == (left, i, u)
            assert loops(r) == (right, j, v)
            assert nat(u) + nat(v) == nat(w)
        return ys, inv, w

    ty, value = t.get(ROOT)
    statement(t, ty)
    op, args = call(value)
    assert L2 + op == FINISH
    main, extras, i, j, _, s, end, u, w, l, r, _, _, meets, cut, _ = args
    assert leg(l, True) == (main, i, s, end, u)
    assert count == 31440 and walks[0] == [0, position] and acted(6, nat(s)) == nat(end)
    op, (m, a, b) = call(meets)
    assert op == 'both_overlaps' and m == main
    for proof, z in ((a, 43), (b, 23)):
        op, (m, x, y, hx, hy, g, _) = call(proof)
        assert op == 'overlap' and m == main and group(g) == z
        assert nat(x) == acted(z, nat(y))
        overlaps.append([witness(hx, x), witness(hy, y), z])
    op, (m, x, h, _) = call(cut)
    assert op == 'cut_at' and m == main and nat(x) == 0xfedcba98
    opening = witness(h, x)
    assert loops(r) == (extras, j, w)
    assert len(walks) == 758 and sizes == {8: 720, 112: 1, 384: 35, 1344: 1}
    assert Counter(seats.values()) == {1: 747, 2: 5}
    assert count == ROWS and position == len(pages) and stream.hexdigest() == ROWS_SHA256
    assert nat(u) + nat(w) == 27595496
    return dict(verdict='PASS', root=ROOT, export_sha256=t.sha256, rows_sha256=stream.hexdigest(),
                rows=count, pages=position, terminal=6, overlaps=overlaps, cut=opening,
                primary_weight=nat(u), extra_weight=nat(w), weight=nat(u)+nat(w),
                loop_sizes=dict(sizes), seats=len(seats), insertions=sum(seats.values()))


if __name__ == '__main__':
    raw = Path(sys.argv[2]).read_bytes()
    with Path(sys.argv[1]).open('rb') as f:
        result = check(Export(f), json.loads(raw))
    result['layout_sha256'] = sha256(raw).hexdigest()
    print(json.dumps(result, sort_keys=True))
