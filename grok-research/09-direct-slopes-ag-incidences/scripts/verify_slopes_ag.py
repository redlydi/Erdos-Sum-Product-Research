#!/usr/bin/env python3
"""Exact checks for the hypercube Slopes argument.

Integer thresholds use bit length of explicit powers. Algebraic identities
and small convolution energies use fractions.Fraction. Nothing here is a
certificate of the asymptotic quantifiers in the manuscript.
"""

from __future__ import annotations

from collections import Counter
from fractions import Fraction
import itertools
import math


CHECKS: list[tuple[str, bool, str]] = []


def record(name: str, ok: bool, detail: str) -> None:
    CHECKS.append((name, ok, detail))
    print(f"[{'ok' if ok else 'FAIL'}] {name}: {detail}")


def mul_poly(left: list[int], right: list[int]) -> list[int]:
    out = [0] * (len(left) + len(right) - 1)
    for i, a in enumerate(left):
        for j, b in enumerate(right):
            out[i + j] += a * b
    return out


def sub_poly(left: list[int], right: list[int]) -> list[int]:
    n = max(len(left), len(right))
    out = [0] * n
    for i in range(n):
        a = left[i] if i < len(left) else 0
        b = right[i] if i < len(right) else 0
        out[i] = a - b
    return out


def upper_gap_coefficients() -> list[int]:
    """Coefficients of 4(m+1)^2(3m+1) - (2m+1)^2(3m+4) - m, low degree first."""
    left = mul_poly([4, 8, 4], [1, 3])  # 4(m+1)^2 * (1+3m)
    right = mul_poly([1, 4, 4], [4, 3])  # (2m+1)^2 * (4+3m)
    return sub_poly(sub_poly(left, right), [0, 1])


def lower_gap_coefficients() -> list[int]:
    """Coefficients of (2m+1)^2 - 4m(m+1) - 1, low degree first."""
    square = mul_poly([1, 2], [1, 2])  # (1+2m)^2
    cross = mul_poly([0, 4], [1, 1])  # 4m(1+m)
    return sub_poly(sub_poly(square, cross), [1])


def induction_gap_upper(m: int) -> int:
    """4(m+1)^2(3m+1) - (2m+1)^2(3m+4), expected equal to m."""
    return 4 * (m + 1) ** 2 * (3 * m + 1) - (2 * m + 1) ** 2 * (3 * m + 4)


def induction_gap_lower(m: int) -> int:
    """(2m+1)^2 - 4m(m+1), expected equal to 1."""
    return (2 * m + 1) ** 2 - 4 * m * (m + 1)


def central_upper_holds(m: int) -> bool:
    """(3m+1) > 2^{m/75000 - 8}, tested as (3m+1)^{75000} > 2^{m-600000}.

    The power is odd, hence not a power of two, so floor(log2) >= exponent
    is the same as a strict inequality.
    """
    if m <= 600_000:
        return True
    bits = pow(3 * m + 1, 75_000).bit_length() - 1
    return bits >= m - 600_000


def section_bound_holds(m: int) -> bool:
    """4m <= 2^{m/75000}, tested as (4m)^{75000} <= 2^m."""
    lhs = pow(4 * m, 75_000)
    k = m
    bits = lhs.bit_length() - 1
    if bits < k:
        return True
    if bits > k:
        return False
    return lhs <= (1 << k)


def cube_elements(primes: list[int]) -> list[tuple[tuple[int, ...], int]]:
    d = len(primes)
    out = []
    for mask in range(1 << d):
        eps = tuple((mask >> i) & 1 for i in range(d))
        value = 1
        for i, bit in enumerate(eps):
            if bit:
                value *= primes[i]
        out.append((eps, value))
    return out


