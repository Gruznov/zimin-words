"""Parsers and requirements for the Lean outputs of the L8 tests (tests/l8). Used by verification/run.py. Every function raises
ValueError with a specific reason when a requirement fails."""
import re

ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
PREFIX = "ZiminF36."
PLAN = [PREFIX + n for n in """witness_spelling witness_length witness_free lower_bound lower_bound_morphic
    free_prefix upper_bound unavoidableAt_iff_morphic unavoidableAt_iff morphicUnavoidableAt_iff f_3_6
    f_3_6_morphic""".split()]
NEW = [PREFIX + n for n in "unavoidableAt_iff morphicUnavoidableAt_iff f_3_6 f_3_6_morphic".split()]
# Fixed nodes of the two branches (accepted L2 and L7 routes), required in the value closure of each
# of the four new theorems.
LOWER_NODES = [PREFIX + n for n in """free_prefix witness_free witness_checked witness_all_starts
    free_of_covered witness_length pilot0 Lower.range002 Lower.range243 pilot244""".split()]
UPPER_NODES = [PREFIX + n for n in """upper_bound L7.double_length L7.double_balance L7.chain_pair_budget
    L7.label_budget_sum L6.paired_remains L6.row_pair L6.free_reverse L5.four_remains L5.sum_used_le
    L4.H_nonneg L4.beta_sum_four""".split()]
DIRECT = {
    PREFIX + "unavoidableAt_iff": {PREFIX + "free_prefix", PREFIX + "upper_bound"},
    PREFIX + "morphicUnavoidableAt_iff": {PREFIX + "unavoidableAt_iff_morphic", PREFIX + "unavoidableAt_iff"},
    PREFIX + "f_3_6": {PREFIX + "unavoidableAt_iff"},
    PREFIX + "f_3_6_morphic": {PREFIX + "morphicUnavoidableAt_iff"},
}
EXTRA_REACH = {
    PREFIX + "morphicUnavoidableAt_iff": {PREFIX + "unavoidableAt_iff_morphic", PREFIX + "unavoidableAt_iff"},
    PREFIX + "f_3_6": {PREFIX + "unavoidableAt_iff"},
    PREFIX + "f_3_6_morphic": {PREFIX + "unavoidableAt_iff_morphic", PREFIX + "unavoidableAt_iff",
                               PREFIX + "morphicUnavoidableAt_iff"},
}
CONTROLS = ["ZiminF36.L8Controls." + n for n in """factor_explicit contains_explicit morphic_explicit
    unavoidable_explicit morphic_unavoidable_explicit explicit_threshold explicit_threshold_morphic
    boundary_recursive boundary_morphic boundary_explicit below above witness_upper threshold_sharp
    not_unavoidable_125274 not_morphic_unavoidable_125274 unavoidable_125275 not_least_125276
    not_least_125274 not_least_morphic_125276 not_least_morphic_125274 least_components least_unique
    least_unique_morphic""".split()]
SPEC = re.compile(r"\._at\..*\._spec_\d+$")
CODEGEN = re.compile(r"\._cstage[12]$")


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def axioms_of(log):
    rows = {n: [x for x in v.split(", ") if x]
            for n, v in re.findall(r"^'(\S+)' depends on axioms: \[([^\]]*)\]$", log, re.M)}
    rows.update({n: [] for n in re.findall(r"^'(\S+)' does not depend on any axioms$", log, re.M)})
    return rows


def no_errors(name, log):
    require(not re.search(r"(^|\s)error:", log), f"{name} reported an error")


def imports(log, closure):
    actual = re.findall(r"^L8_IMPORT (\S+)$", log, re.M)
    require(actual and len(actual) == len(set(actual)), "invalid import inventory")
    own = {m for m in actual if m == "ZiminF36" or m.startswith(PREFIX)}
    require(own == set(closure) | {"ZiminF36"}, f"public import closure differs: {sorted(own ^ (set(closure) | {'ZiminF36'}))}")
    reference = {"L1Reference", "LiteralReference", "RangeReference", "LowerControlReference",
                 "LowerReference", "PilotReference", "L2Reference"}
    leaked = [m for m in actual if m.startswith(("ZiminF35", "spec.", "tests.")) or m in reference
              or m.rsplit(".", 1)[-1] in reference]
    require(not leaked, f"foreign modules in the public import: {leaked}")
    return actual


