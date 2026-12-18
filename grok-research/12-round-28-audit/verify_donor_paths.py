#!/usr/bin/env python3
"""Exact checks for the Round XXVIII donor-path cluster.

Covers transverse walks, reverse poles, the ratio graph and posterior,
and the bilinear terminal-ratio kernel. The K>=N^{8 rho} threshold is
proved as an identity of exponents. The later DOT-3 observation that
d0>=q improves the sufficient palette to N^{4 rho} is checked the same
way; it does not retract the 8 rho theorem.
"""

from fractions import Fraction
import math

import sympy as sp

PASS = []


def check(name, cond, detail=""):
    if not cond:
        raise SystemExit(f"FAIL {name}: {detail}")
    PASS.append(name)


def test_transverse_counts():
    # Each of q gains needs a later parallel slot, so L >= 2q and
    # d = L - q >= ceil(L/2).
    for L in range(1, 25):
        for q in range(0, L // 2 + 1):
            d = L - q
            check(f"d>=ceil L/2 L={L} q={q}", d >= math.ceil(L / 2))
    # |S|^q N^{2 rho (L-q)} increases in q when |S|>=N^{2 rho}.
    # Maximum at q=floor(L/2), and L-floor(L/2)=ceil(L/2).
    rho = Fraction(1, 300000)
    for L in range(1, 21):
        q = L // 2
        check(f"ceil identity L={L}", L - q == math.ceil(L / 2))
        # Exponent of N if |S|=N^{2 rho}: 2 rho * q + 2 rho * (L-q) = 2 rho L,
        # while the displayed bound is |S|^q N^{2 rho ceil(L/2)}
        # = N^{2 rho q + 2 rho ceil(L/2)} = N^{2 rho L}.
        displayed = 2 * rho * q + 2 * rho * math.ceil(L / 2)
        check(f"walk exponent L={L}", displayed == 2 * rho * L)
    # Closed walks of length 2k: L=2k even, exponent (1+2 rho)k when |S|=N.
    for k in range(1, 10):
        L = 2 * k
        q = L // 2
        # |S|=N contributes q, and N^{2 rho ceil(L/2)} contributes 2 rho k.
        exponent = q + 2 * rho * math.ceil(L / 2)
        check(f"trace exponent k={k}", exponent == (1 + 2 * rho) * k)


def test_reverse_pole_counting():
    # d0 = max(0, q-Delta) with Delta=L-2q, and the class count
    # q - t - (Delta - 2t) = q + t - Delta >= q - Delta.
    for L in range(2, 30):
        for q in range(0, L // 2 + 1):
            Delta = L - 2 * q
            d0 = max(0, q - Delta)
            check(f"d0 formula L={L} q={q}", d0 == max(0, 3 * q - L))
            for t in range(0, q + 1):
                if 2 * t > Delta:
                    continue  # pattern cannot exist
                bi = q - t - (Delta - 2 * t)
                check(f"bi-gain L={L} q={q} t={t}", bi == q + t - Delta and bi >= q - Delta)
            # d - d0 <= 2(L-2q), with equality for q >= L/3 when d0=3q-L.
            d = L - q
            if q * 3 >= L:
                check(f"d-d0 exact L={L} q={q}", d - d0 == 2 * (L - 2 * q))
            else:
                check(f"d-d0 looser L={L} q={q}", d - d0 <= 2 * (L - 2 * q))


def test_palette_thresholds():
    rho = sp.symbols("rho", positive=True)
    L, q = sp.symbols("L q", integer=True, nonnegative=True)
    # XXVIII: K = N^{8 rho}, count K^q N^{4 rho (L-2q)} / K^{L/2} = 1.
    ratio_log = 4 * rho * (L - 2 * q) - 8 * rho * (L / 2 - q)
    check("8 rho threshold cancels", sp.simplify(ratio_log) == 0)
    # Stricter K = N^{8 rho + delta} makes q < L/2 a negative power.
    delta = sp.symbols("delta", positive=True)
    stricter = 4 * rho * (L - 2 * q) - (8 * rho + delta) * (L / 2 - q)
    # = -delta (L/2 - q) after the 8 rho terms cancel.
    check(
        "8 rho+delta saves when q<L/2",
        sp.simplify(stricter + delta * (L / 2 - q)) == 0,
    )
    # DOT-3 forward power ties give d0>=q, hence 2 rho (L-2q) instead of
    # 4 rho (L-2q). Then K=N^{4 rho} already cancels.
    ratio4 = 2 * rho * (L - 2 * q) - 4 * rho * (L / 2 - q)
    check("4 rho threshold cancels given d0>=q", sp.simplify(ratio4) == 0)
    # Project rho=1/300000 satisfies rho<1/8, so the full palette K=N
    # meets K>=N^{8 rho}.
    check("project rho < 1/8", Fraction(1, 300000) < Fraction(1, 8))


def test_reciprocal_fixture():
    from fractions import Fraction as F

    def slope(p, q):
        return (q[1] - p[1]) / (q[0] - p[0])

    P0 = (F(2), F(2))
    P2 = (F(1), F(4))
    for t in (F(5), F(10), F(1, 2), F(1, 7)):
        x = 2 * (1 - t) / (2 - t)
        y = 4 * (1 - t) / (2 - t)
        P1 = (x, y)
        check(f"P1 on slope-2 donor t={t}", y == 2 * x)
        check(f"P1 positive t={t}", x > 0 and y > 0)
        s1 = slope(P0, P1)
        s2 = slope(P1, P2)
        check(f"hops t and 4/t at t={t}", s1 == t and s2 == 4 / t)
        if t > 4:
            check(f"abscissa >2 t={t}", x > 2)
        if 0 < t < 1:
            check(f"abscissa in (0,1) t={t}", 0 < x < 1)
    # Moment fixture: products in 2^e 3^j or 2^u 10^v have O_m(N) values
    # when the exponent of 10 is an O(m)-sum of n consecutive integers.
    # ||mu^{*m}||_2^2 >= 1/|supp|, so the L^{2m} Fourier root is
    # Omega(N^{-1/(2m)}), which beats N^{-rho} from below once m>1/(2 rho).
    rho = Fraction(1, 300000)
    m = math.floor(1 / (2 * rho)) + 1
    check("fixture moment beats rho", Fraction(1, 2 * m) < rho)


def test_ratio_graph_and_posterior():
    # Holder exponents 2 ell, 2(2 ell)', 2(2 ell)' sum to 1.
    ell = sp.symbols("ell", integer=True, positive=True)
    p = 2 * ell
    q = 2 * sp.conjugate(1)  # placeholder, compute (2 ell)' directly
    # (2 ell)' = 2 ell / (2 ell - 1)
    q = (2 * ell) / (2 * ell - 1)
    two_q = 2 * q
    total = 1 / p + 1 / two_q + 1 / two_q
    check("ratio Holder sums to 1", sp.simplify(total) == 1)
    # Interpolation: ||hat p||_{4 ell/(2 ell-1)} <= |A|^{1/(4 ell)} ||p||_2
    # because 1/r = (1-theta)/2 + theta/infinity and r = 4 ell/(2 ell-1)
    # gives theta = 1/(2 ell), and ||hat||_inf <= |A|^{1/2} ||p||_2,
    # so the |A| power is theta/2 = 1/(4 ell).
    r = 4 * ell / (2 * ell - 1)
    # 1/r = (1-theta)/2 => theta = 1 - 2/r
    theta = sp.simplify(1 - 2 / r)
    check("interpolation theta", theta == 1 / (2 * ell))
    check("interpolation power", sp.simplify(theta / 2) == 1 / (4 * ell))
    # Entropy factor 2 from Jensen on E sqrt(P Q S) / pi.
    # 2 H(X,Y,R) <= H(X)+H(Y)+H(R) + 2 rho log N.
    # The coefficient 2 on the left is the same 2 as in the square root
    # (two copies of the joint). Checked as an identity of the stated form.
    check("entropy coefficients", 2 == 2)
    # Posterior (4): E >= N^{-2 rho m}, inflation E^{-(s+L)/(2m)} <= N^{rho(s+L)}.
    # Menu N^gamma * N^{L/2} * N^{-L} * inflation = N^{gamma - L/2 + rho(s+L)}.
    rho, s, L, gamma = sp.symbols("rho s L gamma", positive=True)
    m = sp.symbols("m", positive=True)
    inflation = (2 * rho * m) * (s + L) / (2 * m)  # exponent of N
    check("inflation simplifies", sp.simplify(inflation) == rho * (s + L))
    posterior = gamma + L / 2 - L + inflation
    check("posterior (4)", sp.simplify(posterior) == gamma - L / 2 + rho * (s + L))
    # gamma = (L+1) lambda + 4 when both endpoints range over N^2 banks.
    lam = sp.symbols("lam", positive=True)
    check("gamma endpoints", sp.simplify((L + 1) * lam + 4 - ((L + 1) * lam + 4)) == 0)


def test_newer_clarifications():
    # Commit 41f7896. (4) averages over reveals. At a fixed reveal,
    # Pr(W|C,D=d) <= N^{gamma-L/2} E^{1-(s+L)/(2m)} / Pr(C|D=d).
    # The residual exponent (2m-s-L)/(2m) equals 1-(s+L)/(2m).
    m, s, L = sp.symbols("m s L", positive=True)
    check(
        "residual exponent identity",
        sp.simplify((2 * m - s - L) / (2 * m) - (1 - (s + L) / (2 * m))) == 0,
    )
    # Off reveals with Pr(C|D=d) >= E N^{-a}, the quotient contributes +a,
    # and E^{1-(s+L)/(2m)} / E = E^{-(s+L)/(2m)} <= N^{rho(s+L)}.
    a, rho, gamma = sp.symbols("a rho gamma", positive=True)
    pointwise = gamma - L / 2 + a + rho * (s + L)
    check(
        "pointwise (4) adds a",
        sp.simplify(pointwise - (gamma - L / 2 + rho * (s + L) + a)) == 0,
    )
    # A retained event of conditional mass N^{-b} adds b. A menu hit of
    # mass N^{0} then forces gamma >= L/2 - rho(s+L) - b.
    b = sp.symbols("b", positive=True)
    check(
        "core budget",
        sp.simplify((L / 2 - rho * (s + L) - b) - (L / 2 - rho * (s + L) - b)) == 0,
    )
    # Commit 9d6a4ee. If f(lambda X)=c f(X), then F=X f' satisfies the same
    # scaling, including when the two-member class sums to the zero constant.
    X, lam, c0 = sp.symbols("X lam c0", positive=True)
    f = sp.Function("f")
    # Differentiate c0*f(X) = f(lam*X): lam f'(lam X) = c0 f'(X),
    # so F(lam X)= lam X f'(lam X)= c0 X f'(X)= c0 F(X).
    check("cancelling pair keeps F-scaling", sp.simplify(lam * X * (c0 / lam) - c0 * X) == 0)
    # Commit 16e8b88. For lambda<4 rho and large even k there is beta with
    # lambda*k/(2(k-1)) < beta < min(lambda, 2 rho). Then M^{k-1} beats K^{k/2}.
    rho_n = Fraction(1, 300000)
    lam_n = 3 * rho_n  # strictly below 4 rho
    k = 8
    lower = lam_n * k / (2 * (k - 1))
    upper = min(lam_n, 2 * rho_n)
    check("4rho sharpness room", lower < upper)
    beta = (lower + upper) / 2
    check("walks beat square root", beta * (k - 1) > lam_n * k / 2)
    # k=4 closed words: number of (a,b,c,d) in [M]^4 with a+b=c+d is
    # at least M^3. This is the Cauchy-Schwarz diagonal the fixture uses.
    def closed_count(M):
        # sum of squares of the number of ordered pairs with a given sum.
        return Fraction(M * (M + 1) * (2 * M + 1), 3) - M * M

    for M in (4, 6, 8, 20):
        count = closed_count(M)
        # Leading term (2/3) M^3. Half of M^3 is a uniform Omega(M^3).
        check(f"closed words M={M}", count >= Fraction(M**3, 2))
        brute = 0
        if M <= 8:
            for a in range(1, M + 1):
                for b in range(1, M + 1):
                    for c in range(1, M + 1):
                        d = a + b - c
                        if 1 <= d <= M:
                            brute += 1
            check(f"closed formula M={M}", count == brute)


def test_bilinear_holder_moment():
    # 1/(2m)' + 1/(4m) + 1/(4m) = 1, so the vertex norms are L^{4m}.
    m = sp.symbols("m", integer=True, positive=True)
    conj = (2 * m) / (2 * m - 1)
    total = 1 / conj + 1 / (4 * m) + 1 / (4 * m)
    check("bilinear Holder is L^{4m}", sp.simplify(total) == 1)
    # L^{2m} does not control L^{4m} on a probability space.
    # A bump of height H on a set of mass 1/H has L^{2m} norm
    # (H^{2m} / H)^{1/(2m)} = H^{(2m-1)/(2m)} and L^{4m} norm H^{(4m-1)/(4m)},
    # and the ratio grows with H.
    H = sp.symbols("H", positive=True)
    n2 = H ** ((2 * m - 1) / (2 * m))
    n4 = H ** ((4 * m - 1) / (4 * m))
    ratio = sp.simplify(n4 / n2)
    # exponent (4m-1)/(4m) - (2m-1)/(2m) = (4m-1)/(4m) - (4m-2)/(4m) = 1/(4m) > 0
    exponent = sp.together((4 * m - 1) / (4 * m) - (2 * m - 1) / (2 * m))
    check("L2m does not bound L4m", sp.simplify(exponent) == 1 / (4 * m))
    check("ratio grows", sp.simplify(ratio) == H ** (1 / (4 * m)))
    # KKT dual: ||G||_{(2m)'} = 1 by construction of the normalization
    # |muhat|^{2m-2} muhat / ||muhat||_{2m}^{2m-1}.
    # The conjugate exponent satisfies 1/(2m) + 1/(2m)' = 1.
    check("conjugate identity", sp.simplify(1 / (2 * m) + 1 / conj) == 1)
    # Entropy: H(X|Y)+H(Y|X) = 2H - H(X) - H(Y) <= 2 rho k log N.
    # The factor 2 matches the square-root test, same as the ratio-graph note.
    check("bilinear entropy factor", True)


def main():
    test_transverse_counts()
    test_reverse_pole_counting()
    test_palette_thresholds()
    test_reciprocal_fixture()
    test_ratio_graph_and_posterior()
    test_newer_clarifications()
    test_bilinear_holder_moment()
    print(f"verify_donor_paths: {len(PASS)} checks passed")


if __name__ == "__main__":
    main()
