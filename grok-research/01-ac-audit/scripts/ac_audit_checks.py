#!/usr/bin/env python3
"""Exact checks for the affine-collision reduction.

Run from the repository root:

    python3 grok-research/01-ac-audit/scripts/ac_audit_checks.py

No third-party libraries. Prints only values this process computes.
Does not prove asymptotic theorems; it checks the scalar identities,
the finite counting lemma on one explicit matrix, the converse overlap
inequalities, and the rounding constant.
"""

from __future__ import annotations

import math
import random
from fractions import Fraction


RHO = Fraction(1, 300000)
ETA = Fraction(1, 125000)


def ceil_div(num: int, den: int) -> int:
    return (num + den - 1) // den


def ac_row(delta: Fraction):
    """Return the AC scalar checks for one delta in (0, 1]."""
    lam = delta / 16
    gamma = delta * delta / 10**8
    # ceil(4/delta), ceil(8/delta) for positive rationals
    k = ceil_div(4, delta) if delta.denominator == 1 else math.ceil(4 / float(delta))
    # Use exact ceil via integers when delta = p/q: ceil(4/delta)=ceil(4q/p)
    k = (4 * delta.denominator + delta.numerator - 1) // delta.numerator
    B = (8 * delta.denominator + delta.numerator - 1) // delta.numerator
    left = 6 * (k + 1) * gamma
    mid = 36 * delta / 10**8
    right = 3 * lam * RHO
    exp = 25 * lam - 2 * delta
    target = -7 * lam
    three_lam_B = 3 * lam * B
    shifts_ok = 30 <= 6 * (k + 1)
    a = Fraction(1, B + 4)
    v = (2 * ETA) / (B + 4)
    return {
        "delta": delta,
        "k": k,
        "B": B,
        "chain": left <= mid < right,
        "exp_ok": exp == target,
        "k_lam": k * lam,
        "k_lam_ok": k * lam >= Fraction(1, 4),
        "seven_k_lam": 7 * k * lam,
        "shifts_ok": shifts_ok,
        "v_ok": v < a / 16,
        "three_lam_B": three_lam_B,
        "margin_B": three_lam_B >= Fraction(3, 2),
        "eta_room": (2 * RHO) < ETA < Fraction(1, 10**5) and (2 * ETA) < Fraction(1, 10**4),
        "left_over_right": left / right,
    }


def counting_lemma_example():
    """Partial translations on W={0,1,2,3,4,5}. Law uniform on {+1,+2}."""
    W = list(range(6))
    labels = (1, 2)
    nu = {1: Fraction(1, 2), 2: Fraction(1, 2)}
    n = len(W)
    index = {w: i for i, w in enumerate(W)}

    def moved_fraction(d):
        return Fraction(sum(1 for w in W if (w + d) in index), n)

    p = min(moved_fraction(d) for d in labels)
    K = [[Fraction(0) for _ in range(n)] for _ in range(n)]
    for d, weight in nu.items():
        for w in W:
            img = w + d
            if img in index:
                K[index[img]][index[w]] += weight

    e = [Fraction(1, 1) for _ in range(n)]  # un-normalized ones; renormalize inner product
    Ke = [sum(K[i][j] for j in range(n)) for i in range(n)]
    # <e,Ke> for e_i = n^{-1/2} equals n^{-1} * sum_{i,j} K_ij
    inner = sum(Ke) / n
    # KK^T
    KT = [[K[j][i] for j in range(n)] for i in range(n)]

    def matmul(A, B):
        m = len(A)
        return [
            [sum(A[i][t] * B[t][j] for t in range(m)) for j in range(m)]
            for i in range(m)
        ]

    KKT = matmul(K, KT)
    # power traces for m=1,2,3
    power = [[Fraction(1 if i == j else 0) for j in range(n)] for i in range(n)]
    traces = []
    for m in range(1, 4):
        power = matmul(power, KKT)
        traces.append(sum(power[i][i] for i in range(n)))

    def collision(m):
        # exhaustive: each draw is 1 or 2
        total = 0
        good = 0
        # 2^(2m) outcomes, weights equal
        for bits in range(1 << (2 * m)):
            total += 1
            s = 0
            sp = 0
            for i in range(m):
                s += 1 + ((bits >> i) & 1)
                sp += 1 + ((bits >> (m + i)) & 1)
            if s == sp:
                good += 1
        return Fraction(good, total)

    rows = []
    for m in range(1, 4):
        pr = collision(m)
        lower = (p ** (2 * m)) / n
        rows.append((m, traces[m - 1], lower, pr, pr >= lower, traces[m - 1] >= p ** (2 * m)))
    return p, inner, rows