def roots(log):
    no_errors("Roots.lean", log)
    typed = re.findall(r"^L8_TYPE_OK (\S+)$", log, re.M)
    require(sorted(typed) == sorted(PLAN) and len(typed) == 12, f"exact types of the twelve roots: {typed}")
    axioms = axioms_of(log)
    require(set(axioms) == set(PLAN), "axioms printed for exactly the twelve roots")
    require(all(set(v) <= ALLOWED for v in axioms.values()), f"unapproved axiom in a root: {axioms}")
    direct = {n: set(v.split(", ")) - {""} for n, v in re.findall(r"^L8_DIRECT (\S+) \[([^\]]*)\]$", log, re.M)}
    require(set(direct) == set(NEW), "direct dependencies of the four new theorems")
    for name, needed in DIRECT.items():
        require(needed <= direct[name], f"{name} does not use {sorted(needed - direct[name])} directly")
    reach = {}
    for root, key, value in re.findall(r"^L8_REACH (\S+) (\S+) (true|false)$", log, re.M):
        reach.setdefault(root, {})[key] = value == "true"
    require(set(reach) == set(NEW), "reachability of the four new theorems")
    for root in NEW:
        needed = set(LOWER_NODES) | set(UPPER_NODES) | EXTRA_REACH.get(root, set())
        missing = sorted(k for k in needed if not reach[root].get(k))
        require(not missing, f"{root} does not reach {missing}")
    counts = {r: int(c) for r, c in re.findall(r"^L8_REACH_COUNT (\S+) (\d+)$", log, re.M)}
    require(set(counts) == set(NEW), "reach counts")
    return dict(types=sorted(typed), axioms=axioms, direct={k: sorted(v) for k, v in direct.items()},
                reach=reach, project_constants_reached=counts)


def controls(log, source_text):
    no_errors("Controls.lean", log)
    requested = re.findall(r"^#print axioms (\S+)$", source_text, re.M)
    axioms = axioms_of(log)
    require(sorted(requested) == sorted(CONTROLS) and set(axioms) == set(CONTROLS),
            f"external controls: {sorted(set(CONTROLS) ^ set(axioms))}")
    require(all(set(v) <= ALLOWED for v in axioms.values()), "unapproved axiom in an external control")
    return axioms


def definitions(log, source_text):
    no_errors("Definitions.lean", log)
    return source_text.count("\nexample ")


def negative(log):
    """Exactly one error, a false decidable proposition."""
    return log.count("error:") == 1 and "decide" in log and "false" in log


def inventory(log, closure):
    rows = re.findall(r"^L8_DECL (\S+) (\S+) (\S+) (\S+)$", log, re.M)
    require(rows, "empty inventory")
    modules = {m for *_, m in rows}
    require(modules <= set(closure) | {"ZiminF36"}, "inventory modules outside the closure")
    kinds = {n: k for _, k, n, _ in rows}
    module_of = {n: m for _, _, n, m in rows}
    require(len(kinds) == len(rows), "duplicate declaration in the inventory")
    axiom_kind = sorted(n for n, k in kinds.items() if k == "AXIOM")
    bad = [n for n in axiom_kind if not SPEC.search(n)]
    require(not bad, f"non-compiler axiom declarations: {bad[:5]}")
    for name in ("ZiminF36.unavoidableAt_iff", "ZiminF36.morphicUnavoidableAt_iff", "ZiminF36.f_3_6",
                 "ZiminF36.f_3_6_morphic"):
        require(kinds.get(name) == "theorem" and module_of.get(name) == "ZiminF36.Exact",
                f"{name} is not a theorem of ZiminF36.Exact")
    public = sorted(n for v, k, n, m in rows if v == "public" and k == "theorem")
    return dict(declarations=len(rows), kinds=kinds, module_of=module_of, axiom_kind=axiom_kind,
                public_theorems=public, modules=sorted(modules))


def sweep(log, inv):
    swept = {n: [x for x in v.split(", ") if x] for n, v in re.findall(r"^L8_AXIOMS (\S+) \[([^\]]*)\]$", log, re.M)}
    decls = sorted(re.findall(r"^L8_AXIOM_DECL (\S+)$", log, re.M))
    kinds = inv["kinds"]
    require(decls == inv["axiom_kind"], "axiom declaration lists differ")
    require(swept.keys() == {n for n, k in kinds.items() if k in ("theorem", "def")}, "sweep coverage")
    codegen = {n for n in swept if CODEGEN.search(n)}
    require(all(kinds[n] == "def" for n in codegen), "a theorem named like a compiler stage")

    def compiler_axiom(x):
        return x == "lcProof" or SPEC.search(x) is not None

    bad = {n: v for n, v in swept.items() if not set(v) <= ALLOWED and
           not (n in codegen and all(x in ALLOWED or compiler_axiom(x) for x in v))}
    require(not bad, f"unapproved axioms in own declarations: {sorted(bad)[:5]}")
    theorems = {n: v for n, v in swept.items() if kinds[n] == "theorem"}
    require(all(set(v) <= ALLOWED for v in theorems.values()), "theorem with unapproved axiom")
    union = sorted(set().union(*theorems.values())) if theorems else []
    return dict(swept=len(swept), theorems=len(theorems), definitions=len(swept) - len(theorems),
                compiler_axiom_decls=len(decls), codegen_stages=len(codegen),
                codegen_using_compiler_axioms=sorted(n for n in codegen if not set(swept[n]) <= ALLOWED),
                theorem_axiom_union=union,
                by_module={m: sum(1 for n in swept if inv["module_of"].get(n) == m) for m in inv["modules"]})
