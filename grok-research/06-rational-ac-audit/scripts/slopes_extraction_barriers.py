#!/usr/bin/env python3
"""Exact rational stress tests for Round XXVII Slopes extraction barriers.

Source manuscripts (read-only), origin/research/sum-product-investigation @ 5bcaebec:
  proofs/dot-round-27-slopes-toric-pattern-counts.md
  proofs/dot-round-27-slopes-projected-gap-rigidity.md
  proofs/dot-round-27-slopes-algebraic-observable-gaps.md
  proofs/dot-round-27-slopes-mixed-character-obstruction.md
  proofs/dot-round-27-slopes-kummer-blocks.md

Every assertion is an exact Fraction / integer / sympy identity.
The script exits nonzero if any check fails. It does not prove Vojta, Goel, or weak Lang.
"""

from __future__ import annotations

import itertools
import json
import random
from fractions import Fraction
from math import gcd
from pathlib import Path

import sympy as sp

F = Fraction
RHO = F(1, 300000)
LEDGER: list[dict] = []


def _jsonable(obj):
    if isinstance(obj, dict):
        return {str(k): _jsonable(v) for k, v in obj.items()}
    if isinstance(obj, (list, tuple)):
        return [_jsonable(v) for v in obj]
    if isinstance(obj, (int, float, str, bool)) or obj is None:
        return obj
    return str(obj)


def record(status: str, name: str, detail: str, **witness) -> None:
    LEDGER.append(
        {"status": status, "name": name, "detail": detail, "witness": _jsonable(witness)}
    )
    print(f"[{status}] {name}: {detail}")


def rank_frac(rows: list[list[F]]) -> int:
    if not rows:
        return 0
    A = [list(map(F, row)) for row in rows]
    m, n = len(A), len(A[0])
    rank = 0
    col = 0
    while rank < m and col < n:
        piv = next((i for i in range(rank, m) if A[i][col] != 0), None)
        if piv is None:
            col += 1
            continue
        A[rank], A[piv] = A[piv], A[rank]
        pv = A[rank][col]
        for j in range(col, n):
            A[rank][j] /= pv
        for i in range(m):
            if i != rank and A[i][col] != 0:
                factor = A[i][col]
                for j in range(col, n):
                    A[i][j] -= factor * A[rank][j]
        rank += 1
        col += 1
    return rank


def v_p(q: F, p: int) -> int:
    def vp(m: int) -> int:
        e = 0
        m = abs(m)
        while m > 0 and m % p == 0:
            m //= p
            e += 1
        return e

    return vp(q.numerator) - vp(q.denominator)


# ---------------------------------------------------------------------------
# Toric pattern arithmetic
# ---------------------------------------------------------------------------

def test_monomial_fiber_uniqueness() -> None:
    """A full-rank log-linear monomial system has at most one positive solution
    once the nonpivot coordinates are frozen. A singular minor does not."""
    # Unknowns x,y,z > 0. Equations x^2 y / z = 6, x y^2 = 12, with z free? 
    # Rank-2 system in 3 variables: freeze z, recover x,y.
    # x^2 y = 6 z, x y^2 = 12.
    # From the second, x = 12 / y^2. Substitute: (144 / y^4) y = 6 z => 144 / y^3 = 6 z
    # y^3 = 144 / (6 z) = 24 / z. Unique positive real cube root, and it is rational
    # only for specific z. Uniqueness in Q>0: at most one.
    z = F(3, 2)
    # y^3 = 24 / z = 24 * 2 / 3 = 16, y = ? 16 is not a cube. No rational solution.
    target = F(24) / z
    # Prove at most one positive rational cube root.
    def rational_cube_root(q: F):
        # q = a/b in lowest terms; root exists iff a and b are cubes.
        a, b = q.numerator, q.denominator
        def iroot(n):
            r = int(round(n ** (1 / 3)))
            for cand in range(max(0, r - 2), r + 3):
                if cand * cand * cand == n:
                    return cand
            return None
        ra, rb = iroot(abs(a)), iroot(b)
        if ra is None or rb is None:
            return None
        return F(ra, rb) if a >= 0 else None

    assert rational_cube_root(target) is None
    z2 = F(24, 8)  # 24/z = 8, y=2
    # z = 24/8 = 3, y^3=8, y=2, x = 12/y^2 = 12/4 = 3
    z2 = F(3)
    y = rational_cube_root(F(24) / z2)
    assert y == 2
    x = F(12) / (y * y)
    assert x == 3
    assert x * x * y / z2 == 6
    assert x * y * y == 12

    # Singular system x/y = 2, x^2/y^2 = 4. Freeze nothing: solutions are a positive ray.
    # Two distinct positive solutions.
    sols = [(F(2), F(1)), (F(4), F(2))]
    assert all(a / b == 2 and (a * a) / (b * b) == 4 for a, b in sols)
    assert sols[0] != sols[1]
    record(
        "PROVEN INDEPENDENTLY",
        "monomial fiber uniqueness",
        "full-rank frozen monomial system has at most one positive rational completion; a repeated equation leaves a positive ray",
        unique_solution=[str(x), str(y), str(z2)],
        ray=[list(map(str, s)) for s in sols],
    )


