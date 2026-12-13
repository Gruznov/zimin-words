"""Make one recorded mutation of a real L8 export for a negative control. Development of the mutant
streams is temporary; the receipt keeps the edited records and both SHA-256 identities.

bad-proof ROOT   the value of the theorem ROOT is replaced by its own type expression. The kernel
                 must reject the corrupted proof (control A on a real export).
leak ROOT        a new axiom `ZiminF36.leakUpper` with the type of ROOT is added and the value of
                 ROOT becomes this axiom. Strict nanoda must reject the unpermitted axiom (control B
                 on a real export). The theorem record of ROOT is moved after the new records; this
                 requires that no later record refers to ROOT.
drop NAME        the declaration record of NAME is removed. The completeness audit must report the
                 dangling reference (control H).
"""
import argparse
import hashlib
import json
from pathlib import Path

LEAK = "leakUpper"


def require(ok, message):
    if not ok:
        raise ValueError(message)


def encode(row):
    return json.dumps(row, separators=(",", ":"), ensure_ascii=False).encode() + b"\n"


def mutate(kind, target, source, destination):
    lines = source.read_bytes().splitlines(keepends=True)
    names = [""]
    name_count = expr_count = 0
    position = None
    for index, line in enumerate(lines[1:], 1):
        row = json.loads(line)
        if "in" in row:
            (tag, part), = ((k, v) for k, v in row.items() if k != "in")
            atom = part["str"] if tag == "str" else "#" + str(part["i"])
            prefix = names[part["pre"]]
            names.append((prefix + "." if prefix else "") + atom)
            name_count += 1
        elif "ie" in row:
            expr_count += 1
        elif "il" not in row:
            (tag, data), = row.items()
            entries = [e for group in data.values() for e in group] if tag == "inductive" else [data]
            if any(names[e["name"]] == target for e in entries):
                require(position is None, f"repeated declaration {target}")
                require(kind == "drop" or tag == "thm", f"{target} is not a theorem")
                position = index
    require(position is not None, f"no declaration {target}")
    original = json.loads(lines[position])
    record = dict(kind=kind, target=target, line=position, before=original)
    out = list(lines)
    if kind == "drop":
        del out[position]
        record["after"] = None
    elif kind == "bad-proof":
        changed = json.loads(lines[position])
        require(changed["thm"]["value"] != changed["thm"]["type"], "value already equals type")
        changed["thm"]["value"] = changed["thm"]["type"]
        out[position] = encode(changed)
        record["after"] = changed
    else:
        target_index = names.index(target)
        for later in lines[position + 1:]:
            row = json.loads(later)
            if "ie" in row and "const" in row:
                require(row["const"]["name"] != target_index, f"a later expression refers to {target}")
        require("ZiminF36" in names and "ZiminF36." + LEAK not in names, "unexpected name table")
        new_name = len(names)
        new_expr = expr_count
        thm = json.loads(lines[position])["thm"]
        axiom = {"axiom": {"type": thm["type"], "name": new_name, "levelParams": thm["levelParams"],
                           "isUnsafe": False}}
        changed = {"thm": dict(thm, value=new_expr)}
        require(not thm["levelParams"], "leak control expects a theorem without universe parameters")
        added = [{"str": {"str": LEAK, "pre": names.index("ZiminF36")}, "in": new_name},
                 {"const": {"name": new_name, "us": []}, "ie": new_expr}, axiom, changed]
        del out[position]
        out.extend(encode(row) for row in added)
        record["after"] = added
    data = b"".join(out)
    with destination.open("xb") as stream:
        stream.write(data)
    record.update(source_sha256=hashlib.sha256(b"".join(lines)).hexdigest(),
                  mutant_sha256=hashlib.sha256(data).hexdigest(), names=name_count, expressions=expr_count)
    return record


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("kind", choices=("bad-proof", "leak", "drop"))
    parser.add_argument("target")
    parser.add_argument("stream", type=Path)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    print(json.dumps(mutate(args.kind, args.target, args.stream, args.destination), indent=2))
