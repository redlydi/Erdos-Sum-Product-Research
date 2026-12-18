#!/usr/bin/env python3
"""Finite checks for the non-AC sum-product note.

Every printed number is computed here. The script does not prove the
asymptotic theorems; it checks their finite consequences and records
explicit refutations.
"""

from __future__ import annotations

import json
import math
from collections import defaultdict
from math import comb, gcd
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data"
DATA.mkdir(parents=True, exist_ok=True)


def bucket(n: int) -> int:
    return n.bit_length() - 1


def pair_sums_products(values):
    vals = list(values)
    sums = set()
    products = set()
    sum_mult = defaultdict(int)
    prod_mult = defaultdict(int)
    for i, a in enumerate(vals):
        for b in vals[i:]:
            s = a + b
            p = a * b
            sums.add(s)
            products.add(p)
            sum_mult[s] += 1
            prod_mult[p] += 1
    e_plus = sum(c * c for c in sum_mult.values())
    # E_x counts ordered quadruples. For a commutative product the
    # unordered multiplicity c contributes (2c)^2 if we expand naively;
    # compute ordered energy directly instead.
    return vals, sums, products, e_plus


def ordered_energies(vals):
    """E_+(A) and E_x(A) as ordered quadruple counts."""
    sum_rep = defaultdict(int)
    prod_rep = defaultdict(int)
    n = len(vals)
    for a in vals:
        for b in vals:
            sum_rep[a + b] += 1
            prod_rep[a * b] += 1
    e_plus = sum(c * c for c in sum_rep.values())
    e_times = sum(c * c for c in prod_rep.values())
    return len(sum_rep), len(prod_rep), e_plus, e_times


def gp_terms(s: int, p: int, q: int, n: int):
    return [s * p**k * q ** (n - 1 - k) for k in range(n)]


def h_count(length: int) -> int:
    even = math.ceil(length / 2)
    odd = length // 2
    return comb(even, 2) + comb(odd, 2)


def grid_bounds(ell: int, em: int):
    vertical = ell * em * (em - 1) // 2
    horizontal = em * h_count(ell)
    return vertical, horizontal, max(vertical, horizontal)


def max_tau_upto(limit: int) -> tuple[int, int]:
    """Return (max tau(n) for n <= limit, an n attaining it)."""
    tau = [0] * (limit + 1)
    for i in range(1, limit + 1):
        for j in range(i, limit + 1, i):
            tau[j] += 1
    best_n = 1
    for n in range(1, limit + 1):
        if tau[n] > tau[best_n]:
            best_n = n
    return tau[best_n], best_n


def check_gp_exact(samples: int = 40) -> dict:
    failures = []
    checked = 0
    specs = []
    for p, q in [(2, 1), (3, 1), (3, 2), (5, 2), (5, 3), (8, 3), (11, 10), (101, 100)]:
        for s in (1, 6, p * q + 1):
            for n in (1, 2, 3, 5, 8, 12):
                if p <= q:
                    continue
                if gcd(p, q) != 1:
                    continue
                specs.append((s, p, q, n))
    # deterministic extra spread
    for n in range(1, 18):
        specs.append((1, 2, 1, n))
        specs.append((5, 7, 4, min(n, 9)))
    seen = set()
    for s, p, q, n in specs:
        key = (s, p, q, n)
        if key in seen or gcd(p, q) != 1 or p <= q:
            continue
        seen.add(key)
        terms = gp_terms(s, p, q, n)
        if len(set(terms)) != n:
            failures.append({"spec": key, "reason": "not distinct"})
            continue
        _, sums, products, _ = pair_sums_products(terms)
        checked += 1
        if len(sums) != n * (n + 1) // 2 or len(products) != (1 if n == 0 else 2 * n - 1):
            failures.append(
                {
                    "spec": key,
                    "sums": len(sums),
                    "products": len(products),
                    "expected_sums": n * (n + 1) // 2,
                    "expected_products": 2 * n - 1,
                }
            )
        if checked >= samples and not failures:
            break
    return {"checked": checked, "failures": failures}