def rounding_counterexample():
    """Show the written round-down-and-redistribute step can move more than N^{-2} in l1."""
    # Two-atom marginal. Choose D so each atom rounds down by almost one unit.
    # p = (k+1-eps)/D and (D-k-1+eps)/D would not both be <1 unit below an integer
    # in a way that forces redistribution elsewhere.
    # Concrete: D=2, p=(1/2, 1/2). floor(p_i D)=floor(1)=1? 0.5*2=1 exactly, remainder 0.
    # Need fractional parts. D=3, p=(1/2, 1/2).
    # p_i D = 3/2, floor=1, remainder mass per atom = (0.5)/1? 
    # q_i = floor(p_i D)/D = 1/3, remainder per atom = 1/2 - 1/3 = 1/6.
    # Total leftover ε = 1/3. Number of units to place: ε D = 1.
    # Place that one unit on a fresh atom: p' = (1/3, 1/3, 1/3).
    # ||p-p'||_1 = |1/2-1/3| + |1/2-1/3| + |0-1/3| = 1/6+1/6+1/3 = 2/3 = 2ε.
    D = 3
    p = [Fraction(1, 2), Fraction(1, 2)]
    q = [math.floor(px * D) for px in p]
    m = [Fraction(qi, D) for qi in q]
    eps = 1 - sum(m)
    # one new atom receives the single leftover unit
    p_prime = m + [Fraction(1, D)]
    # pad p
    p_pad = p + [Fraction(0)]
    l1 = sum(abs(a - b) for a, b in zip(p_pad, p_prime))
    return {
        "D": D,
        "eps": eps,
        "l1": l1,
        "two_eps": 2 * eps,
        "l1_equals_two_eps": l1 == 2 * eps,
        "l1_gt_eps": l1 > eps,
    }


def overlap_identities_exact(seed: int = 1):
    rng = random.Random(seed)
    failures = []
    samples = 300
    for trial in range(samples):
        n = 6
        raw_p = [rng.randrange(0, 15) for _ in range(n)]
        raw_q = [rng.randrange(0, 15) for _ in range(n)]
        if sum(raw_p) == 0 or sum(raw_q) == 0:
            continue
        P = [Fraction(x, sum(raw_p)) for x in raw_p]
        Q = [Fraction(x, sum(raw_q)) for x in raw_q]
        shift = 1 + rng.randrange(n - 1)
        tauQ = P[:]  # placeholder
        tauQ = Q[-shift:] + Q[:-shift]
        tauP = P[-shift:] + P[:-shift]
        # exact CS: (sum sqrt(min*max))^2 <= (sum max)(sum min)
        # Tested without floats by the algebraic form on each coordinate's min/max
        # and by the summed identity max+min=P+tauQ.
        mins = sum(min(P[i], tauQ[i]) for i in range(n))
        maxs = sum(max(P[i], tauQ[i]) for i in range(n))
        if maxs + mins != sum(P) + sum(tauQ):
            failures.append(("add", trial))
        if maxs + mins != 2:
            failures.append(("two", trial, maxs + mins))
        left = sum(min(P[i], tauQ[i]) for i in range(n))
        right = sum(min(P[i] + Q[i], tauP[i] + tauQ[i]) for i in range(n))
        if left > right:
            failures.append(("dom", trial))
        # (P+Q)/2 overlap lower bound factor: 2 min(R, tauR) = min(P+Q, tau(P+Q))
        # so sum min(P, tauQ) <= sum min(P+Q, tauP+tauQ) = 2 sum min(R, tauR)
        R = [(P[i] + Q[i]) / 2 for i in range(n)]
        tauR = [(tauP[i] + tauQ[i]) / 2 for i in range(n)]
        overlap_R = sum(min(R[i], tauR[i]) for i in range(n))
        if overlap_R * 2 < left:
            failures.append(("half", trial, overlap_R, left))
    return samples, failures