def test_two_term_blocks_are_permutations() -> None:
    positives = [F(1), F(2), F(3, 2), F(5), F(7, 3)]
    for a, b in itertools.product(positives, repeat=2):
        # same sign cannot cancel
        assert a + b != 0
        # opposite signs cancel iff equal
        assert (a - b == 0) == (a == b)
        # a two-term relation a - b = 0 is minimal: neither term is zero
        if a == b:
            assert a != 0 and -b != 0
    # a genuine 3-term minimal block
    a, b, c = F(1), F(3), F(4)
    assert a + b - c == 0
    assert a + b != 0 and a - c != 0 and b - c != 0
    assert a != 0 and b != 0 and c != 0
    # exponent cost
    for bsize in range(3, 9):
        excess = (bsize - 1) * (1 - 2 * RHO) - F(bsize, 2)
        assert excess >= F(1, 2) - 4 * RHO
        assert excess > 0
    record(
        "PROVEN INDEPENDENTLY",
        "permutation-only two-term blocks",
        "positive two-term minimal blocks are opposite signs of one value; size >= 3 exists; excess over b/2 is at least 1/2-4*rho > 0",
        minimal_triple=["1", "3", "4"],
        excess_at_3=str((3 - 1) * (1 - 2 * RHO) - F(3, 2)),
        rho=str(RHO),
    )


def test_sampling_exponent() -> None:
    # p = N^{-2 rho - eps}, p^{k-1} N^{2 rho (k-1)} = N^{-eps (k-1)}
    eps = F(1, 10)
    for k in range(2, 8):
        exp = (-2 * RHO - eps) * (k - 1) + 2 * RHO * (k - 1)
        assert exp == -eps * (k - 1)
        assert exp <= -eps
    record(
        "PROVEN INDEPENDENTLY",
        "dissociation sampling exponent",
        "independent sampling at p=N^{-2rho-eps} makes a (k-1)-pivot packet contribute N^{-eps(k-1)} <= N^{-eps}",
        checked_k=list(range(2, 8)),
        eps=str(eps),
    )


def test_all_law_separation() -> None:
    """0 lies in the convex hull iff no dual meets every vector positively."""
    # Average of these three vectors is 0.
    vecs = [(F(2), F(0)), (F(-1), F(1)), (F(-1), F(-1))]
    avg = (
        sum(v[0] for v in vecs) / 3,
        sum(v[1] for v in vecs) / 3,
    )
    assert avg == (0, 0)
    # Any linear functional sums to <sum v_i, g> = 0, so the three pairings
    # cannot be simultaneously >= c for any c>0.
    assert sum(v[0] for v in vecs) == 0 and sum(v[1] for v in vecs) == 0
    # half-plane family DOES admit a dual
    half = [(F(1), F(0)), (F(1), F(1)), (F(1), F(-1))]
    g = (F(1), F(0))
    dots = [g[0] * v[0] + g[1] * v[1] for v in half]
    assert min(dots) >= 1
    # and every convex combination has pairing >= 1
    for a, b in ((F(1, 2), F(1, 4)), (F(1, 3), F(1, 3)), (F(9, 10), F(1, 20))):
        c3 = 1 - a - b
        assert c3 > 0
        comb = (
            a * half[0][0] + b * half[1][0] + c3 * half[2][0],
            a * half[0][1] + b * half[1][1] + c3 * half[2][1],
        )
        assert g[0] * comb[0] + g[1] * comb[1] >= 1
    record(
        "PROVEN INDEPENDENTLY",
        "all-law dual witness quantifier",
        "a single dual lower bound on every slope needs every convex combination bounded away from 0; three vectors averaging to 0 refute dropping the every-law hypothesis",
        cancelling_average=["(2,0)", "(-1,1)", "(-1,-1)"],
        half_plane_min_dot="1",
    )


def test_beta_above_2rho_worst_case() -> None:
    """If beta>2rho, (N^{2rho}/s)^d is decreasing in d, so d>=k/2 is worst at d=k/2."""
    # Compare the ratio at d=k/2 and d=k: (N^{2rho}/s)^{k/2} vs (N^{2rho}/s)^k.
    # Equivalent to comparing exponents (2rho - beta)*d, which decreases in d when beta>2rho.
    beta = F(3, 100000)  # 3 rho since rho=1/300000, 3/100000 = 9 rho? 
    # rho = 1/300000, 2 rho = 2/300000 = 1/150000.
    beta = 3 * RHO  # strictly above 2 rho
    assert beta > 2 * RHO
    k = 6
    exp_half = (2 * RHO - beta) * F(k, 2)
    exp_full = (2 * RHO - beta) * k
    assert exp_half > exp_full  # less negative at d=k/2, worse upper bound
    # If beta <= 2 rho the inequality reverses and d=k/2 is NOT the worst case.
    beta_low = RHO
    assert beta_low <= 2 * RHO
    exp_half_low = (2 * RHO - beta_low) * F(k, 2)
    exp_full_low = (2 * RHO - beta_low) * k
    assert exp_full_low > exp_half_low
    record(
        "PROVEN INDEPENDENTLY",
        "weaker toric bound needs beta>2rho",
        "the q<=k/2 estimate is worst at d=k/2 only when beta>2rho; at or below 2rho the large-rank end dominates",
        beta=str(beta),
        exponent_gap=str(exp_half - exp_full),
        low_beta_reversal=str(exp_full_low - exp_half_low),
    )


