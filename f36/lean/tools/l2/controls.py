"""Audit the real L2 interval tree and exercise explicitly identified negative cases."""
import argparse
from dataclasses import dataclass
import hashlib
import json
from pathlib import Path
import re
import shutil
import sys
import os

PROJECT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(PROJECT / "tools"))
from measure import measure, save, sha

EXPECTED_SHA = "e74942878b29af941a9a11207e5fe881d501c459a4e7031151e2c43f32fcadb1"
LENGTH, WIDTH = 125274, 512
SLOTS = 245
ACCEPTED = {0, 1, 3, 96, 244}
HEADER = re.compile(r"^theorem (\w+) : coveredStarts anchor (\d+) (\d+) "
                    r"\(witness\.drop (\d+)\) = true :=(?: by)?[ \t]*\n([^\n]*)", re.M)
STRICT = re.compile(r"^private theorem (buffer\d{3}) :\s*"
                    r"strictStarts anchor (\d+) (\d+) \(chunk(\d{3})\.word \+\+ "
                    r"chunk(\d{3})\.word\) = true := by decide \+kernel\s*$", re.M)


def check(test, reason):
    if not test:
        raise ValueError(reason)


@dataclass(frozen=True)
class Span:
    start: int
    end: int
    leaves: tuple
    depth: int = 0


