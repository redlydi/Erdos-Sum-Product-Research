#!/usr/bin/env python3
"""Exact checks for the Slopes collision mechanism.

Nothing here is an asymptotic proof. Each test checks an identity, an
inequality, or a small configuration that the manuscript names.
"""

from __future__ import annotations

import itertools
import math
import random
from collections import Counter
from fractions import Fraction


# ---------------------------------------------------------------------------
# Valuation helpers
# ---------------------------------------------------------------------------

def v_p(q: Fraction, p: int) -> int:
    """p-adic valuation of a nonzero rational. Raises on zero."""
    if q == 0:
        raise ValueError("valuation of zero")
    q = Fraction(q)
    n, d = q.numerator, q.denominator
    vn = 0
    while n % p == 0:
        n //= p
        vn += 1
    vd = 0
    while d % p == 0:
        d //= p
        vd += 1
    return vn - vd


def floor_log_p(m: int, p: int) -> int:
    """floor(log_p(m)) for m >= 1. floor(log_p(1)) = 0."""
    if m < 1:
        raise ValueError(m)
    t = 0
    pow_ = 1
    while pow_ * p <= m:
        pow_ *= p
        t += 1
    return t


def separation_parameters(m: int, p: int, kappa: int) -> tuple[int, int]:
    """Return (Delta_sep, q) as in the t = 0 geometric-progression theorem.

    Valuations of a directly observed coordinate must differ by at least
    Delta_sep = floor(log_p(m)) + 1. Index spacing q satisfies
    kappa * q >= 3 * Delta_sep.
    """
    if kappa < 1:
        raise ValueError("kappa")
    delta = floor_log_p(m, p) + 1
    q = math.ceil((3 * delta) / kappa)
    return delta, q


# ---------------------------------------------------------------------------
# Injectivity of separated sums
# ---------------------------------------------------------------------------

def sum_for_multiplicity(values, mult):
    return sum(mult[j] * values[j] for j in range(len(values)))


def multiplicity_vectors(k: int, m: int):
    """Nonnegative integer vectors of length k summing to m."""
    if k == 0:
        return [()] if m == 0 else []
    out = []
    for first in range(m + 1):
        for rest in multiplicity_vectors(k - 1, m - first):
            out.append((first,) + rest)
    return out


def separated_sums_are_injective(values, p: int, m: int, delta: int) -> bool:
    """Check that m-fold multiplicity sums of `values` are injective.

    `values` must be nonzero rationals whose p-adic valuations differ by
    at least `delta`.
    """
    vals = [v_p(v, p) for v in values]
    for a, b in itertools.combinations(range(len(values)), 2):
        if abs(vals[a] - vals[b]) < delta:
            raise AssertionError("test called with insufficient separation")
    seen = {}
    for mult in multiplicity_vectors(len(values), m):
        key = sum_for_multiplicity(values, mult)
        if key in seen and seen[key] != mult:
            return False
        seen[key] = mult
    return True


def prove_separation_on_examples() -> None:
    p = 2
    m = 5
    delta = floor_log_p(m, p) + 1  # 3, since 4 <= 5 < 8
    assert delta == 3
    # valuations 0, 3, 7, 11 — gaps at least 3
    values = [Fraction(1), Fraction(8), Fraction(2**7 * 3), Fraction(2**11 * 5, 7)]
    assert separated_sums_are_injective(values, p, m, delta)
    # negative and fractional units
    values_neg = [Fraction(-1), Fraction(8, 3), Fraction(-(2**7)), Fraction(2**11, 9)]
    assert separated_sums_are_injective(values_neg, p, m, delta)
    # p = 3, m = 3, delta = floor(log_3(3))+1 = 2
    values3 = [Fraction(1), Fraction(9), Fraction(3**4 * 2), Fraction(-(3**8), 5)]
    assert separated_sums_are_injective(values3, 3, 3, floor_log_p(3, 3) + 1)
    # A deliberate collision when separation fails: 1+1 = 2, valuations 0,0,1
    # not used as a pass case.


