"""Spell NDJSON string literals in Lean 4.19 constructor syntax.

Reads an unmodified lean4export 3.1 file. It preserves the relative order and
indices of names, levels and declarations, and interns expressions again.
l6_string_equivalence.py independently checks the resulting entire export.
"""
from array import array
import json
from pathlib import Path
import sys

POINTERS = {"fn", "arg", "struct", "type", "body", "value", "rhs"}


def remap(node, indices):
    if isinstance(node, list):
        return [remap(x, indices) for x in node]
    if isinstance(node, dict):
        return {key: indices[val] if key in POINTERS else remap(val, indices)
                for key, val in node.items()}
    return node


def convert(source, dest):
    names = {0: ""}
    prim = {}
    indices = array("I")
    interned = {}
    literals = 0

    with source.open("rb") as src, dest.open("x", encoding="utf-8") as dst:
        def emit(obj):
            dst.write(json.dumps(obj, ensure_ascii=False, separators=(",", ":"))+"\n")

        def expr(tag, data):
            key = json.dumps([tag, data], sort_keys=True, ensure_ascii=False, separators=(",", ":"))
            if key not in interned:
                idx = len(interned)
                interned[key] = idx
                emit({"ie":idx, tag:data})
            return interned[key]

        def app(fn, arg):
            return expr("app", {"fn":fn, "arg":arg})

        def const(name, us=()):
            return expr("const", {"name":prim[name], "us":list(us)})

        def string_term(value):
            char = const("Char")
            tail = app(const("List.nil", [0]), char)
            cons = app(const("List.cons", [0]), char)
            for letter in reversed(value):
                code = ord(letter)
                if 0xd800 <= code <= 0xdfff:
                    raise ValueError("not a Unicode scalar")
                head = app(const("Char.ofNat"), expr("natVal", str(code)))
                tail = app(app(cons, head), tail)
            return app(const("String.mk"), tail)

        for line in src:
            row = json.loads(line)
            if "in" in row:
                if "str" in row:
                    part = row["str"]
                    if part["pre"] in names and "." not in part["str"]:
                        name = ".".join(filter(None,[names[part["pre"]],part["str"]]))
                        if name in {"Char","Char.ofNat","List","List.cons","List.nil","String","String.mk"}:
                            prim[name] = row["in"]
                            names[row["in"]] = name
                emit(row)
            elif "ie" in row:
                if row.pop("ie") != len(indices):
                    raise ValueError("out-of-order expression")
                (tag, data), = row.items()
                if tag == "strVal":
                    indices.append(string_term(data))
                    literals += 1
                else:
                    indices.append(expr(tag, remap(data, indices)))
            elif "il" in row or "meta" in row:
                emit(row)
            else:
                emit(remap(row, indices))
    print(json.dumps({"literals":literals,"original_expressions":len(indices),
                      "constructor_expressions":len(interned)}))


if __name__ == "__main__":
    convert(Path(sys.argv[1]), Path(sys.argv[2]))
