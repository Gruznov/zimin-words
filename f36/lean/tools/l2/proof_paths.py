"""Find paths through exported Lean proof values to every actual witness range."""
import argparse
from array import array
import hashlib
import json
from pathlib import Path


PREFIX = "ZiminF36."
OLD_PILOTS = {0, 1, 3, 96, 244}


def load_stream(path):
    names, values = [""], {}
    refs = array("i")
    columns = [array("i") for _ in range(3)]
    stream_hash = hashlib.sha256()
    with path.open("rb") as stream:
        for line in stream:
            stream_hash.update(line)
            row = json.loads(line)
            if "in" in row:
                index = row.pop("in")
                (kind, part), = row.items()
                if index != len(names) or kind not in {"str","num"}:
                    raise ValueError("unexpected name record")
                prefix = names[part["pre"]]
                component = part["str"] if kind == "str" else "#"+str(part["i"])
                names.append((prefix+"." if prefix else "")+component)
            elif "ie" in row:
                index = row.pop("ie")
                (kind, term), = row.items()
                if index != len(refs):
                    raise ValueError("unexpected expression index")
                links = [term[k] for k in ("type","value","body","fn","arg","struct")
                         if isinstance(term,dict) and k in term]
                if len(links)>3 or any(not 0<=v<index for v in links):
                    raise ValueError("malformed expression edges")
                for i, column in enumerate(columns):
                    column.append(links[i] if i<len(links) else -1)
                refs.append(term["name"] if kind=="const" else -1)
            elif any(k in row for k in ("thm","def","opaque")):
                _, entry = next(iter(row.items()))
                name = names[entry["name"]]
                if name.startswith((PREFIX,"_private."+PREFIX)):
                    values[name] = entry["value"]
    return names, values, refs, columns, stream_hash.hexdigest()


def inspect(path):
    names, values, refs, columns, digest = load_stream(path)

    def dependencies(start, stops):
        visited = bytearray(len(refs))
        used = {start}
        work = [values[start]]
        while work:
            i = work.pop()
            if visited[i]:
                continue
            visited[i] = 1
            work.extend(c[i] for c in columns if c[i]>=0)
            if refs[i]>=0:
                name = names[refs[i]]
                if name in values and name not in used:
                    used.add(name)
                    if name not in stops:
                        work.append(values[name])
        return used

    witness_free = PREFIX+"witness_free"
    ranges = [PREFIX+(f"pilot{i}" if i in OLD_PILOTS else f"Lower.range{i:03d}")
              for i in range(245)]
    seen = dependencies(witness_free, set())
    mandatory = {PREFIX+s for s in ("free_of_covered","witness_checked","witness_all_starts",
                                     "Lower.suffixAt","Lower.ofBuffer","Lower.join")}
    missing = (set(ranges)|mandatory) - seen
    if missing:
        raise ValueError(f"{witness_free} missing body dependencies: {sorted(missing)}")
    bounds = [PREFIX+s for s in ("lower_bound","lower_bound_morphic","free_prefix")]
    for root in bounds:
        if witness_free not in dependencies(root,{witness_free}):
            raise ValueError(f"{root} does not reach witness_free")
    return dict(sha256=digest,expression_nodes=len(refs),checked_lower_roots=bounds,
                free_root=witness_free,structural_dependencies=sorted(mandatory),
                ranges_reached_in_order=ranges,distinct_ranges=len(set(ranges)),
                total_starts=sum(346 if i==244 else 512 for i in range(245)))


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stream",type=Path)
    args=parser.parse_args()
    print(json.dumps(inspect(args.stream),indent=2))
