"""Decode the closed witness from the actual checked NDJSON, independently of Lean and of the generator."""
from array import array
import hashlib
import json
from pathlib import Path
import sys

PREFIX = "ZiminF36."
EXPECTED = "e74942878b29af941a9a11207e5fe881d501c459a4e7031151e2c43f32fcadb1"


def check(ok, detail):
    if not ok:
        raise ValueError(detail)


def recover(export, source, output):
    names = [()]
    constants, numbers, definitions = {}, {}, {}
    functions, arguments, depths = array("i"), array("i"), array("I")
    with export.open("rb") as stream:
        for line in stream:
            row = json.loads(line)
            if "in" in row:
                idx = row.pop("in")
                (k, part), = row.items()
                check(idx == len(names), "nonsequential name")
                names.append(names[part["pre"]] + (part["str"] if k == "str" else part["i"],))
            elif "ie" in row:
                idx = row.pop("ie")
                (k, v), = row.items()
                check(idx == len(depths), "nonsequential expression")
                children = [v[p] for p in ("type","value","body","fn","arg","struct") if type(v) is dict and p in v]
                depths.append(1 + max((depths[c] for c in children), default=0))
                functions.append(v["fn"] if k == "app" else -1)
                arguments.append(v["arg"] if k == "app" else -1)
                if k == "const":
                    constants[idx] = (names[v["name"]], tuple(v["us"]))
                if k == "natVal":
                    numbers[idx] = v
            elif "def" in row:
                d = row["def"]
                name = names[d["name"]]
                if name[:1] == ("ZiminF36",):
                    definitions[name] = d["value"]

    def name(s):
        return tuple(s.split("."))

    def const(i, s, us=()):
        check(constants.get(i) == (name(s), us), f"expected constant {s} at {i}")

    def app(i):
        check(0 <= i < len(depths) and functions[i] >= 0, f"expected application at {i}")
        return functions[i], arguments[i]

    def numeral(i):
        f, instance = app(i)
        f, literal = app(f)
        op, ty = app(f)
        const(op, "OfNat.ofNat", (0,))
        const(ty, "Nat")
        op, second = app(instance)
        const(op, "instOfNatNat")
        check(literal == second and literal in numbers, "nonstandard Nat literal or instance")
        value = int(numbers[literal])
        check(str(value) == numbers[literal] and value >= 0, "invalid Nat literal")
        return value

    def literal_tree(expr, wrapper):
        for fn in wrapper:
            head, expr = app(expr)
            const(head, fn)
        const(expr, PREFIX+"literalTree")

    literal_tree(definitions[name(PREFIX+"witness")], [PREFIX+"PackedTree.word"])
    literal_tree(definitions[name(PREFIX+"source")], ["String.mk", PREFIX+"PackedTree.chars"])
    # The outer tree must reference exactly the 245 chunks once each and in order.
    chunks = []
    stack = [definitions[name(PREFIX+"literalTree")]]
    while stack:
        node = stack.pop()
        if node in constants:
            target = PREFIX + f"chunk{len(chunks):03d}"
            const(node, target)
            chunks.append(definitions[name(target)])
        else:
            f, r = app(node)
            head, l = app(f)
            const(head, PREFIX+"PackedTree.join")
            stack.extend((r, l))
    check(len(chunks) == 245, "chunk count")
    word = bytearray()
    leaves = 0
    for i, root in enumerate(chunks):
        start = len(word)
        stack = [root]
        while stack:
            f, r = app(stack.pop())
            head, l = app(f)
            if constants.get(head) == (name(PREFIX+"PackedTree.join"), ()):
                stack.extend((r, l))
                continue
            const(head, PREFIX+"PackedTree.leaf")
            width, number = numeral(l), numeral(r)
            check(1 <= width <= 32 and number < 6**width, "invalid packed leaf")
            for _ in range(width):
                number, digit = divmod(number, 6)
                word.append(97 + digit)
            leaves += 1
        check(len(word)-start == (512 if i<244 else 346), "decoded chunk width")
    digest = hashlib.sha256(word).hexdigest()
    check(len(word) == 125274 and digest == EXPECTED, "recovered word differs from pinned SHA-256")
    check(word == source.read_bytes(), "recovered word differs byte-for-byte from supplied ports.txt")
    with output.open("xb") as out:
        out.write(word)
    return dict(verdict="PASS", bytes=len(word), chunks=len(chunks), leaves=leaves,
                expressions=len(depths), maximum_expression_depth=max(depths), sha256=digest)


if __name__ == "__main__":
    print(json.dumps(recover(*map(Path,sys.argv[1:])), indent=2))
