#!/usr/bin/env python3
"""Exact checks for the private-prime rectangle argument.

Run from the repository root:

    python3 grok-research/10-direct-es-without-ac/scripts/verify_direct_es.py

Every comparison is an integer or fractions.Fraction identity. The script writes
data/direct-es-checks.json and exits nonzero if a claimed inequality fails.
"""

from __future__ import annotations

import json
from collections import defaultdict
from fractions import Fraction
from math import gcd
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
DATA_PATH = ROOT / "data" / "direct-es-checks.json"


def v_p(n: int, p: int) -> int:
    if n == 0:
        raise ValueError("valuation of zero")
    n = abs(n)
    e = 0
    while n % p == 0:
        n //= p
        e += 1
    return e


def floor_log2(n: int) -> int:
    if n < 1:
        raise ValueError("log2 of nonpositive")
    return n.bit_length() - 1


def prime_factors(n: int) -> list[int]:
    n = abs(n)
    factors: list[int] = []
    p = 2
    while p * p <= n:
        if n % p == 0:
            factors.append(p)
            while n % p == 0:
                n //= p
        p += 1 if p == 2 else 2
    if n > 1:
        factors.append(n)
    return factors


def order_mod(x: int, p: int) -> int:
    if p == 2 or gcd(x, p) != 1:
        raise ValueError("order is for odd primes not dividing x")
    d = 1
    acc = x % p
    while acc != 1:
        acc = (acc * x) % p
        d += 1
        if d > p:
            raise RuntimeError(f"no order for {x} mod {p}")
    return d


def lte_constant(x: int, p: int) -> int:
    """e such that v_p(x^k-1) <= e + v_p(k) whenever p does not divide x."""
    if gcd(x, p) != 1:
        raise ValueError("base and prime are not coprime")
    if p == 2:
        return v_p(x * x - 1, 2)
    d = order_mod(x, p)
    return v_p(pow(x, d) - 1, p)


def private_prime(owner: int, other: int) -> int | None:
    for p in prime_factors(owner):
        if other % p != 0:
            return p
    return None


def has_private_primes(g: int, h: int) -> bool:
    return private_prime(g, h) is not None and private_prime(h, g) is not None


def minimal_mu(h: int, g: int) -> int:
    mu = 1
    acc = h
    while acc < g:
        acc *= h
        mu += 1
        if mu > g + 2:
            raise RuntimeError("mu did not close")
    return mu


def minimal_lambda(q: int, v: int, h: int) -> int:
    base = q**v
    lam = 1
    acc = base
    while acc < h:
        acc *= base
        lam += 1
        if lam > h + 2:
            raise RuntimeError("lambda did not close")
    return lam


def minimal_t_at_least(h: int, target: int) -> int:
    if target <= 1:
        return 0
    t = 0
    acc = 1
    while acc < target:
        acc *= h
        t += 1
        if t > target:
            raise RuntimeError("log did not close")
    return t


def pair_constants(g: int, h: int) -> dict:
    p = private_prime(h, g)
    q = private_prime(g, h)
    if p is None or q is None:
        raise ValueError("private primes required")
    valuation = v_p(g, q)
    e_q = lte_constant(h, q)
    e_p = lte_constant(g, p)
    return {
        "p": p,
        "q": q,
        "v_q": valuation,
        "e_p": e_p,
        "e_q": e_q,
        "mu": minimal_mu(h, g),
        "lambda": minimal_lambda(q, valuation, h),
        "s": floor_log2(q**e_q),
    }


def cell_bound(g: int, h: int, X: int) -> dict:
    """Explicit upper bound on the number of bad representations with exponents < X.

    A representation is a pair (alpha, beta) with 1 <= alpha, beta < X.
    """
    if X < 2:
        raise ValueError("X >= 2")
    constants = pair_constants(g, h)
    p = constants["p"]
    q = constants["q"]
    valuation = constants["v_q"]
    e_q = constants["e_q"]
    e_p = constants["e_p"]
    mu = constants["mu"]
    lam = constants["lambda"]
    # t_X is minimal t >= 1 with h^t >= X * q^e. t = 0 cannot work for X >= 2.
    t_X = max(1, minimal_t_at_least(h, X * (q**e_q)))
    r_need = lam * t_X - 1
    if r_need <= 0:
        per_cell = 1
        w_threshold = 0
    else:
        w_threshold = mu * r_need
        per_cell = w_threshold
    log_span = floor_log2(X - 1)
    c_cap = e_p + log_span
    b_cap = e_q + log_span
    cells = c_cap * b_cap
    pairs = cells * per_cell
    bad_reps = 2 * pairs
    exponent = valuation * lam * t_X - e_q
    if exponent < 0:
        raise RuntimeError(f"negative jump exponent for {(g, h, X)}")
    jump = q**exponent
    if jump < X:
        raise RuntimeError(f"jump {jump} < X={X} for {(g, h)}")
    return {
        "p": p,
        "q": q,
        "v_q": valuation,
        "e_p": e_p,
        "e_q": e_q,
        "mu": mu,
        "lambda": lam,
        "t_X": t_X,
        "per_cell": per_cell,
        "w_threshold": w_threshold,
        "c_cap": c_cap,
        "b_cap": b_cap,
        "cells": cells,
        "pairs_bound": pairs,
        "bad_reps_bound": bad_reps,
        "jump_power": str(jump),
        "jump_meets_X": jump >= X,
    }