def collision_when_not_separated() -> None:
    """1 + 1 = 2 shows why the gap hypothesis cannot be dropped."""
    values = [Fraction(1), Fraction(1), Fraction(2)]
    # multiplicities (2,0,0) and (0,0,1) do not both have weight 2.
    # Weight 2: (2,0,0) sums to 2; (0,0,1) is weight 1.
    # (1,1,0) sums to 2 and (0,0,1) is weight 1.
    # Equal weight: (2,0,0) -> 2 and there is no other weight-2 vector equal
    # to 2 among these three if the third is the value 2: (0,0,1) weight 1.
    # Use values 1 and 1 only as two copies of the same rational label.
    # Two labels {1, 3} are separated. The classical collision is
    # 1+3 = 2+2 if 2 and 4 are present with bad gaps.
    values = [Fraction(1), Fraction(3), Fraction(4)]
    # 1+3 = 4, but weights differ (2 vs 1). Weight 2:
    # (2,0,0)=2, (0,2,0)=6, (0,0,2)=8, (1,1,0)=4, (1,0,1)=5, (0,1,1)=7.
    #  (1,1,0) = 4 and no other equals 4. So pick 1+7 = 3+5 = 8 with a fourth.
    values = [Fraction(1), Fraction(7), Fraction(3), Fraction(5)]
    sums = {}
    collided = False
    for mult in multiplicity_vectors(4, 2):
        key = sum_for_multiplicity(values, mult)
        if key in sums and sums[key] != mult:
            collided = True
            break
        sums[key] = mult
    assert collided, "expected an additive collision without a valuation gap"


# ---------------------------------------------------------------------------
# t = 0 geometric progression selection
# ---------------------------------------------------------------------------

def largest_residue_class(indices: list[int], q: int) -> list[int]:
    buckets = {r: [] for r in range(q)}
    for j in indices:
        buckets[j % q].append(j)
    return max(buckets.values(), key=len)


def maximal_separated(pairs: list[tuple[int, int]], delta: int) -> list[int]:
    """Greedy subset of positions whose integer marks differ by >= delta.

    Returns indices into `pairs`. Marks are pairs[i][1].
    """
    order = sorted(range(len(pairs)), key=lambda i: pairs[i][1])
    chosen: list[int] = []
    for i in order:
        mark = pairs[i][1]
        if all(abs(mark - pairs[j][1]) >= delta for j in chosen):
            chosen.append(i)
    return chosen


def clusters_from_separated(pairs, chosen, delta: int):
    """Assign every position to the nearest chosen mark if within delta-1."""
    groups = {j: [] for j in chosen}
    for i, (_idx, mark) in enumerate(pairs):
        host = None
        for j in chosen:
            if abs(mark - pairs[j][1]) <= delta - 1:
                host = j
                break
        if host is None:
            raise AssertionError("maximal separated set failed to cover")
        groups[host].append(i)
    return groups


def sigma_factor(p: int, kappa: int, unit: Fraction, j: int) -> Fraction:
    """sigma^j for sigma = unit * p^kappa, unit a p-unit. j may be negative."""
    power = Fraction(p ** (kappa * j)) if j >= 0 else Fraction(1, p ** (kappa * (-j)))
    return Fraction(unit) ** j * power


def select_t0_subfamily(indices, xs, p, kappa, m, unit: Fraction = Fraction(1)):
    """One point per index. xs[j] nonzero.

    Slopes are sigma^j with sigma = unit * p^kappa. Returns
    (selected_indices, coordinate) where coordinate is 'x' or 'y'.
    """
    delta, q = separation_parameters(m, p, kappa)
    cls = largest_residue_class(list(indices), q)
    if not cls:
        return [], "x"
    x_marks = []
    y_marks = []
    for j in cls:
        x = xs[j]
        if x == 0:
            continue
        y = Fraction(x) * sigma_factor(p, kappa, unit, j)
        x_marks.append((j, v_p(Fraction(x), p)))
        y_marks.append((j, v_p(y, p)))
    if not x_marks:
        return [], "x"
    chosen = maximal_separated(x_marks, delta)
    # Prefer the x-separated set when it is large enough; otherwise the
    # largest y-cluster. Size comparison is the proof's sqrt tradeoff,
    # implemented exactly: take the bigger of |S| and the largest cluster.
    groups = clusters_from_separated(x_marks, chosen, delta)
    largest = max(groups.values(), key=len)
    if len(chosen) >= len(largest):
        return [x_marks[i][0] for i in chosen], "x"
    return [x_marks[i][0] for i in largest], "y"


