"""Check every declaration of two NDJSON streams modulo Lean 4.19 string spelling.

The writer's index map and intern table are not inputs. Replace an expression
reference by a structural digest of the referenced term and form a fingerprint
of every declaration, including mutual types, constructors, recursors and rules.
All non-expression rows retain their order. The right stream must be literal free.
"""
import hashlib
import json
from pathlib import Path
import sys


def fingerprint(record):
    return hashlib.sha256(json.dumps(record, sort_keys=True, ensure_ascii=False,
                          separators=(",", ":")).encode()).digest()


def inventory(path, allow_literals):
    nodes = []
    names = [()]
    indices = {}
    digest = hashlib.sha256()
    literals = 0
    groups = 0

    def semantic(node):
        if isinstance(node, dict):
            return {k: (nodes[v].hex() if k in ("body","value","type","rhs","fn","arg","struct")
                        else semantic(v)) for k,v in node.items()}
        if isinstance(node, list):
            return [semantic(x) for x in node]
        return node

    def spelling(s):
        def constant(parts, universe):
            return fingerprint({"const":{"name":indices[parts],"us":universe}}).hex()

        def apply(function, argument):
            return fingerprint({"app":{"fn":function,"arg":argument}}).hex()

        char = constant(("Char",), [])
        prefix = apply(constant(("List","cons"), [0]), char)
        rest = apply(constant(("List","nil"), [0]), char)
        of_nat = constant(("Char","ofNat"), [])
        for code in map(ord, reversed(s)):
            n = fingerprint({"natVal":str(code)}).hex()
            rest = apply(apply(prefix,apply(of_nat,n)),rest)
        return bytes.fromhex(apply(constant(("String","mk"), []),rest))

    with path.open("rb") as stream:
        for line in stream:
            row = json.loads(line)
            if "ie" in row:
                if row.pop("ie") != len(nodes):
                    raise ValueError("expression index")
                if "strVal" in row:
                    if not allow_literals:
                        raise ValueError("target still contains a string literal")
                    literals += 1
                    nodes.append(spelling(row["strVal"]))
                else:
                    nodes.append(fingerprint(semantic(row)))
                continue
            if "in" in row:
                if row["in"] != len(names):
                    raise ValueError("name index")
                item = row.get("str",row.get("num"))
                name = names[item["pre"]]+(item.get("str",item.get("i")),)
                names.append(name)
                indices[name] = row["in"]
            elif "il" not in row and "meta" not in row:
                groups += 1
                row = semantic(row)
            digest.update(fingerprint(row))
    return {"declaration_groups":groups,"literals":literals,"stream_digest":digest.hexdigest()}


def check(left, right):
    a = inventory(left,True)
    b = inventory(right,False)
    if a["stream_digest"] != b["stream_digest"] or a["declaration_groups"] != b["declaration_groups"]:
        raise ValueError("changed declaration, name or level")
    print(json.dumps({"original":a,"constructors":b,"verdict":"PASS"}))


def negative_control(original, target):
    altered = original.with_name("wrong-string.ndjson")
    changed = False
    with original.open() as src, altered.open("x") as dst:
        for line in src:
            row = json.loads(line)
            if row.get("strVal") == "a" and not changed:
                row["strVal"] = "b"
                changed = True
            dst.write(json.dumps(row)+"\n")
    if not changed:
        raise ValueError("control literal missing")
    try:
        check(altered,target)
    except ValueError as exc:
        if str(exc) != "changed declaration, name or level":
            raise
        print("Rejected the character substitution a -> b in a proof closure.")
    else:
        raise ValueError("substitution accepted")


if __name__ == "__main__":
    if sys.argv[1] == "--negative-control":
        negative_control(Path(sys.argv[2]),Path(sys.argv[3]))
    else:
        check(Path(sys.argv[1]),Path(sys.argv[2]))