def polynomial_majorant(mu: int, lam: int, e_p: int, e_q: int, s: int, y: int) -> int:
    """P(y) = 64 μ λ (e_p+y)(e_q+y)(y+s+2), the tail majorant in Theorem 9."""
    return 64 * mu * lam * (e_p + y) * (e_q + y) * (y + s + 2)


def tail_exponent(mu: int, lam: int, e_p: int, e_q: int, s: int) -> tuple[int, int]:
    """Least x >= 4 with P(x) <= 2^x, together with a failure count for the ratio proof."""
    failures = 0
    if e_p < 1 or e_q < 1 or s < 0:
        failures += 1
    if Fraction(6, 5) ** 3 != Fraction(216, 125) or not Fraction(216, 125) < 2:
        failures += 1
    x = 4
    while polynomial_majorant(mu, lam, e_p, e_q, s, x) > 2**x:
        x += 1
        if x > 128:
            raise RuntimeError("tail exponent did not close")
    if x > 4 and polynomial_majorant(mu, lam, e_p, e_q, s, x - 1) <= 2 ** (x - 1):
        failures += 1
    for y in range(4, x + 8):
        if (e_p + y + 1) * (y + 1) > (e_p + y) * (y + 2):
            failures += 1
        if (e_q + y + 1) * (y + 1) > (e_q + y) * (y + 2):
            failures += 1
        if (y + s + 3) * (y + 1) > (y + s + 2) * (y + 2):
            failures += 1
        if 5 * (y + 2) > 6 * (y + 1):
            failures += 1
        current = polynomial_majorant(mu, lam, e_p, e_q, s, y)
        nxt = polynomial_majorant(mu, lam, e_p, e_q, s, y + 1)
        # P(y+1)/P(y) <= (6/5)^3 < 2.
        if 125 * nxt > 216 * current or nxt >= 2 * current:
            failures += 1
    return x, failures