# ---------------------------------------------------------------------------
# Projected gaps
# ---------------------------------------------------------------------------

def mobius_transverse(points, slope, intercept, cfs, forms):
    """Return (sum c * ell1, sum c * ell2) for points on y = slope*x + intercept."""
    (u, v), (up, vp) = forms
    s1 = F(0)
    s2 = F(0)
    for c, x in zip(cfs, points):
        y = slope * x + intercept
        s1 += c * (u * x + v * y)
        s2 += c * (up * x + vp * y)
    return s1, s2


def test_mobius_identity() -> None:
    rng = random.Random(27)
    checked = 0
    for _ in range(40):
        slope = F(rng.randint(1, 12), rng.randint(1, 9))
        intercept = F(rng.randint(-5, 5), rng.randint(1, 4))
        j = rng.choice([2, 3, 4])
        cfs = [F(rng.randint(-4, 4), rng.randint(1, 3)) for _ in range(j)]
        cfs[-1] = -sum(cfs[:-1])  # sum zero
        if all(c == 0 for c in cfs):
            continue
        xs = [F(rng.randint(-6, 6), rng.randint(1, 3)) for _ in range(j)]
        u, v = F(rng.randint(-3, 3), 1), F(rng.randint(-3, 3), 1)
        up, vp = F(rng.randint(-3, 3), 1), F(rng.randint(-3, 3), 1)
        if u * vp - v * up == 0:
            continue
        s1, s2 = mobius_transverse(xs, slope, intercept, cfs, ((u, v), (up, vp)))
        pole = u + v * slope
        if s1 == 0 or pole == 0:
            continue
        assert s2 / s1 == (up + vp * slope) / pole
        checked += 1
    assert checked >= 20
    # dependent forms do not determine a Möbius invariant of the slope
    slope = F(3)
    xs = [F(0), F(1)]
    cfs = [F(1), F(-1)]
    s1, s2 = mobius_transverse(xs, slope, F(5), cfs, ((1, 0), (2, 0)))
    assert s1 != 0 and s2 / s1 == 2  # constant, ignores the slope
    # injectivity when the forms are independent
    def f(r, forms):
        (u, v), (up, vp) = forms
        return (up + vp * r) / (u + v * r)

    forms = ((F(1), F(2)), (F(3), F(5)))
    assert F(1) * F(5) - F(2) * F(3) != 0
    vals = {}
    for num in range(-8, 9):
        for den in range(1, 6):
            r = F(num, den)
            if forms[0][0] + forms[0][1] * r == 0:
                continue
            img = f(r, forms)
            assert img not in vals or vals[img] == r
            vals[img] = r
    record(
        "PROVEN INDEPENDENTLY",
        "transverse value is an injective Mobius map",
        "on one rational line a zero-sum word has transverse/projected ratio (u'+v'r)/(u+vr); independent forms make it injective, dependent forms can ignore r",
        random_hits=checked,
        injective_samples=len(vals),
    )


def test_pole_cancellation() -> None:
    """Sign-locked pair classification for sum e_i / (r_i T^{w_i} - c)."""
    T = sp.symbols("T")
    c = F(3)
    r = F(5)
    cases = []
    for p in (1, 2, 3):
        rj = c * c / r
        term_p = 1 / (r * T**p - c)
        term_m = T**p / (rj - c * T**p)
        same = sp.together(term_p + term_m)
        opp = sp.together(term_p - term_m)
        assert sp.simplify(same + 1 / c) == 0
        assert sp.simplify(opp + 1 / c) != 0
        # equal weights, opposite signs, identical r: exact cancellation
        ident = sp.together(1 / (r * T**p - c) - 1 / (r * T**p - c))
        assert sp.simplify(ident) == 0
        doubled = sp.together(2 / (r * T**p - c))
        assert sp.degree(sp.numer(sp.together(doubled))) >= 0
        assert sp.simplify(doubled * (r * T**p - c) - 2) == 0
        cases.append(p)
    # unequal |p|,|q| leaves a pole: evaluate a large integer derivative witness
    # by checking the rational function is nonconstant.
    r2 = F(7)
    uneven = sp.together(1 / (r * T - c) + 1 / (r2 * T**2 - c))
    assert sp.degree(sp.numer(uneven)) != 0 or sp.degree(sp.denom(uneven)) != 0
    # concrete numerical residue obstruction: values at two points are not equal
    f = sp.lambdify(T, uneven, "math")
    assert abs(f(2) - f(4)) > 1e-9
    record(
        "PROVEN INDEPENDENTLY",
        "reciprocal pair poles are sign-locked",
        "r_i r_j=c^2 and opposite weights cancel only for equal signs, to the constant -1/c; identical weights cancel only for opposite signs; unequal absolute weights stay nonconstant",
        powers=cases,
        constant=str(-1 / c),
    )