def slope_collision_energy(primes: list[int], m: int) -> Fraction:
    items = cube_elements(primes)
    n = len(items)
    dp: Counter[int] = Counter({1: 1})
    for _ in range(m):
        nxt: Counter[int] = Counter()
        for prod, count in dp.items():
            for _eps, value in items:
                nxt[prod * value] += count
        dp = nxt
    total = sum(count * count for count in dp.values())
    return Fraction(total, n ** (2 * m))


def binomial_energy(primes: list[int], m: int) -> Fraction:
    d = len(primes)
    return Fraction(math.comb(2 * m, m), 4 ** m) ** d


def group_energy(labels: list[tuple[Fraction, Fraction, Fraction]], m: int) -> Fraction:
    n = len(labels)
    zero = (Fraction(0), Fraction(0), Fraction(1))
    dp: Counter[tuple[Fraction, Fraction, Fraction]] = Counter({zero: 1})
    for _ in range(m):
        nxt: Counter[tuple[Fraction, Fraction, Fraction]] = Counter()
        for (sx, sy, pr), count in dp.items():
            for x, y, r in labels:
                nxt[(sx + x, sy + y, pr * r)] += count
        dp = nxt
    total = sum(count * count for count in dp.values())
    return Fraction(total, n ** (2 * m))


def affine_section(primes: list[int]) -> list[tuple[Fraction, Fraction, Fraction]]:
    labels = []
    d = len(primes)
    for eps, value in cube_elements(primes):
        x = Fraction(sum(bit * (2 ** i) for i, bit in enumerate(eps)))
        y = Fraction(sum(bit * (3 ** i) for i, bit in enumerate(eps)))
        labels.append((x, y, Fraction(value)))
    assert len({lab[0] for lab in labels}) == 1 << d
    assert len({lab[1] for lab in labels}) == 1 << d
    return labels


def count_vector(epsilons: list[tuple[int, ...]]) -> tuple[int, ...]:
    d = len(epsilons[0])
    return tuple(sum(eps[i] for eps in epsilons) for i in range(d))


def check_polynomial_gaps() -> None:
    record(
        "central-binomial upper identity as a polynomial",
        upper_gap_coefficients() == [0, 0, 0, 0],
        f"coefficients {upper_gap_coefficients()}",
    )
    record(
        "central-binomial lower identity as a polynomial",
        lower_gap_coefficients() == [0, 0, 0],
        f"coefficients {lower_gap_coefficients()}",
    )
    bad_upper = [m for m in range(1, 201) if induction_gap_upper(m) != m]
    bad_lower = [m for m in range(1, 201) if induction_gap_lower(m) != 1]
    record(
        "central-binomial upper induction gap",
        bad_upper == [],
        f"4(m+1)^2(3m+1)-(2m+1)^2(3m+4)=m on 1..200; failures={bad_upper[:5]}",
    )
    record(
        "central-binomial lower induction gap",
        bad_lower == [],
        f"(2m+1)^2-4m(m+1)=1 on 1..200; failures={bad_lower[:5]}",
    )


def check_thresholds() -> None:
    record(
        "uniform hypercube threshold m=2304052",
        central_upper_holds(2_304_052) and not central_upper_holds(2_304_053),
        "3m+1 > 2^{m/75000-8} at 2304052 and not at 2304053",
    )
    record(
        "affine-section threshold m=1702438",
        section_bound_holds(1_702_438) and not section_bound_holds(1_702_437),
        "4m <= 2^{m/75000} at 1702438 and not at 1702437",
    )
    record(
        "fifth-power cutoff",
        2 * 750_000 == 5 * 300_000 and 2 * 749_999 < 5 * 300_000,
        "2*rho*750000=5 and 2*rho*749999<5 with rho=1/300000",
    )
    record(
        "fourth-power cutoff",
        2 * 600_000 == 4 * 300_000,
        "2*rho*600000=4",
    )