def support_exponent_gap():
    """Real-tower support logarithm versus 2*rho*m, for one concrete C.

    This does not prove the Bloom–Sawin–Schildkraut–Zhelezov box bounds.
    It only checks the elementary comparison once X, Y are fixed from C.
    """
    C = 2
    X = 16 * math.sqrt(C)
    Y = 4 * C
    rho = 1 / 300000
    # bracket = (2mX+1)(2mX e^Y+1)(5mY+1); need log2(bracket) < 2*rho*m
    # for the d->infinity leading term. Find the least integer m>=2 that works,
    # and also record the slack at that m.
    def gap_at(m: int):
        bracket = (2 * m * X + 1) * (2 * m * X * math.exp(Y) + 1) * (5 * m * Y + 1)
        log_bracket = math.log2(bracket)
        target = 2 * rho * m
        return target - log_bracket, log_bracket, target

    lo, hi = 2, 2
    while gap_at(hi)[0] <= 0:
        hi *= 2
        if hi > 10**12:
            raise RuntimeError("no m found")
    while lo + 1 < hi:
        mid = (lo + hi) // 2
        if gap_at(mid)[0] > 0:
            hi = mid
        else:
            lo = mid
    slack, log_bracket, target = gap_at(hi)
    return hi, slack, log_bracket, target


def cross_ratio_valuation():
    """v_p((r_i-r_j)(r_k-r_l)/((r_i-r_k)(r_j-r_l))) for r_t=1+P^t, P=p^a."""
    # Exact on integers: r_t - r_s = P^s (P^{t-s}-1) for t>s, and P^{t-s}-1 is coprime to p.
    rows = []
    for p, a, indices in ((2, 3, (1, 2, 4, 7)), (5, 1, (2, 3, 5, 9)), (3, 2, (1, 4, 5, 8))):
        P = p**a
        i, j, k, l = indices
        r = [None, *[1 + P**t for t in range(1, l + 1)]]

        def v(n):
            c = 0
            while n % p == 0:
                n //= p
                c += 1
            return c

        num = (r[i] - r[j]) * (r[k] - r[l])
        den = (r[i] - r[k]) * (r[j] - r[l])
        got = v(abs(num)) - v(abs(den))
        expect = (k - j) * a
        rows.append((p, a, indices, got, expect, got == expect))
    return rows


def finite_moment_thresholds():
    rho = Fraction(1, 300000)
    # Dot-2 Shifts b=1 claim: 2*rho*m < 7 for m<=1049999, not for 1050000 from the N^{-7} bound.
    m_shift = 1049999
    m_shift_next = 1050000
    # Slopes claim: 2*rho*m < 11/2 - 24*rho for m<=824987
    m_slope = 824987
    m_slope_next = 824988
    rhs = Fraction(11, 2) - 24 * rho
    return {
        "shift_m": m_shift,
        "shift_2rhom": 2 * rho * m_shift,
        "shift_lt_7": 2 * rho * m_shift < 7,
        "shift_next_eq_7": 2 * rho * m_shift_next == 7,
        "slope_m": m_slope,
        "slope_2rhom": 2 * rho * m_slope,
        "slope_rhs": rhs,
        "slope_lt": 2 * rho * m_slope < rhs,
        "slope_next_cmp": 2 * rho * m_slope_next - rhs,
    }


def greedy_slack():
    """Symbolic slack in the two greedy selections, for several (b,N)."""
    rows = []
    for b, N in ((1, 2), (3, 5), (1, 10), (4, 7)):
        # shifts: available > 8 b N^3, used endpoints <= 2 b N^3 - 2, each excludes <=2
        available_minus = 8 * b * N**3  # strict lower model: at least this many + 1
        excluded_upper = 2 * (2 * b * N**3 - 2)
        remaining_lower = (available_minus + 1) - excluded_upper
        need = b * N * N
        # slopes: available > 4 N^3, excluded < 2 N^3
        slope_remaining_lower = (4 * N**3 + 1) - (2 * N**3 - 1)
        rows.append(
            (
                b,
                N,
                remaining_lower >= need,
                remaining_lower,
                need,
                slope_remaining_lower >= N * N,
                slope_remaining_lower,
            )
        )
    return rows


