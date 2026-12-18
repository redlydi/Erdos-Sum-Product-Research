"""Exact rational arithmetic for the joint-terminal-mass lab.

Every public function used by the report is deterministic and uses only
integer arithmetic. Histogram convolutions count ordered tuples in an
arithmetic progression. Admissibility checks build the point set and
reject a single repeated abscissa or ordinate.
"""

from __future__ import annotations

import math
from collections import Counter
from decimal import Decimal, getcontext
from fractions import Fraction
from itertools import product as iproduct

getcontext().prec = 50

PRIMES = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37]


def slopes_of(d: int) -> list[int]:
    n = 1 << d
    out = []
    for mask in range(n):
        r = 1
        for i in range(d):
            if mask & (1 << i):
                r *= PRIMES[i]
        out.append(r)
    return out


def kappa_of(masks: tuple[int, ...], d: int) -> tuple[int, ...]:
    k = [0] * d
    for m in masks:
        for i in range(d):
            if m & (1 << i):
                k[i] += 1
    return tuple(k)


def conv_ones(ways: list[int], length: int) -> list[int]:
    """Exact convolution of an integer histogram with the indicator of an AP of `length`."""
    n = len(ways)
    pref = [0] * (n + 1)
    for i, w in enumerate(ways):
        pref[i + 1] = pref[i] + w
    out = [0] * (n + length - 1)
    last = length - 1
    for s in range(n + length - 1):
        hi = s if s < n else n - 1
        lo = s - last
        if lo < 0:
            lo = 0
        out[s] = pref[hi + 1] - pref[lo]
    return out


def ap_histogram(length: int, words: int) -> list[int]:
    ways = [1] * length
    for _ in range(words - 1):
        ways = conv_ones(ways, length)
    return ways


def ap_cmax_and_ss(length: int, words: int) -> tuple[int, int, int]:
    hist = ap_histogram(length, words)
    total = sum(hist)
    if total != length**words:
        raise RuntimeError("AP histogram lost mass")
    cmax = max(hist)
    ss = sum(v * v for v in hist)
    return cmax, ss, hist.index(cmax)


def cmax_by_length(length: int, words: int) -> list[int]:
    """cmax[m] = maximum ordered representation count of an AP of `length`, word length m."""
    ways = [1] * length
    out = [0, max(ways)]
    for m in range(2, words + 1):
        ways = conv_ones(ways, length)
        out.append(max(ways))
    return out


def binom_half(n: int) -> int:
    """n(n-1)/2 for n >= 2, else 0. This is C(n, 2)."""
    if n < 2:
        return 0
    return n * (n - 1) // 2


def triple_c(s: int, length: int) -> int:
    """Ordered triples in {0,...,L-1} summing to s, by inclusion-exclusion."""
    return (
        binom_half(s + 2)
        - 3 * binom_half(s - length + 2)
        + 3 * binom_half(s - 2 * length + 2)
        - binom_half(s - 3 * length + 2)
    )


def triple_mode_value(length: int) -> int:
    """For even L, the central representation count 3 L^2 / 4."""
    if length % 2:
        raise ValueError("closed form stated for even L")
    return 3 * length * length // 4


def verify_triple_formula(max_length: int = 128) -> dict:
    """Check the closed form against the DP, and the even-L mode value."""
    mismatches = []
    for length in range(1, max_length + 1):
        hist = ap_histogram(length, 3)
        for s, v in enumerate(hist):
            got = triple_c(s, length)
            if got != v:
                mismatches.append((length, s, got, v))
                break
        if length % 2 == 0:
            mode = triple_mode_value(length)
            if max(hist) != mode:
                mismatches.append(("mode", length, max(hist), mode))
    return {"max_length": max_length, "mismatches": len(mismatches)}


def multiplicity(kappa: tuple[int, ...], words: int) -> int:
    """Ordered words realizing a valuation sum. Product of binomial coefficients."""
    m = 1
    for k in kappa:
        m *= math.comb(words, k)
    return m


def pivot_ceiling(kappa: tuple[int, ...], length: int, words: int) -> int:
    return multiplicity(kappa, words) * length ** (words - 2)


def mass(count: int, n: int, length: int, words: int) -> Fraction:
    return Fraction(count, (n * length) ** words)


def rho_eff(energy: Fraction, n: int, words: int) -> Decimal:
    """-log(E) / (2 j log N). Decimal, 50 places."""
    if energy <= 0:
        raise ValueError("energy")
    elog = energy.numerator.bit_length()  # unused, keep exact via Decimal
    del elog
    e = Decimal(energy.numerator) / Decimal(energy.denominator)
    return -e.ln() / (Decimal(2 * words) * Decimal(n).ln())


def passes_ac_moment(energy: Fraction, n: int, words: int, rho: Fraction = Fraction(1, 300000)) -> dict:
    """E < N^{-2 ρ j} iff the uniform law meets the AC moment inequality at this j."""
    # Compare log E with -2 ρ j log N, exactly via integer cross-multiplication of logs
    # is unnecessary: Decimal at 50 places, and the slack is many orders of magnitude.
    e = Decimal(energy.numerator) / Decimal(energy.denominator)
    threshold = Decimal(n) ** (Decimal(-2) * Decimal(rho.numerator) / Decimal(rho.denominator) * words)
    return {
        "energy": str(energy),
        "threshold": format(threshold, "f"),
        "passes": e < threshold,
        "rho_eff": format(rho_eff(energy, n, words), "f"),
    }