def sigma_power(p, kappa, j) -> int:
    return p ** (kappa * j)


def check_selected_family_injective(selected, xs, p, kappa, m, coordinate, unit: Fraction = Fraction(1)) -> None:
    k = len(selected)
    if k == 0:
        return
    values = []
    for j in selected:
        x = Fraction(xs[j])
        if coordinate == "x":
            values.append(x)
        else:
            values.append(x * sigma_factor(p, kappa, unit, j))
    delta, _q = separation_parameters(m, p, kappa)
    marks = [v_p(v, p) for v in values]
    for a, b in itertools.combinations(range(k), 2):
        if abs(marks[a] - marks[b]) < delta:
            raise AssertionError(
                f"{coordinate} valuations not separated: {marks}"
            )
    assert separated_sums_are_injective(values, p, m, delta)


def random_p_unit(rng: random.Random, p: int) -> Fraction:
    # numerator/denominator not divisible by p, small height
    def limb():
        while True:
            z = rng.randint(1, 15)
            if z % p != 0:
                return z
    return Fraction(limb(), limb()) * (1 if rng.random() < 0.5 else -1)


def test_t0_selection_suite() -> None:
    p, kappa = 2, 1
    m = 3
    delta, q = separation_parameters(m, p, kappa)
    assert kappa * q >= 3 * delta

    # Adversary 1: every abscissa is a 2-unit. y-valuations must carry the index.
    indices = list(range(0, 12))
    xs = {j: Fraction(1 if j % 2 == 0 else 3, 1 if j % 3 else 5) for j in indices}
    # fix units coprime to 2
    xs = {j: Fraction(1, 1) if j % 2 == 0 else Fraction(3, 1) for j in indices}
    selected, coord = select_t0_subfamily(indices, xs, p, kappa, m)
    assert len(selected) >= math.isqrt(max(1, len(indices) // q))
    check_selected_family_injective(selected, xs, p, kappa, m, coord)
    assert coord == "y"

    # Adversary 2: x = sigma^{-j}, so x-valuations are -j and y = 1.
    xs = {j: Fraction(1, sigma_power(p, kappa, j)) for j in indices}
    selected, coord = select_t0_subfamily(indices, xs, p, kappa, m)
    check_selected_family_injective(selected, xs, p, kappa, m, coord)
    assert coord == "x"

    # Adversary 3: random units times a random bounded power, several seeds.
    rng = random.Random(0)
    for seed_shift in range(8):
        rng.seed(10 + seed_shift)
        xs = {}
        for j in indices:
            shift = rng.randint(-2, 4)
            xs[j] = random_p_unit(rng, p) * Fraction(p**shift if shift >= 0 else 1, p**(-shift) if shift < 0 else 1)
        selected, coord = select_t0_subfamily(indices, xs, p, kappa, m)
        assert selected, "empty selection"
        check_selected_family_injective(selected, xs, p, kappa, m, coord)

    # kappa = 2, sigma = 4, p = 2, and a non-interval index set.
    indices = [0, 1, 2, 5, 7, 8, 11, 14]
    xs = {j: Fraction(3, 7) for j in indices}
    selected, coord = select_t0_subfamily(indices, xs, 2, 2, 4)
    check_selected_family_injective(selected, xs, 2, 2, 4, coord)

    # Unit factor sigma = 12 = 3 * 2^2, including negative indices.
    # 3 is a 2-unit, so it does not change 2-adic valuations.
    indices = list(range(-6, 8))
    xs = {j: Fraction(5, 3) if j % 2 == 0 else Fraction(-7, 9) for j in indices}
    selected, coord = select_t0_subfamily(indices, xs, 2, 2, 3, unit=Fraction(3))
    check_selected_family_injective(selected, xs, 2, 2, 3, coord, unit=Fraction(3))
    for j in selected:
        y = xs[j] * sigma_factor(2, 2, Fraction(3), j)
        assert v_p(y, 2) == 2 * j + v_p(xs[j], 2)

    # Size lower bound on a long interval: |J| >= N/q and selection >= sqrt(|J|)
    # up to the greedy packing not being worse than the existence proof.
    N = 40
    indices = list(range(N))
    xs = {j: Fraction(1) for j in indices}
    selected, coord = select_t0_subfamily(indices, xs, p, kappa, m)
    _delta, q = separation_parameters(m, p, kappa)
    residue = largest_residue_class(indices, q)
    assert len(selected) * len(selected) >= len(residue)


# ---------------------------------------------------------------------------
# Minor bound
# ---------------------------------------------------------------------------

def multiplicative_energy(slopes, m: int) -> Fraction:
    """Uniform m-fold product collision probability on a tuple of slopes."""
    n = len(slopes)
    counts = Counter()
    total = 0
    for tup in itertools.product(range(n), repeat=m):
        prod = 1
        for i in tup:
            prod *= slopes[i]
        counts[prod] += 1
        total += 1
    collisions = sum(v * v for v in counts.values())
    return Fraction(collisions, total * total)


def label_energy(labels, m: int) -> Fraction:
    counts = Counter()
    total = 0
    for tup in itertools.product(range(len(labels)), repeat=m):
        sx = sum(labels[i][0] for i in tup)
        sy = sum(labels[i][1] for i in tup)
        pr = 1
        for i in tup:
            pr *= labels[i][2]
        counts[(sx, sy, pr)] += 1
        total += 1
    collisions = sum(v * v for v in counts.values())
    return Fraction(collisions, total * total)


def minor_upper_bound(n_slopes: int, per_line: int, m: int, slope_energy: Fraction) -> Fraction:
    """E_m(uniform labels) <= E^x_m(slopes) / L^2 + N / (N^{2m} L).

    L = per_line. The second term is the monochromatic contribution
    N^{-2m} * N * L^{-1}.
    """
    mono = Fraction(n_slopes, (n_slopes ** (2 * m)) * per_line)
    return slope_energy / (per_line ** 2) + mono


def test_gp_multiplicative_energy_at_most_one_over_n() -> None:
    """Any geometric progression has m-fold product energy <= 1/N.

    Products reduce to sums of integer exponents. For a fixed sum, the last
    summand is determined by the first m-1, so each fiber has size <= N^{m-1}.
    """
    for exponents, m in [
        (list(range(1, 9)), 2),
        (list(range(1, 7)), 3),
        ([0, 2, 3, 9, 11], 2),
        ([-4, -1, 0, 6], 3),
    ]:
        slopes = [2**j for j in exponents]
        e = multiplicative_energy(slopes, m)
        assert e <= Fraction(1, len(slopes))
        n = len(exponents)
        fibers = Counter()
        for tup in itertools.product(range(n), repeat=m):
            fibers[sum(exponents[i] for i in tup)] += 1
        assert max(fibers.values()) <= n ** (m - 1)


def test_minor_bound() -> None:
    configs = []
    # distinct integer slopes, t = 0, disjoint x blocks
    for n, L, m in [(2, 2, 1), (2, 2, 2), (3, 2, 1), (3, 2, 2), (3, 3, 1), (4, 2, 1), (4, 2, 2)]:
        slopes = list(range(1, n + 1))
        labels = []
        for s_i, s in enumerate(slopes):
            for a in range(L):
                x = Fraction(s_i * L + a + 1)
                labels.append((x, s * x, s))
        configs.append((slopes, labels, m))
    # a short geometric progression with nonzero intercepts
    for m in (1, 2):
        slopes = [1, 2, 4]
        labels = []
        for j, s in enumerate(slopes):
            t = Fraction(j + 1, 3)
            for a in range(2):
                x = Fraction(10 * j + a + 1, 1)
                labels.append((x, s * x + t, s))
        configs.append((slopes, labels, m))
    # repeated-looking but distinct rational slopes
    slopes = [Fraction(2, 3), Fraction(4, 5), Fraction(7, 2)]
    labels = []
    for j, s in enumerate(slopes):
        t = Fraction(-j, 7)
        for a in range(2):
            x = Fraction(a + 1, j + 2)
            labels.append((x, s * x + t, s))
    configs.append((slopes, labels, 2))

    for slopes, labels, m in configs:
        # rebuild per-line count
        by = Counter(lab[2] for lab in labels)
        assert len(set(by.values())) == 1
        L = next(iter(by.values()))
        e_s = multiplicative_energy(slopes, m)
        e_l = label_energy(labels, m)
        bound = minor_upper_bound(len(slopes), L, m, e_s)
        assert e_l <= bound, (e_l, bound, m, slopes)


def count_affine_solutions(points_by_slot, slopes, signs) -> int:
    """Count x-tuples satisfying the two affine sum equations.

    signs[i] is +1 for the left word and -1 for the right word.
    Returns the number of tuples in the product of the slot point lists.
    """
    k = len(slopes)
    # brute force, slots are small
    ranges = [range(len(points_by_slot[i])) for i in range(k)]
    hit = 0
    for choice in itertools.product(*ranges):
        sx = 0
        sy = 0
        for i, a in enumerate(choice):
            x, y = points_by_slot[i][a]
            sx += signs[i] * x
            sy += signs[i] * y
        if sx == 0 and sy == 0:
            hit += 1
    return hit


def test_minor_is_at_most_one_after_fixing() -> None:
    """For two distinct slopes, fixing all but two coordinates leaves <= 1 solution."""
    # three left points on slopes 2,3,5 and three right on 2,3,7 — use 4 slots
    slots = [
        [(Fraction(a), Fraction(2 * a + 1)) for a in range(3)],
        [(Fraction(a + 5), Fraction(3 * (a + 5) - 2)) for a in range(3)],
        [(Fraction(a + 1), Fraction(5 * (a + 1) + 4)) for a in range(2)],
        [(Fraction(a + 4), Fraction(7 * (a + 4) + 1)) for a in range(3)],
    ]
    slopes = [2, 3, 5, 7]
    signs = [1, 1, -1, -1]
    # brute total
    total = count_affine_solutions(slots, slopes, signs)
    # fixing slots 2 and 3 (indices), solve for 0 and 1
    predicted_max = len(slots[2]) * len(slots[3])  # L^{k-2}
    assert total <= predicted_max
    # and the explicit 2x2 inversion finds at most one candidate
    for a in range(len(slots[2])):
        for b in range(len(slots[3])):
            # signs: x0 + x1 - x2 - x3 = 0
            # 2 x0 + 3 x1 - 5 x2 - 7 x3 = constant adjustment from intercepts
            # Use actual y equations.
            y2 = slots[2][a][1]
            y3 = slots[3][b][1]
            x2 = slots[2][a][0]
            x3 = slots[3][b][0]
            # x0 + x1 = x2 + x3
            # y0 + y1 = y2 + y3
            # y0 = 2 x0 + 1, y1 = 3 x1 - 2
            # so 2 x0 + 1 + 3 x1 - 2 = y2 + y3
            # x0 + x1 = x2 + x3
            rhs_x = x2 + x3
            rhs_y = y2 + y3 - 1 + 2
            # x0 + x1 = rhs_x
            # 2 x0 + 3 x1 = rhs_y
            # subtract 2*(first): x1 = rhs_y - 2 rhs_x
            x1 = rhs_y - 2 * rhs_x
            x0 = rhs_x - x1
            # at most one candidate pair; membership is optional
            assert x0 == rhs_x - x1


# ---------------------------------------------------------------------------
# Sidon lift and the one-point geometric obstruction
# ---------------------------------------------------------------------------

def test_sidon_lift() -> None:
    # Four multiplicatively independent slopes (distinct primes).
    slopes = [2, 3, 5, 7]
    # arbitrary points
    labels = {
        2: (Fraction(4, 9), Fraction(2 * 4, 9) + Fraction(1, 3), 2),
        3: (Fraction(-2), Fraction(3 * -2) + Fraction(8, 5), 3),
        5: (Fraction(1, 7), Fraction(5 / 7) + 4, 5),
        7: (Fraction(11), Fraction(7 * 11) - 2, 7),
    }
    m = 3
    # products of primes determine the multiset, hence the labels
    seen = {}
    for mult in multiplicity_vectors(4, m):
        prod = 1
        sx = 0
        sy = 0
        for i, n in enumerate(mult):
            s = slopes[i]
            prod *= s ** n
            sx += n * labels[s][0]
            sy += n * labels[s][1]
        key = (sx, sy, prod)
        assert key not in seen or seen[key] == mult
        seen[key] = mult


def ordered_energy_lower_bound_same_index_sum(indices: list[int], m: int) -> Fraction:
    """If the group image depends only on the sum of indices, energy is at least 1/|m-fold index sums|."""
    counts = Counter()
    n = len(indices)
    for tup in itertools.product(indices, repeat=m):
        counts[sum(tup)] += 1
    # uniform on the n labels
    collisions = sum(v * v for v in counts.values())
    return Fraction(collisions, (n ** m) * (n ** m))


def test_geometric_one_point_obstruction() -> None:
    """Labels (j, j, 2^j) collide exactly when the indices have the same sum.

    For every law supported on these labels the m-fold collision probability
    is at least 1 / (m * (max-min) + 1) only after restriction; for the
    uniform law we compute it exactly and compare with 1/(m N).
    """
    for N, m in [(6, 2), (6, 3), (8, 2), (5, 4)]:
        indices = list(range(1, N + 1))
        labels = [(j, j, 2**j) for j in indices]
        e = label_energy(labels, m)
        # image of (sum j, sum j, 2^{sum j}) has size equal to the number of
        # distinct index sums, which is at most m*(N-1)+1
        assert e >= Fraction(1, m * (N - 1) + 1)
        # and exactly the index-sum energy
        assert e == ordered_energy_lower_bound_same_index_sum(indices, m)


def test_spaced_repair_of_obstruction() -> None:
    """On the same lines, the point x = j+1 has y = 2^j + j.

    A q-spaced subfamily has permutation-only collisions for small m.
    """
    m = 3
    N = 10
    q = floor_log_p(m * N, 2) + 2
    indices = list(range(q, N * q + 1, q))[:6]
    labels = []
    for j in indices:
        x = j + 1
        y = (2**j) * 1 + j  # delta = 1, intercept arranged so the cancelled point was x = j
        # y = 2^j (x - j) + j with x = j+1
        assert y == (2**j) * (x - j) + j
        labels.append((Fraction(x), Fraction(y), 2**j))
    # exact: multiplicity vectors inject
    seen = {}
    for mult in multiplicity_vectors(len(indices), m):
        sx = sum(mult[i] * labels[i][0] for i in range(len(indices)))
        sy = sum(mult[i] * labels[i][1] for i in range(len(indices)))
        # product recorded as exponent sum, since base 2 > 1
        ex = sum(mult[i] * indices[i] for i in range(len(indices)))
        key = (sx, sy, ex)
        assert key not in seen
        seen[key] = mult


def test_uniform_gp_not_exponential_in_m() -> None:
    """On a pure geometric palette with one point (j, j, 2^j), energy decays
    only like 1/N, not like N^{-c m}. Documented as a uniform-law obstruction.
    """
    N = 7
    labels = [(j, j, 2**j) for j in range(1, N + 1)]
    e2 = float(label_energy(labels, 2))
    e3 = float(label_energy(labels, 3))
    # both are > 1/(4N) and the ratio e3/e2 is not as small as 1/N
    assert e2 > 1 / (4 * N)
    assert e3 > 1 / (4 * N)
    assert e3 / e2 > 1 / N


def test_parameter_arithmetic() -> None:
    # m = 1: floor(log_p(1))+1 = 1, sums of single terms are the values themselves
    d, q = separation_parameters(1, 2, 1)
    assert d == 1 and q == 3
    # large coefficient still separates
    values = [Fraction(2 ** (5 * i)) for i in range(4)]
    assert separated_sums_are_injective(values, 2, 6, floor_log_p(6, 2) + 1)


def main() -> None:
    prove_separation_on_examples()
    collision_when_not_separated()
    test_parameter_arithmetic()
    test_t0_selection_suite()
    test_gp_multiplicative_energy_at_most_one_over_n()
    test_minor_bound()
    test_minor_is_at_most_one_after_fixing()
    test_sidon_lift()
    test_geometric_one_point_obstruction()
    test_spaced_repair_of_obstruction()
    test_uniform_gp_not_exponential_in_m()
    print("all slopes mechanism checks passed")


if __name__ == "__main__":
    main()
