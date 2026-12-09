#!/usr/bin/env python3
"""Separate check of the f(3,3) data, written from Definition 3.2 and conditions C-W and C-A.

It shares no code with scripts/legacy/ or sources/spec_check.py and uses only the standard library.
It checks finite data; the lemmas that turn the data into a bound are not its business.

usage: check.py DATA_DIR [--self-test]
"""
import hashlib, json, pathlib, sys
from collections import Counter

LETTERS = "abc"


class Bad(Exception):
    pass


def need(condition, message):
    if not condition:
        raise Bad(message)


def cube(m):
    return len(m) == 3 and m[0] == m[1] == m[2]


def a1(m):
    return len(m) <= 6 and set(m) <= set(LETTERS) and (
        cube(m) or (len(m) >= 3 and m[0] == m[-1] and m[0] not in m[1:-1]))


def read_weights(path):
    mu = {}
    for line in path.read_text().splitlines():
        if line.startswith("#"):
            continue
        word, value = line.split()
        need(word not in mu, f"weight given twice: {word}")
        mu[word] = int(value)
    return mu


def read_potentials(path):
    pi = {}
    for line in path.read_text().splitlines():
        if line.startswith("#"):
            continue
        state, value = line.rsplit(" ", 1)
        suffix, windows = state.split("|")
        pairs = [w.split("@") for w in windows.split(",") if w]
        ages = {m: int(age) for m, age in pairs}
        need(len(ages) == len(pairs), f"window given twice: {state}")
        key = ("" if suffix == "-" else suffix, frozenset(ages.items()))
        need(key not in pi, f"state given twice: {state}")
        pi[key] = int(value)
    return pi


def step(words, state, letter):
    """Definition 3.2: the rule depends on the presence of the window before the step."""
    suffix, windows = state
    windows, text, new, opened = dict(windows), suffix + letter, {}, []
    for m in words:
        ends = text.endswith(m)
        if m in windows:
            age = windows[m] + 1
            if not (ends and not cube(m)) and age <= 2 * len(m) - 2:
                new[m] = age
        elif ends:
            opened.append(m)
            new[m] = len(m) - 1
    return (text[-5:], frozenset(new.items())), opened


SOURCE = ("", frozenset())


def check_upper(mu, pi):
    need(all(map(a1, mu)), "A1 fails")
    need(all(m in mu for s in pi for m, _ in s[1]), "window of an unknown word")
    need(min(mu.values()) >= 0 and min(pi.values()) >= 0, "A3 fails")
    need(SOURCE in pi, "A2 fails: no source")
    opened_per_step, tight = Counter(), 0
    for state, value in pi.items():
        for letter in LETTERS:
            target, opened = step(mu, state, letter)
            need(target in pi, "A2 fails: not closed")
            gain = value - pi[target] + sum(mu[m] for m in opened)
            need(gain >= 1, "A4 fails")
            tight += gain == 1
            opened_per_step[len(opened)] += 1
    reached, stack = {SOURCE}, [SOURCE]
    while stack:
        state = stack.pop()
        for letter in LETTERS:
            target = step(mu, state, letter)[0]
            if target not in reached:
                reached.add(target)
                stack.append(target)
    return {"words": len(mu), "states": len(pi), "transitions": 3 * len(pi), "tight": tight,
            "source_potential": pi[SOURCE], "sum_of_weights": sum(mu.values()),
            "bound": pi[SOURCE] + sum(mu.values()), "states_are_exactly_the_reachable_ones": reached == set(pi),
            "transitions_by_number_of_opened_windows": {str(k): v for k, v in sorted(opened_per_step.items())},
            "states_by_number_of_open_windows":
                {str(k): v for k, v in sorted(Counter(len(s[1]) for s in pi).items())}}


def find_z3(w):
    """First (start, |A|, |B|) with w[start:] beginning ABA and ABA occurring again after a gap."""
    n = len(w)
    for i in range(n):
        for a in range(1, n):
            if i + 4 * a + 3 > n:
                break
            for b in range(1, n):
                size = 2 * a + b
                if i + 2 * size + 1 > n:
                    break
                if w[i:i + a] == w[i + a + b:i + size] and w.find(w[i:i + size], i + size + 1) >= 0:
                    return i, a, b
    return None


def check_lower(w):
    need(set(w) <= set(LETTERS), "letters outside the alphabet")
    need(find_z3(w) is None, f"the witness contains Z3 at {find_z3(w)}")
    return {"length": len(w), "one_letter_extensions_containing_z3":
            sum(find_z3(v) is not None for x in LETTERS for v in (x + w, w + x))}


def trace(mu, w, m):
    state, opened_at, ages = SOURCE, [], []
    for t, letter in enumerate(w, 1):
        state, opened = step(mu, state, letter)
        opened_at += [t] * (m in opened)
        ages.append(dict(state[1]).get(m))
    return {"contains_z3": find_z3(w) is not None, "opened_at_steps": opened_at, "age_after_each_step": ages}


def self_test(mu, pi, w):
    some = next(s for s in pi if s != SOURCE and pi[s] > 0)
    cases = {
        "negative_weight": (lambda: check_upper({**mu, "aaa": -1}, pi), "A3 fails"),
        "wrong_word": (lambda: check_upper({**mu, "aab": 1}, pi), "A1 fails"),
        "no_source": (lambda: check_upper(mu, {s: v for s, v in pi.items() if s != SOURCE}), "A2 fails: no source"),
        "missing_state": (lambda: check_upper(mu, {s: v for s, v in pi.items() if s != some}), "A2 fails: not closed"),
        "smaller_source_potential": (lambda: check_upper(mu, {**pi, SOURCE: 5}), "A4 fails"),
        "unary_witness": (lambda: check_lower("a" * 150), "the witness contains Z3 at (0, 1, 1)"),
    }
    out = {}
    for name, (run, expected) in cases.items():
        try:
            run()
            got = "accepted"
        except Bad as e:
            got = str(e)
        need(got == expected, f"self-test {name}: {got}")
        out[name] = got
    return out


def main():
    data = pathlib.Path(sys.argv[1])
    files = [data / n for n in ("statcert_S0_int.mu", "statcert_S0_int.pi", "w150.txt")]
    report = {"sha256": {f.name: hashlib.sha256(f.read_bytes()).hexdigest() for f in files}
              | {"check.py": hashlib.sha256(pathlib.Path(__file__).read_bytes()).hexdigest()}}
    try:
        mu, pi, w = read_weights(files[0]), read_potentials(files[1]), files[2].read_text().strip()
        report["upper"], report["lower"] = check_upper(mu, pi), check_lower(w)
        need(report["upper"]["bound"] == 150 and report["lower"]["length"] == 150, "the two sides do not give 150")
        report["examples"] = {v: trace(mu, v, v[:3]) for v in ("aaaaaa", "aaaaaaa", "abaaba")}
        if "--self-test" in sys.argv:
            report["self_test"] = self_test(mu, pi, w)
        report["verdict"] = "PASS"
    except Bad as e:
        report["verdict"] = f"FAIL: {e}"
    print(json.dumps(report, indent=1))
    return 0 if report["verdict"] == "PASS" else 1


if __name__ == "__main__":
    sys.exit(main())
