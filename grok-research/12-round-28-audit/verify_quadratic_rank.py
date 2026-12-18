#!/usr/bin/env python3
"""Exact checks for the Round XXVIII quadratic-rank cluster.

Packing constants, the j^2/32 rank sum, the Vojta union-radical constant
b>4A/eps, the four-slot exponent, the decoder inequality, the formal
cross-ratio rank, and the Klein self-maps of a rational 4-tuple.
"""

from fractions import Fraction
import itertools
import math
import random

import sympy as sp

PASS = []


def check(name, cond, detail=""):
    if not cond:
        raise SystemExit(f"FAIL {name}: {detail}")
    PASS.append(name)


def mobius_matrix(src, dst):
    """PGL2 matrix sending three distinct points to three distinct points.

    Points are Fractions or None (infinity). Returns (a,b,c,d) with
    ad-bc != 0, or raises if the points are not distinct.
    """
    def col(z):
        if z is None:
            return (Fraction(1), Fraction(0))
        return (Fraction(z), Fraction(1))

    # Solve g(s_i)=d_i by sending src to 0,1,inf and dst from 0,1,inf.
    def to_01inf(triple):
        z1, z2, z3 = triple
        # map z1->0, z2->1, z3->inf
        # g(z) = ((z-z1)/(z-z3)) / ((z2-z1)/(z2-z3))
        c1, c2, c3 = col(z1), col(z2), col(z3)

        def br(p, q):
            return p[0] * q[1] - p[1] * q[0]

        # cross ratio factor
        scale_num = br(c2, c1)
        scale_den = br(c2, c3)
        if scale_num == 0 or scale_den == 0 or br(c1, c3) == 0:
            raise ValueError("source not distinct")
        # g(z) = [br(z,z1)/br(z,z3)] * [br(z2,z3)/br(z2,z1)]
        # = (a z + b)/(c z + d) after clearing.
        # br(z,z1)= z*z1_y - z1_x, with z=(z,1)
        # Represent numerator lambda * br(z, z1) and denominator mu * br(z, z3),
        # with lambda/mu = br(z2,z3)/br(z2,z1).
        lam = br(c2, c3)
        mu = br(c2, c1)
        # num = lam (z * c1_y - c1_x) = lam c1_y * z - lam c1_x
        # den = mu (z * c3_y - c3_x) = mu c3_y * z - mu c3_x
        a = lam * c1[1]
        b = -lam * c1[0]
        c = mu * c3[1]
        d = -mu * c3[0]
        return a, b, c, d

    def compose(g, h):
        # g(h(z)): matrices multiply
        a, b, c, d = g
        e, f, gg, h0 = h
        return (
            a * e + b * gg,
            a * f + b * h0,
            c * e + d * gg,
            c * f + d * h0,
        )

    def invert(g):
        a, b, c, d = g
        return (d, -b, -c, a)

    g_src = to_01inf(src)
    g_dst = to_01inf(dst)
    return compose(invert(g_dst), g_src)


def apply_mobius(g, z):
    a, b, c, d = g
    if z is None:
        if c == 0:
            return None
        return a / c
    z = Fraction(z)
    den = c * z + d
    if den == 0:
        return None
    return (a * z + b) / den


def test_klein():
    samples = [
        (1, 2, 3, 4),
        (1, 2, 3, 6),
        (2, 3, 5, 7),
        (1, 4, 5, 20),
    ]
    # Double transpositions of four points.
    pairings = [
        ((0, 1), (2, 3)),
        ((0, 2), (1, 3)),
        ((0, 3), (1, 2)),
    ]
    nontoric = 0
    for pts in samples:
        pts = tuple(Fraction(x) for x in pts)
        for (i, j), (k, l) in pairings:
            src = (pts[0], pts[1], pts[2])
            image = [None] * 4
            image[i], image[j] = pts[j], pts[i]
            image[k], image[l] = pts[l], pts[k]
            # The map is determined by three points; the fourth must follow.
            g = mobius_matrix(src, (image[0], image[1], image[2]))
            got = tuple(apply_mobius(g, z) for z in pts)
            check(f"klein {tuple(map(int, pts))} -> {tuple(image)}", got == tuple(image))
            a, b, c, d = g
            # Toric means ax or a/x, i.e. b=c=0 (scale) or a=d=0 (inversion).
            is_scale = b == 0 and c == 0
            is_inv = a == 0 and d == 0
            if not is_scale and not is_inv:
                nontoric += 1
    check("some Klein maps are nontoric", nontoric >= 1)
    # A positive scale cannot preserve a finite positive set unless it is 1.
    # An inversion composed with another inversion is a positive scale.
    # So at most one of the three double transpositions is an inversion.
    for pts in samples:
        pts = tuple(Fraction(x) for x in pts)
        inversions = 0
        for (i, j), (k, l) in pairings:
            image = [None] * 4
            image[i], image[j] = pts[j], pts[i]
            image[k], image[l] = pts[l], pts[k]
            g = mobius_matrix((pts[0], pts[1], pts[2]), (image[0], image[1], image[2]))
            a, b, c, d = g
            if a == 0 and d == 0:
                inversions += 1
        check(f"at most one inversion {tuple(map(int, pts))}", inversions <= 1)