def check_binomial_energy() -> None:
    primes = [2, 3, 5]
    for m in (1, 2, 3, 4):
        got = slope_collision_energy(primes, m)
        expect = binomial_energy(primes, m)
        record(
            f"cube product energy d=3 m={m}",
            got == expect,
            f"{got} against {expect}",
        )


def check_affine_section() -> None:
    primes = [2, 3, 5]
    labels = affine_section(primes)
    elements = cube_elements(primes)
    for m in (2, 3):
        got = group_energy(labels, m)
        expect = binomial_energy(primes, m)
        record(
            f"affine section equals slope energy m={m}",
            got == expect,
            f"{got} against {expect}",
        )
    # Same count vector iff same group image, on all ordered pairs.
    failures = 0
    trials = 0
    for i, j in itertools.product(range(len(elements)), repeat=2):
        for k, l in itertools.product(range(len(elements)), repeat=2):
            trials += 1
            c1 = count_vector([elements[i][0], elements[j][0]])
            c2 = count_vector([elements[k][0], elements[l][0]])
            s1 = (
                labels[i][0] + labels[j][0],
                labels[i][1] + labels[j][1],
                labels[i][2] * labels[j][2],
            )
            s2 = (
                labels[k][0] + labels[l][0],
                labels[k][1] + labels[l][1],
                labels[k][2] * labels[l][2],
            )
            if (c1 == c2) != (s1 == s2):
                failures += 1
    record(
        "affine pair image equals count vector",
        failures == 0,
        f"{trials} ordered pair-of-pairs, failures={failures}",
    )


def check_offset_identity() -> None:
    """1+p+2qr = 2q+r+pr when p=2q-1, and the factored form is zero."""
    good_samples = [(2, 3, 5), (2, 3, 7), (2, 3, 11), (3, 5, 7)]
    good = 0
    for q, p, r in good_samples:
        left = 1 + p + 2 * q * r
        right = 2 * q + r + p * r
        factor = Fraction(1 - r) * Fraction(p - 2 * q + 1)
        equal_sum = left == right
        good += int(equal_sum and factor == 0 and p == 2 * q - 1)
        record(
            f"offset identity q={q} p={p} r={r}",
            equal_sum and factor == 0,
            f"sum {left}={right}, factor {factor}",
        )
    record("all p=2q-1 samples", good == 4, f"{good} identities")
    q, p, r = 2, 5, 7
    left = 1 + p + 2 * q * r
    right = 2 * q + r + p * r
    record(
        "offset identity fails for p!=2q-1",
        left != right and p != 2 * q - 1,
        f"sum {left} against {right}",
    )

    # The two multisets have the same prime exponents for q=2,p=3,r=5.
    # {1, 3, 10, 10} and {2, 2, 5, 15}
    a = [Fraction(1), Fraction(3), Fraction(10), Fraction(10)]
    b = [Fraction(2), Fraction(2), Fraction(5), Fraction(15)]
    record(
        "explicit multisets same sum and product",
        sum(a) == sum(b) == 24 and math.prod(a) == math.prod(b) == 300,
        f"sum {sum(a)} product {math.prod(a)} against {math.prod(b)}",
    )
    primes = (2, 3, 5)

    def exponent_vector(values: list[int]) -> tuple[int, ...]:
        total = [0, 0, 0]
        for value in values:
            for i, prime in enumerate(primes):
                while value % prime == 0:
                    total[i] += 1
                    value //= prime
            if value != 1:
                raise AssertionError(value)
        return tuple(total)

    left_exp = exponent_vector([1, 3, 10, 10])
    right_exp = exponent_vector([2, 2, 5, 15])
    record(
        "explicit multisets same prime exponents",
        left_exp == right_exp == (2, 1, 2),
        f"{left_exp} against {right_exp}",
    )


