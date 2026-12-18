#!/usr/bin/env python3
"""Exact checks for the integer shifted-product lemmas.

The checks are finite and do not prove the asymptotic statements.
They certify the algebraic identities and the small-height fiber counts
quoted in ac-integers-investigation.md.
"""

from __future__ import annotations

import itertools
import math
from collections import defaultdict


def products(vals, h):
    p = 1
    q = 1
    for x in vals:
        p *= x
        q *= x + h
    return p, q


def nonpermutation_pairs(values, h, m):
    """Return the number of unordered pairs of distinct nondecreasing m-tuples
    with the same raw product and the same h-shifted product.
    """
    buckets = defaultdict(list)
    for comb in itertools.combinations_with_replacement(tuple(values), m):
        buckets[products(comb, h)].append(comb)
    pairs = 0
    for group in buckets.values():
        if len(group) > 1:
            pairs += len(group) * (len(group) - 1) // 2
    return pairs


def rigidity_holds(x, length, m, h):
    if length < 0 or x <= 0 or x + h <= 0:
        return False
    span = max(length, 1)
    return (2 * span) ** m < x * (x + h)


def check_m2_identity(limit=25, h=1):
    """Every colliding pair of pairs on {1,...,limit} is a permutation."""
    bad = 0
    for a, b, c, d in itertools.product(range(1, limit + 1), repeat=4):
        if a * b == c * d and (a + h) * (b + h) == (c + h) * (d + h):
            if sorted((a, b)) != sorted((c, d)):
                bad += 1
    return bad


def poly_mul(p, q):
    out = [0] * (len(p) + len(q) - 1)
    for i, a in enumerate(p):
        for j, b in enumerate(q):
            out[i + j] += a * b
    return out


def offset_poly(offsets):
    """Low-to-high coefficients of prod (T + alpha)."""
    p = [1]
    for alpha in offsets:
        p = poly_mul(p, [alpha, 1])
    return p


def poly_sub(a, b):
    n = max(len(a), len(b))
    out = [0] * n
    for i, v in enumerate(a):
        out[i] += v
    for i, v in enumerate(b):
        out[i] -= v
    return out


def poly_divmod(num, den):
    num = list(num)
    den = list(den)
    while den and den[-1] == 0:
        den.pop()
    if not den:
        raise ZeroDivisionError
    out = [0] * max(1, len(num) - len(den) + 1)
    work = list(num) + [0]
    for k in range(len(num) - len(den), -1, -1):
        coef = work[k + len(den) - 1] // den[-1]
        out[k] = coef
        for j, c in enumerate(den):
            work[k + j] -= coef * c
    rem = work[: len(den) - 1]
    return out, rem


def division_identity(left, right, h):
    """Return (vanishes, remainder) for D(T)=(T-X)(T-X-h) Psi on offsets from X."""
    block = list(left) + list(right)
    origin = min(block)
    left_off = [v - origin for v in left]
    right_off = [v - origin for v in right]
    diff = poly_sub(offset_poly(left_off), offset_poly(right_off))
    divisor = [origin * (origin + h), -(2 * origin + h), 1]
    _, rem = poly_divmod(diff, divisor)
    vanishes = all(v == 0 for v in rem)
    return vanishes, rem, origin


def max_fiber_up_to(product_cap, h=1):
    """Maximum number of nondecreasing positive triples with a common
    product P<=product_cap and a common h-shifted product.
    """
    buckets = defaultdict(int)
    x = 1
    triples = 0
    while x * x * x <= product_cap:
        y = x
        while x * y * y <= product_cap:
            xy = x * y
            zmax = product_cap // xy
            base = (x + h) * (y + h)
            for z in range(y, zmax + 1):
                buckets[(xy * z, base * (z + h))] += 1
            triples += zmax - y + 1
            y += 1
        x += 1
    hist = defaultdict(int)
    best = 0
    for count in buckets.values():
        if count > best:
            best = count
        if count >= 2:
            hist[count] += 1
    return triples, best, dict(sorted(hist.items()))


