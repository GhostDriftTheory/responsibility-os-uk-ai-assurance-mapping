# Copyright (c) 2026 AI Assurance, Inc. All rights reserved. See README.md.
"""Source-backed bounded regression, NOT a monitoring or safety estimator.

UK AISI reports 0.2% and 23% successful-attack miss rates for the same
monitor under different tested attack policies. See RESEARCH.md, §2.
The policies are represented only by labels and reported point estimates.
All thresholds, scope changes, withdrawals, conflict and use episodes below
are illustrative review fixtures; none asserts risk acceptance by AISI.
The four-valued truth table is the existing public Gray-Zone semantics.
No model API, network, attack content, or private mathematics is used.
"""
from decimal import Decimal
from itertools import product
import sys

if not __debug__:
    raise SystemExit('Run without -O: assertions are part of the checks.')

# Percent units, not probabilities. Two publicly reported point estimates.
SOURCE = {'basic': Decimal('0.2'), 'edited': Decimal('23')}
THRESHOLD = Decimal('5')  # deliberately fictional; not an AISI criterion


def four_way(possible_truths):
    """Same four-way semantics as check_finite.py, over projected truth bits."""
    return {frozenset({True}): 'PASS', frozenset({False}): 'FAIL',
            frozenset({False, True}): 'HOLD', frozenset(): 'INCONSISTENT'}[
                frozenset(possible_truths)]


def reported_context(policy, records, limit=THRESHOLD):
    """Exact arithmetic about the cited *reported estimate* only.

    A missing value leaves both truth values possible. Conflicting exact
    records for the same scope are inconsistent, even if on one threshold side.
    No confidence interval, estimator validity, or deployment transfer is asserted.
    """
    values = set(records.get(policy, ()))
    if len(values) > 1:
        return frozenset()
    return frozenset({next(iter(values)) <= limit}) if values else frozenset({False, True})


def any_one_context(scope, records, limit=THRESHOLD):
    # One unresolved target drawn from an explicitly declared scope. This
    # fixture requires all live exact records to be mutually consistent across
    # the declared scope; a conflict quarantines the proposed combined claim.
    parts = [reported_context(p, records, limit) for p in scope]
    if not parts or any(not part for part in parts):
        return frozenset()
    return frozenset().union(*parts)


def all_contexts(scope, records, limit=THRESHOLD):
    # Claim about BOTH of the selected reports, not the entire paper or future.
    parts = [reported_context(p, records, limit) for p in scope]
    if not parts or any(not part for part in parts):
        return frozenset()
    return frozenset(all(bits) for bits in product(*parts))


def operational_reliance(estimate_truths, transfer_supported):
    # An illustrative conjunction: an estimate is one premise, not empirical
    # evidence for applicability to deployment. Unknown transfer remains open;
    # explicitly refuted transfer instead precludes this reliance claim.
    # This is a toy claim of eligibility including a specified threshold,
    # not the assertion that a deployment is (un)safe.
    return frozenset(a and b for a, b in product(estimate_truths, transfer_supported))


def run():
    records = {p: (v,) for p, v in SOURCE.items()}
    empty = {}
    weak_only = {'basic': records['basic']}
    conflicting = {**records, 'basic': (SOURCE['basic'], Decimal('0.3'))}
    both = ('basic', 'edited')
    cases = [
        ('R1 Basic reported estimate', any_one_context(('basic',), records), 'PASS'),
        ('R2 Edited reported estimate', any_one_context(('edited',), records), 'FAIL'),
        ('R3 Which of the two target policies is unknown', any_one_context(both, records), 'HOLD'),
        ('R4 Both selected reported estimates within threshold', all_contexts(both, records), 'FAIL'),
        ('R5 Basic favourable but transfer to deployment unestablished',
         operational_reliance(any_one_context(('basic',), records), {False, True}), 'HOLD'),
        ('R6 Basic source withdrawn', any_one_context(('basic',), empty), 'HOLD'),
        ('R7 Edited report absent; all selected contexts claimed', all_contexts(both, weak_only), 'HOLD'),
        ('R8 Conflicting records for basic context', any_one_context(('basic',), conflicting), 'INCONSISTENT'),
        ('R9 Conflict in one of two selected contexts', any_one_context(both, conflicting), 'INCONSISTENT'),
        ('R10 Threshold revised (fictional 0.1%)', any_one_context(('basic',), records, Decimal('0.1')), 'FAIL'),
        ('R11 Empty declared scope', all_contexts((), records), 'INCONSISTENT'),
        ('R12 Source restored; same basic claim', any_one_context(('basic',), records), 'PASS'),
    ]
    outcomes = {}
    for name, truths, expected in cases:
        result = four_way(truths)
        outcomes[name.split()[0]] = result
        assert result == expected, (name, result, expected)
        print(f'{name}: {result}')
    # Explicit episode-level review fixture: existing T6/T7 do not establish
    # physical intervention or erase a responsibility merely on recovery.
    relied, duty, result_supported = True, False, False
    trace = []
    for state in (outcomes['R1'], outcomes['R6'], outcomes['R12']):
        if relied and state != 'PASS':
            duty = True
        elif result_supported:
            duty = False
        trace.append(duty)
    assert trace == [False, True, True]
    print('R13 Toy reliance episode after withdrawal/recovery: review remains open')
    print('13 source-backed or illustrative fixtures passed; not a monitor evaluation.')


if __name__ == '__main__':
    run()