def check_dimension_wall() -> None:
    # For N=4 the map (x, N(y-x)) on the bounded-height example is injective
    # and lands in a box of side 2 N^3 + N^2.
    n = 4
    images = []
    for i in range(1, n + 1):
        r = Fraction(n + i, n)  # 1 + i/N
        for j in range(1, n * n + 1):
            x = 2 * i * n * n + j
            y = 2 * i * n * n + r * j
            images.append((x, n * (y - x)))
    side = 2 * n ** 3 + n ** 2
    inside = all(1 <= a <= side and 1 <= b <= n ** 3 for a, b in images)
    xs = [2 * i * n * n + j for i in range(1, n + 1) for j in range(1, n * n + 1)]
    ys = []
    for i in range(1, n + 1):
        r = Fraction(n + i, n)
        for j in range(1, n * n + 1):
            ys.append(2 * i * n * n + r * j)
    record(
        "bounded-height plane embedding",
        inside
        and len(images) == len(set(images)) == n ** 3
        and len(set(xs)) == n ** 3
        and len(set(ys)) == n ** 3,
        f"N={n} points={len(images)} unique={len(set(images))} side={side}",
    )
    gap_ok = True
    for trial in range(2, 7):
        for i in range(1, trial):
            r = Fraction(trial + i, trial)
            r_next = Fraction(trial + i + 1, trial)
            max_y = 2 * i * trial * trial + r * (trial * trial)
            min_next = 2 * (i + 1) * trial * trial + r_next
            predicted = trial * (trial - i) + 1 + Fraction(i + 1, trial)
            if min_next - max_y != predicted or predicted <= 0:
                gap_ok = False
    record(
        "bounded-height ordinate blocks are disjoint",
        gap_ok,
        "min y_{i+1}-max y_i = N(N-i)+1+(i+1)/N > 0 for 2<=N<=6",
    )
    # |kS| <= (k H + 1)^2 with H = side
    h = side
    for k in (2, 7):
        cap = (k * h + 1) ** 2
        record(
            f"box sumset cap k={k}",
            cap < n ** (7 * k),
            f"|{k}S|<={cap} against N^{7*k}={n ** (7 * k)}",
        )


def check_subcube_cost() -> None:
    bad = []
    for m, r in itertools.product((2, 3, 10, 100), (1, 4, 12)):
        if (2 * m - 1) ** (2 * r) <= 2 ** r:
            bad.append((m, r))
    record(
        "subcube tree cost exceeds cardinality",
        bad == [],
        "(2m-1)^{2r} > 2^r for the sampled m>=2, r>=1",
    )


def check_projection_overlap() -> None:
    # A signed measure pushed to the plane cannot increase L1 distance.
    # Concrete: two group atoms and their translates.
    # pi at (0,0,1) and (0,0,2), translate by h=(1,0,3).
    # Original overlap of this two-point measure with its translate is 0.
    # Projected measure is a single atom of mass 1 at (0,0), whose translate
    # by (1,0) is disjoint, overlap 0. A second example with matching plane
    # points and different multipliers has projected overlap 1 and original 0.
    original = {
        (Fraction(0), Fraction(0), Fraction(1)): Fraction(1, 2),
        (Fraction(0), Fraction(0), Fraction(2)): Fraction(1, 2),
    }
    shift = (Fraction(1), Fraction(0), Fraction(3))

    def overlap(measure, translate):
        keys = set(measure) | {translate(z) for z in measure}
        # build translated measure
        moved = Counter()
        for z, mass in measure.items():
            moved[translate(z)] += mass
        return sum(min(measure.get(z, 0), moved[z]) for z in moved)

    def group_translate(z):
        return (z[0] + shift[0], z[1] + shift[1], z[2] * shift[2])

    def plane_of(z):
        return (z[0], z[1])

    projected = Counter()
    for z, mass in original.items():
        projected[plane_of(z)] += mass

    def plane_translate(w):
        return (w[0] + shift[0], w[1] + shift[1])

    ov_g = overlap(original, group_translate)
    ov_p = overlap(projected, plane_translate)
    record(
        "projection does not decrease this overlap",
        ov_p >= ov_g and ov_g == 0 and ov_p == 0,
        f"group {ov_g} plane {ov_p}",
    )
    # Purely multiplicative translate: the two atoms sit on one plane point,
    # so the plane overlap is total while the group overlap is one half.
    atoms = {
        (Fraction(0), Fraction(0), Fraction(1)): Fraction(1, 2),
        (Fraction(0), Fraction(0), Fraction(2)): Fraction(1, 2),
    }
    h = (Fraction(0), Fraction(0), Fraction(2))

    def tr(z):
        return (z[0] + h[0], z[1] + h[1], z[2] * h[2])

    ov = overlap(atoms, tr)
    proj = Counter()
    for z, mass in atoms.items():
        proj[(z[0], z[1])] += mass

    def trp(w):
        return (w[0] + h[0], w[1] + h[1])

    ov2 = overlap(proj, trp)
    record(
        "plane overlap is at least the group overlap",
        ov2 >= ov and ov == Fraction(1, 2) and ov2 == 1,
        f"group {ov} plane {ov2}",
    )


