"""Decode the closed witness from the actual checked NDJSON, independently of Lean and of the generator."""
from array import array
import hashlib
import json
from pathlib import Path
import sys

PREFIX = "ZiminF37."
EXPECTED = "9650c842b9ebb1496e92cee8539eb9b79ef3d80a374c42084c3d537b121f1d0c"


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
                if name[:1] == ("ZiminF37",):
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
    # The outer tree must reference exactly the 3390 chunks once each and in order.
    visited = set()
    chunks = []
    stack = [definitions[name(PREFIX+"literalTree")]]
    while stack:
        node = stack.pop()
        if node in constants:
            symbol,levels=constants[node]
            if symbol[:1] == ("ZiminF37",) and symbol[1].startswith("span"):
                check(not levels and symbol not in visited, "repeated or polymorphic interval")
                visited.add(symbol)
                stack.append(definitions[symbol])
                continue
            target = PREFIX + f"chunk{len(chunks):04d}"
            const(node, target)
            chunks.append(definitions[name(target)])
        else:
            f, r = app(node)
            head, l = app(f)
            const(head, PREFIX+"PackedTree.join")
            stack.extend((r, l))
    check(len(chunks) == 3390, "chunk count")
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
            check(1 <= width <= 32 and number < 7**width, "invalid packed leaf")
            for _ in range(width):
                number, digit = divmod(number, 7)
                word.append(97 + digit)
            leaves += 1
        check(len(word)-start == (512 if i<3389 else 524), "decoded chunk width")
    digest = hashlib.sha256(word).hexdigest()
    check(len(word) == 1735692 and digest == EXPECTED, "recovered word differs from pinned SHA-256")
    check(word == source.read_bytes(), "recovered word differs byte-for-byte from supplied witness.txt")
    check(leaves==54241,"leaf count")
    def pages(label, count):
        values=[]
        expanded=set()
        def visit(node,lo,hi):
            if node in constants:
                symbol,levels=constants[node]
                check(not levels and symbol==name(PREFIX+f"{label}_{lo}_{hi}") and
                      symbol not in expanded,"wrong page interval")
                expanded.add(symbol)
                visit(definitions[symbol],lo,hi)
                return
            f,right=app(node)
            if hi-lo==1:
                const(f,PREFIX+"AnchorPages.page")
                n=numeral(right)
                check(n.bit_length() <= 2688, "oversized page group")
                values.extend((n >> (21*j)) & 2097151 for j in range(128))
            else:
                g,left=app(f)
                head,cut=app(g)
                const(head,PREFIX+"AnchorPages.branch")
                mid=(lo+hi)//2
                check(numeral(cut)==mid,"bad page split")
                visit(left,lo,mid)
                visit(right,mid,hi)
        visit(definitions[name(PREFIX+label)],0,(count+127)//128)
        check(not any(values[count:]),"nonzero padding")
        return values[:count]

    seeds=pages("seeds",262133)
    positions=pages("positions",1376923)
    # Forward scan, independently of L0's reverse scan and packing code.
    first={}
    for i,x in enumerate(word):
        j=word.find(x,i+2)
        if j<0:
            check(i>=1735678,"missing return")
            continue
        k=1
        for y in word[i:j+1]:
            k=k*7+(y-97)
        first.setdefault(k,i)
    used=bytearray(len(positions))
    for k,i in first.items():
        seed=seeds[k%262133]
        slot=(k*(1+11400714819323198485*seed) % ((1<<127)-1)) % 1376923
        check(not used[slot] and positions[slot]==i,"wrong or colliding anchor")
        used[slot]=1
    check(len(first)==1032687 and max(first).bit_length()==105,"key census")
    encoded=bytearray()
    for fields in (seeds,positions):
        for i in range(0,len(fields),32):
            n=0
            for value in reversed(fields[i:i+32]):
                n=n*2097152+value
            encoded.extend(n.to_bytes(84,"little"))
    table_hash=hashlib.sha256(encoded).hexdigest()
    check(table_hash=="6519b575e889681f077c7f23b992000070dfe166d7e0fd027473c4865524d560",
          "full L0 table mismatch")
    output.with_suffix(".pages").write_bytes(encoded)
    with output.open("xb") as out:
        out.write(word)
    return dict(verdict="PASS", bytes=len(word), keys=len(first), table_sha256=table_hash, chunks=len(chunks), leaves=leaves,
                expressions=len(depths), maximum_expression_depth=max(depths), sha256=digest)


if __name__ == "__main__":
    print(json.dumps(recover(*map(Path,sys.argv[1:])), indent=2))