def check_scale_separation() -> dict:
    failures = []
    examples = []
    # separated scales: gaps at least 2
    for start in range(1, 8):
        for step in (2, 3):
            scales = list(range(start, start + 5 * step, step))
            for shift in (0, 1, 3):
                subset = []
                ok = True
                for j in scales:
                    lo = 1 << j
                    hi = (1 << (j + 1)) - 1
                    x = min(hi, lo + shift * (j + 1))
                    if not (lo <= x <= hi):
                        ok = False
                        break
                    subset.append(x)
                if not ok:
                    continue
                _, sums, _, _ = pair_sums_products(subset)
                expected = len(subset) * (len(subset) + 1) // 2
                if len(sums) != expected:
                    failures.append({"set": subset, "sums": len(sums), "expected": expected})
                elif len(examples) < 3:
                    examples.append({"set": subset, "sums": len(sums)})
    # explicit gap-1 collision
    witness = [8, 16, 36, 64]
    collision = (8 + 64 == 36 + 36)
    return {
        "separated_failures": failures,
        "separated_examples": examples,
        "gap1_witness": witness,
        "gap1_identity": "8+64=36+36",
        "gap1_holds": collision,
    }


def check_cluster_and_aps(limit_m: int = 12, limit_a: int = 40, limit_d: int = 20) -> dict:
    """Verify the AP dichotomy on a bounded box and the cluster injection."""
    ap_failures = []
    checked = 0
    quadratic_hits = 0
    bounded_hits = 0
    for m in range(1, limit_m + 1):
        for a1 in range(1, limit_a + 1):
            for d1 in range(1, limit_d + 1):
                if gcd(a1, d1) != 1:
                    continue
                elems = [a1 + i * d1 for i in range(m)]
                _, _, products, _ = pair_sums_products(elems)
                got = len(products)
                checked += 1
                if d1 > 2 * (m - 1) or a1 > (m - 1) ** 2:
                    quadratic_hits += 1
                    if got < m * (m + 1) // 2:
                        ap_failures.append(
                            {"m": m, "a1": a1, "d1": d1, "products": got, "kind": "quadratic"}
                        )
                else:
                    bounded_hits += 1
                    if max(elems) > 3 * (m - 1) ** 2:
                        ap_failures.append(
                            {"m": m, "a1": a1, "d1": d1, "max": max(elems), "kind": "bounded-height"}
                        )
    cluster_failures = []
    cluster_checked = 0
    for length in range(0, 25):
        for height in (length * length + 1, length * length + 50, 10**6):
            if height <= length * length:
                continue
            base = list(range(height, height + length + 1))
            # full interval and a thinned subset
            for elems in (base, base[::2], base[: max(1, len(base) // 3)] + base[-2:]):
                elems = sorted(set(elems))
                if max(elems) - min(elems) > length:
                    continue
                if min(elems) <= (max(elems) - min(elems)) ** 2:
                    continue
                m = len(elems)
                _, _, products, _ = pair_sums_products(elems)
                cluster_checked += 1
                if len(products) < m * (m + 1) // 2:
                    cluster_failures.append(
                        {"set_head": elems[:6], "m": m, "products": len(products)}
                    )
    return {
        "ap_checked": checked,
        "ap_quadratic_cases": quadratic_hits,
        "ap_bounded_cases": bounded_hits,
        "ap_failures": ap_failures[:10],
        "ap_failure_count": len(ap_failures),
        "cluster_checked": cluster_checked,
        "cluster_failure_count": len(cluster_failures),
        "cluster_failures": cluster_failures[:5],
    }


def check_grids(max_side: int = 12) -> dict:
    failures = []
    rows = []
    worst_ratio = None
    for ell in range(2, max_side + 1):
        for em in range(2, max_side + 1):
            vertical, horizontal, lower = grid_bounds(ell, em)
            n = ell * em
            target = n**1.5 / 16
            if lower + 1e-9 < target:
                failures.append({"L": ell, "M": em, "lower": lower, "target": target})
            ratio = lower / target
            if worst_ratio is None or ratio < worst_ratio[0]:
                worst_ratio = (ratio, ell, em, lower, target)
            if ell in (2, 4, 6, 8) and em in (2, 4, 6, 8):
                vals = [2**i * 3**j for i in range(ell) for j in range(em)]
                s_size, p_size, _, _ = ordered_energies(vals)
                rows.append(
                    {
                        "L": ell,
                        "M": em,
                        "n": n,
                        "S": s_size,
                        "P": p_size,
                        "P_formula": (2 * ell - 1) * (2 * em - 1),
                        "lower": lower,
                        "vertical": vertical,
                        "horizontal": horizontal,
                        "S_over_lower": round(s_size / lower, 4) if lower else None,
                    }
                )
                if p_size != (2 * ell - 1) * (2 * em - 1):
                    failures.append({"L": ell, "M": em, "reason": "product formula", "P": p_size})
                if s_size < lower:
                    failures.append({"L": ell, "M": em, "reason": "sumset below bound", "S": s_size})
    return {
        "failure_count": len(failures),
        "failures": failures[:8],
        "worst_ratio": {
            "ratio": worst_ratio[0],
            "L": worst_ratio[1],
            "M": worst_ratio[2],
            "lower": worst_ratio[3],
            "target": worst_ratio[4],
        },
        "samples": rows,
    }


def cofactor_collisions(max_a: int = 80, max_b: int = 120) -> dict:
    owner = {}
    collisions = []
    for a in range(1, max_a + 1):
        pow3 = 3**a
        for b in range(1, max_b + 1):
            value = pow3 + (1 << b)
            prev = owner.get(value)
            if prev is None:
                owner[value] = (a, b)
            else:
                collisions.append({"value": value, "first": prev, "second": (a, b)})
    return {
        "max_a": max_a,
        "max_b": max_b,
        "stored": len(owner),
        "collision_count": len(collisions),
        "collisions": collisions,
    }


def dyadic_products_disjoint_check() -> dict:
    """Products inside distinct dyadic buckets land in disjoint ranges."""
    failures = []
    for j in range(0, 10):
        bucket_vals = list(range(1 << j, 1 << (j + 1)))
        products = {a * b for a in bucket_vals for b in bucket_vals}
        lo = 1 << (2 * j)
        hi = 1 << (2 * j + 2)
        if any(p < lo or p >= hi for p in products):
            failures.append(j)
    # adjacent buckets
    overlap = []
    for j in range(0, 8):
        left = {a * b for a in range(1 << j, 1 << (j + 1)) for b in range(1 << j, 1 << (j + 1))}
        right = {
            a * b
            for a in range(1 << (j + 1), 1 << (j + 2))
            for b in range(1 << (j + 1), 1 << (j + 2))
        }
        if left & right:
            overlap.append(j)
    return {"range_failures": failures, "adjacent_overlaps": overlap}


def rational_gp_windows() -> list[dict]:
    rows = []
    for num, den, length in (
        (11, 10, 8),
        (21, 20, 15),
        (51, 50, 20),
        (101, 100, 40),
        (1001, 1000, 25),
    ):
        terms = [num**k * den ** (length - 1 - k) for k in range(length)]
        by = defaultdict(list)
        for t in terms:
            by[bucket(t)].append(t)
        for scale, vals in sorted(by.items()):
            _, sums, products, _ = pair_sums_products(vals)
            m = len(vals)
            rows.append(
                {
                    "ratio": f"{num}/{den}",
                    "length": length,
                    "scale": scale,
                    "m": m,
                    "S": len(sums),
                    "P": len(products),
                    "S_expected_if_gp_slice": m * (m + 1) // 2,
                    "P_expected_if_pure_gp": 2 * m - 1,
                    "one_bucket_fraction": round(m / length, 4),
                }
            )
    return rows


def divisor_envelope_samples(limit: int = 200_000) -> dict:
    tau_max, arg = max_tau_upto(limit)
    # subsets of [1, X]
    rows = []
    intervals = []
    for n in (20, 50, 100, 200, 400):
        vals = list(range(1, n + 1))
        _, _, products, _ = pair_sums_products(vals)
        # products are <= n^2; tau bound uses precomputed table only when n^2 <= limit
        cap = n * n
        if cap <= limit:
            # recompute tau max up to cap from a dedicated call if cap is small
            pass
        rows.append({"n": n, "P": len(products), "n2_over_P": round(n * n / len(products), 6)})
    # exact tau comparison for n with n^2 <= 50000 using one sieve
    small_limit = 50_000
    tau_small, arg_small = max_tau_upto(small_limit)
    comparisons = []
    for n in range(2, int(small_limit**0.5) + 1, 17):
        vals = list(range(1, n + 1))
        # support of products only
        products = {a * b for a in vals for b in vals}
        comparisons.append(
            {
                "n": n,
                "P": len(products),
                "n2_over_P": round(n * n / len(products), 4),
                "tau_max_to_n2_not_computed_here": True,
            }
        )
    # direct inequality P * tau_max(n^2) >= n^2 for n^2 <= small_limit
    tau = [0] * (small_limit + 1)
    for i in range(1, small_limit + 1):
        for j in range(i, small_limit + 1, i):
            tau[j] += 1
    running = 0
    certificate = []
    worst = None
    for n in range(1, int(small_limit**0.5) + 1):
        # update running max tau up to n^2
        start = 1 if n == 1 else (n - 1) * (n - 1) + 1
        for m in range(start, n * n + 1):
            if tau[m] > running:
                running = tau[m]
        products = None
        if n <= 80 or n % 25 == 0:
            products = len({a * b for a in range(1, n + 1) for b in range(1, n + 1)})
            slack = products * running - n * n
            rec = {"n": n, "P": products, "tau_max_to_n2": running, "P_times_tau_minus_n2": slack}
            certificate.append(rec)
            ratio = running / (n ** 0.25)  # just a stored diagnostic, not a claim
            if worst is None or running / math.log(n + 1) > worst["score"]:
                worst = {"n": n, "tau": running, "score": running / math.log(n + 1), "P": products}
        intervals.append(n)
    return {
        "tau_max_to": {"limit": limit, "tau": tau_max, "n": arg},
        "tau_max_to_50000": {"tau": tau_small, "n": arg_small},
        "interval_product_ratios": rows,
        "envelope_certificates": certificate,
        "envelope_failures": [c for c in certificate if c["P_times_tau_minus_n2"] < 0],
    }


def energies_of_union() -> dict:
    interval = list(range(1, 21))
    gp = [2**i for i in range(20)]
    union = sorted(set(interval + gp))
    out = {}
    for name, vals in ("interval", interval), ("gp", gp), ("union", union):
        s_size, p_size, e_plus, e_times = ordered_energies(vals)
        n = len(vals)
        out[name] = {
            "n": n,
            "S": s_size,
            "P": p_size,
            "E_plus": e_plus,
            "E_times": e_times,
            "min_energy": min(e_plus, e_times),
            "n_to_2_5": round(n**2.5, 3),
            "min_energy_over_n25": round(min(e_plus, e_times) / n**2.5, 4),
        }
    return out


def union_energy_bound() -> dict:
    """min(E_+, E_x) of [1, N] union {2^0, ..., 2^{N-1}} exceeds n^3/12."""
    rows = []
    failures = []
    for n_param in (2, 5, 10, 20, 40, 60):
        interval = list(range(1, n_param + 1))
        gp = [1 << i for i in range(n_param)]
        vals = sorted(set(interval + gp))
        _, _, e_plus, e_times = ordered_energies(vals)
        n = len(vals)
        lower = n**3 / 12
        row = {
            "N": n_param,
            "n": n,
            "E_plus": e_plus,
            "E_times": e_times,
            "min_energy": min(e_plus, e_times),
            "n3_over_12": round(lower, 3),
            "above_bound": min(e_plus, e_times) > lower,
        }
        rows.append(row)
        if not row["above_bound"]:
            failures.append(row)
    return {"rows": rows, "failures": failures}


def affine_slice_checks() -> dict:
    failures = []
    samples = []
    families = {
        "interval": list(range(1, 30)),
        "gp2": [2**i for i in range(12)],
        "grid": [2**i * 3**j for i in range(4) for j in range(4)],
        "sparse_ap": [10**6 + 5 * i for i in range(15)],
    }
    for name, vals in families.items():
        diam = max(vals) - min(vals)
        for a in (min(vals), max(vals)):
            sums = {x + a * y for x in vals for y in vals}
            samples.append(
                {
                    "family": name,
                    "a": a,
                    "diam": diam,
                    "a_gt_diam": a > diam,
                    "sumset": len(sums),
                    "n2": len(vals) ** 2,
                }
            )
            if a > diam and len(sums) != len(vals) ** 2:
                failures.append(samples[-1])
    return {"failures": failures, "samples": samples}


def family_scan() -> list[dict]:
    families = []

    def add(name, vals):
        vals = sorted(set(vals))
        if len(vals) < 2:
            return
        s_size, p_size, e_plus, e_times = ordered_energies(vals)
        n = len(vals)
        scales = sorted({bucket(v) for v in vals})
        gap = [scales[i + 1] - scales[i] for i in range(len(scales) - 1)]
        families.append(
            {
                "name": name,
                "n": n,
                "max": max(vals),
                "S": s_size,
                "P": p_size,
                "max_exponent": round(math.log(max(s_size, p_size)) / math.log(n), 6),
                "sum_exponent": round(math.log(s_size) / math.log(n), 6),
                "product_exponent": round(math.log(p_size) / math.log(n), 6),
                "E_plus": e_plus,
                "E_times": e_times,
                "occupied_scales": len(scales),
                "min_scale_gap": min(gap) if gap else None,
                "log2_max": round(math.log2(max(vals)), 4),
            }
        )

    add("interval_1_40", range(1, 41))
    add("interval_1000_1040", range(1000, 1041))
    add("ap_sparse", [10**9 + 10**5 * i for i in range(30)])
    add("gp_ratio_2", [2**i for i in range(30)])
    add("gp_ratio_6_over_5", gp_terms(1, 6, 5, 12))
    add("gp_ratio_101_over_100", gp_terms(1, 101, 100, 30))
    add("grid_2_3_6x6", [2**i * 3**j for i in range(6) for j in range(6)])
    add("grid_2_3_2x20", [2**i * 3**j for i in range(2) for j in range(20)])
    add("cube_2_3_5_7", [2**a * 3**b * 5**c * 7**d for a in range(2) for b in range(2) for c in range(2) for d in range(2)])
    add("smooth_7_to_200", [m for m in range(1, 201) if all(p <= 7 for p in _prime_factors(m))])
    # Bohr-type: ||k*sqrt(2)|| < 1/5 inside 1..400, rationalized by continued beatty via fractions
    alpha = math.sqrt(2)
    bohr = [k for k in range(1, 401) if abs(k * alpha - round(k * alpha)) < 0.2]
    add("bohr_sqrt2_0.2_to_400", bohr)
    add("union_interval_gp", list(range(1, 25)) + [2**i for i in range(24)])
    add("one_per_separated_scale", [3 * (1 << (2 * j)) for j in range(12)])
    add("random_dyadic_fixed", [2**20 + p for p in (1, 3, 7, 15, 31, 63, 127, 255, 511, 1000, 2000, 4000, 8000, 16000, 30000)])
    # primorial divisors in the top half
    primorial = 1
    for p in (2, 3, 5, 7, 11, 13):
        primorial *= p
    divisors = []
    d = 1
    while d * d <= primorial:
        if primorial % d == 0:
            divisors.append(d)
            if d * d != primorial:
                divisors.append(primorial // d)
        d += 1
    # A primorial has only the primorial itself in (N/2, N]. The full divisor set
    # is the squarefree grid on those primes; record it as a higher-rank sample.
    add(f"divisors_of_{primorial}", divisors)
    return families


def _prime_factors(m: int):
    factors = []
    p = 2
    x = m
    while p * p <= x:
        while x % p == 0:
            factors.append(p)
            x //= p
        p += 1 if p == 2 else 2
    if x > 1:
        factors.append(x)
    return factors


def popular_ratio_probe() -> list[dict]:
    """Largest nontrivial ratio fiber, for a decrement diagnostic."""
    rows = []

    def fiber_stats(name, vals):
        vals = list(dict.fromkeys(vals))
        # a/b = u/v in lowest terms means a = u t and b = v t with t = gcd(a, b).
        groups = defaultdict(set)
        for a in vals:
            for b in vals:
                if a == b:
                    continue
                g = gcd(a, b)
                groups[(a // g, b // g)].add(g)
        if not groups:
            return
        (u, v), ts = max(groups.items(), key=lambda kv: len(kv[1]))
        host = sorted(vals)
        s_size, p_size, _, _ = ordered_energies(host)
        image = sorted(u * t for t in ts)  # subset of A
        # exponent of the whole set and of the dilate uT, which has the same sumset size as T
        tset = sorted(ts)
        st, pt, _, _ = ordered_energies(tset)
        n = len(host)
        m = len(tset)
        rows.append(
            {
                "name": name,
                "n": n,
                "ratio": f"{u}/{v}",
                "fiber": m,
                "set_max_exponent": round(math.log(max(s_size, p_size)) / math.log(n), 4),
                "fiber_set_max_exponent": round(math.log(max(st, pt)) / math.log(m), 4) if m > 1 else None,
                "fiber_S": st,
                "fiber_P": pt,
            }
        )

    fiber_stats("interval", list(range(1, 41)))
    fiber_stats("grid", [2**i * 3**j for i in range(5) for j in range(5)])
    fiber_stats("gp", [2**i for i in range(20)])
    fiber_stats("union", list(range(1, 16)) + [3**i for i in range(10)])
    return rows


def main():
    report = {
        "gp_exact": check_gp_exact(),
        "scale_separation": check_scale_separation(),
        "ap_and_cluster": check_cluster_and_aps(),
        "grids": check_grids(),
        "cofactors": cofactor_collisions(),
        "dyadic_ranges": dyadic_products_disjoint_check(),
        "rational_windows": rational_gp_windows(),
        "divisor_envelope": divisor_envelope_samples(),
        "union_energies": energies_of_union(),
        "union_energy_bound": union_energy_bound(),
        "affine_slices": affine_slice_checks(),
        "families": family_scan(),
        "ratio_fibers": popular_ratio_probe(),
    }
    out = DATA / "non-ac-checks.json"
    out.write_text(json.dumps(report, indent=2, sort_keys=True) + "\n")
    # concise stdout for the note
    print("wrote", out)
    print("gp_failures", report["gp_exact"]["failures"], "checked", report["gp_exact"]["checked"])
    print("scale_failures", report["scale_separation"]["separated_failures"])
    print("gap1", report["scale_separation"]["gap1_holds"])
    print("ap_failures", report["ap_and_cluster"]["ap_failure_count"], "cluster", report["ap_and_cluster"]["cluster_failure_count"])
    print("grid_failures", report["grids"]["failure_count"], "worst", report["grids"]["worst_ratio"])
    print("cofactors", report["cofactors"]["collision_count"], report["cofactors"]["collisions"])
    print("dyadic", report["dyadic_ranges"])
    print("envelope_failures", report["divisor_envelope"]["envelope_failures"])
    print("tau", report["divisor_envelope"]["tau_max_to"])
    print("union", json.dumps(report["union_energies"]))
    print("affine_failures", report["affine_slices"]["failures"])
    print("--- families ---")
    for row in report["families"]:
        print(
            f"{row['name']}: n={row['n']} S={row['S']} P={row['P']} "
            f"maxexp={row['max_exponent']} scales={row['occupied_scales']}"
        )
    print("--- windows ---")
    for row in report["rational_windows"]:
        if row["m"] >= 8:
            print(row)
    print("--- ratio fibers ---")
    for row in report["ratio_fibers"]:
        print(row)


if __name__ == "__main__":
    main()
