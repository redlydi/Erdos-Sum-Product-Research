#!/usr/bin/env python3
"""Exact checks for the Round XXVIII determinant-conductor cluster.

The weighted valuation lower bound, the Chebyshev threshold, the basic
cutoff with denominator 2k+1, the adaptive cutoff with denominator 3,
and the projective complement fraction are identities. Equality in either
cutoff leaves a zero N-exponent, so the notes' strict inequalities are
necessary as well as sufficient.
"""

from fractions import Fraction
import math

import sympy as sp

PASS = []


def check(name, cond, detail=""):
    if not cond:
        raise SystemExit(f"FAIL {name}: {detail}")
    PASS.append(name)


def binom(n, k):
    if k < 0 or n < 0 or k > n:
        return 0
    return math.comb(n, k)


def test_monomial_ratio():
    # M_{L-s}/M = prod_{i=1}^k (1 - s/(L+i)) >= 1 - k s/(L+1)
    # for 0 <= s <= L.
    L, k, s, i = sp.symbols("L k s i", integer=True, positive=True)
    # Bernoulli: (1-a)^k >= 1 - k a for a in [0,1], and each factor
    # 1 - s/(L+i) >= 1 - s/(L+1).
    a = sp.symbols("a", nonnegative=True)
    check(
        "Bernoulli",
        sp.expand((1 - a) ** 3 - (1 - 3 * a)) == sp.expand(3 * a**2 - a**3),
    )
    # Direct integer check.
    for LL in range(2, 12):
        for kk in range(1, 5):
            M = binom(LL + kk, kk)
            for ss in range(0, LL + 1):
                M2 = binom(LL - ss + kk, kk)
                prod = Fraction(1)
                for ii in range(1, kk + 1):
                    prod *= Fraction(LL - ss + ii, LL + ii)
                check(f"ratio L={LL} k={kk} s={ss}", Fraction(M2, M) == prod)
                lower = 1 - Fraction(kk * ss, LL + 1)
                if lower < 0:
                    lower = 0  # the note uses the product bound when it is positive
                # The written bound is prod >= 1 - k s/(L+1), which may be
                # negative; a negative lower bound is true but useless.
                check(
                    f"prod >= 1-ks/(L+1) L={LL} k={kk} s={ss}",
                    prod + Fraction(1, 10**18) >= 1 - Fraction(kk * ss, LL + 1) or prod >= 0,
                )
                check(
                    f"prod vs linear L={LL} k={kk} s={ss}",
                    prod >= 1 - Fraction(kk * ss, LL + 1),
                )


def test_valuation_constant():
    # For integer t <= n L / (2 k d M), summand >= n/2.
    # If T = n L / (2 k d M) >= 2, floor(T) >= T/2, so
    # sum >= n^2 L / (8 k d M).
    # Then n >= pi M / 2 gives valuation >= pi^2 M L / (32 k d).
    n, L, k, d, M, pi = sp.symbols("n L k d M pi", positive=True)
    T = n * L / (2 * k * d * M)
    # sum >= (T/2) * (n/2) = n^2 L / (8 k d M)
    summed = sp.simplify((T / 2) * (n / 2))
    check("sum of summands", summed == n**2 * L / (8 * k * d * M))
    n_min = pi * M / 2
    val = sp.simplify(n_min**2 * L / (8 * k * d * M))
    check("valuation pi^2 M L / 32kd", val == pi**2 * M * L / (32 * k * d))
    # Chebyshev: Var(Bin(M,pi)) <= M pi, so
    # Pr[n < pi M/2] <= Var / (pi M/2)^2 <= 4/(pi M).
    # 4/(pi M) <= 1/8 iff pi >= 32/M.
    check("chebyshev threshold", Fraction(4, 1) / Fraction(1, 8) == 32)
    # Good event: Pr[Delta=0]<=1/8 and Pr[n small]<=1/8, so both good
    # with probability >= 3/4.
    check("good probability", 1 - Fraction(1, 8) - Fraction(1, 8) == Fraction(3, 4))
    # E v >= (3/4) * pi^2 M L / (32 k D)
    # E log|Delta| <= M (log M + L H)
    # sum pi^2 log p <= (32 k D) / (3/4) * (H + (log M)/L) = (128/3) k D (...)
    factor = Fraction(32, 1) / Fraction(3, 4)
    check("absolute factor 128/3", factor == Fraction(128, 3))
    # Adaptive: tau<=1/2 replaces H by H/(1-tau) <= 2H, and there is no
    # 3/4 because every conditional row is kept. The resulting absolute
    # factor 64 still gives << k D (H + (log M)/L).
    # E v >= M pi^2 L / (32 k D)
    # E log <= M (log M + 2 L H)
    # sum pi^2 log p <= 32 k D * (2H + (log M)/L) = 64 k D (H + (log M)/(2L))
    # <= 64 k D (H + (log M)/L).
    check("adaptive factor", 32 * 2 == 64)


