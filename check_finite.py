# Copyright (c) 2026 AI Assurance, Inc. All rights reserved. See README.md.
"""Independent bounded semantic regressions; not a checker implementation."""
from itertools import product

U = frozenset(range(3))
sets = [frozenset(x for x in U if mask & (1 << x)) for mask in range(8)]
ids = [frozenset(i for i in range(2) if mask & (1 << i)) for mask in range(4)]

def verdict(worlds, good):
    return {(True, False): "PASS", (False, True): "FAIL",
            (True, True): "HOLD", (False, False): "INCONSISTENT"}[
                (bool(worlds & good), bool(worlds - good))]

def summary(worlds, good):
    return (bool(worlds), bool(worlds) and worlds <= good,
            bool(worlds) and worlds.isdisjoint(good))

n_summary = 0
for full, reduced, good in product(sets, repeat=3):
    assert (verdict(full, good) == verdict(reduced, good)) == (
        summary(full, good) == summary(reduced, good))
    n_summary += 1

n_retention = 0
for base, e0, e1, good in product(sets, repeat=4):
    evidence = (e0, e1)
    for live, kept in product(ids, repeat=2):
        full = frozenset(w for w in base if all(w in evidence[j] for j in live))
        reduced = frozenset(w for w in base if all(w in evidence[j] for j in live & kept))
        _, positive, negative = summary(full, good)
        critical = frozenset(w for w in base if
            not full or (positive and w not in good) or (negative and w in good))
        hits = all(any(w not in evidence[j] for j in live & kept) for w in critical)
        assert (verdict(full, good) == verdict(reduced, good)) == hits
        n_retention += 1

n_decoder = 0
for worlds, good in product(sets, repeat=2):
    for report in product(range(2), repeat=3):
        decoder_exists = any(all(decoder[report[w]] == (w in good) for w in worlds)
                             for decoder in product((False, True), repeat=2))
        fiber_constant = all((x in good) == (y in good)
                             for x, y in product(worlds, repeat=2) if report[x] == report[y])
        assert decoder_exists == fiber_constant
        n_decoder += 1

# Same retained subset, different contexts. Successful preservation now
# does not entail preservation in a later context. This is a synthetic
# counterexample to unconditional reuse, not field evidence.
base = frozenset({0, 1})
good = frozenset({0})
def worlds(live, kept):
    evidence = (good, good)
    return frozenset(w for w in base if all(w in evidence[j] for j in live & kept))
kept = frozenset({0})
present = frozenset({0, 1})
future = frozenset({1})
assert verdict(worlds(present, present), good) == verdict(worlds(present, kept), good) == "PASS"
assert verdict(worlds(future, future), good) == "PASS"
assert verdict(worlds(future, kept), good) == "HOLD"

print(f"Four-way equivalence: {n_summary} cases")
print(f"Retention equivalence: {n_retention} cases")
print(f"Decoder existence: {n_decoder} cases")
print("Present versus later context: 1 counterexample")
print(f"Total: {n_summary+n_retention+n_decoder+1} cases; all passed")