def core_stats(limit, m, h=1):
    buckets = defaultdict(list)
    for comb in itertools.combinations(range(1, limit + 1), m):
        buckets[products(comb, h)].append(comb)
    hist = defaultdict(int)
    for group in buckets.values():
        for i in range(len(group)):
            for j in range(i + 1, len(group)):
                inter = set(group[i]) & set(group[j])
                hist[m - len(inter)] += 1
    return dict(sorted(hist.items()))


def one_cross_gauge_collision(h=1):
    """Two normalized 2-edge products that agree while the raw products do not."""
    edges = []
    for left in (1, 2, 3, 4):
        for right in (1, 2, 3, 4):
            for x in range(1, 25):
                y = x + h
                edges.append((x, y, left, right))
    seen = {}
    for i, e1 in enumerate(edges):
        for e2 in edges[i:]:
            raw_p = e1[0] * e2[0]
            raw_q = e1[1] * e2[1]
            norm = (
                (e1[0] / e1[2]) * (e2[0] / e2[2]),
                (e1[1] / e1[3]) * (e2[1] / e2[3]),
            )
            signature = tuple(sorted([(e1[0], e1[2], e1[3]), (e2[0], e2[2], e2[3])]))
            if norm in seen:
                prev_sig, prev_raw = seen[norm]
                if prev_sig != signature and prev_raw != (raw_p, raw_q):
                    return {
                        "normalized_products": norm,
                        "first_edges": prev_sig,
                        "first_raw_products": prev_raw,
                        "second_edges": signature,
                        "second_raw_products": (raw_p, raw_q),
                    }
            else:
                seen[norm] = (signature, (raw_p, raw_q))
    return None


def rigid_window_scan():
    """Exhaustive nonpermutation search inside windows obeying the proved bound."""
    report = []
    for m, h in ((3, 1), (4, 1), (3, 2), (5, 1)):
        for x, length in (
            (30, 2),
            (80, 3),
            (200, 4),
            (500, 5),
            (1000, 6),
        ):
            if not rigidity_holds(x, length, m, h):
                continue
            values = range(x, x + length + 1)
            if math.comb(len(values) + m - 1, m) > 2_000_000:
                continue
            pairs = nonpermutation_pairs(values, h, m)
            report.append((m, h, x, length, len(values), pairs))
    return report


def main():
    m2_bad = check_m2_identity(20, 1)
    print(f"m2_nonpermutation_ordered_quadruples_on_1_to_20 h=1: {m2_bad}")

    windows = rigid_window_scan()
    print(f"rigid_windows_checked: {len(windows)}")
    print(f"rigid_windows_with_nonpermutation_pairs: {sum(1 for row in windows if row[-1])}")
    for row in windows:
        print(f"  window m={row[0]} h={row[1]} X={row[2]} L={row[3]} points={row[4]} pairs={row[5]}")

    samples = [
        ((6, 14, 15), (7, 9, 20), 1),
        ((2, 7, 9), (3, 3, 14), 1),
        ((2, 7, 9, 10), (3, 4, 5, 21), 1),
        ((5, 12, 14, 15), (7, 8, 9, 25), 1),
    ]
    print("division_identity_on_known_collisions:")
    for left, right, h in samples:
        ok, rem, origin = division_identity(left, right, h)
        print(f"  {left} vs {right} h={h} origin={origin} exact_division={ok} rem={rem}")

    # A non-collision must not be reported as an identity failure of the test harness:
    ok, rem, origin = division_identity((100, 101, 103), (100, 102, 104), 1)
    print(f"noncollision_division_exact={ok} origin={origin} rem={rem}")

    triples, best, hist = max_fiber_up_to(1_000_000, 1)
    print(f"m3_h1_product_cap=1000000 triples={triples} max_fiber={best} histogram={hist}")

    print(f"core_histogram_m4_on_1_to_40: {core_stats(40, 4, 1)}")
    print(f"core_histogram_m5_on_1_to_25: {core_stats(25, 5, 1)}")

    cross = one_cross_gauge_collision()
    print(f"cross_gauge_example: {cross}")


if __name__ == "__main__":
    main()