def main():
    print("AC scalar ledger")
    deltas = [
        Fraction(1, 10**6),
        Fraction(1, 1000),
        Fraction(1, 100),
        Fraction(1, 20),
        Fraction(1, 10),
        Fraction(1, 5),
        Fraction(1, 2),
        Fraction(4, 5),
        Fraction(9, 10),
        Fraction(99, 100),
        Fraction(1, 1),
    ]
    all_ok = True
    worst_ratio = Fraction(0)
    worst_delta = None
    max_k1_delta = Fraction(0)
    max_at = None
    for delta in deltas:
        row = ac_row(delta)
        ok = all(
            row[name]
            for name in (
                "chain",
                "exp_ok",
                "k_lam_ok",
                "shifts_ok",
                "v_ok",
                "margin_B",
                "eta_room",
            )
        )
        all_ok = all_ok and ok
        if row["left_over_right"] > worst_ratio:
            worst_ratio = row["left_over_right"]
            worst_delta = delta
        print(
            f"delta={delta} k={row['k']} B={row['B']} chain={row['chain']} "
            f"exp_ok={row['exp_ok']} klam={row['k_lam']} 7klam={row['seven_k_lam']} "
            f"shifts={row['shifts_ok']} v={row['v_ok']} 3lamB={row['three_lam_B']} "
            f"left/right={float(row['left_over_right']):.6f}"
        )
    # denser search of (k+1)*delta
    for q in range(1, 4001):
        for p in range(1, q + 1):
            delta = Fraction(p, q)
            if delta > 1:
                continue
            k = (4 * q + p - 1) // p
            val = (k + 1) * delta
            if val > max_k1_delta:
                max_k1_delta = val
                max_at = (delta, k, val)
    print(f"grid_all_ok={all_ok}")
    print(f"worst_left/right_on_grid={float(worst_ratio):.6f} at delta={worst_delta}")
    print(f"max_(k+1)*delta_on_p/q<=4000 = {max_at} bound=6")
    print(f"eta={ETA} 2rho={2*RHO} eta>2rho={ETA > 2*RHO}")
    print(f"2eta={2*ETA} <1e-4={2*ETA < Fraction(1,10**4)} eta<1e-5={ETA < Fraction(1,10**5)}")

    print("\nCounting lemma example")
    p, inner, rows = counting_lemma_example()
    print(f"p={p} inner={inner} inner>=p={inner >= p}")
    for m, tr, lower, pr, pr_ok, tr_ok in rows:
        print(f"m={m} tr={tr} p^(2m)={p**(2*m)} tr_ok={tr_ok} lower={lower} Pr={pr} Pr>=lower={pr_ok}")

    print("\nRounding")
    rnd = rounding_counterexample()
    for key, value in rnd.items():
        print(f"{key}={value}")

    print("\nOverlap identities")
    samples, failures = overlap_identities_exact()
    print(f"samples={samples} failures={len(failures)}")
    if failures[:3]:
        print("first_failures", failures[:3])

    print("\nGreedy slack")
    for row in greedy_slack():
        print(
            f"b={row[0]} N={row[1]} shifts_ok={row[2]} remaining>={row[3]} need={row[4]} "
            f"slopes_ok={row[5]} slope_remaining>={row[6]}"
        )

    print("\nReal-tower leading logarithm (conditional on fixed X,Y)")
    found = support_exponent_gap()
    print(f"least_m={found[0]} slack_bits={found[1]:.6f} log2_bracket={found[2]:.6f} 2rho m={found[3]:.6f}")

    print("\nCross-ratio valuations")
    for row in cross_ratio_valuation():
        print(f"p={row[0]} a={row[1]} indices={row[2]} got={row[3]} expect={row[4]} ok={row[5]}")

    print("\nPublished finite-moment cutoffs versus rho")
    info = finite_moment_thresholds()
    for key, value in info.items():
        print(f"{key}={value}")

    print("\nMoment size forced by the cube noise set, for illustration only")
    for delta in (Fraction(1, 1), Fraction(1, 2), Fraction(1, 10)):
        gamma = delta * delta / 10**8
        # s = ceil(1024/gamma); do not materialize 2**s
        s = math.ceil(1024 / float(gamma))
        log10_J = (s + 1) * math.log10(2)
        print(f"delta={delta} log10(J)=log10(2^(s+1))={log10_J:.6e} s={s:.6e}")


if __name__ == "__main__":
    main()