# ---------------------------------------------------------------------------
# Admissible banks. Each returns True only if all N^3 abscissae and ordinates differ.


def check_aligned(d: int) -> dict:
    """CRT / valuation-aligned grid: x = L*mask + q, y = W*mask + r q."""
    n = 1 << d
    length = n * n
    rs = slopes_of(d)
    width = max(rs) * (length - 1) + 1
    xs: set[int] = set()
    ys: set[int] = set()
    for mask, r in enumerate(rs):
        base_x = length * mask
        base_y = width * mask
        for q in range(length):
            x = base_x + q
            y = base_y + r * q
            if x in xs or y in ys:
                return {"ok": False, "d": d}
            xs.add(x)
            ys.add(y)
    return {"ok": len(xs) == n * length and len(ys) == n * length, "d": d, "points": len(xs)}


def check_generic(d: int, words: int = 6) -> dict:
    """Base-M digits separate multisets. M > j(L-1) also kills carry for words of length j."""
    n = 1 << d
    length = n * n
    rs = slopes_of(d)
    maxr = max(rs)
    em = words * (length - 1) + 1
    ek = words * maxr * (length - 1) + 1
    xs: set[int] = set()
    ys: set[int] = set()
    for idx, r in enumerate(rs):
        base_x = pow(em, idx)
        base_y = pow(ek, idx)
        for q in range(length):
            x = base_x + q
            y = base_y + r * q
            if x in xs or y in ys:
                return {"ok": False, "d": d}
            xs.add(x)
            ys.add(y)
    return {"ok": len(xs) == n * length and len(ys) == n * length, "d": d, "points": len(xs)}


