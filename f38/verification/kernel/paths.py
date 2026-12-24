"""Compare public types with a separately built L1 client and inspect proof-value edges.

Run in the Lean project with paths to Reference.ndjson and the two Exact streams.
The dependency traversal is readback.py's. This does not recheck typing.
"""
from array import array
from hashlib import sha256
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import readback as rb

if not __debug__:
    raise RuntimeError("Enable assertions")
roots = Path("l8/roots.txt").read_text().splitlines()
NS = "ZiminF38."
assert len(set(roots)) == len(roots) == 14 and all(n.startswith(NS) for n in roots)
explicit = NS+"ExplicitAt"


def digest(x):
    return sha256(json.dumps(x, separators=(",", ":"), sort_keys=True).encode()).hexdigest()


class Graph(rb.Export):
    """Fetch complete expression records only for the small specification trees."""
    def __init__(self, stream):
        self.offset = array("Q")
        super().__init__(stream)
        stream.seek(0)
        self.levels = [("zero",)]
        for line in stream:
            if b'"il"' not in line:
                continue
            r = json.loads(line)
            if "il" not in r:
                continue
            assert r.pop("il") == len(self.levels)
            (kind, v), = r.items()
            if kind == "param":
                args = [self.names[v]]
            elif kind == "succ":
                args = [self.levels[v]]
            else:
                assert kind in ("max", "imax") and len(v) == 2
                args = [self.levels[i] for i in v]
            self.levels.append((kind, *args))

    def expression(self, i, kind, r, raw):
        self.offset.append(self.stream.tell()-len(raw))
        super().expression(i, kind, r, raw)

    def tree(self, i):
        # Alpha-normalize binder names only. Compare de Bruijn indices, binder flags,
        # constant names (escaped atoms), actual levels and literal digits.
        self.stream.seek(self.offset[i])
        row = json.loads(self.stream.readline())
        assert row.pop("ie") == i
        (k, r), = row.items()
        if k == "const":
            assert set(r) == {"name", "us"}
            return k, self.names[r["name"]], tuple(self.levels[j] for j in r["us"])
        if k == "app":
            assert set(r) == {"fn", "arg"}
            return k, self.tree(r["fn"]), self.tree(r["arg"])
        if k in ("forallE", "lam"):
            assert set(r) == {"type", "body", "binderInfo", "name"}
            return k, r["binderInfo"], self.tree(r["type"]), self.tree(r["body"])
        if k == "sort":
            return k, self.levels[r]
        assert k in ("natVal", "bvar")
        return k, r

    def types(self, reference=False):
        result = {}
        for n in roots:
            i = self.get("Ref."+n[len(NS):], "def")[1] if reference else self.get(n)[0]
            result[n] = self.tree(i)
        result[explicit] = self.tree(self.get(explicit, "def")[1])
        return result


low = {"lower_bound", "L2.finish", "lower_of_certificate"}
high = {"upper_bound", "L7.row_6", "L7.balance", "L7.budget_total", "L7.row_to_used",
        "L6.six_chain", "L5.balance_six", "L5.sum_used_le", "L4.H_nonneg"}
both = low | high | {"free_prefix", "free_length_iff"}
threshold = both | {"unavoidableAt_iff"}
morph = threshold | {"unavoidableAt_iff_morphic", "morphicUnavoidableAt_iff"}
plain = threshold | {"contains_iff_explicit", "explicitAt_iff"}
required = {
    "lower_bound": low, "lower_bound_morphic": low | {"free_iff_morphic"},
    "free_prefix": low, "upper_bound": high, "free_length_iff": both, "longest_free": both,
    "unavoidableAt_iff_morphic": {"instance_iff_morphic"}, "L7.unavoidable": high,
    "unavoidableAt_iff": threshold, "morphicUnavoidableAt_iff": morph, "explicitAt_iff": plain,
    "f_3_8": threshold, "f_3_8_morphic": morph, "f_3_8_explicit": plain,
}
assert {NS+n for n in required} == set(roots)
guards = {f"L2.g{i:04d}" for i in range(3151)}


def verify(n, seen):
    need = required[n]
    missing = (need | {n}) - seen
    assert not missing, (n, sorted(missing))
    assert "L5.row_6_coarse" not in seen
    if "lower_bound" in need:
        assert guards <= seen
    else:
        assert not any(s.startswith("L2.") or s in low for s in seen)
    if "upper_bound" not in need:
        assert not any(s.startswith(("L3.", "L4.", "L5.", "L6.", "L7.")) or s in high for s in seen)


def inspect(path, target):
    with open(path, "rb") as f:
        graph = Graph(f)
        types = graph.types()
        assert types == target, [n for n in types if types[n] != target[n]]
        details = {}
        for name in roots:
            key = name[len(NS):]
            used = graph.dependencies(graph.get(name)[1])
            seen = {n[len(NS):] for n in used | {name} if n.startswith(NS)}
            verify(key, seen)
            details[key] = dict(project_names=len(seen), names_sha256=digest(sorted(seen)),
                                guards=len(guards & seen), required=sorted(required[key]))
        # Redirect a root to a one-sided proof or hide one guard in memory.
        # These are controls of the value traversal, never kernel inputs.
        rejected = []
        for src, lost in [("lower_bound", None), ("upper_bound", None), ("f_3_8", "L2.g0000")]:
            deps = graph.dependencies(graph.get(NS+src)[1])
            names = {n[len(NS):] for n in deps if n.startswith(NS)}
            names.update({"f_3_8", src})
            if lost:
                names.remove(lost)
            try:
                verify("f_3_8", names)
            except AssertionError:
                rejected.append(lost or src)
        assert len(rejected) == 3
        return graph.sha256, details, rejected


def main():
    spec, raw, checked = sys.argv[1:]
    with open(spec, "rb") as f:
        ref = Graph(f)
        assert not (set(roots) & ref.decls.keys())
        target = ref.types(True)
    a, left, mutations = inspect(raw, target)
    b, right, controls = inspect(checked, target)
    assert left == right and mutations == controls
    print(json.dumps(dict(verdict="PASS", streams=[a, b], reference=ref.sha256,
                          typed_roots=len(roots), trees={n: digest(t) for n, t in target.items()},
                          rejected_per_stream=controls, paths=left), sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