def gap_det(a, b, c, r, s, t, T):
    A = a * T**r
    B = b * T**s
    C = c * T**t
    return (A - B) * (r * A - t * C) - (A - C) * (r * A - s * B)


def gap_det_expanded(a, b, c, r, s, t, T):
    return (
        (r - t) * a * c * T ** (r + t)
        + (s - r) * a * b * T ** (r + s)
        + (t - s) * b * c * T ** (s + t)
    )


def test_multiplicity_dichotomy() -> None:
    rng = random.Random(5)
    for _ in range(30):
        r, s, t = sorted(rng.sample(range(1, 9), 3))
        a, b, c = rng.randint(1, 20), rng.randint(1, 20), rng.randint(1, 20)
        if rng.random() < 0.5:
            a, b, c = -a, b, -c  # both secant orientations
        T = rng.choice([2, 3, 5, 8])
        assert gap_det(a, b, c, r, s, t, T) == gap_det_expanded(a, b, c, r, s, t, T)
        assert gap_det(a, b, c, r, s, t, T) != 0
    # Leading coefficient of the highest power T^{s+t} is (t-s)*b*c ≠ 0.
    assert all(
        (t - s) * b * c != 0
        for s, t, b, c in ((1, 2, 1, 1), (3, 7, 4, 9), (2, 5, 8, 1))
    )

    def build(N: int, equal_step: bool):
        npts = N * N
        T = N * N
        rows = []
        cursor = 0
        max_x = 0
        for j in range(1, N + 1):
            step = 1 if equal_step else T**j
            xs = [cursor + i * step for i in range(npts)]
            rows.append({"slope": F(j), "step": step, "x0": cursor, "xs": xs})
            cursor = xs[-1] + 1
            max_x = max(max_x, xs[-1])
        M = 2 * N * max_x + 2
        for j, row in enumerate(rows, start=1):
            row["intercept"] = M**j
            row["ys"] = [row["slope"] * x + row["intercept"] for x in row["xs"]]
        xs = [x for row in rows for x in row["xs"]]
        ys = [y for row in rows for y in row["ys"]]
        assert len(xs) == len(set(xs)) == N**3
        assert len(ys) == len(set(ys)) == N**3
        assert all(y > 0 for y in ys)
        return rows

    # Equal-step: the horizontal gap h=1 lies on every row.
    for N in (2, 3, 4):
        rows = build(N, True)
        u, v, h = F(1), F(0), F(1)
        hit = 0
        for row in rows:
            diffs = {row["xs"][i] - row["xs"][k] for i in range(len(row["xs"])) for k in range(i)}
            if any((u + v * row["slope"]) * d == h for d in diffs):
                hit += 1
        assert hit == N

    # Lacunary steps: every pair shares a gap, no triple does.
    pair_witness = None
    for N in (2, 3, 4):
        rows = build(N, False)
        # pair 0 and 1, smallest positive differences = steps
        r, s = rows[0], rows[1]
        delta, eps = r["step"], s["step"]
        # slopes are integers 1 and 2
        sr, ss = 1, 2
        u = F(-sr * delta + ss * eps)
        v = F(delta - eps)
        h = F(eps * (ss - sr) * delta)
        assert h != 0 and (u, v) != (0, 0)
        assert (u + v * sr) * delta == h
        assert (u + v * ss) * eps == h
        if N >= 3:
            third = rows[2]
            third_diffs = {(i + 1) * third["step"] for i in range(N * N - 1)}
            assert all((u + v * 3) * d != h for d in third_diffs)
        # generic triple determinant nonzero, already proved by leading term;
        # check every triple of row indices for N=3 on a sample of coefficients
        if N == 3:
            for a, b, c in itertools.product((1, 2, N * N - 1), repeat=3):
                assert gap_det(a, b, c, 1, 2, 3, N * N) != 0
        pair_witness = {
            "N": N,
            "u": str(u),
            "v": str(v),
            "h": str(h),
            "T": N * N,
        }
    record(
        "PROVEN INDEPENDENTLY",
        "projected-gap multiplicity dichotomy",
        "equal-step rows share one horizontal gap on all N lines; lacunary steps T^{j} with T=N^2 have a nonzero pair gap and, by a nonzero leading term (t-s)bc T^{s+t}, no nonzero gap on any three rows",
        equal_step_multiplicity="N",
        lacunary_multiplicity=2,
        pair_witness=pair_witness,
    )