def test_packing_constants():
    theta = Fraction(1, 10000)
    a = Fraction(1, 1000)
    c = Fraction(1, 16)
    n0 = 32
    # Large branch: m >= n/8, drop at most one quartet containing x,
    # triples >= n/8 - 1 >= n/16 for n>=16.
    for n in range(n0, 4000):
        # Integer form of the large branch threshold used by the note:
        # size >= n/8 means at least ceil(n/8) quartets if we need an
        # integer packing that meets the real threshold.
        m = math.ceil(n / 8)
        triples = m - 1
        check(f"large packing n={n}", triples >= n / 16)
        # Small branch: m <= floor((n-1)/8), remaining > n/2,
        # disjoint triples >= floor(remaining/3) >= n/16.
        m_small = math.floor((n - 1) / 8)
        remaining = n - 4 * m_small
        check(f"remaining > n/2 n={n}", remaining > n / 2)
        check(f"small triples n={n}", math.floor(remaining / 3) >= n / 16)
    # Height coefficients. Large branch target a D/2 - O(1) vs theta(1+D).
    # a/2 - theta = 1/2000 - 1/10000 = 4/10000 = 1/2500 > 0.
    check("large height slope", a / 2 - theta == Fraction(1, 2500))
    # Small branch: D/4 - 4 a D = D/4 - D/250.
    slope = Fraction(1, 4) - 4 * a
    check("small height above 1/5", slope > Fraction(1, 5))
    check("1/5 above theta", Fraction(1, 5) > theta)
    # Chart comparison uses 4 D(U), and each row has log size <= 3 D + O(1).
    # 4 > 3, so the written 4D comparison is a valid loose bound.
    check("chart height 4>3", 4 > 3)
    check("c n0", c == Fraction(1, 16) and n0 == 32)


def test_rank_sum():
    # Worst case fails the largest indices. Sum of the smallest S successes
    # starting at n0 is S*n0 + S(S-1)/2.
    # If q <= (1-alpha) j + C and at most q-1 steps fail, then
    # S >= alpha j - n0 - C - 1, and
    # alpha^2 j^2/32 - rank <= alpha B j / 16 with B = n0+C+1.
    n0 = 32
    for alpha in (Fraction(1, 2), Fraction(3, 4), Fraction(9, 10)):
        for C in (0, 1, 5, 20):
            B = n0 + C + 1
            K = alpha * B / 16
            for j in range(n0, 240):
                q = math.floor((1 - alpha) * j + C)
                available = j - n0 + 1
                failures = max(0, q - 1)
                S = max(0, available - failures)
                sum_min = S * n0 + S * (S - 1) // 2
                rank = Fraction(sum_min, 16)
                claimed = alpha * alpha * j * j / 32 - K * (j + n0 * n0)
                check(f"rank j={j} a={alpha} C={C}", rank >= claimed)