def word_statistics(word):
    check(len(word) == LENGTH and hashlib.sha256(word).hexdigest() == EXPECTED_SHA,
          "incorrect canonical witness")
    # At start i, next_end[x] is the earliest x at or after i+2.
    next_end = {}
    occurrences = []
    first = {}
    missing = []
    crossing = set()
    cross_count, longest, long_count, overhang = 0, 0, 0, 0
    for i in reversed(range(len(word))):
        if i+2 < len(word):
            next_end[word[i+2]] = i+2
        j = next_end.get(word[i])
        if j is None:
            missing.append(i)
            continue
        block = word[i:j+1]
        first[block] = i
        occurrences.append((i, block))
        longest = max(longest, len(block))
        long_count += len(block) > 12
        if i//WIDTH != j//WIDTH:
            crossing.add(i//WIDTH)
            cross_count += 1
            overhang = max(overhang, j+1 - (i//WIDTH+1)*WIDTH)
    right_hits = sum(i == first[b]+len(b) for i, b in occurrences)
    check(all(first[b] <= i <= first[b]+len(b) for i, b in occurrences),
          "computed global interval does not cover an actual start")
    check(sorted(missing) == list(range(125262,125274)), "wrong terminal starts")
    counts = dict(with_block=len(occurrences), distinct=len(first), longest=longest,
                  widths_over_12=long_count, cross_starts=cross_count, cross_seams=len(crossing),
                  most_right_context=overhang, closed_right_hits=right_hits)
    check(tuple(counts.values()) == (125262,73767,33,7692,2170,244,27,17286),
          f"unexpected source observations: {counts}")
    return counts | {"starts_without_block":sorted(missing)}


def read_partition(overrides=None):
    """Trace each actual operand to concrete chunks independently of the generator."""
    z = PROJECT / "ZiminF36"
    lower = z / "Lower"
    pieces_decl = (lower/"Sequence.lean").read_text().split("def pieces : List PackedTree := [", 1)[1].split("]", 1)[0]
    check(re.findall(r"chunk(\d{3})", pieces_decl) == [f"{i:03d}" for i in range(SLOTS)],
          "ordered chunk sequence differs")
    overrides = {} if overrides is None else overrides
    spans = {}
    stages = set()

    def insert(name, span):
        check(name not in spans, f"duplicate proof: {name}")
        spans[name] = span

    def add_leaf(name, i, width, pos, drop):
        expected = WIDTH*i
        needed = min(WIDTH, LENGTH-expected)
        check((pos, drop) == (expected, expected),
              f"wrong global offset for chunk {i:03d}: {pos}/{drop}, expected {expected}")
        check(width == needed, f"wrong length for chunk {i:03d}: {width}")
        insert(name, Span(pos, pos+width, (i,)))

    for i in sorted(ACCEPTED):
        src = (z/f"Pilot{i}.lean").read_text()
        name, width, pos, drop, _ = next(r for r in HEADER.findall(src) if r[0] == f"pilot{i}")
        add_leaf(name, i, int(width), int(pos), int(drop))

    def join(name, start, nleft, nright, left_name, right_name):
        check(left_name in spans and right_name in spans, f"unknown operand of {name}")
        left, right = spans[left_name], spans[right_name]
        check(left.start == start and left.end == start+nleft, f"left operand disagrees in {name}")
        check(right.start == left.end, f"nonadjacent operands in {name}: {left.end} != {right.start}")
        check(right.end == right.start+nright, f"right operand length disagrees in {name}")
        insert(name, Span(start, right.end, left.leaves + right.leaves, 1+max(left.depth,right.depth)))
        stages.add(name)

    pair = next(r for r in HEADER.findall((z/"Ranges.lean").read_text()) if r[0]=="pilotAdjacent")
    check(pair[1:4] == ("1024","0","0"), "accepted first composition type changed")
    join("pilotAdjacent",0,512,512,"pilot0","pilot1")
    found = set(ACCEPTED)
    for path in [lower/"Pilot.lean", *sorted(lower.glob("Group*.lean"))]:
        src = overrides[path.name] if path.name in overrides else path.read_text()
        strict = {n: (int(width), int(pos), int(k), int(nxt))
                  for n,width,pos,k,nxt in STRICT.findall(src)}
        for name, width, pos, drop, binding in HEADER.findall(src):
            if name in {"pilotPair", "pilotFar"}:
                continue
            check(re.fullmatch(r"range\d{3}",name), f"unexpected local range {name}")
            i = int(name[-3:])
            check(i not in found, f"duplicate chunk {i:03d}")
            found.add(i)
            check(strict.get(f"buffer{i:03d}") == (WIDTH,i*WIDTH,i,i+1),
                  f"incorrect strict buffer for {name}")
            check(binding.strip() == f"ofBuffer {i} (by decide) chunk{i:03d} chunk{i+1:03d} rfl buffer{i:03d}",
                  f"wrong concrete word binding for {name}")
            add_leaf(name,i,int(width),int(pos),int(drop))
    for i in range(SLOTS):
        check(i in found, f"missing leaf for chunk {i:03d}")
    pilot = (lower/"Pilot.lean").read_text()
    pairs = {n:(int(w),int(s),int(d),b.strip()) for n,w,s,d,b in HEADER.findall(pilot)}
    check(pairs["pilotPair"] == (1024,2048,2048,"join 2048 512 512 range004 range005"),
          "unexpected new pilot composition")
    check(pairs["pilotFar"] == (512,102400,102400,"range200"), "incorrect far pilot binding")
    join("pilotPair",2048,512,512,"range004","range005")
    insert("pilotFar",spans["range200"])

    assembly = overrides.get("Assembly.lean")
    if assembly is None:
        assembly = (lower/"Assembly.lean").read_text()
    for name,width,pos,drop,expression in HEADER.findall(assembly):
        if not re.fullmatch(r"span\d{3}_\d{3}",name):
            continue
        m = re.fullmatch(r"join (\d+) (\d+) (\d+) (\w+) (\w+)",expression.strip())
        check(m is not None, f"unknown composition syntax for {name}")
        start,nleft,nright=map(int,m.groups()[:3])
        left_name,right_name=m.groups()[3:]
        join(name,start,nleft,nright,left_name,right_name)
        span=spans[name]
        check((int(pos),int(drop),int(width)) == (span.start,span.start,span.end-span.start),
              f"declared interval differs from operands in {name}")
    root = spans["span000_245"]
    check((root.start,root.end,root.leaves) == (0,LENGTH,tuple(range(SLOTS))),
          "the final proof does not cover all ordered starts")
    check(len(stages)==SLOTS-1, "wrong join count")
    return dict(chunks=len(root.leaves),joins=len(stages),depth=root.depth,starts=root.end-root.start,
                new_starts=240*WIDTH,accepted_starts=2394)


def partition_cases():
    directory = PROJECT / "ZiminF36/Lower"
    tests = [
        ("skip 002","Group000.lean",
         "theorem range002 : coveredStarts anchor 512 1024 (witness.drop 1024) = true :=\n"
         "  ofBuffer 2 (by decide) chunk002 chunk003 rfl buffer002", "",
         "missing leaf for chunk 002"),
        ("offset 004","Pilot.lean","theorem range004 : coveredStarts anchor 512 2048",
         "theorem range004 : coveredStarts anchor 512 2049",
         "wrong global offset for chunk 004: 2049/2048, expected 2048"),
        ("repeat left operand","Assembly.lean","join 1024 512 512 range002 pilot3",
         "join 1024 512 512 range002 range002",
         "nonadjacent operands in span002_004: 1536 != 1024")]
    for case, filename, original, replacement, expected in tests:
        src = (directory / filename).read_text()
        check(src.count(original) == 1, f"invalid mutation target for {case}")
        yield case, {filename:src.replace(original,replacement)}, expected


def spelling_from_lean_data(data):
    """Read the digits in the input of the real Lean elaboration."""
    chunks = {}
    definitions = re.findall(r"^def chunk(\d{3}) : PackedTree :=\n([^\n]+)", data, re.M)
    for name, body in definitions:
        check(name not in chunks, f"duplicate chunk {name}")
        chunk = bytearray()
        for width, code in re.findall(r"\(\.leaf (\d+) (\d+)\)", body):
            width, code = int(width), int(code)
            check(0 < width <= 32 and 0 <= code < 6**width, "invalid packed leaf")
            for _ in range(width):
                code, digit = divmod(code, 6)
                chunk.append(97+digit)
        chunks[name] = bytes(chunk)
    tree = data.split("def literalTree : PackedTree :=",1)[1].split("def witness",1)[0]
    traversal = re.findall(r"chunk(\d{3})",tree)
    check(traversal == [f"{i:03d}" for i in range(SLOTS)] and len(chunks) == SLOTS,
          "incorrect packed data order")
    return b"".join(chunks[name] for name in traversal)


def representation_cases(literal):
    data = (PROJECT / "ZiminF36/Data.lean").read_text()
    check(spelling_from_lean_data(data) == literal, "actual Lean input spelling differs")
    token = re.search(r"\(\.leaf 32 (\d+)\)",data)
    start, end = token.span(1)
    original = int(token[1])
    replacement = original + (1 if original % 6 < 5 else -1)
    changed = spelling_from_lean_data(data[:start] + str(replacement) + data[end:])
    check(len(changed) == len(literal) and changed[0] != literal[0] and changed[1:] == literal[1:],
          "mutation should alter exactly one base-six digit")
    swap = re.sub(r"^def (chunk000|chunk001) :", lambda m:
                  "def " + ("chunk001" if m[1]=="chunk000" else "chunk000") + " :",data,flags=re.M)
    swapped = spelling_from_lean_data(swap)
    check(swapped == literal[512:1024]+literal[:512]+literal[1024:] and swapped != literal,
          "wrong packed chunk swap")
    def validate(word):
        check(hashlib.sha256(word).hexdigest()==EXPECTED_SHA,"packed word SHA-256 differs from COMPAT-01")
    results = []
    for case, bad in [("changed base-six leaf",changed),("swapped chunk bodies",swapped)]:
        row=expect_rejection(case,lambda:validate(bad),"packed word SHA-256 differs from COMPAT-01")
        row["mutated_sha256"] = hashlib.sha256(bad).hexdigest()
        results.append(row)
    return results


def expect_rejection(name, function, message):
    try:
        function()
    except ValueError as exc:
        observed=str(exc)
        check(observed == message, f"{name}: wrong rejection, got {observed}")
        return {"case":name,"expected":message,"observed":observed}
    raise ValueError(f"{name}: failure expected")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output",required=True,type=Path)
    args = parser.parse_args()
    out = args.output.resolve()
    out.mkdir(parents=True,exist_ok=False)
    literal = (PROJECT.parent/"compat-01/ports.txt").read_bytes()
    report = {"word":word_statistics(literal),"coverage":read_partition(),"rejections":[]}
    for name, override, reason in partition_cases():
        report["rejections"].append(expect_rejection(name, lambda:read_partition(override), reason))
    report["rejections"].extend(representation_cases(literal))
    lean = shutil.which("lean")
    check(lean is not None, "Lean is required")
    negative = PROJECT/"controlsL2/PrefixBeyond.lean"
    ledger = out/"commands"
    try:
        measure(ledger,"prefix-beyond",[lean,"-j1","-s","262144",str(negative)],cwd=PROJECT,
                env=os.environ.copy(),inputs={str(negative):sha(negative)})
    except RuntimeError as exc:
        check(str(exc).startswith("prefix-beyond exited 1;"),str(exc))
    receipt = json.loads((ledger/"prefix-beyond.json").read_text())
    diagnostic = (ledger/"prefix-beyond.log").read_text()
    check(receipt["exit"]==1 and receipt["failure"] is None and
          "125275 ≤ 125274" in diagnostic and "is false" in diagnostic,
          "false free_prefix precondition did not cause the expected error")
    report["rejections"].append(dict(case="prefix 125275",expected="decision rejects 125275 ≤ 125274",
                                     observed=diagnostic.strip()))
    save(out/"result.json",report | {"verdict":"PASS"})
    print(json.dumps(report,indent=2))


if __name__=="__main__":
    main()