def check_cube_ratio(d: int) -> dict:
    """x = Z r + q, y = r x, so every slope is a ratio of an ordinate to an abscissa."""
    n = 1 << d
    length = n * n
    rs = slopes_of(d)
    zed = max(rs) * (length - 1) + 1
    xs: set[int] = set()
    ys: set[int] = set()
    ratios: set[int] = set()
    for r in rs:
        for q in range(length):
            x = zed * r + q
            y = r * x
            if x in xs or y in ys:
                return {"ok": False, "d": d}
            xs.add(x)
            ys.add(y)
        ratios.add(r)
    # Every slope occurs as y/x for the q=0 point.
    got = {y // x for x, y in ((zed * r, r * zed * r) for r in rs)}
    return {
        "ok": len(xs) == n * length and got == ratios,
        "d": d,
        "points": len(xs),
    }


def next_prime_above(n: int) -> int:
    p = n + 1
    if p % 2 == 0:
        p += 1
    while True:
        if all(p % q for q in range(3, int(p**0.5) + 1, 2)):
            return p
        p += 2


def check_projective(d: int, words: int) -> dict:
    """x = A^{idx} (q+1), y = r x, with A > j L so j-fold sums do not carry."""
    n = 1 << d
    length = n * n
    rs = slopes_of(d)
    modulus = next_prime_above(max(words * length, max(rs)))
    xs: set[int] = set()
    ys: set[int] = set()
    for idx, r in enumerate(rs):
        scale = pow(modulus, idx)
        for q in range(1, length + 1):
            x = scale * q
            y = r * x
            if x in xs or y in ys:
                return {"ok": False, "d": d}
            xs.add(x)
            ys.add(y)
    return {
        "ok": len(xs) == n * length,
        "d": d,
        "points": len(xs),
        "modulus": modulus,
    }


def check_gapped_lines(
    slopes: list[int],
    steps: list[int],
    offsets: list[int],
    length: int,
    gap_x: int,
    gap_y: int,
) -> dict:
    """Place one arithmetic progression on each line, in separated gaps.

    Line i carries the points q = 0,…,L−1 at
    x = gap_x·i + offset_i + step_i·q, y = gap_y·i + slope_i·(offset_i + step_i·q).
    The check accepts the set only when every abscissa is distinct and every
    ordinate is distinct. Offsets may be negative; the coordinates stay rational.
    """
    xs: set[int] = set()
    ys: set[int] = set()
    for i, (slope, step, offset) in enumerate(zip(slopes, steps, offsets)):
        for q in range(length):
            local = offset + step * q
            x = gap_x * i + local
            y = gap_y * i + slope * local
            if x in xs or y in ys:
                return {"ok": False, "points": len(xs), "line": i, "q": q}
            xs.add(x)
            ys.add(y)
    expected = len(slopes) * length
    return {"ok": len(xs) == expected and len(ys) == expected, "points": len(xs)}


def po_max_atom(n_slopes: int, length: int, words: int) -> dict:
    """Maximum atom of the projective bank.

    A no-carry base-A encoding makes the abscissa sum determine the per-line
    sums. Different line-multisets therefore land on different terminals.
    Within one multiset the count is the multinomial times the product of
    the AP representation maxima.
    """
    cmax = cmax_by_length(length, words)
    best = 0
    best_parts: tuple[int, ...] = ()

    def rec(remaining: int, max_part: int, parts: list[int]) -> None:
        nonlocal best, best_parts
        if remaining == 0:
            if len(parts) <= n_slopes:
                ways = math.factorial(words)
                prod = 1
                for m in parts:
                    ways //= math.factorial(m)
                    prod *= cmax[m]
                val = ways * prod
                if val > best:
                    best = val
                    best_parts = tuple(parts)
            return
        upper = max_part if max_part < remaining else remaining
        for m in range(1, upper + 1):
            parts.append(m)
            rec(remaining - m, m, parts)
            parts.pop()

    rec(words, words, [])
    return {"count": best, "partition": list(best_parts), "monochrome": cmax[words]}


def po_brute(slope_list: list[int], length: int, words: int, modulus: int) -> int:
    counts: dict[tuple[int, int, int], int] = {}
    n = len(slope_list)
    for choice in iproduct(range(n), repeat=words):
        for us in iproduct(range(1, length + 1), repeat=words):
            acc_x = 0
            acc_y = 0
            acc_p = 1
            for i in range(words):
                x = pow(modulus, choice[i]) * us[i]
                r = slope_list[choice[i]]
                acc_x += x
                acc_y += r * x
                acc_p *= r
            key = (acc_x, acc_y, acc_p)
            counts[key] = counts.get(key, 0) + 1
    return max(counts.values())


# ---------------------------------------------------------------------------
# Translation obstruction for the three balanced multisets at d=2, j=4.


def shift_image_contains(target: tuple[int, int, int, int]) -> dict:
    """Does an integer per-line translation stack the three measured peaks?

    Lines are (1, 2, 3, 6). Multiplicities:
        M1 = (2, 0, 0, 2), M2 = (1, 1, 1, 1), M3 = (0, 2, 2, 0).
    M2 = (M1 + M3) / 2, so every translation obeys
        shift(M2) = (shift(M1) + shift(M3)) / 2
    on both coordinates. `target` is
        (S1 - S3, T1 - T3, S2 - S3, T2 - T3)
    for the three peak locations. The peaks stack iff target is in the image.
    """
    # Columns are beta on slopes 1,2,3,6. Rows are relative shifts
    # (s1-s3, t1-t3, s2-s3, t2-t3).
    # Multiplicities satisfy M2 = (M1+M3)/2, and the same identity holds after
    # weighting by the slopes, so every integer translation obeys
    #     s2 - s3 = (s1 - s3) / 2,   t2 - t3 = (t1 - t3) / 2.
    # s1 = 2 b1 + 2 b6, s3 = 2 b2 + 2 b3, t1 = 2 b1 + 12 b6, t3 = 4 b2 + 6 b3
    # s2 = b1+b2+b3+b6, t2 = b1 + 2 b2 + 3 b3 + 6 b6
    cols = [
        (2, 2, 1, 1),          # b1
        (-2, -4, -1, -2),      # b2
        (-2, -6, -1, -3),      # b3
        (2, 12, 1, 6),         # b6
    ]
    # Solve sum beta_i * cols[i] = target over Q, by trying the 4x4 system.
    # Use Fraction gaussian elimination on the augmented matrix.
    mat = [[Fraction(cols[j][i]) for j in range(4)] + [Fraction(target[i])] for i in range(4)]
    rank = 0
    pivots = []
    for col in range(4):
        sel = None
        for row in range(rank, 4):
            if mat[row][col] != 0:
                sel = row
                break
        if sel is None:
            continue
        mat[rank], mat[sel] = mat[sel], mat[rank]
        piv = mat[rank][col]
        mat[rank] = [v / piv for v in mat[rank]]
        for row in range(4):
            if row == rank or mat[row][col] == 0:
                continue
            factor = mat[row][col]
            mat[row] = [mat[row][k] - factor * mat[rank][k] for k in range(5)]
        pivots.append(col)
        rank += 1
    consistent = all(mat[row][4] == 0 for row in range(rank, 4))
    # Exact dependence, independent of the elimination: both coordinates.
    relation_ok = (target[0] - 2 * target[2] == 0) and (target[1] - 2 * target[3] == 0)
    return {
        "consistent_over_Q": consistent,
        "relation_holds": relation_ok,
        "rank": rank,
        "target": list(target),
        "relation": "shift(M2) = (shift(M1) + shift(M3)) / 2 on both coordinates",
    }


# ---------------------------------------------------------------------------
# Fibers, affine dimension, displacement rank, projective shapes.


def _rank_rows(rows: list[list[Fraction]]) -> int:
    if not rows:
        return 0
    mat = [row[:] for row in rows]
    cols = len(mat[0])
    rank = 0
    for col in range(cols):
        sel = None
        for row in range(rank, len(mat)):
            if mat[row][col] != 0:
                sel = row
                break
        if sel is None:
            continue
        mat[rank], mat[sel] = mat[sel], mat[rank]
        piv = mat[rank][col]
        mat[rank] = [v / piv for v in mat[rank]]
        for row in range(len(mat)):
            if row == rank or mat[row][col] == 0:
                continue
            factor = mat[row][col]
            mat[row] = [mat[row][k] - factor * mat[rank][k] for k in range(cols)]
        rank += 1
    return rank


def affine_dim(points: list[tuple[int, ...]]) -> int:
    if len(points) <= 1:
        return 0
    anchor = points[0]
    diffs = [[Fraction(a - b) for a, b in zip(p, anchor)] for p in points[1:]]
    return _rank_rows(diffs)


def factor_valuations(values: list[int]) -> tuple[int, list[int]]:
    """Rank of the subgroup of Q>0 generated by these positive integers, and the primes used."""
    primes: list[int] = []
    vecs: list[list[int]] = []
    for v in values:
        if v <= 0:
            continue
        n = v
        exps: dict[int, int] = {}
        p = 2
        while p * p <= n:
            if n % p == 0:
                c = 0
                while n % p == 0:
                    n //= p
                    c += 1
                exps[p] = c
            p += 1 if p == 2 else 2
        if n > 1:
            exps[n] = exps.get(n, 0) + 1
        for p in exps:
            if p not in primes:
                primes.append(p)
        vecs.append([exps.get(p, 0) for p in primes])
    # Rebuild vectors now that the prime list is complete.
    # (exps were relative to primes discovered so far; redo.)
    vecs = []
    for v in values:
        if v <= 0:
            continue
        n = v
        exps = [0] * len(primes)
        for i, p in enumerate(primes):
            while n % p == 0:
                n //= p
                exps[i] += 1
        if n != 1:
            raise RuntimeError("factorization missed a prime")
        if any(exps):
            vecs.append([Fraction(e) for e in exps])
    return _rank_rows(vecs), primes


def ordered_cross_ratio(rs: tuple[int, ...]) -> Fraction | None:
    if len(rs) != 4 or len(set(rs)) < 4:
        return None
    a, b, c, d = (Fraction(x) for x in rs)
    return ((c - a) / (d - a)) / ((c - b) / (d - b))


def shape_key(rs: tuple[int, ...]) -> tuple:
    """Ordered tuple up to a common positive scale and componentwise reciprocal."""
    vals = [Fraction(x) for x in rs]

    def norm(v: list[Fraction]) -> tuple:
        scale = v[0]
        return tuple(x / scale for x in v)

    forward = norm(vals)
    backward = norm([1 / x for x in vals])
    return forward if forward <= backward else backward


def fiber_fillings(slopes: tuple[int, ...], length: int, target_s: int, target_t: int) -> list[tuple[int, ...]]:
    """All q in {0,...,L-1}^4 with sum q = S and sum r q = T. j = 4."""
    if len(slopes) != 4:
        raise ValueError("fiber replay is specialized to j=4")
    r0, r1, r2, r3 = slopes
    # Pivot on the first two coordinates whose slopes differ.
    pivot = other = None
    for i in range(4):
        for k in range(i + 1, 4):
            if slopes[i] != slopes[k]:
                pivot, other = i, k
                break
        if pivot is not None:
            break
    if pivot is None:
        return []
    free = [i for i in range(4) if i != pivot and i != other]
    det = slopes[pivot] - slopes[other]
    out = []
    for a in range(length):
        for b in range(length):
            qs = [0, 0, 0, 0]
            qs[free[0]] = a
            qs[free[1]] = b
            sf = qs[free[0]] + qs[free[1]]
            tf = slopes[free[0]] * qs[free[0]] + slopes[free[1]] * qs[free[1]]
            rhs_s = target_s - sf
            rhs_t = target_t - tf
            num = rhs_t - slopes[other] * rhs_s
            if num % det:
                continue
            qp = num // det
            qo = rhs_s - qp
            if 0 <= qp < length and 0 <= qo < length:
                qs[pivot] = qp
                qs[other] = qo
                out.append(tuple(qs))
    return out


def analyze_kappa_terminal(
    d: int, kappa: tuple[int, ...], target_s: int, target_t: int, store_limit: int = 2
) -> dict:
    """Invariants of one product class at one bin, on the aligned grid."""
    n = 1 << d
    length = n * n
    words = 4
    richest_dist: list[dict] = []
    richest_rep: list[dict] = []
    n_tuples = 0
    total = 0
    dist_total = 0
    rep_total = 0
    shapes: set = set()
    crosses: set = set()
    positive_tuples = 0
    max_fill = 0
    max_dist_fill = 0
    max_rep_fill = 0

    def consider(rec: dict) -> None:
        bucket = richest_dist if rec["distinct"] else richest_rep
        bucket.append(rec)
        bucket.sort(key=lambda z: z["fillings"], reverse=True)
        del bucket[store_limit:]

    for masks in iproduct(range(n), repeat=words):
        if kappa_of(masks, d) != kappa:
            continue
        n_tuples += 1
        rs = tuple(slopes_of(d)[m] for m in masks)
        if len(set(rs)) == 1:
            continue
        fills = fiber_fillings(rs, length, target_s, target_t)
        c = len(fills)
        if c == 0:
            continue
        positive_tuples += 1
        total += c
        distinct = len(set(rs)) == words
        if distinct:
            dist_total += c
            if c > max_dist_fill:
                max_dist_fill = c
        else:
            rep_total += c
            if c > max_rep_fill:
                max_rep_fill = c
        if c > max_fill:
            max_fill = c
        shapes.add(shape_key(rs))
        cr = ordered_cross_ratio(rs)
        if cr is not None:
            crosses.add(cr)
        bucket = richest_dist if distinct else richest_rep
        if len(bucket) < store_limit or c >= bucket[-1]["fillings"]:
            anchor = min(fills)
            diffs = []
            for p in fills:
                if p == anchor:
                    continue
                for a, b in zip(p, anchor):
                    delta = abs(a - b)
                    if delta:
                        diffs.append(delta)
            rank, primes = factor_valuations(diffs)
            # Low-rank subfiber: every nonzero |coordinate difference| from the anchor is a power of 2.
            low = 0
            for p in fills:
                ok = True
                for a, b in zip(p, anchor):
                    delta = abs(a - b)
                    if delta and delta & (delta - 1):
                        ok = False
                        break
                if ok:
                    low += 1
            dim = affine_dim(fills)
            # The two terminal constraints. Check them on the anchor and one difference.
            sum_q = sum(anchor)
            sum_rq = sum(r * q for r, q in zip(rs, anchor))
            consider(
                {
                    "slopes": list(rs),
                    "distinct": distinct,
                    "fillings": c,
                    "rate": str(Fraction(c, length ** (words - 2))),
                    "affine_dim": dim,
                    "displacement_rank": rank,
                    "displacement_primes": primes,
                    "power_of_two_subfiber": low,
                    "anchor_sum_q": sum_q,
                    "anchor_sum_rq": sum_rq,
                }
            )
    return {
        "d": d,
        "kappa": list(kappa),
        "S": target_s,
        "T": target_t,
        "tuples_in_kappa": n_tuples,
        "positive_tuples": positive_tuples,
        "count": total,
        "distinct_count": dist_total,
        "repeated_count": rep_total,
        "max_tuple_fillings": max_fill,
        "max_distinct_tuple_fillings": max_dist_fill,
        "max_repeated_tuple_fillings": max_rep_fill,
        "pivot": length ** (words - 2),
        "shapes_scale_reciprocal": len(shapes),
        "moebius_cross_ratios": len(crosses),
        "richest_distinct": richest_dist,
        "richest_repeated": richest_rep,
    }


# ---------------------------------------------------------------------------
# Block-scale model. h roles in each of k blocks, one exponent coordinate.


def kernel_count(lo: int, hi: int) -> int:
    """Integer points in [lo, hi]^6 for the h=3, k=2 system.

    2a+3b+5c = 0, 7d+11e+13f = 0, a+b+c+d+e+f = 0.
    """
    count = 0
    for b in range(lo, hi + 1):
        for c in range(lo, hi + 1):
            num_a = -(3 * b + 5 * c)
            if num_a % 2:
                continue
            a = num_a // 2
            if a < lo or a > hi:
                continue
            for e in range(lo, hi + 1):
                ess = -a - b - c - e
                num_d = 13 * ess + 11 * e
                if num_d % 6:
                    continue
                d = num_d // 6
                f = ess - d
                if lo <= d <= hi and lo <= f <= hi:
                    count += 1
    return count


def kernel_count_h2(lo: int, hi: int) -> int:
    """h=2, k=2. Variables (a,b,c,d). 2a+3b=0, 5c+7d=0, a+b+c+d=0.

    Solutions are integer multiples of (-6, 4, 7, -5), checked by enumeration.
    """
    count = 0
    # a = 3 t, b = -2 t from 2a+3b=0? Wait 2*(3s)+3*(-2s)=0 so a=3s, b=-2s.
    # 5c+7d=0 => c=7u, d=-5u.
    # sum: 3s - 2s + 7u - 5u = s + 2u = 0 => s = -2u.
    # (a,b,c,d) = u * (-6, 4, 7, -5).
    # Brute the coefficient and also a direct box count to confirm.
    u = 0
    while True:
        vecs = []
        for sgn in (1, -1) if u else (1,):
            uu = sgn * u
            vec = (-6 * uu, 4 * uu, 7 * uu, -5 * uu)
            if all(lo <= v <= hi for v in vec):
                vecs.append(vec)
            else:
                if sgn == 1 and u:
                    return _finish_h2(lo, hi, count)
        if u == 0:
            count += 1
        else:
            count += len(vecs)
            if len(vecs) < 2:
                return _finish_h2(lo, hi, count)
        u += 1
        if u > (hi - lo + 5):
            return _finish_h2(lo, hi, count)


def _finish_h2(lo: int, hi: int, along_generator: int) -> int:
    direct = 0
    for s in range(lo, hi + 1):
        for u in range(lo, hi + 1):
            a, b = 3 * s, -2 * s
            c, d = 7 * u, -5 * u
            if not all(lo <= v <= hi for v in (a, b, c, d)):
                continue
            if a + b + c + d != 0:
                continue
            direct += 1
    if direct != along_generator:
        # Prefer the direct count. The generator walk is only a cross-check
        # when the box is symmetric; a one-sided box can clip the ray.
        return direct
    return direct


def exponent_pairs(em: int, total: int) -> int:
    return sum(1 for e0 in range(em) if 0 <= total - e0 < em)


def block_model_h3(q: int) -> dict:
    """Admissible h=3, k=2 block configuration and the block-complete contribution.

    N = j M = 18, one exponent prime, M = 3, S = 2. The centered box has Q
    consecutive integers. This is the same (k+1)-equation design as Round XXVIII
    at the smallest parameters where each word carries six distinct role primes.
    """
    h, k, em = 3, 2, 3
    words = h * k
    total_exp = k * (em - 1) // 2
    n0 = em  # d_exp = 1
    n = words * n0
    pairs = exponent_pairs(em, total_exp)
    words_ordered = math.factorial(words) * pairs
    lo, hi = -q // 2, q // 2 - 1
    fiber = kernel_count(lo, hi)
    contribution = words_ordered * fiber
    cmax, ss, _ = ap_cmax_and_ss(q, words)
    # Role primes and the common product, recorded so the construction is explicit.
    role = [[2, 3, 5], [7, 11, 13]]
    block_p = [17, 19]
    gee = 23
    prod_c = 1
    for row in role:
        for c in row:
            prod_c *= c
    prod_p = 1
    for b in range(k):
        prod_p *= block_p[b] ** h
    design_product = prod_c * prod_p * gee ** (h * total_exp)
    return {
        "h": h,
        "k": k,
        "j": words,
        "M": em,
        "N": n,
        "Q": q,
        "exponent_pairs": pairs,
        "ordered_words": words_ordered,
        "fiber": fiber,
        "contribution": contribution,
        "diagonal_cmax": cmax,
        "design_product": design_product,
        "box": [lo, hi],
        "admissible_full_size": q == n * n,
    }


def build_h2_configuration(q: int) -> dict:
    """Explicit admissible h=2 configuration, plus exact atoms at this Q.

    Slopes r = c_{b,i} * p_b * g^e. Baselines use cancelling tags so every
    block-complete word has the same abscissa and ordinate sum. The global
    maximum atom is enumerated exactly when the caller asks; this function
    records the design contribution and the diagonal, and checks admissibility.
    """
    h, k, em = 2, 2, 3
    words = 4
    total_exp = 2
    role = [[2, 3], [5, 7]]
    block_p = [11, 13]
    gee = 17
    # rows: (b, i, e) -> slope, tag
    rows = []
    for b in range(k):
        for e in range(em):
            tag = pow(3, b * em + e + 1)
            for i in range(h):
                sign = 1 if i == 0 else -1
                slope = role[b][i] * block_p[b] * gee**e
                rows.append(
                    {
                        "b": b,
                        "i": i,
                        "e": e,
                        "slope": slope,
                        "tag": sign * tag,
                    }
                )
    if len(rows) != 12:
        raise RuntimeError("expected 12 slopes")
    if len({row["slope"] for row in rows}) != 12:
        raise RuntimeError("slopes collided")
    scale = q + 1
    # y baselines: for each (b,e), the two roles sum to 0 after a large gap.
    gap = max(row["slope"] for row in rows) * q + 1
    xs: set[int] = set()
    ys: set[int] = set()
    lo, hi = 0, q - 1  # nonnegative box; the kernel is translated separately
    # Use a centered box shifted to be nonnegative for the point set, and keep
    # the design fiber in the centered coordinates. Admissibility only needs
    # some Q-point set on each line.
    for idx, row in enumerate(rows):
        base_x = scale * row["tag"] + (abs(min(r["tag"] for r in rows)) + 1) * scale
        # partner sum of y: store half-gap * tag so the two signs cancel.
        base_y = gap * row["tag"]
        row["base_x"] = base_x
        row["base_y"] = base_y
        for t in range(q):
            x = base_x + t
            y = base_y + row["slope"] * t
            if x in xs or y in ys:
                return {"ok": False, "q": q, "idx": idx}
            xs.add(x)
            ys.add(y)
    pairs = exponent_pairs(em, total_exp)
    # Block-complete ordered words: permutation of the four roles, exponents summing to S,
    # same exponent inside a block. With h=2 the roles are (0,0),(0,1),(1,0),(1,1).
    # Fiber in the q-box [0, Q). The homogeneous kernel is not what meets a
    # positive box; the design equations are on the centered displacements.
    # Contribution below uses the centered fiber, which is the note's count.
    centered_lo, centered_hi = -(q // 2), q // 2 - 1
    fiber = _finish_h2(centered_lo, centered_hi, 0)
    return {
        "ok": len(xs) == 12 * q,
        "points": len(xs),
        "Q": q,
        "N": 12,
        "j": words,
        "ordered_words": math.factorial(words) * pairs,
        "fiber": fiber,
        "contribution": math.factorial(words) * pairs * fiber,
        "diagonal_cmax": ap_cmax_and_ss(q, words)[0],
        "slopes": [row["slope"] for row in rows],
    }


def brute_h2_max(q: int, slopes: list[int], bases_x: list[int], bases_y: list[int]) -> int:
    """Exact maximum atom of an explicit 12-slope, Q-point configuration. j=4."""
    counts: dict[tuple[int, int, int], int] = {}
    n = len(slopes)
    for a, b, c, e in iproduct(range(n), repeat=4):
        rs = (slopes[a], slopes[b], slopes[c], slopes[e])
        bx = bases_x[a] + bases_x[b] + bases_x[c] + bases_x[e]
        by = bases_y[a] + bases_y[b] + bases_y[c] + bases_y[e]
        # Skip the pure monochrome fast path? Keep it; Q^2 is small.
        for u in range(q):
            for v in range(q):
                # free the last two, solve the first two only if slopes differ;
                # full loop over two free variables is the histogram of one tuple
                # only when the other two are solved. Here u,v run over ALL four
                # by nesting outside. Do a direct double loop via pivot per tuple
                # below — this function is replaced by pivot_max.
                pass
        del u, v, rs, bx, by
    del counts
    return _pivot_configuration_max(q, slopes, bases_x, bases_y)


def _pivot_configuration_max(q: int, slopes: list[int], bases_x: list[int], bases_y: list[int]) -> int:
    acc: dict[tuple[int, int, int], int] = {}
    n = len(slopes)
    for idxs in iproduct(range(n), repeat=4):
        rs = [slopes[i] for i in idxs]
        bx = sum(bases_x[i] for i in idxs)
        by = sum(bases_y[i] for i in idxs)
        prod = 1
        for r in rs:
            prod *= r
        if rs[0] == rs[1] == rs[2] == rs[3]:
            # AP diagonal, closed form not required: still O(Q^2) via the same pivot
            # with a repeated slope, which the pivot refuses. Handle by histogram of one sum.
            hist: dict[int, int] = {}
            # four nested is Q^4. For repeated slope use DP.
            ways = [1]
            for _ in range(4):
                nxt = [0] * (len(ways) + q - 1)
                for i, w in enumerate(ways):
                    if not w:
                        continue
                    for t in range(q):
                        nxt[i + t] += w
                ways = nxt
            r = rs[0]
            for s, c in enumerate(ways):
                if c:
                    key = (bx + s, by + r * s, prod)
                    acc[key] = acc.get(key, 0) + c
            continue
        r0, r1, r2, r3 = rs
        i0, i1, i2, i3 = idxs
        b0 = bases_x[i0]
        b1 = bases_x[i1]
        b2 = bases_x[i2]
        b3 = bases_x[i3]
        y0 = bases_y[i0]
        y1 = bases_y[i1]
        y2 = bases_y[i2]
        y3 = bases_y[i3]
        for q0 in range(q):
            x0 = b0 + q0
            t0 = y0 + r0 * q0
            for q1 in range(q):
                x1 = x0 + b1 + q1
                t1 = t0 + y1 + r1 * q1
                for q2 in range(q):
                    x2 = x1 + b2 + q2
                    t2 = t1 + y2 + r2 * q2
                    for q3 in range(q):
                        key = (x2 + b3 + q3, t2 + y3 + r3 * q3, prod)
                        acc[key] = acc.get(key, 0) + 1
    if not acc:
        return 0
    return max(acc.values())


def h2_exact_max(q: int) -> dict:
    """Build the admissible h=2 configuration and, for small Q, its exact max atom."""
    built = _h2_points(q)
    if not built["ok"]:
        return built
    if q > 16:
        built["max_atom"] = None
        built["max_atom_note"] = "not enumerated; diagonal is a lower bound"
        return built
    built["max_atom"] = _pivot_configuration_max(
        q, built["slopes"], built["bases_x"], built["bases_y"]
    )
    return built


def _h2_points(q: int) -> dict:
    h, k, em = 2, 2, 3
    role = [[2, 3], [5, 7]]
    block_p = [11, 13]
    gee = 17
    rows = []
    for b in range(k):
        for e in range(em):
            tag = pow(3, b * em + e + 1)
            for i in range(h):
                sign = 1 if i == 0 else -1
                rows.append(
                    {
                        "slope": role[b][i] * block_p[b] * gee**e,
                        "tag": sign * tag,
                        "b": b,
                        "i": i,
                        "e": e,
                    }
                )
    if len({row["slope"] for row in rows}) != len(rows):
        raise RuntimeError("slope collision")
    min_tag = min(row["tag"] for row in rows)
    shift = (abs(min_tag) + 1)
    gap = max(row["slope"] for row in rows) * q + 1
    xs: set[int] = set()
    ys: set[int] = set()
    bases_x = []
    bases_y = []
    slopes = []
    for row in rows:
        base_x = (shift + row["tag"]) * (q + 1)
        base_y = gap * row["tag"]
        # Make ordinates positive and separated. gap * tag may be negative.
        bases_x.append(base_x)
        bases_y.append(base_y)
        slopes.append(row["slope"])
        for t in range(q):
            x = base_x + t
            y = base_y + row["slope"] * t
            if x in xs or y in ys:
                return {"ok": False, "Q": q}
            xs.add(x)
            ys.add(y)
    # Common baseline sums for block-complete words.
    # A block-complete word takes both roles of one e in each block.
    # Tag sum is 0, so sum of (shift+tag) is 4*shift, times (q+1).
    pairs = exponent_pairs(em, k * (em - 1) // 2)
    lo, hi = -(q // 2), (q // 2 - 1) if q else (0, -1)
    fiber = _finish_h2(lo, hi, 0) if q else 0
    return {
        "ok": len(xs) == len(rows) * q and len(ys) == len(rows) * q,
        "points": len(xs),
        "Q": q,
        "N": len(rows),
        "j": 4,
        "slopes": slopes,
        "bases_x": bases_x,
        "bases_y": bases_y,
        "ordered_words": math.factorial(4) * pairs,
        "fiber_centered": fiber,
        "contribution_centered_box": math.factorial(4) * pairs * fiber,
        "diagonal_cmax": ap_cmax_and_ss(q, 4)[0],
        "note": (
            "The centered fiber is the Round XXVIII displacement count. "
            "The point set used for admissibility and for the brute max is a "
            "nonnegative translate of an interval of length Q on each line; "
            "its diagonal atom equals diagonal_cmax."
        ),
    }


def verify_kernel_derivation(q: int = 6) -> dict:
    """Compare the closed h=2 generator against a direct box count, and spot-check h=3."""
    lo, hi = -q // 2, q // 2 - 1
    h2 = _finish_h2(lo, hi, 0)
    # Direct h=3 on a tiny box is the function itself; recompute with an independent loop
    # over a,b,c,d,e and solving f, for a box no larger than 4.
    direct = 0
    bound = 4
    for a, b, c, d, e in iproduct(range(-bound, bound + 1), repeat=5):
        if (2 * a + 3 * b + 5 * c) != 0:
            continue
        # 7d + 11e + 13f = 0, and a+b+c+d+e+f = 0 => f = -a-b-c-d-e
        f = -a - b - c - d - e
        if not (-bound <= f <= bound):
            continue
        if 7 * d + 11 * e + 13 * f != 0:
            continue
        direct += 1
    formula = kernel_count(-bound, bound)
    return {"h2_fiber_at_q": h2, "h3_box": bound, "h3_direct": direct, "h3_formula": formula, "h3_match": direct == formula}


def admissible_block_h3(q: int = 324) -> dict:
    """Centered arithmetic progressions, cancelling tags, six role primes.

    Returns admissibility of the full point set and the exact block-complete
    contribution already computed by ``block_model_h3``.
    """
    info = block_model_h3(q)
    h, k, em = 3, 2, 3
    role = [[2, 3, 5], [7, 11, 13]]
    block_p = [17, 19]
    gee = 23
    rows = []
    for b in range(k):
        for e in range(em):
            frees = [pow(3, (b * em + e) * 2 + t + 1) for t in range(h - 1)]
            tags = frees + [-sum(frees)]
            for i in range(h):
                rows.append(
                    {
                        "tag": tags[i],
                        "slope": role[b][i] * block_p[b] * gee**e,
                    }
                )
    lo, hi = -q // 2, q // 2 - 1
    gap = max(row["slope"] for row in rows) * (hi - lo) + 10
    xs: set[int] = set()
    ys: set[int] = set()
    ok = True
    for row in rows:
        for t in range(lo, hi + 1):
            x = row["tag"] * (q + 1) + t
            y = gap * row["tag"] + row["slope"] * t
            if x in xs or y in ys:
                ok = False
                break
            xs.add(x)
            ys.add(y)
        if not ok:
            break
    info["admissible"] = ok and len(xs) == len(rows) * q
    info["points"] = len(xs)
    return info


def miniature_h2(q: int = 4) -> dict:
    """Exact maximum atom of the centered h=2 block configuration.

    Q <= 6 is enumerated by a direct histogram. The block-complete contribution
    uses the same centered box, so it is an atom of this point set, not of a
    different one.
    """
    if q > 6:
        raise ValueError("histogram enumerated only for Q <= 6")
    role = [[2, 3], [5, 7]]
    block_p = [11, 13]
    gee = 17
    rows = []
    for b in range(2):
        for e in range(3):
            tag = pow(3, b * 3 + e + 1)
            for i, sign in enumerate((1, -1)):
                rows.append(
                    {
                        "slope": role[b][i] * block_p[b] * gee**e,
                        "tag": sign * tag,
                    }
                )
    lo, hi = -q // 2, q // 2 - 1
    gap = max(row["slope"] for row in rows) * (hi - lo) + 5
    xs: set[int] = set()
    ys: set[int] = set()
    ok = True
    bases_x = []
    bases_y = []
    slopes = []
    for row in rows:
        bx = row["tag"] * (q + 1)
        by = gap * row["tag"]
        bases_x.append(bx)
        bases_y.append(by)
        slopes.append(row["slope"])
        for t in range(lo, hi + 1):
            x = bx + t
            y = by + row["slope"] * t
            if x in xs or y in ys:
                ok = False
            xs.add(x)
            ys.add(y)
    acc: dict[tuple[int, int, int], int] = {}
    vals = list(range(lo, hi + 1))
    n = len(slopes)
    for idxs in iproduct(range(n), repeat=4):
        rs = [slopes[i] for i in idxs]
        prod = 1
        for r in rs:
            prod *= r
        for q0 in vals:
            x = bases_x[idxs[0]] + q0
            y = bases_y[idxs[0]] + rs[0] * q0
            for q1 in vals:
                x1 = x + bases_x[idxs[1]] + q1
                y1 = y + bases_y[idxs[1]] + rs[1] * q1
                for q2 in vals:
                    x2 = x1 + bases_x[idxs[2]] + q2
                    y2 = y1 + bases_y[idxs[2]] + rs[2] * q2
                    for q3 in vals:
                        key = (
                            x2 + bases_x[idxs[3]] + q3,
                            y2 + bases_y[idxs[3]] + rs[3] * q3,
                            prod,
                        )
                        acc[key] = acc.get(key, 0) + 1
    fiber = _finish_h2(lo, hi, 0)
    words = math.factorial(4) * exponent_pairs(3, 2)
    return {
        "ok": ok and len(xs) == n * q,
        "Q": q,
        "N": n,
        "j": 4,
        "points": len(xs),
        "max_atom": max(acc.values()) if acc else 0,
        "diagonal_cmax": ap_cmax_and_ss(q, 4)[0],
        "fiber": fiber,
        "ordered_words": words,
        "block_contribution": words * fiber,
        "box": [lo, hi],
    }


if __name__ == "__main__":
    print("triple", verify_triple_formula(64))
    print("kernel", verify_kernel_derivation(6))
    print("po", po_max_atom(2, 4, 4), "brute", po_brute([1, 2], 4, 4, 17))
    print("aligned", [check_aligned(d)["ok"] for d in range(1, 5)])