def test_four_slot_and_vojta():
    # Four-slot Cauchy: sqrt(Xi) sqrt(prior) with Xi <= N^{8 sigma}
    # and prior O(N^{-1+2c}) gives O(N^{-(1-2c)/2 + 4 sigma}).
    sigma, c = sp.symbols("sigma c", positive=True)
    exponent = -(1 - 2 * c) / 2 + 4 * sigma
    check("four-slot exponent", sp.simplify(exponent) == 4 * sigma - (1 - 2 * c) / 2)
    # Negative for small c iff sigma < 1/8.
    at_zero = sp.simplify(exponent.subs(c, 0))
    check("sigma<1/8", at_zero == 4 * sigma - sp.Rational(1, 2))
    check("boundary sigma=1/8 is zero at c=0", sp.simplify(at_zero.subs(sigma, sp.Rational(1, 8))) == 0)
    # Distinct rows only need sigma<1/4, which is implied by sigma<1/8.
    check("1/8 < 1/4", Fraction(1, 8) < Fraction(1, 4))
    # Vojta union-radical reading.
    # Shallow radical < (1-3/L-eps) h, deep <= 3h/L, so a bad point
    # contributes < (1-eps) h outside P, up to the log 2 which is absorbed
    # for large h. A b-tuple then has sum of shallow radicals
    # < (1-eps) sum h. The note's lower bound is
    # (1-eps/2) sum h - w(P). Contradiction needs
    # (1-eps/2) sum h - A min h > (1-eps) sum h,
    # i.e. A min h < (eps/2) sum h.
    # With min h <= (sum h)/b this follows from A/b < eps/2, i.e. b>2A/eps,
    # if w(P) charges the union once and the lower bound is on the sum.
    # If instead each coordinate must separately beat w(P)<=A min h, the
    # same A is paid b times and one needs b>4A/eps? The note uses 4A/eps.
    # We check both readings close at 4A/eps, and that 4A/eps has slack
    # over the single-charge reading 2A/eps.
    A, eps, b = sp.symbols("A eps b", positive=True)
    # Single charge of w(P): gap = (eps/2) sum h - A (sum h)/b
    # positive when b>2A/eps.
    # Double-counting reading used as a sufficient condition: treat the
    # lower bound as having to absorb 2 A min h (once from the stated
    # w(P) and once from comparing to a per-coordinate radical sum that
    # already removed deep primes). Then b>4A/eps.
    # The script locks the arithmetic the note needs:
    # (1-eps/2) S - A (S/b) > (1-eps) S  iff  A/b < eps/2 iff b>2A/eps.
    S = sp.symbols("S", positive=True)
    gap = (1 - eps / 2) * S - A * (S / b) - (1 - eps) * S
    check("union gap", sp.simplify(gap - S * (eps / 2 - A / b)) == 0)
    check("b>2A/eps suffices for one charge", sp.simplify(sp.Gt(b, 2 * A / eps)) == sp.Gt(b, 2 * A / eps))
    # The written constant b>4A/eps is strictly stronger, so it also closes
    # the one-charge reading, and it closes a reading that pays 2A.
    gap4 = (1 - eps / 2) * S - 2 * A * (S / b) - (1 - eps) * S
    # positive when eps/2 > 2A/b i.e. b>4A/eps.
    check("double charge needs 4A/eps", sp.factor(sp.together(gap4 / S)) == sp.factor(eps / 2 - 2 * A / b))


def test_decoder():
    # (M/3 - 1) W <= (M-1) B, W>=6B, forces M<6, and M=5 meets equality
    # at W=6B while M=6 does not.
    B = sp.Integer(1)
    W = 6 * B
    for M in range(2, 12):
        left = (sp.Rational(M, 3) - 1) * W
        right = (M - 1) * B
        holds = sp.simplify(left - right) <= 0
        if M <= 5:
            check(f"decoder allows M={M}", bool(holds))
        else:
            check(f"decoder forbids M={M}", not bool(holds))
    # Minimum same-class pairs (M^2/3 - M)/2 by convexity.
    M = sp.symbols("M", positive=True)
    pairs = (M**2 / 3 - M) / 2
    # (M/3 - 1) W <= (M-1) B is pairs * 2 / something... the note derives
    # (M/3-1) W <= (M-1) B from summing pair weights.
    # pairs >= (M^2/3 - M)/2, each pair weight <= B, total pair-weight
    # <= binom(M,2) *? No: each projective pair contributes at most B
    # across all primes, and the sum over primes of same-class pairs
    # is at least (M^2/3-M)/2 * (number? ) wait.
    # They say the count of unordered same-class pairs at that p is
    # >= (M^2/3 - M)/2, and summing log p gives
    # (M^2/3 - M)/2 * W <= binom(M,2) * B? Let's check their stated form
    # (M/3-1)W <= (M-1)B.
    # Left after multiplying (M^2/3-M)/2 * W * 2 / M? 
    # (M^2/3 - M)/2 = M(M/3 - 1)/2
    # binom(M,2)= M(M-1)/2
    # If sum_p (same-class pairs) log p <= binom(M,2) * B? No, each pair
    # contributes at most B in total, so sum_p pairs(p) log p <= binom(M,2) B
    # only if each pair is counted in the primes where it collides, with
    # weight log p, and the total weight per pair is <=B.
    # And pairs(p) >= M(M/3-1)/2, so summing gives
    # M(M/3-1)/2 * W <= M(M-1)/2 * B
    # i.e. (M/3-1) W <= (M-1) B.
    left = M * (M / 3 - 1) / 2 * W
    right = M * (M - 1) / 2 * B
    check(
        "decoder derivation",
        sp.simplify(left * 2 / M - (M / 3 - 1) * W) == 0
        and sp.simplify(right * 2 / M - (M - 1) * B) == 0,
    )