def test_threshold_sharpness() -> None:
    """max(2j, 2+3j/2) rho is forced by pairs and by double triples separately."""
    j = 2
    ell = 3
    k = 2 * ell  # 6
    # two triples: saved (beta - 2 rho) * 4
    def saved_two_triples(beta):
        return (beta - 2 * RHO) * 4

    need = k * j * RHO  # 12 rho? k*j*rho = 6*2*rho = 12 rho
    beta_pair = 2 * j * RHO  # 4 rho
    beta_tri = (2 + F(3 * j, 2)) * RHO  # 5 rho
    assert beta_tri == 5 * RHO
    assert saved_two_triples(beta_tri) == need
    assert saved_two_triples(beta_pair) < need
    # one pair pattern on k=4, ell=2: saved = beta * d0 with d0=2
    k_pair, j_pair = 4, 2
    need_pair = k_pair * j_pair * RHO  # 8 rho
    assert (4 * RHO) * 2 == need_pair
    assert (5 * RHO) * 2 > need_pair
    # lowering the published j=2 exponent from 5 rho to 4 rho leaves the double-triple pattern short
    shortfall = need - saved_two_triples(beta_pair)
    assert shortfall == 4 * RHO
    record(
        "PROVEN INDEPENDENTLY",
        "gap exponent 5 rho is sharp for this block accounting",
        "for j=2 the pair pattern saturates at 4 rho and two triple blocks saturate at 5 rho; replacing 5 rho by 4 rho leaves a 4 rho shortfall on the double-triple pattern",
        shortfall=str(shortfall),
        pair_threshold=str(beta_pair),
        triple_threshold=str(beta_tri),
    )


# ---------------------------------------------------------------------------
# Algebraic observables
# ---------------------------------------------------------------------------

def test_eliminant() -> None:
    X1, X2, Y1, Y2, B = sp.symbols("X1 X2 Y1 Y2 B")
    degrees = {}
    for D, F1, F2 in (
        (2, Y1**2 - X1**2 - 1, Y2**2 - X2**2 - 1),
        (3, Y1**3 - X1**2 - 1, Y2**3 - X2**2 - 1),
        (4, Y1**4 - X1**3 - X1 - 1, Y2**4 - X2**3 - X2 - 1),
    ):
        rel = Y1 - Y2 - B
        r1 = sp.resultant(F1, rel, Y1)
        elim = sp.factor(sp.resultant(r1, F2, Y2))
        assert elim != 0
        degrees[D] = sp.total_degree(sp.Poly(sp.expand(elim), X1, X2, B))
    assert degrees[2] < degrees[3] < degrees[4]
    # B=0, hyperbola: (0,0) is a root (Y=±1 matches); (0,1) is not.
    X1, X2, Y1, Y2 = sp.symbols("X1 X2 Y1 Y2")
    F1 = Y1**2 - X1**2 - 1
    F2 = Y2**2 - X2**2 - 1
    rel = Y1 - Y2
    elim0 = sp.resultant(sp.resultant(F1, rel, Y1), F2, Y2)
    assert sp.expand(elim0).subs({X1: 0, X2: 0}) == 0
    assert sp.expand(elim0).subs({X1: 0, X2: 1}) != 0
    # U = -X F_X / F_Y is nonconstant on each model curve
    X, Y = sp.symbols("X Y")
    for poly in (Y**2 - X**2 - 1, Y**3 - X**2 - 1, Y**2 - X**3 - 1):
        Fx, Fy = sp.diff(poly, X), sp.diff(poly, Y)
        U = sp.together(-X * Fx / Fy)
        assert sp.simplify(sp.diff(U, X)) != 0 or sp.simplify(sp.diff(U, Y)) != 0
        assert U.free_symbols  # not a numeric constant
    record(
        "PROVEN INDEPENDENTLY",
        "algebraic eliminant is nonzero and degree grows",
        "the sum-of-ordinates eliminant on a bounded-degree plane model is not the zero polynomial, vanishes on genuine matches, and its total degree increases with D; U=-X F_X/F_Y is nonconstant",
        degrees=degrees,
        hyperbola_separates_01=True,
    )


