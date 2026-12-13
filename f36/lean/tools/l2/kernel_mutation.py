"""Make a single, fully recorded data mutation inside a real proof export."""
import argparse
import hashlib
import json
from pathlib import Path


def require(test, message):
    if not test:
        raise ValueError(message)


def encode(row):
    return json.dumps(row, separators=(",", ":"), ensure_ascii=False).encode() + b"\n"


def mutate(kind, source, canonical, destination):
    word = canonical.read_bytes()
    require(len(word) == 125274 and hashlib.sha256(word).hexdigest() ==
            "e74942878b29af941a9a11207e5fe881d501c459a4e7031151e2c43f32fcadb1",
            "wrong canonical mutation input")
    if kind == "letter":
        # In a 512-letter chunk the final leaf holds exactly this many base-six digits.
        width = (len(word)-1) % 32 + 1
        value = sum((x-97) * 6**j for j, x in enumerate(word[-width:]))
        last = word[-1] - 97
        replacement = value + (((last+1) % 6) - last) * 6**(width-1)
        needle = f'"natVal":"{value}"'.encode()
        target_word = word[:-1] + bytes([97+(last+1) % 6])
    else:
        require(word[:512] != word[512:1024], "identical parts in swap control")
        target_word = word[512:1024] + word[:512] + word[1024:]
    names = [""]
    pending = None
    changed = []
    input_hash = hashlib.sha256()
    output_hash = hashlib.sha256()
    with source.open("rb") as src, destination.open("xb") as dst:
        def emit(line):
            dst.write(line)
            output_hash.update(line)
        for index, line in enumerate(src):
            input_hash.update(line)
            if kind == "letter" and needle in line:
                row = json.loads(line)
                require(set(row) == {"ie","natVal"} and row["natVal"] == str(value),
                        "unexpected numeral record")
                row["natVal"] = str(replacement)
                changed.append(dict(line=index, expr=row["ie"], before=value, after=replacement))
                emit(encode(row))
                continue
            if kind == "swap":
                if b'"in":' in line:
                    row = json.loads(line)
                    part = row.get("str", row.get("num"))
                    require(row["in"] == len(names), "nonsequential name in swap control")
                    prefix = names[part["pre"]]
                    atom = str(part.get("str",part.get("i")))
                    names.append((prefix+"." if prefix else "") + atom)
                elif b'"def":' in line:
                    row = json.loads(line)
                    item = row["def"]
                    name = names[item["name"]]
                    if name == "ZiminF36.chunk000":
                        require(not changed and pending is None, "duplicate first chunk")
                        pending = (index, row)
                        continue
                    if name == "ZiminF36.chunk001":
                        require(pending is not None, "second chunk preceded first")
                        first_line, first = pending
                        a, b = first["def"]["value"], item["value"]
                        require(a != b, "two chunk bodies are identical")
                        first["def"]["value"], item["value"] = b, a
                        changed = [dict(line=first_line,name="ZiminF36.chunk000",before=a,after=b),
                                   dict(line=index,name=name,before=b,after=a)]
                        # Emit the two definitions after both bodies. The exact ordered
                        # declaration sequence survives and both expression refs point back.
                        emit(encode(first)); emit(encode(row))
                        pending = None
                        continue
                if pending is not None:
                    require(any(key in line for key in (b'"ie":',b'"in":',b'"il":')),
                            "intervening declaration between chunks")
            emit(line)
    require(pending is None and len(changed) == (1 if kind == "letter" else 2),
            "mutation did not change precisely the intended data")
    return dict(kind=kind, source_sha256=input_hash.hexdigest(), mutant_sha256=output_hash.hexdigest(),
                expected_word_sha256=hashlib.sha256(target_word).hexdigest(), records=changed,
                rejection="ValueError: recovered word differs from pinned SHA-256")


if __name__ == "__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("kind", choices=("letter","swap"))
    parser.add_argument("stream",type=Path)
    parser.add_argument("canonical",type=Path)
    parser.add_argument("destination",type=Path)
    args=parser.parse_args()
    print(json.dumps(mutate(args.kind,args.stream,args.canonical,args.destination),indent=2))