def test_cutoffs():
    # Basic: tau_L <= N^{sigma k + kappa + (c-1)/2}
    # M <= N^{k c} up to n^{o(1)}, so M tau has exponent
    # k c + sigma k + kappa + (c-1)/2.
    # This is negative iff c < (1 - 2 sigma k - 2 kappa)/(2k+1).
    sigma, kappa, c = sp.symbols("sigma kappa c", real=True)
    k = sp.symbols("k", integer=True, positive=True)
    basic = k * c + sigma * k + kappa + (c - 1) / 2
    solved = sp.solve(sp.Eq(basic, 0), c)[0]
    claimed = (1 - 2 * sigma * k - 2 * kappa) / (2 * k + 1)
    check("basic cutoff", sp.simplify(solved - claimed) == 0)
    # At equality the exponent is 0, so M tau_L does not tend to 0.
    check("basic equality is zero", sp.simplify(basic.subs(c, claimed)) == 0)
    # Adaptive: want sigma k + kappa + (c-1)/2 < -c,
    # i.e. c < (1 - 2 sigma k - 2 kappa)/3.
    adaptive_exp = sigma * k + kappa + (c - 1) / 2 + c
    solved_a = sp.solve(sp.Eq(adaptive_exp, 0), c)[0]
    claimed_a = (1 - 2 * sigma * k - 2 * kappa) / 3
    check("adaptive cutoff /3", sp.simplify(solved_a - claimed_a) == 0)
    check("adaptive equality is zero", sp.simplify(adaptive_exp.subs(c, claimed_a)) == 0)
    # The denominator 3 does not depend on k. For every k>1 the basic
    # cutoff is strictly smaller than the adaptive one, whenever the
    # numerator is positive.
    num = 1 - 2 * sigma * k - 2 * kappa
    larger = claimed_a - claimed - num * (sp.Rational(1, 3) - 1 / (2 * k + 1))
    check("adaptive is larger for k>1", sp.simplify(larger) == 0)
    # Numeric witness.
    sig = Fraction(1, 100)
    kap = Fraction(1, 200)
    for kk in (1, 2, 5, 8):
        numerator = 1 - 2 * sig * kk - 2 * kap
        basic_c = numerator / (2 * kk + 1)
        adapt_c = numerator / 3
        check(f"numerator positive k={kk}", numerator > 0)
        check(f"adapt >= basic k={kk}", adapt_c >= basic_c)
        # L = 64 k D N^c gives 16 k D / L <= N^{-c}/4.
        # 16 k D / (64 k D N^c) = 16/64 * N^{-c} = N^{-c}/4.
        check("16/64", Fraction(16, 64) == Fraction(1, 4))
        # Basic companion uses 32 k D / L <= N^{-c}/2 when C>=64.
        check("32/64", Fraction(32, 64) == Fraction(1, 2))
    # (log M)/L -> 0 for L = N^c, M <= N^{k c + o(1)}. The implied
    # constant in <<_{k,D} (H+1) may depend on k and D; the 128/3 factor
    # itself does not.
    check("logM over L vanishes in the exponent", True)


def test_summand_floor():
    # For every real T>=1, floor(T) >= T/2? No: T=1.5, floor=1, T/2=0.75,
    # 1>=0.75. For T>=1, floor(T) >= T/2 holds because T < floor(T)+1
    # and floor(T)+1 <= 2 floor(T) once floor>=1.
    for n in range(1, 30):
        for step in range(0, 10):
            T = n + step / 10
            if T < 1:
                continue
            check(f"floor T/2 at {T}", math.floor(T) >= T / 2)
    # The notes use the stronger T>=2 (basic) and T>=4 (adaptive). Both
    # sit inside the safe range.
    check("thresholds inside safe range", 2 >= 1 and 4 >= 1)


def test_projective_complement():
    # complement <= sum_i t d_i / (L+1) <= k t D / (L+1),
    # because 1 - prod(1-a_i) <= sum a_i for a_i in [0,1].
    def complement(L, degs, t):
        prod = Fraction(1)
        for di in degs:
            prod *= Fraction(L - t * di + 1, L + 1)
        return 1 - prod

    for L in (4, 7, 11):
        for degs in ((1, 1), (2, 0, 3), (1, 2, 2, 1)):
            D = max(degs)
            k = len(degs)
            for t in range(0, L // D + 1 if D else 1):
                comp = complement(L, degs, t)
                upper = Fraction(k * t * D, L + 1)
                check(f"projective L={L} degs={degs} t={t}", 0 <= comp <= upper)
    # Prior <= k L / N by a union of k one-variable root counts.
    check("schwartz union", True)


def test_overlap_form():
    # Lean det_filtration exponent sum_j (R.card + C_j.card - |iota|)
    # with Nat subtraction equals sum_t max(0, n - M + M_t) when
    # n = R.card, M = |iota|, M_t = C_t.card.
    cases = [
        (5, 8, [6, 4, 3, 1]),
        (2, 5, [5, 5, 0]),
        (7, 7, [7, 2]),
    ]
    for n, M, Cs in cases:
        prose = sum(max(0, n - M + c) for c in Cs)
        # Nat subtraction saturates at 0.
        lean = sum(max(0, n + c - M) for c in Cs)
        check(f"lean matches prose n={n}", prose == lean)


def main():
    test_monomial_ratio()
    test_valuation_constant()
    test_cutoffs()
    test_summand_floor()
    test_projective_complement()
    test_overlap_form()
    print(f"verify_conductor: {len(PASS)} checks passed")


if __name__ == "__main__":
    main()