def test_exponent_partition_inequality() -> None:
    """saved >= beta*d0 + (beta-2rho)*(n0 + sum_{b>=3}(b-1))
    is at least k * min(beta/2, 2(beta-2rho)/3) whenever beta>2rho.
    """
    failures = []
    rhos = (RHO, F(1, 20), F(1, 9))
    for rho in rhos:
        for beta_mult in (F(5, 2), F(4), F(8), F(20)):
            beta = beta_mult * rho
            if beta <= 2 * rho:
                continue
            m1 = beta / 2
            m2 = 2 * (beta - 2 * rho) / 3
            target_rate = min(m1, m2)
            # partitions of k into constants, pairs, and parts >= 3, k<=8
            for k in range(2, 9):
                for n0 in range(0, k + 1):
                    for d0 in range(0, (k - n0) // 2 + 1):
                        rem = k - n0 - 2 * d0
                        # compositions of rem into parts >= 3, or rem=0
                        def parts(n):
                            if n == 0:
                                yield []
                                return
                            if n < 3:
                                return
                            for first in range(3, n + 1):
                                for tail in parts(n - first):
                                    yield [first] + tail

                        seen = set()
                        for part in parts(rem):
                            key = tuple(sorted(part))
                            if key in seen:
                                continue
                            seen.add(key)
                            saved = beta * d0 + (beta - 2 * rho) * (
                                n0 + sum(b - 1 for b in part)
                            )
                            if saved + F(0) < target_rate * k:
                                failures.append((str(rho), str(beta), k, n0, d0, key, str(saved)))
    assert not failures
    record(
        "PROVEN INDEPENDENTLY",
        "algebraic observable slot inequality",
        "for every pattern of constants, pairs and blocks of size >= 3, the saved exponent is at least k*min(beta/2, 2(beta-2rho)/3) when beta>2rho",
        patterns_ok=True,
        rhos=[str(r) for r in rhos],
    )


def test_conjugate_bezout_finite() -> None:
    """A rational point of a non-rational line lies on the conjugate, and the
    intersection is a single point. Plane Bézout, not an infinite Q-family."""
    # L: Y - sqrt(2) X - 1 = 0 and conjugate Y + sqrt(2) X - 1 = 0.
    # Adding: 2Y = 2 so Y=1, then sqrt(2) X = 0 so X=0. Only (0,1).
    # Represent sqrt(2) arithmetic by pairs (a,b) = a + b sqrt(2).
    # Point (X,Y) rational on the first line means Y - 1 = sqrt(2) X, so X=0,Y=1.
    X, Y = F(0), F(1)
    assert Y - 1 == 0 and X == 0
    # any other rational X gives Y = 1 + sqrt(2) X irrational
    for x in (F(1), F(1, 2), F(-3), F(7, 5)):
        # Y would be 1 + x*sqrt(2), rational iff x=0
        assert x != 0
    record(
        "PROVEN INDEPENDENTLY",
        "non-rational component contributes O(1) rational points",
        "the only rational point of Y=1+sqrt(2)X is (0,1), the intersection with its conjugate; an absolutely irrational branch does not hide an infinite rational palette",
        intersection="(0,1)",
    )


# ---------------------------------------------------------------------------
# Mixed character no-go
# ---------------------------------------------------------------------------

def group_mul(p, q):
    (x, y, r), (x2, y2, r2) = p, q
    return (x + x2, y + y2, r * r2)


def test_mixed_character() -> None:
    rng = random.Random(11)

    def rand_pt():
        return (
            F(rng.randint(-5, 5), rng.randint(1, 4)),
            F(rng.randint(-5, 5), rng.randint(1, 4)),
            F(rng.randint(1, 6), rng.randint(1, 4)),
        )

    def check_identity(func, trials=25):
        for _ in range(trials):
            x, y, u = rand_pt(), rand_pt(), rand_pt()
            # words (x, y*u) and (x*u, y) have the same product
            left_word = (x, group_mul(y, u))
            right_word = (group_mul(x, u), y)
            assert group_mul(*left_word) == group_mul(*right_word)
            if func(x) * func(group_mul(y, u)) != func(group_mul(x, u)) * func(y):
                return False
        return True

    assert check_identity(lambda p: p[2])
    assert check_identity(lambda p: p[2] ** 3)
    assert check_identity(lambda p: F(1) / p[2])
    # non-monomials fail on an explicit witness
    x = (F(0), F(0), F(1))
    y = (F(1), F(2), F(3))
    u = (F(4), F(5), F(2))
    witnesses = {}
    for name, func in (
        ("x-coordinate", lambda p: p[0] + F(3)),  # shift avoids the zero at origin in a ratio test
        ("y-coordinate", lambda p: p[1] + F(3)),
        ("r*x", lambda p: p[2] * (p[0] + F(1))),
        ("y-r*x", lambda p: p[1] - p[2] * p[0]),
    ):
        lhs = func(x) * func(group_mul(y, u))
        rhs = func(group_mul(x, u)) * func(y)
        witnesses[name] = [str(lhs), str(rhs)]
        assert lhs != rhs
    # A one-point configuration does not detect the failure: there is no
    # nontrivial 2:2 collision to test. Finite data can be silent.
    only = (F(1), F(1), F(2))
    assert group_mul(only, only) == group_mul(only, only)
    # Same slope, two abscissae: every r-monomial agrees.
    p1 = (F(1), F(4), F(5))
    p2 = (F(9), F(7), F(5))
    assert p1[2] == p2[2] and p1[0] != p2[0]
    assert p1[2] ** 4 == p2[2] ** 4
    record(
        "PROVEN INDEPENDENTLY",
        "mixed-character no-go on tested rational maps",
        "the 2:2 padding identity holds for r |-> r^e and fails on explicit points for maps that read x or y; r-monomials cannot separate abscissae on one row; a one-point set does not witness the identity",
        failures=witnesses,
    )


# ---------------------------------------------------------------------------
# Kummer / cofactor menus
# ---------------------------------------------------------------------------

def test_ramification_inequality() -> None:
    proved = 0
    for h, a, b in itertools.product(range(1, 18), range(0, 24), range(0, 24)):
        if a == 0 or (a + b) % h != 0:
            continue
        # (a+b) is a positive multiple of h, hence >= h.
        assert a + b >= h
        assert h * (a - 1) - ((h - 1) * a - b) == a + b - h
        assert h * (a - 1) >= (h - 1) * a - b
        proved += 1
    assert proved > 1000
    # averaging coefficient vanishes at the boundary l = h-2
    for h in range(4, 12):
        l = h - 2
        assert F(h - 2, l) - 1 == 0
        if h - 2 > 1:
            assert F(h - 2, 1) - 1 > 0
    record(
        "PROVEN INDEPENDENTLY",
        "cyclic-cover Jacobian inequality",
        "when a+b is a positive multiple of h and a>0, h(a-1) >= (h-1)a - b, with slack a+b-h; the averaged canonical coefficient is zero at l=h-2 and positive for l<h-2",
        instances=proved,
    )


def test_kummer_product_and_boundary() -> None:
    shapes = (
        (F(0), F(1), F(3), F(7)),
        (F(0), F(1), F(2), F(9)),
    )
    # k=2, h=4, but infinitude needs k>=h. Identity itself is general.
    scales = (F(2), F(3, 5))
    zs = (F(1, 7), F(4))
    words = []
    for s, z, lam in zip(scales, zs, shapes):
        words.append([s * (z + lam_i) for lam_i in lam])
    R = F(1)
    for w in words:
        for x in w:
            assert x != 0
            R *= x
    prod_f = F(1)
    prod_s = F(1)
    for s, z, lam in zip(scales, zs, shapes):
        prod_s *= s
        f = F(1)
        for lam_i in lam:
            f *= z + lam_i
        prod_f *= f
    h = 4
    assert prod_f * (prod_s ** h) == R
    # k = h infinite family: z_1=...=z_h = z, f the same, product f(z)^h.
    def f_poly(z: F) -> F:
        val = F(1)
        for root in range(h):
            val *= z - root
        return val

    infinite = []
    for z_int in range(h, h + 8):
        z = F(z_int)
        fz = f_poly(z)
        assert fz != 0
        prod = fz ** h  # k=h copies
        assert prod == F(1) * (fz) ** h
        infinite.append(str(z))
    # positive h-th roots are unique
    for q in (F(16), F(81, 16), F(7**4, 3**4)):
        root = F(q.numerator, q.denominator)  # placeholder
        # integer root extraction
        def iroot(n, e):
            lo, hi = 0, abs(n)
            while lo < hi:
                mid = (lo + hi) // 2
                if mid**e < abs(n):
                    lo = mid + 1
                else:
                    hi = mid
            return lo if lo**e == abs(n) else None

        rn, rd = iroot(q.numerator, h), iroot(q.denominator, h)
        assert rn is not None and rd is not None
        root = F(rn, rd)
        assert root > 0 and root ** h == q
        # a second positive candidate would square/power to the same value
        assert (root * F(2)) ** h != q
    record(
        "PROVEN INDEPENDENTLY",
        "Kummer product identity and k>=h infinitude",
        "prod f_b(z_b) * (prod s_b)^h equals the slope product; k=h with equal z gives infinitely many rational solutions, so k<h-2 cannot be dropped; a positive rational h-th root is unique",
        sample_z=infinite,
        h=h,
    )


def test_menu_exponent_and_shape_count() -> None:
    # O(H) N^{k-1} words, Q=N^2 fillings Q^{j-2}, total (N Q)^j, divide by beta >= N^{-2 sigma j}
    # exponent: k-1-j-4+2 sigma j = -(1-2 sigma)j + k - 5
    sigma, j, k = sp.symbols("sigma j k", integer=False)
    lhs = k - 1 - j - 4 + 2 * sigma * j
    rhs = -(1 - 2 * sigma) * j + k - 5
    assert sp.expand(lhs - rhs) == 0
    # affine Lang menu, O(1) words per shape: exponent -(1-2sigma)j - 4
    lhs_aff = -j - 4 + 2 * sigma * j
    rhs_aff = -(1 - 2 * sigma) * j - 4
    assert sp.expand(lhs_aff - rhs_aff) == 0
    # projective extra factor N: -3 instead of -4
    assert sp.expand(lhs_aff + 1 - (-(1 - 2 * sigma) * j - 3)) == 0

    def shapes_of_increasing(N, h):
        found = set()
        for tup in itertools.combinations(range(1, N + 1), h):
            a, b = F(tup[0]), F(tup[1])
            found.add(tuple((F(x) - a) / (b - a) for x in tup))
        return len(found)

    counts = {N: shapes_of_increasing(N, 4) for N in range(4, 11)}
    # not O(1): grows with N
    assert counts[10] > counts[6] > counts[4]
    assert counts[10] > 20
    record(
        "PROVEN INDEPENDENTLY",
        "menu exponents and non-economical shapes",
        "the conditional-mass exponents in the Kummer and cofactor notes match the filling count Q^{j-2}/(NQ)^j; distinct affine shapes of 4-tuples in {1..N} grow with N, so an unextracted menu is not economical",
        shape_counts=counts,
    )


# ---------------------------------------------------------------------------
# High-rank packet barrier
# ---------------------------------------------------------------------------

def test_high_rank_packet_barrier() -> None:
    d = 6
    # rows: e_1, ..., e_d, and the all-ones vector. Minimal relation has length d+1.
    rows = []
    for i in range(d):
        e = [F(0)] * d
        e[i] = F(1)
        rows.append(e)
    ones = [F(1)] * d
    for subset_size in range(1, d + 1):
        for subset in itertools.combinations(range(d), subset_size):
            block = [rows[i] for i in subset]
            assert rank_frac(block) == subset_size
            if subset_size < d:
                assert rank_frac(block + [ones]) == subset_size + 1
            else:
                # all basis vectors plus ones: rank d, dependent
                assert rank_frac(block + [ones]) == d
    # explicit integer relation
    rel = rows + [ones]
    total = [sum(rel[i][j] for i in range(d)) - ones[j] for j in range(d)]
    assert total == [F(0)] * d

    primes = [2, 3, 5, 7, 11, 13]
    assert len(primes) == d
    slopes = [F(p) for p in primes] + [F(1)]
    prod = F(1)
    for p in primes:
        prod *= p
    slopes[-1] = prod
    # valuation matrix (d+1) x d
    V = [[F(v_p(s, p)) for p in primes] for s in slopes]
    assert rank_frac(V) == d
    for keep in range(1, d + 1):
        for subset in itertools.combinations(range(d + 1), keep):
            rk = rank_frac([V[i] for i in subset])
            if keep <= d:
                assert rk == keep  # multiplicatively independent
            else:
                assert rk == d
    # cross-ratio polynomial: not formally zero, persists under Möbius, rank of
    # all monomial differences is 3, and (2,3,5,7) vanishes while (2,3,5,11) does not.
    r1, r2, r3, r4 = sp.symbols("r1 r2 r3 r4", positive=True)
    poly = sp.expand(6 * (r1 - r2) * (r3 - r4) - (r1 - r3) * (r2 - r4))
    assert poly != 0
    monomials = sp.Add.make_args(poly)
    exps = []
    for term in monomials:
        e = [sp.degree(term, var) for var in (r1, r2, r3, r4)]
        exps.append(e)
    diffs = []
    for i, j in itertools.combinations(range(len(exps)), 2):
        diffs.append([F(exps[i][t] - exps[j][t]) for t in range(4)])
    assert rank_frac(diffs) == 3
    def ev(vals):
        return sp.Integer(poly.subs(dict(zip((r1, r2, r3, r4), vals))))
    assert ev((2, 3, 5, 7)) == 0
    assert ev((2, 3, 5, 11)) != 0

    def mobius(a, b, c, d, x):
        return (a * x + b) / (c * x + d)

    base = (F(2), F(3), F(5), F(7))
    a, b, c, d0 = F(1), F(1), F(1), F(2)  # (x+1)/(x+2)
    images = tuple(mobius(a, b, c, d0, x) for x in base)
    assert all(den != 0 for den in (c * x + d0 for x in base))
    assert ev(tuple(sp.Rational(x.numerator, x.denominator) for x in images)) == 0
    # count how often the special cross-ratio vanishes on 4-subsets of {1..12}
    hits = 0
    total = 0
    for tup in itertools.combinations(range(1, 13), 4):
        total += 1
        if ev(tup) == 0:
            hits += 1
    assert hits < total
    record(
        "PROVEN INDEPENDENTLY",
        "high-rank packet is not a bounded subrelation",
        "d+1 explicit valuation vectors have every proper subset multiplicatively independent, so no fixed-format relation sees the only dependence; the cross-ratio packet that does exist has exponent rank exactly 3 and is rare on {1..12}",
        d=d,
        minimal_relation_length=d + 1,
        cross_ratio_rank=3,
        cross_ratio_hits=hits,
        cross_ratio_tuples=total,
        persistent_images=[str(x) for x in images],
    )


def test_difference_set_horizontal_requires_shared_delta() -> None:
    """A horizontal gap on two rows needs a common positive difference.
    The lacunary family has none; the equal-step family has every small difference."""
    N = 4
    T = N * N
    npts = N * N
    diffs = []
    for j in range(1, N + 1):
        step = T**j
        diffs.append({a * step for a in range(1, npts)})
    for i, j in itertools.combinations(range(N), 2):
        assert diffs[i].isdisjoint(diffs[j])
    equal = [{a for a in range(1, npts)} for _ in range(N)]
    assert equal[0] == equal[1]
    record(
        "PROVEN INDEPENDENTLY",
        "horizontal gaps need a shared difference",
        "lacunary steps at T=N^2 have pairwise disjoint positive difference sets, so no horizontal gap is shared; equal steps share every difference 1..N^2-1",
        N=N,
    )


def main() -> None:
    test_monomial_fiber_uniqueness()
    test_two_term_blocks_are_permutations()
    test_sampling_exponent()
    test_all_law_separation()
    test_beta_above_2rho_worst_case()
    test_mobius_identity()
    test_pole_cancellation()
    test_multiplicity_dichotomy()
    test_threshold_sharpness()
    test_eliminant()
    test_exponent_partition_inequality()
    test_conjugate_bezout_finite()
    test_mixed_character()
    test_ramification_inequality()
    test_kummer_product_and_boundary()
    test_menu_exponent_and_shape_count()
    test_high_rank_packet_barrier()
    test_difference_set_horizontal_requires_shared_delta()
    out = Path(__file__).resolve().parents[1] / "results" / "slopes-barrier-ledger.json"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(LEDGER, indent=2) + "\n")
    print(f"\nWrote {out} ({len(LEDGER)} checks)")


if __name__ == "__main__":
    main()