def next_plateau(h: int, q: int, e_q: int, n: int, tail: int) -> int:
    """Next integer at which floor(log2(n-1)) or t_n can change, capped at tail."""
    log_span = floor_log2(n - 1)
    next_log = (1 << (log_span + 1)) + 1
    qe = q**e_q
    t_value = max(1, minimal_t_at_least(h, n * qe))
    next_t = (h**t_value // qe) + 1
    return min(c for c in (next_log, next_t, tail) if c > n)


def stable_threshold(g: int, h: int) -> dict:
    """Least n0 such that B(m) <= m/32 for every integer m >= n0.

    B is constant between jumps of floor(log2(m-1)) and of t_m. A single
    crossing can be followed by a later jump that fails the test. The tail
    majorant P(x) <= 2^x closes every m >= 2^{x0}.
    """
    constants = pair_constants(g, h)
    mu = constants["mu"]
    lam = constants["lambda"]
    e_p = constants["e_p"]
    e_q = constants["e_q"]
    s = constants["s"]
    q = constants["q"]
    x0, ratio_failures = tail_exponent(mu, lam, e_p, e_q, s)
    tail = 1 << x0
    n = 4
    last_fail = 3
    first_cross = None
    gaps_after_first: list[dict] = []
    plateau_failures = 0
    steps = 0
    while n < tail:
        nxt = next_plateau(h, q, e_q, n, tail)
        if nxt <= n:
            raise RuntimeError(f"plateau did not advance at {(g, h, n)}")
        allowance = cell_bound(g, h, n)["bad_reps_bound"]
        if cell_bound(g, h, nxt - 1)["bad_reps_bound"] != allowance:
            plateau_failures += 1
        scale = floor_log2(n)
        loose = 2 * (e_p + scale) * (e_q + scale) * mu * lam * (scale + s + 2)
        if allowance > loose:
            plateau_failures += 1
        if n < 32 * allowance:
            fail_end = min(nxt, 32 * allowance) - 1
            last_fail = fail_end
            if first_cross is not None and n > first_cross:
                gaps_after_first.append({"start": n, "end": fail_end, "allowance": allowance})
        if 32 * allowance < nxt and first_cross is None:
            first_cross = max(n, 32 * allowance)
        n = nxt
        steps += 1
        if steps > 10000:
            raise RuntimeError(f"too many plateaus for {(g, h)}")
    n0 = last_fail + 1
    if not 4 <= n0 <= tail:
        plateau_failures += 1
    allowance_n0 = cell_bound(g, h, n0)["bad_reps_bound"]
    if allowance_n0 > n0 // 32:
        plateau_failures += 1
    previous_fails = n0 <= 4 or (n0 - 1) // 32 < cell_bound(g, h, n0 - 1)["bad_reps_bound"]
    if not previous_fails:
        plateau_failures += 1
    if cell_bound(g, h, tail)["bad_reps_bound"] > tail // 32:
        plateau_failures += 1
    if first_cross is None:
        first_cross = n0
    return {
        "n0": n0,
        "first_crossing": first_cross,
        "tail_exponent": x0,
        "tail": tail,
        "bad_reps_at_n0": allowance_n0,
        "quarter_room": n0 // 32,
        "exact_quarter": 32 * allowance_n0 == n0,
        "plateau_steps": steps,
        "ratio_failures": ratio_failures,
        "plateau_failures": plateau_failures,
        "previous_n_fails": previous_fails,
        "gaps_after_first": gaps_after_first,
        "parameters": {
            "mu": mu,
            "lambda": lam,
            "e_p": e_p,
            "e_q": e_q,
            "s": s,
            "t_X": cell_bound(g, h, n0)["t_X"],
            "per_cell": cell_bound(g, h, n0)["per_cell"],
        },
    }


def lte_suite() -> dict:
    samples = []
    failures = 0
    cases = []
    for p in (2, 3, 5, 7, 11):
        for x in range(2, 40):
            if gcd(x, p) != 1:
                continue
            for k in (1, 2, 3, 4, 6, 8, 9, 12, p, p * p, 2 * p):
                cases.append((p, x, k))
    # Deduplicate while keeping order.
    seen = set()
    for p, x, k in cases:
        if (p, x, k) in seen:
            continue
        seen.add((p, x, k))
        true = v_p(pow(x, k) - 1, p) if pow(x, k) % p == 1 else 0
        # pow(x,k) % p == 1 detects divisibility by p, but higher powers need the integer.
        true = v_p(pow(x, k) - 1, p) if (pow(x, k) - 1) % p == 0 else 0
        upper = lte_constant(x, p) + v_p(k, p)
        ok = true <= upper
        if not ok:
            failures += 1
        if len(samples) < 12 or not ok:
            samples.append({"p": p, "x": x, "k": k, "true": true, "upper": upper, "ok": ok})
    return {"tested": len(seen), "failures": failures, "samples": samples}


def find_collision_groups(g: int, h: int, X: int) -> dict[int, list[tuple[int, int]]]:
    buckets: dict[int, list[tuple[int, int]]] = defaultdict(list)
    for alpha in range(1, X):
        h_alpha = h**alpha
        for beta in range(1, X):
            buckets[h_alpha + g**beta].append((alpha, beta))
    return {value: reps for value, reps in buckets.items() if len(reps) >= 2}


def analyze_collisions(g: int, h: int, X: int) -> dict:
    p = private_prime(h, g)
    q = private_prime(g, h)
    groups = find_collision_groups(g, h, X)
    orient_failures = []
    ceiling_failures = []
    solutions = []
    cells: dict[tuple[int, int], list[tuple[int, int]]] = defaultdict(list)
    for value, reps in groups.items():
        for i in range(len(reps)):
            for j in range(i + 1, len(reps)):
                (a1, b1), (a2, b2) = reps[i], reps[j]
                if a1 == a2 or b1 == b2:
                    orient_failures.append({"value": value, "reps": [reps[i], reps[j]]})
                    continue
                if a1 < a2:
                    (a1, b1), (a2, b2) = (a2, b2), (a1, b1)
                if not (a1 > a2 and b2 > b1):
                    orient_failures.append({"value": value, "ordered": [(a1, b1), (a2, b2)]})
                    continue
                c, b = a2, b1
                w, u = a1 - a2, b2 - b1
                left = h**c * (h**w - 1)
                right = g**b * (g**u - 1)
                if left != right:
                    orient_failures.append({"value": value, "identity": False, "c": c, "b": b, "w": w, "u": u})
                    continue
                if p is not None:
                    got = v_p(g**u - 1, p)
                    need = c * v_p(h, p)
                    cap = lte_constant(g, p) + v_p(u, p)
                    if got != need or got > cap:
                        ceiling_failures.append(
                            {"kind": "c", "c": c, "u": u, "got": got, "need": need, "cap": cap}
                        )
                if q is not None:
                    got_b = v_p(h**w - 1, q)
                    need_b = b * v_p(g, q)
                    cap_b = lte_constant(h, q) + v_p(w, q)
                    if got_b != need_b or got_b > cap_b:
                        ceiling_failures.append(
                            {"kind": "b", "b": b, "w": w, "got": got_b, "need": need_b, "cap": cap_b}
                        )
                cells[(c, b)].append((w, u))
                solutions.append({"c": c, "b": b, "w": w, "u": u, "value": str(value)})
    gap_failures = []
    max_cell = 0
    for key, sols in cells.items():
        max_cell = max(max_cell, len(sols))
        ordered = sorted(sols)
        for (w, u), (w2, u2) in zip(ordered, ordered[1:]):
            if w2 <= w or u2 <= u:
                gap_failures.append({"cell": key, "pair": [(w, u), (w2, u2)]})
                continue
            c, b = key
            lhs = h ** (c + w) * (h ** (w2 - w) - 1)
            rhs = g ** (b + u) * (g ** (u2 - u) - 1)
            if lhs != rhs:
                gap_failures.append({"cell": list(key), "subtraction": False})
    bad_reps = set()
    for reps in groups.values():
        if len(reps) >= 2:
            bad_reps.update(reps)
    bound = cell_bound(g, h, X) if p is not None and q is not None else None
    bound_ok = True
    if bound is not None and len(bad_reps) > bound["bad_reps_bound"]:
        bound_ok = False
    if bound is not None and len(solutions) > bound["pairs_bound"]:
        bound_ok = False
    if bound is not None and not bound["jump_meets_X"]:
        bound_ok = False
    return {
        "X": X,
        "values_with_collision": len(groups),
        "unordered_pairs": len(solutions),
        "bad_representations": len(bad_reps),
        "max_solutions_in_cell": max_cell,
        "orient_failures": len(orient_failures),
        "ceiling_failures": len(ceiling_failures),
        "gap_failures": len(gap_failures),
        "bound_ok": bound_ok,
        "bound": {k: v for k, v in bound.items() if k != "jump_power"} if bound else None,
        "jump_digits": len(bound["jump_power"]) if bound else None,
        "sample_solutions": solutions[:8],
        "failure_examples": {
            "orient": orient_failures[:3],
            "ceiling": ceiling_failures[:3],
            "gap": gap_failures[:3],
        },
    }


def grid_audit(g: int, h: int, L: int, M: int) -> dict:
    n = L * M
    elements = [g**i * h**j for i in range(L) for j in range(M)]
    distinct_elements = len(set(elements))
    sums = {a + b for a in elements for b in elements}
    products = {a * b for a in elements for b in elements}
    p = private_prime(h, g)
    q = private_prime(g, h)
    strict = 0
    images: dict[tuple, int] = {}
    anchor_mismatches = 0
    cofactor_divisible = 0
    cross_anchor = 0
    sum_to_anchors: dict[int, set] = defaultdict(set)
    for i1 in range(L):
        for beta in range(1, L - i1):
            for j2 in range(M):
                for alpha in range(1, M - j2):
                    strict += 1
                    cofactor = h**alpha + g**beta
                    anchor = (i1, j2)
                    sigma = g**i1 * h**j2 * cofactor
                    direct = g**i1 * h ** (j2 + alpha) + g ** (i1 + beta) * h**j2
                    if sigma != direct:
                        anchor_mismatches += 1
                    if gcd(cofactor, g * h) != 1:
                        cofactor_divisible += 1
                    if p is not None and v_p(sigma, p) != j2 * v_p(h, p):
                        anchor_mismatches += 1
                    if q is not None and v_p(sigma, q) != i1 * v_p(g, q):
                        anchor_mismatches += 1
                    key = (anchor, cofactor)
                    images[key] = sigma
                    sum_to_anchors[sigma].add(anchor)
    for sigma, anchors in sum_to_anchors.items():
        if len(anchors) > 1:
            cross_anchor += 1
    distinct_strict_sums = len(sum_to_anchors)
    formula = L * (L - 1) * M * (M - 1) // 4
    deficit = strict - distinct_strict_sums
    X = max(L, M)
    bound = cell_bound(g, h, X)["bad_reps_bound"] if p and q else None
    proved_lower = None if bound is None else formula - n * bound
    return {
        "g": g,
        "h": h,
        "L": L,
        "M": M,
        "n": n,
        "distinct_parametrization": distinct_elements == n,
        "sumset": len(sums),
        "product_set": len(products),
        "product_formula": (2 * L - 1) * (2 * M - 1),
        "strict_pairs": strict,
        "strict_formula": formula,
        "distinct_strict_sums": distinct_strict_sums,
        "deficit": deficit,
        "anchor_mismatches": anchor_mismatches,
        "cofactors_sharing_prime_with_gh": cofactor_divisible,
        "cross_anchor_sums": cross_anchor,
        "bad_rep_bound": bound,
        "explicit_lower_bound": proved_lower,
        "sumset_meets_strict_image": len(sums) >= distinct_strict_sums,
        "private_primes": bool(p and q),
    }


def geometric_progression_suite() -> dict:
    failures = 0
    rows = []
    # Non-consecutive exponents still have distinct pair sums.
    sparse_failures = 0
    for ratio, exponents in (
        (Fraction(3, 2), (0, 1, 2, 4, 7)),
        (Fraction(5, 2), (0, 2, 3, 6)),
        (Fraction(2, 1), (0, 1, 4, 9, 11)),
        (Fraction(7, 3), (1, 2, 5)),
    ):
        a = ratio.numerator
        b = ratio.denominator
        shift = min(exponents)
        rel = [k - shift for k in exponents]
        # c = b^{max} makes every nonnegative power integral.
        c = b ** max(rel)
        terms = [c * pow(a, k) // pow(b, k) for k in rel]
        frac_terms = [Fraction(c) * ratio**k for k in rel]
        if frac_terms != [Fraction(t) for t in terms]:
            sparse_failures += 1
        pair_sums = [terms[i] + terms[j] for i in range(len(terms)) for j in range(i, len(terms))]
        if len(set(pair_sums)) != len(terms) * (len(terms) + 1) // 2:
            sparse_failures += 1
        rows.append(
            {
                "ratio": f"{a}/{b}",
                "exponents": list(exponents),
                "n": len(terms),
                "distinct_sums": len(set(pair_sums)),
                "expected": len(terms) * (len(terms) + 1) // 2,
                "ok": len(set(pair_sums)) == len(terms) * (len(terms) + 1) // 2,
            }
        )
    ratios = [
        Fraction(2, 1),
        Fraction(3, 1),
        Fraction(10, 1),
        Fraction(3, 2),
        Fraction(5, 3),
        Fraction(5, 2),
        Fraction(7, 4),
        Fraction(8, 3),
        Fraction(101, 100),
    ]
    lengths = (2, 3, 5, 8, 12)
    for ratio in ratios:
        for n in lengths:
            if ratio.numerator == 101 and n > 8:
                continue
            # x_k = d * a^k * b^{n-1-k}, with c = d * b^{n-1}.
            a = ratio.numerator
            b = ratio.denominator
            d = 1
            terms = [d * pow(a, k) * pow(b, n - 1 - k) for k in range(n)]
            # Same progression written with Fraction powers, cleared by b^{n-1}.
            frac_terms = [Fraction(d * pow(b, n - 1)) * ratio**k for k in range(n)]
            if frac_terms != [Fraction(t) for t in terms]:
                failures += 1
            pair_sums = [terms[i] + terms[j] for i in range(n) for j in range(i, n)]
            frac_sums = [frac_terms[i] + frac_terms[j] for i in range(n) for j in range(i, n)]
            if [Fraction(s) for s in pair_sums] != frac_sums:
                failures += 1
            distinct = len(set(pair_sums))
            ok = distinct == n * (n + 1) // 2 and len(set(terms)) == n
            if not ok:
                failures += 1
            if n in (5, 12) or ratio == Fraction(101, 100):
                rows.append(
                    {
                        "ratio": f"{ratio.numerator}/{ratio.denominator}",
                        "n": n,
                        "distinct_sums": distinct,
                        "expected": n * (n + 1) // 2,
                        "ok": ok,
                    }
                )
    # Cleared form of 2 x_k = x_i + x_j after cancelling the common term.
    # Theorem 10 proves there are no solutions; this box is only a check.
    equation_hits = 0
    equation_tests = 0
    for a in range(2, 21):
        for b in range(1, a):
            if gcd(a, b) != 1:
                continue
            for beta in range(1, 16):
                for alpha in range(-12, 16):
                    equation_tests += 1
                    if 2 * Fraction(a, b) ** alpha == 1 + Fraction(a, b) ** beta:
                        equation_hits += 1
    failures += sparse_failures + equation_hits
    return {
        "consecutive_tested": len(ratios) * len(lengths) - 1,
        "sparse_failures": sparse_failures,
        "double_mixed_tests": equation_tests,
        "double_mixed_hits": equation_hits,
        "failures": failures,
        "rows": rows,
    }


def ratio_fiber_suite() -> dict:
    """Check the ratio-energy identity with fractions.Fraction on concrete sets."""
    failures = 0
    rows = []

    def audit(values: list[int], label: str) -> dict:
        nonlocal failures
        A = [Fraction(v) for v in values]
        n = len(A)
        counts: dict[Fraction, int] = defaultdict(int)
        for a in A:
            for b in A:
                counts[a / b] += 1
        energy = sum(r * r for r in counts.values())
        # ab = cd iff a/c = d/b, which is what the squared ratio multiplicities count.
        direct = 0
        for a in A:
            for b in A:
                for c in A:
                    for d in A:
                        if a * b == c * d:
                            direct += 1
        if energy != direct:
            failures += 1
        nontrivial = [r for q, r in counts.items() if q != 1]
        top = max(nontrivial) if nontrivial else 0
        # Cauchy lower bound on the top nontrivial fiber, clipped at zero.
        predicted = 0
        if n:
            # sum_{q != 1} r(q)^2 = energy - n^2, sum r <= n^2.
            excess = energy - n * n
            if excess > 0:
                predicted = excess // (n * n)
        products = {a * b for a in A for b in A}
        sums = {a + b for a in A for b in A}
        row = {
            "label": label,
            "n": n,
            "energy": energy,
            "direct_energy": direct,
            "energy_matches": energy == direct,
            "top_nontrivial_fiber": top,
            "cauchy_floor": predicted,
            "fiber_meets_cauchy_floor": top >= predicted,
            "sumset": len(sums),
            "product_set": len(products),
        }
        if top < predicted:
            failures += 1
        return row

    rows.append(audit([2**i * 3**j for i in range(4) for j in range(3)], "2-3 grid 4x3"))
    rows.append(audit([2**i for i in range(10)], "ratio-2 progression"))
    rows.append(audit(list(range(1, 13)), "interval [1,12]"))
    rows.append(audit([6**i * 35**j for i in range(3) for j in range(3)], "6-35 grid"))
    # A fiber of the 4x3 grid at ratio 2: both T and 2T sit in the grid.
    grid = {2**i * 3**j for i in range(4) for j in range(3)}
    fiber_pairs = [(a, b) for a in grid for b in grid if Fraction(a, b) == 2]
    fiber_T = sorted({b for _, b in fiber_pairs})
    rows.append(audit(fiber_T, "ratio-2 fiber inside 4x3 grid"))
    return {"failures": failures, "rows": rows}


def refutation_witness() -> dict:
    # 36 + 4 = 24 + 16, inside {4^i 6^j}.
    left_anchor = (0, 0)
    right_anchor = (1, 0)
    s1 = 4**0 * 6**2 + 4**1 * 6**0
    s2 = 4**1 * 6**1 + 4**2 * 6**0
    g, h = 4, 6
    L, M = 5, 4
    audit = grid_audit(g, h, L, M)
    return {
        "sum": s1,
        "sums_agree": s1 == s2 == 40,
        "anchors_differ": left_anchor != right_anchor,
        "private_prime_of_4_against_6": private_prime(4, 6),
        "private_prime_of_6_against_4": private_prime(6, 4),
        "grid": {
            "n": audit["n"],
            "sumset": audit["sumset"],
            "product_set": audit["product_set"],
            "cross_anchor_sums": audit["cross_anchor_sums"],
            "anchor_mismatches": audit["anchor_mismatches"],
        },
    }


def rectangle_suite() -> dict:
    failures = 0
    rows = []
    grids = [
        (2, 3, 6, 6),
        (2, 3, 8, 5),
        (3, 2, 5, 7),
        (2, 5, 5, 5),
        (3, 5, 4, 6),
        (2, 9, 5, 4),
        (4, 3, 6, 4),
        (8, 3, 5, 4),
        (9, 2, 4, 6),
        (4, 9, 4, 5),
        (8, 9, 4, 4),
        (3, 25, 4, 4),
        (6, 35, 4, 4),
        (6, 5, 5, 4),
        (10, 21, 4, 4),
        (15, 14, 4, 4),
        (6, 25, 4, 4),
        (12, 35, 3, 4),
        (4, 15, 5, 4),
        (9, 10, 4, 4),
        (27, 2, 3, 6),
        (7, 25, 3, 4),
        (33, 10, 3, 4),
        (16, 3, 4, 4),
        (27, 4, 3, 4),
        (25, 6, 3, 4),
        (49, 6, 3, 3),
        (8, 25, 4, 3),
        (9, 20, 3, 4),
        (14, 15, 4, 4),
        # Shared prime factors, but each base still has a private prime.
        (6, 15, 4, 5),
        (6, 10, 5, 4),
        (15, 21, 4, 4),
        (10, 15, 4, 5),
        (15, 4, 4, 4),
        (14, 33, 3, 4),
        (21, 10, 3, 4),
        (22, 15, 3, 4),
        (9, 14, 4, 3),
        (4, 21, 4, 4),
    ]
    if len(grids) != len(set(grids)):
        failures += len(grids) - len(set(grids))
    for g, h, L, M in grids:
        row = grid_audit(g, h, L, M)
        ok = (
            row["private_primes"]
            and row["distinct_parametrization"]
            and row["strict_pairs"] == row["strict_formula"]
            and row["product_set"] == row["product_formula"]
            and row["anchor_mismatches"] == 0
            and row["cross_anchor_sums"] == 0
            and row["sumset_meets_strict_image"]
            and row["sumset"] >= row["distinct_strict_sums"]
            and row["distinct_strict_sums"] == row["strict_pairs"] - row["deficit"]
            and row["distinct_strict_sums"] >= row["strict_formula"] - row["n"] * row["bad_rep_bound"]
        )
        # Coprime bases have cofactor coprime to gh. Shared primes may divide it.
        if gcd(g, h) == 1 and row["cofactors_sharing_prime_with_gh"] != 0:
            ok = False
        if not ok:
            failures += 1
        row["ok"] = ok
        rows.append(row)
    return {"tested": len(rows), "failures": failures, "rows": rows}


def collision_suite() -> dict:
    failures = 0
    rows = []
    jobs = [
        (2, 3, 60),
        (3, 2, 40),
        (2, 5, 36),
        (5, 2, 30),
        (3, 5, 28),
        (2, 7, 28),
        (4, 3, 30),
        (8, 3, 24),
        (9, 2, 24),
        (4, 9, 20),
        (3, 25, 18),
        (6, 35, 16),
        (6, 5, 18),
        (10, 21, 14),
        (15, 14, 14),
        (4, 15, 16),
        (9, 10, 14),
        (16, 3, 16),
        (27, 4, 12),
        (25, 6, 12),
        (7, 25, 12),
        (8, 25, 12),
        (14, 15, 12),
        (6, 15, 14),
        (6, 10, 14),
        (15, 21, 12),
        (10, 15, 12),
        (12, 35, 10),
        (4, 21, 12),
    ]
    for g, h, X in jobs:
        row = analyze_collisions(g, h, X)
        ok = (
            row["orient_failures"] == 0
            and row["ceiling_failures"] == 0
            and row["gap_failures"] == 0
            and row["bound_ok"]
        )
        if not ok:
            failures += 1
        row["g"] = g
        row["h"] = h
        row["ok"] = ok
        # Drop bulky failure payloads when the row passed.
        if ok:
            row.pop("failure_examples", None)
        rows.append(row)
    return {"tested": len(rows), "failures": failures, "rows": rows}


# Stable thresholds. For (4, 15) the first single-point crossing is earlier
# than the stable threshold: B jumps at 355958 and the test fails until 363584.
EXPECTED_N0 = {
    (2, 3): (816640, 816640, 21),
    (3, 2): (1298304, 1298304, 21),
    (2, 5): (816640, 816640, 22),
    (3, 5): (392768, 392768, 21),
    (4, 9): (401280, 401280, 21),
    (6, 35): (816640, 816640, 23),
    (8, 3): (827904, 827904, 21),
    (9, 2): (3238400, 3238400, 22),
    (4, 15): (363584, 307648, 21),
    (10, 21): (857472, 857472, 23),
}
# The only published later gap: bases 4 and 15 jump at 355958.
EXPECTED_GAPS = {
    (4, 15): [{"start": 355958, "end": 363583, "allowance": 11362}],
}


def explicit_n0_suite() -> dict:
    pairs = list(EXPECTED_N0)
    rows = []
    failures = 0
    for g, h in pairs:
        row = stable_threshold(g, h)
        expect_n0, expect_first, expect_tail = EXPECTED_N0[(g, h)]
        ok = (
            row["ratio_failures"] == 0
            and row["plateau_failures"] == 0
            and row["previous_n_fails"]
            and row["exact_quarter"]
            and row["n0"] == expect_n0
            and row["first_crossing"] == expect_first
            and row["tail_exponent"] == expect_tail
            and row["bad_reps_at_n0"] * 32 == row["n0"]
            and row["gaps_after_first"] == EXPECTED_GAPS.get((g, h), [])
        )
        if not ok:
            failures += 1
        row["g"] = g
        row["h"] = h
        row["ok"] = ok
        rows.append(row)
    return {"failures": failures, "rows": rows}


def self_similar_exponent(epsilon: Fraction) -> Fraction:
    """Map ε to 2ε/(1-ε), the popular-fiber deficit exponent."""
    return (2 * epsilon) / (1 - epsilon)


def barrier_suite() -> dict:
    failures = 0
    rows = []
    for eps in (Fraction(1, 100), Fraction(1, 20), Fraction(1, 10), Fraction(1, 5)):
        nxt = self_similar_exponent(eps)
        ok = nxt > eps and (1 + nxt) == (1 + eps) / (1 - eps)
        if not ok:
            failures += 1
        rows.append({"epsilon": str(eps), "next": str(nxt), "increases": nxt > eps, "ok": ok})
    return {"failures": failures, "rows": rows}


def old_three_halves_comparison() -> dict:
    """The strict-pair main term already beats n^{3/2}/16 on every 2-3 rectangle with n >= 4."""
    failures = 0
    # Recompute the true minimum of (16 strict)^2 / n^3 as a Fraction.
    worst_ratio = None
    worst_at = None
    for L in range(2, 21):
        for M in range(2, 21):
            n = L * M
            strict = L * (L - 1) * M * (M - 1) // 4
            ratio = Fraction((16 * strict) ** 2, n**3)
            if ratio < 1:
                failures += 1
            if worst_ratio is None or ratio < worst_ratio:
                worst_ratio = ratio
                worst_at = {"L": L, "M": M, "n": n, "strict": strict, "squared_ratio": str(ratio)}
    return {"failures": failures, "worst": worst_at}


def main() -> None:
    lte = lte_suite()
    collisions = collision_suite()
    rectangles = rectangle_suite()
    progressions = geometric_progression_suite()
    ratios = ratio_fiber_suite()
    witness = refutation_witness()
    n0_rows = explicit_n0_suite()
    barrier = barrier_suite()
    three_halves = old_three_halves_comparison()

    # Classical 2-3 identities inside the collision search.
    classical = analyze_collisions(2, 3, 40)
    classical_values = {item["value"] for item in classical["sample_solutions"]}

    report = {
        "lte": lte,
        "collisions": collisions,
        "rectangles": rectangles,
        "geometric_progressions": progressions,
        "ratio_fibers": ratios,
        "anchor_refutation": witness,
        "explicit_n0": n0_rows,
        "self_similar_barrier": barrier,
        "strict_versus_three_halves": three_halves,
        "classical_sample_values": sorted(classical_values),
    }
    failures = (
        lte["failures"]
        + collisions["failures"]
        + rectangles["failures"]
        + progressions["failures"]
        + ratios["failures"]
        + barrier["failures"]
        + three_halves["failures"]
        + n0_rows["failures"]
        + (0 if witness["sums_agree"] and witness["anchors_differ"] else 1)
        + (0 if witness["private_prime_of_4_against_6"] is None else 1)
        + (0 if witness["grid"]["cross_anchor_sums"] > 0 else 1)
    )
    report["total_failures"] = failures
    DATA_PATH.parent.mkdir(parents=True, exist_ok=True)
    DATA_PATH.write_text(json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(f"failures={failures}")
    print(f"lte={lte['tested']} collisions={collisions['tested']} rectangles={rectangles['tested']}")
    print(f"wrote {DATA_PATH}")
    for row in n0_rows["rows"]:
        print(
            f"n0({row['g']},{row['h']})={row['n0']} "
            f"bad_reps={row['bad_reps_at_n0']} room={row['quarter_room']}"
        )
    if failures:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