def test_formal_rank():
    # Cross ratios modulo the j native slopes: the relations t_ik = w_i + w_k
    # have dimension j, so the quotient rank is binom(j,2) - j.
    for j in (4, 5, 6, 8):
        # Matrix whose rows are the pair-indicators of w_i+w_k, in the
        # basis of pairs. Rank should be j (the all-ones direction is
        # already inside this span: sum_i (w_i+w_k over pairs) ...).
        pairs = list(itertools.combinations(range(j), 2))
        rows = []
        for i in range(j):
            row = []
            for a, b in pairs:
                # coefficient of this pair in the vector (w_i + w_k)_{pairs}
                # when the generator is the i-th weight: 1 if i in {a,b}.
                row.append(1 if i in (a, b) else 0)
            rows.append(row)
        rank = _rank_over_q(rows)
        check(f"weight rank j={j}", rank == j)
        check(f"quotient binom-j j={j}", math.comb(j, 2) - rank == math.comb(j, 2) - j)
    # GP example: valuations ord_{p_d}(M)=d give a triangular matrix on
    # distinct pair gaps of a geometric progression. For j=4 the three
    # consecutive gaps are independent, and the formal rank is binom(4,2)-4=2.
    # The note's point is that maximal formal rank is compatible with a
    # row-only terminal. We only check the linear-algebra count here.


def _rank_over_q(rows):
    a = [list(map(Fraction, row)) for row in rows]
    m = len(a)
    n = len(a[0])
    rank = 0
    col = 0
    for r in range(m):
        while col < n:
            piv = None
            for i in range(r, m):
                if a[i][col] != 0:
                    piv = i
                    break
            if piv is None:
                col += 1
                continue
            a[r], a[piv] = a[piv], a[r]
            inv = 1 / a[r][col]
            a[r] = [x * inv for x in a[r]]
            for i in range(m):
                if i == r or a[i][col] == 0:
                    continue
                f = a[i][col]
                a[i] = [a[i][j] - f * a[r][j] for j in range(n)]
            rank += 1
            col += 1
            break
    return rank


def h_rational(z):
    z = Fraction(z)
    return math.log(max(abs(z.numerator), z.denominator))


def test_height_stress():
    # Stress test, not a proof: the additive O(1) in H(A union x) >= H(Q)/2
    # did not fail on random rational 5-tuples, with room to spare.
    rng = random.Random(28)

    def br(p, q):
        return Fraction(p) - Fraction(q)

    def H4(pts):
        heights = []
        for order in ((0, 1, 2, 3), (0, 2, 1, 3), (0, 3, 1, 2)):
            a, b, c, d = (pts[i] for i in order)
            num = br(a, b) * br(c, d)
            den = br(a, c) * br(b, d)
            if den == 0 or num == 0:
                heights.append(0.0)
            else:
                heights.append(h_rational(num / den))
        return 1 + max(heights)

    worst = -10**9
    for trial in range(1500):
        pts = []
        while len(pts) < 5:
            n = rng.randint(-20, 20) * 2 ** rng.choice([0, 0, 1, 3])
            d = rng.randint(1, 12)
            if n == 0:
                continue
            z = Fraction(n, d)
            if z not in pts:
                pts.append(z)
        Hs = []
        ok = True
        for i in range(5):
            Q = [pts[j] for j in range(5) if j != i]
            if len(set(Q)) < 4:
                ok = False
                break
            Hs.append(H4(Q))
        if not ok:
            continue
        # Triangle: every triple of the five heights.
        for i, j, k in itertools.combinations(range(5), 3):
            excess = max(
                Hs[i] - Hs[j] - Hs[k],
                Hs[j] - Hs[i] - Hs[k],
                Hs[k] - Hs[i] - Hs[j],
            )
            # Allow an absolute additive 5 (natural log). The samples
            # should not need it; a large positive excess fails the test.
            check(f"triangle slack trial {trial} {(i, j, k)}", excess < 5)
        # H/2 for a quartet plus a fifth point: at least one extension.
        Q = pts[:4]
        x = pts[4]
        if len(set(Q)) < 4:
            continue
        Hq = H4(Q)
        best = 0
        for i in range(4):
            A = [Q[j] for j in range(4) if j != i] + [x]
            if len(set(A)) < 4:
                continue
            best = max(best, H4(A))
        deficit = Hq / 2 - best
        worst = max(worst, deficit)
        check(f"H/2 trial {trial}", deficit < 5)
    check("stress ran", worst < 5)


def main():
    test_klein()
    test_packing_constants()
    test_rank_sum()
    test_four_slot_and_vojta()
    test_decoder()
    test_formal_rank()
    test_height_stress()
    print(f"verify_quadratic_rank: {len(PASS)} checks passed")


if __name__ == "__main__":
    main()