def check_fiber_count() -> None:
    # A = {(0,0),(0,1),(1,0),(1,1),(2,0)}. Transverse form for slope 0
    # (horizontal differences) : phi = y. Rich horizontal differences.
    points = [(0, 0), (0, 1), (1, 0), (1, 1), (2, 0), (2, 1)]
    # differences that stay on the horizontal line y=0, with multiplicity
    diffs = Counter()
    for a, b in itertools.permutations(points, 2):
        d = (a[0] - b[0], a[1] - b[1])
        diffs[d] += 1
    line = [d for d in diffs if d[1] == 0 and d[0] != 0]
    # fibers of phi(x,y)=y
    fibers = Counter(p[1] for p in points)
    max_fiber = max(fibers.values())
    msize = len(points)
    k = min(diffs[d] for d in line)
    record(
        "fiber counting bound on one line",
        k * len(line) <= msize * max_fiber and k >= 1,
        f"line vectors {len(line)} k={k} max fiber {max_fiber} M={msize}",
    )


def check_minor_on_two_lines() -> None:
    # N=2 slopes, L=2 points, m=2. Compare exact energy with the splitting bound
    # scaled to this L: E <= E^x / L^2 + N^{1-2m}/L.
    primes = [2]
    # slopes 1 and 2, two abscissae each, intercepts 0 and 1 respectively
    labels = []
    for r, t, xs in (
        (Fraction(1), Fraction(0), (Fraction(1), Fraction(4))),
        (Fraction(2), Fraction(5), (Fraction(2), Fraction(3))),
    ):
        for x in xs:
            labels.append((x, r * x + t, r))
    got = group_energy(labels, 2)
    # slope energy of two slopes
    slope = [Fraction(1), Fraction(2)]
    dp = Counter({Fraction(1): 1})
    for _ in range(2):
        nxt = Counter()
        for prod, count in dp.items():
            for r in slope:
                nxt[prod * r] += count
        dp = nxt
    ex = Fraction(sum(c * c for c in dp.values()), 2 ** 4)
    n, m, l = 2, 2, 2
    monochrome = Fraction(n, n ** (2 * m)) / l
    bound = ex / (l ** 2) + monochrome
    record(
        "splitting bound on a 2-line configuration",
        got <= bound,
        f"energy {got} bound {bound} slope-energy {ex}",
    )


def main() -> None:
    check_polynomial_gaps()
    check_thresholds()
    check_binomial_energy()
    check_affine_section()
    check_offset_identity()
    check_dimension_wall()
    check_subcube_cost()
    check_projection_overlap()
    check_fiber_count()
    check_minor_on_two_lines()
    failed = [name for name, ok, _detail in CHECKS if not ok]
    print(f"\n{len(CHECKS) - len(failed)}/{len(CHECKS)} checks passed")
    if failed:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
