"""Assemble the joint-terminal-mass report from the exact enumerations.

Python-side quantities (diagonal atoms, projective counts, fibers, block
models, admissibility) are recomputed here. C++ quantities are read from the
JSON lines produced by ``enum_ag``.
"""

from __future__ import annotations

import json
import math
from decimal import Decimal
from fractions import Fraction
from itertools import product as iproduct
from pathlib import Path

import jt_core as J

ROOT = Path(__file__).resolve().parents[1]
RESULTS = ROOT / "results"
RHO = Fraction(1, 300000)


def load_jsonl(path: Path) -> list[dict]:
    rows = []
    for line in path.read_text().splitlines():
        line = line.strip()
        if line:
            rows.append(json.loads(line))
    return rows


def D(x: Fraction | int) -> Decimal:
    if isinstance(x, Fraction):
        return Decimal(x.numerator) / Decimal(x.denominator)
    return Decimal(x)


def sci(x: Fraction, digits: int = 6) -> str:
    return format(D(x), f".{digits}e")


def rho_of(energy: Fraction, n: int, words: int) -> Decimal:
    e = D(energy)
    return -e.ln() / (Decimal(2 * words) * Decimal(n).ln())


def passes(energy: Fraction, n: int, words: int) -> bool:
    threshold = Decimal(n) ** (Decimal(-2) * Decimal(RHO.numerator) / Decimal(RHO.denominator) * words)
    return D(energy) < threshold


def winner_mass(count: int, n: int, length: int, words: int) -> Fraction:
    return Fraction(count, (n * length) ** words)


def main() -> None:
    enum = [r for r in load_jsonl(RESULTS / "cpp_enum.jsonl") if "max_count" in r]
    extra = load_jsonl(RESULTS / "extra.jsonl")
    peaks_d3 = json.loads((RESULTS / "peaks_d3.json").read_text())
    sigma5 = json.loads((RESULTS / "sigma_grid5.json").read_text())
    d5 = json.loads((RESULTS / "d5_center.json").read_text())
    search = next(r for r in load_jsonl(RESULTS / "cpp_enum.jsonl") if r.get("kind") == "exact_lower_bound")

    formula_check = J.verify_triple_formula(128)
    if formula_check["mismatches"]:
        raise SystemExit("triple formula failed")
    kernel_check = J.verify_kernel_derivation(6)
    if not kernel_check["h3_match"]:
        raise SystemExit("kernel derivation failed")

    # Census
    rows = []
    for rec in enum:
        d, j = rec["d"], rec["j"]
        n, length = rec["N"], rec["L"]
        diag, ss_one, _ = J.ap_cmax_and_ss(length, j)
        cross = rec["max_count"]
        atom = max(diag, cross)
        kind = "diagonal" if diag > cross else ("tie" if diag == cross else "aligned-cross")
        ss = n * ss_one + rec["ss_cross"]
        energy = Fraction(ss, (n * length) ** (2 * j))
        po = J.po_max_atom(n, length, j)
        rows.append(
            {
                "d": d,
                "j": j,
                "N": n,
                "L": length,
                "diagonal": diag,
                "aligned_cross": cross,
                "atom": atom,
                "winner": kind,
                "mass": winner_mass(atom, n, length, j),
                "aligned_mass": winner_mass(cross, n, length, j),
                "diagonal_mass": winner_mass(diag, n, length, j),
                "max_dist": rec["max_dist"],
                "generic_projection": rec["generic_max"],
                "cr_projection": rec["cr_max"],
                "po_atom": po["count"],
                "po_partition": po["partition"],
                "po_cross": po["count"] if po["partition"] != [j] else None,
                "energy": energy,
                "rho_eff": rho_of(energy, n, j),
                "passes": passes(energy, n, j),
                "kappa": rec["max_kappa"],
                "ss_cross": rec["ss_cross"],
                "line_energy": Fraction(ss_one, length ** (2 * j)),
                "line_rho": rho_of(Fraction(ss_one, length ** (2 * j)), n, j),
            }
        )

    # Projective cross atom: best partition that is not a single part.
    # po_max_atom returns the overall max, which may be the diagonal.
    # Recompute the best mixed partition explicitly for the narrative cells.
    def best_mixed(n: int, length: int, words: int) -> int:
        cmax = J.cmax_by_length(length, words)
        best = 0

        def rec(remaining: int, max_part: int, parts: list[int]) -> None:
            nonlocal best
            if remaining == 0:
                if len(parts) <= n and len(parts) >= 2:
                    ways = math.factorial(words)
                    prod = 1
                    for m in parts:
                        ways //= math.factorial(m)
                        prod *= cmax[m]
                    best = max(best, ways * prod)
                return
            for m in range(1, min(max_part, remaining) + 1):
                parts.append(m)
                rec(remaining - m, m, parts)
                parts.pop()

        rec(words, words, [])
        return best

    for row in rows:
        row["digit_cross"] = best_mixed(row["N"], row["L"], row["j"])

    # j=4 achievement ratios on the balanced class
    betas = {}
    for d, count in ((1, 96), (2, 3192), (3, 80502)):
        length = 4**d
        ceiling = (6**d) * length**2
        betas[d] = {
            "count": count,
            "ceiling": ceiling,
            "beta": Fraction(count, ceiling),
        }
    betas[2]["shift"] = 4224
    betas[2]["sigma"] = 4320
    betas[3]["equal_step_cap"] = peaks_d3["top"][0]["peak_sum"]

    # Oracle locks
    by = {(r["d"], r["j"]): r for r in rows}
    if by[(2, 4)]["aligned_cross"] != 3192:
        raise SystemExit("oracle 3192 failed")
    if by[(1, 3)]["aligned_cross"] != 12 or by[(1, 3)]["diagonal"] != 12:
        raise SystemExit("d=1 j=3 tie failed")
    if by[(1, 4)]["aligned_cross"] != 96:
        raise SystemExit("two-slope saturation failed")
    if peaks_d3["top"][0]["peak_sum"] != 144240:
        raise SystemExit("d=3 peak cap changed")
    if peaks_d3["top"][0]["peak_sum"] >= by[(3, 4)]["diagonal"]:
        raise SystemExit("equal-step cap no longer below the diagonal")
    if peaks_d3["top"][1]["peak_sum"] != 67200:
        raise SystemExit("d=3 second class is not 67200")
    if by[(2, 5)]["digit_cross"] != 30720 or by[(2, 5)]["cr_projection"] != 51360:
        raise SystemExit("j=5 bank split changed")
    if by[(2, 6)]["digit_cross"] != 737280 or by[(2, 6)]["cr_projection"] != 2102400:
        raise SystemExit("j=6 bank split changed")
    for row in rows:
        if row["cr_projection"] is not None and row["cr_projection"] != row["generic_projection"]:
            raise SystemExit(f"cube-ratio left the per-multiset projection at d={row['d']} j={row['j']}")

    # Sigma split on the winning bin, kappa (2,2) only, then confirm no other
    # kappa of this step vector exceeds it by trusting the exhaustive grid.
    sigma = (2, 1, 2, 1)
    slopes = [1, 2, 3, 6]
    win_s, win_t = sigma5["best_S"], sigma5["best_T"]
    dist_c = rep_c = 0
    for masks in iproduct(range(4), repeat=4):
        k0 = sum(m & 1 for m in masks)
        k1 = sum((m >> 1) & 1 for m in masks)
        if (k0, k1) != (2, 2):
            continue
        rs = tuple(slopes[m] for m in masks)
        sg = tuple(sigma[m] for m in masks)
        # Count the winning bin by the two-free pivot.
        pivot = other = None
        for i in range(4):
            for k in range(i + 1, 4):
                if rs[i] != rs[k] or sg[i] != sg[k]:
                    # Slopes may agree while steps differ; the weighted steps
                    # r*sigma are the coefficients that must differ.
                    pass
        # Direct: steps are small, 16^2 pivot on coordinates 0,1 if the
        # weighted steps of two coordinates differ.
        coeffs = [rs[i] * sg[i] for i in range(4)]
        steps = list(sg)
        p = o = None
        for i in range(4):
            for k in range(i + 1, 4):
                if steps[i] != steps[k] or coeffs[i] != coeffs[k]:
                    # Need a nonzero determinant of (step, coeff).
                    det = steps[i] * coeffs[k] - steps[k] * coeffs[i]
                    if det:
                        p, o = i, k
                        break
            if p is not None:
                break
        if p is None:
            continue
        free = [i for i in range(4) if i != p and i != o]
        det = steps[p] * coeffs[o] - steps[o] * coeffs[p]
        got = 0
        for a in range(16):
            for b in range(16):
                sf = steps[free[0]] * a + steps[free[1]] * b
                tf = coeffs[free[0]] * a + coeffs[free[1]] * b
                # det * q_p = step_o * (T - tf) - coeff_o * (S - sf)? 
                # step_p qp + step_o qo = S - sf
                # coeff_p qp + coeff_o qo = T - tf
                rhs_s = win_s - sf
                rhs_t = win_t - tf
                # det * q_p = coeff_o * rhs_s - step_o * rhs_t
                num = coeffs[o] * rhs_s - steps[o] * rhs_t
                if num % det:
                    continue
                qp = num // det
                if (rhs_s - steps[p] * qp) % steps[o]:
                    continue
                qo = (rhs_s - steps[p] * qp) // steps[o]
                if 0 <= qp < 16 and 0 <= qo < 16:
                    got += 1
        if len(set(rs)) == 4:
            dist_c += got
        else:
            rep_c += got
    if dist_c + rep_c != sigma5["best_count"]:
        raise SystemExit(f"sigma split {dist_c}+{rep_c} != {sigma5['best_count']}")

    obstruction = J.shift_image_contains((0, -30, 4, 9))
    if obstruction["relation_holds"] or obstruction["consistent_over_Q"]:
        raise SystemExit("recorded peaks unexpectedly align")

    print("fibers d=2")
    fiber_ag = J.analyze_kappa_terminal(2, (2, 2), 30, 75)
    fiber_dist = J.analyze_kappa_terminal(2, (2, 2), 26, 66)
    if fiber_ag["count"] != 3192 or fiber_ag["distinct_count"] != 1056:
        raise SystemExit("fiber oracle failed")
    print("fibers d=3")
    fiber_d3 = J.analyze_kappa_terminal(3, (2, 2, 2), 124, 820)
    if fiber_d3["count"] != 80502:
        raise SystemExit(f"d3 fiber {fiber_d3['count']}")

    print("admissibility and blocks")
    admissibility = {}
    for d in range(1, 6):
        admissibility[str(d)] = {
            "aligned": J.check_aligned(d)["ok"],
            "digit": J.check_generic(d)["ok"],
            "cube_ratio": J.check_cube_ratio(d)["ok"],
            "projective": J.check_projective(d, 6)["ok"],
        }
        if not all(admissibility[str(d)].values()):
            raise SystemExit(f"admissibility failed at d={d}")
    slopes4 = [1, 2, 3, 6]
    shifted = J.check_gapped_lines(slopes4, [1, 1, 1, 1], [-4, -5, -5, -6], 16, 32, 500)
    stepped = J.check_gapped_lines(slopes4, [2, 1, 2, 1], [0, 0, 0, 0], 16, 64, 500)
    if not shifted["ok"] or shifted["points"] != 64:
        raise SystemExit(f"translated bank is not admissible: {shifted}")
    if not stepped["ok"] or stepped["points"] != 64:
        raise SystemExit(f"unequal-step bank is not admissible: {stepped}")
    admissibility["translated_n4"] = shifted
    admissibility["unequal_step_n4"] = stepped
    block = J.admissible_block_h3(324)
    if not block["admissible"]:
        raise SystemExit("h3 configuration is not admissible")
    h2 = J.miniature_h2(4)
    if not h2["ok"] or h2["block_contribution"] > h2["max_atom"]:
        raise SystemExit("h2 miniature inconsistent")

    # Two-slope brute of the projective formula at one extra point.
    if J.po_brute([1, 2], 4, 5, 23) != 480:
        raise SystemExit("projective brute failed")

    payload = {
        "rows": [
            {
                **{k: (str(v) if isinstance(v, (Fraction, Decimal)) else v) for k, v in row.items()},
            }
            for row in rows
        ],
        "betas": {str(k): {kk: str(vv) if isinstance(vv, Fraction) else vv for kk, vv in v.items()} for k, v in betas.items()},
        "sigma": {
            "grid_max": sigma5["best_count"],
            "sigma": sigma5["best_sigma"],
            "kappa": sigma5["best_kappa"],
            "S": sigma5["best_S"],
            "T": sigma5["best_T"],
            "trials": sigma5["trials"],
            "distinct": dist_c,
            "repeated": rep_c,
        },
        "shift": {
            "zero": 3192,
            "best": 4224,
            "beta": [-4, -5, -5, -6],
            "box": 6,
            "upper": 4224,
        },
        "obstruction": obstruction,
        "fiber_ag": fiber_ag,
        "fiber_dist_bin": {
            "count": fiber_dist["count"],
            "distinct_count": fiber_dist["distinct_count"],
            "repeated_count": fiber_dist["repeated_count"],
            "max_distinct_tuple_fillings": fiber_dist["max_distinct_tuple_fillings"],
        },
        "fiber_d3": fiber_d3,
        "d4_search": search,
        "d5_center": d5,
        "d5_diagonal": J.ap_cmax_and_ss(1024, 4)[0],
        "block_h3": {k: v for k, v in block.items() if k != "design_product"},
        "block_h2": h2,
        "admissibility": admissibility,
        "formula_check": formula_check,
        "kernel_check": kernel_check,
        "peaks_d3_top": peaks_d3["top"][0],
    }
    # design_product is an int and is useful; keep it
    payload["block_h3"]["design_product"] = str(block["design_product"])
    (RESULTS / "joint_terminal_mass.json").write_text(json.dumps(payload, indent=2) + "\n")
    text = render(rows, betas, payload)
    (ROOT / "joint-terminal-mass-report.md").write_text(text)
    print("wrote report", len(text), "chars")


def render(rows: list[dict], betas: dict, payload: dict) -> str:
    by = {(r["d"], r["j"]): r for r in rows}
    h3 = payload["block_h3"]
    h2 = payload["block_h2"]
    fag = payload["fiber_ag"]
    fd3 = payload["fiber_d3"]
    sig = payload["sigma"]
    search = payload["d4_search"]
    d5 = payload["d5_center"]

    def cell(d: int, j: int) -> str:
        r = by[(d, j)]
        return (
            f"| {d} | {r['N']} | {j} | {r['diagonal']} | {r['aligned_cross']} | "
            f"{r['digit_cross']} | {r['max_dist']} | {r['winner']} | {r['mass']} |"
        )

    census = "\n".join(cell(r["d"], r["j"]) for r in rows)
    rho_lines = "\n".join(
        f"| {r['d']} | {r['j']} | {sci(r['energy'])} | {format(r['rho_eff'], '.6f')} | "
        f"{sci(r['line_energy'])} | {format(r['line_rho'], '.6f')} | {'yes' if r['passes'] else 'NO'} |"
        for r in rows
    )

    # Block masses
    nq = 18 * 324
    design_mass = Fraction(h3["contribution"], nq**6)
    diag_mass = Fraction(h3["diagonal_cmax"], nq**6)
    ratio = Fraction(h3["diagonal_cmax"], h3["contribution"])

    rep = fag["richest_repeated"][0]
    dist = fag["richest_distinct"][0]
    rep3 = fd3["richest_repeated"][0]
    dist3 = fd3["richest_distinct"][0]

    b1 = betas[1]["beta"]
    b2 = betas[2]["beta"]
    b3 = betas[3]["beta"]

    return f"""# Joint terminal mass of admissible rational Slopes configurations

This note records an exact search for admissible rational configurations in the sense of the affine collision test: N distinct positive rational slopes, N² rational points on each line, all N³ abscissae distinct and all N³ ordinates distinct. The quantity being maximized is the heaviest atom of the uniform law on those N³ records, under the sum-sum-product word

(x, y, r) ★ ⋯ ★ (x, y, r) = (∑ xᵢ, ∑ yᵢ, ∏ rᵢ).

The search maximizes that atom. Every count below was produced by `scripts/enum_ag.cpp` or `scripts/jt_core.py`, and `scripts/build_report.py` recomputes the Python side before writing this file. No count has been extended from a small N to a scaling law.

## 1. The atom, and a bound that holds for every admissible configuration

Let L = N² and write ν for the uniform measure on the NL records. For a word of length j ≥ 2 the atom mass is c / (NL)ʲ, where c is the number of ordered j-tuples of records with a given (X, Y, P).

Two linear constraints act on the abscissae of a word. If all j slopes are equal, the second constraint is a multiple of the first, the product P = rʲ names the line, and distinct abscissae on that line give at most L^{{j-1}} realizations. If at least two slopes differ, the two forms ∑ x and ∑ r x are independent, so at most L^{{j-2}} realizations lie on any one ordered slope word. There are at most Nʲ such words. Therefore every admissible configuration, on any slope set, satisfies

c ≤ L^{{j-1}} + Nʲ L^{{j-2}},

and the uniform energy Eⱼ = ‖ν^{{*j}}‖₂² obeys Eⱼ ≤ max mass ≤ N^{{-j-2}} + N^{{-4}}. The two terms are the monochromatic piece and the cross piece after substituting L = N².

The affine collision test asks for Eⱼ < N^{{-j/150000}} at every j, with ρ = 1/300000. The cap N^{{-4}} lies under that threshold for every fixed j < 600000 and every sufficiently large N. The computations in this note live at j ≤ 7, where the inequality holds with a wide margin for every configuration that was built. They are not a counterexample, and the cap does not reach moments j ≥ 600000. Passing a finite list of moments is not the full test.

## 2. The small-prime hypercube

The remaining Regime 3 benchmark is the group of square-free products of the first d primes,

R = {{ ∏_{{i∈A}} pᵢ : A ⊆ {{1,…,d}} }}, N = 2ᵈ, L = 4ᵈ.

A word has valuation sum κ ∈ {{0,…,j}}ᵈ, and the number of ordered words with that sum is ∏ᵢ C(j, κᵢ). The product of the slopes is constant on κ and separates different κ. In particular a pure power rʲ occurs only for the constant word on that line, so monochromatic terminals never mix with cross terminals.

On this R the most popular j = 2 class has N ordered pairs, and the most popular j = 3 class has 3ᵈ. For j = 4 the balanced class κ = (2,…,2) has 6ᵈ ordered words.

## 3. Two theorems that fix j = 2 and j = 3

**j = 2.** On any line with distinct abscissae, a two-fold sum has at most L realizations, and an arithmetic progression meets L. A cross word has two different slopes, so the 2×2 system determines both abscissae and contributes at most one realization. The heaviest cross class has N pairs. For N > 1 one has N < L, so every admissible configuration on this slope set has maximum atom at most L, and every bank that puts an arithmetic progression of length L on some line achieves L. The mass of that atom is

L / (NL)² = N^{{-4}}.

The enumerator meets the cross ceiling exactly, at the zero filling, for every computed d: the cross count is 2, 4, 8, 16 at d = 1, 2, 3, 4, and the diagonal is 4, 16, 64, 256.

**j = 3.** The number of ordered triples in {{0,…,L-1}} summing to s is

c(s) = C(s+2, 2) − 3 C(s−L+2, 2) + 3 C(s−2L+2, 2) − C(s−3L+2, 2),

with C(n, 2) = 0 for n < 2. This is the inclusion-exclusion expansion of (1−xᴸ)³(1−x)^{{-3}}. For L ≤ s ≤ 2L−1 the forward difference is

c(s) − c(s−1) = −2s + 3L − 2,

which is nonnegative exactly for s ≤ (3L−2)/2. The distribution is symmetric about 3(L−1)/2. For even L the two central values are equal, and substituting s = (3L−4)/2 produces

c = 3L²/4.

The script checks the closed form against the dynamic program for every L ≤ 128, and checks the mode value for every even L in that range ({payload['formula_check']['mismatches']} mismatches).

A cross word contributes at most L realizations, and at most 3ᵈ words share the heaviest product, so the cross atom is at most 3ᵈ L = 12ᵈ when L = 4ᵈ. The diagonal is (3/4)·16ᵈ. Their ratio is (3/4)^{{d−1}}. It equals 1 only at d = 1, and it is strictly smaller for every d ≥ 2. Thus on every arithmetic-progression bank, for every d ≥ 2, the maximum atom is exactly 3L²/4 and its mass is exactly (3/4) N^{{-5}}. No change of baselines, and no common or per-line step, raises the cross side: the pivot bound depends only on distinct abscissae.

The enumerator agrees. At d = 1 the two sides tie at 12. At d = 2, 3, 4 the cross counts are 96, 438 and 2298, against diagonals 192, 3072 and 49152.

## 4. Four admissible banks

All four banks were built in integer arithmetic and checked, for every d ≤ 5, by constructing the point set and rejecting a repeated abscissa or ordinate. Each check returned a collision-free set of size NL.

**Valuation-aligned grid.** On the line of mask m, with r the corresponding slope,

x = L m + q, y = W m + r q, q = 0,…,L−1,

where W = 1 + max(R)·(L−1). The mask is the base-L digit of x and the base-W digit of y. Every word of a fixed κ has the same baseline sum, because the baseline is linear in the valuation. The histograms of (∑ q, ∑ r q) inside one κ are therefore one terminal. This is the densification.

**Digit-separated grid.** x = M^{{idx(r)}} + q and y = K^{{idx(r)}} + r q, with M > j(L−1) and K > j max(r)(L−1). A sum of at most j points has no carry, so the abscissa sum determines the sum of q on each line separately. Different multisets, and different internal allocations of a multiset, are different terminals. The atom of one multiset with multiplicities mᵢ is

j! / (m₁! ⋯ mₜ!) · ∏ cmax(mᵢ),

where cmax(m) is the maximum ordered representation count of an arithmetic progression of length L. The projective bank below has the same count.

**Cube-ratio bank.** x = Z r + q and y = r x, with Z > max(r)(L−1). Every slope is a ratio of a point on its line, and a large Z separates the power sums (∑ r, ∑ r²). Multisets with different power sums do not stack. Within a multiset, allocations that share (∑ q, ∑ r q) do stack. On every computed cell the cube-ratio maximum equalled the per-multiset (∑ q, ∑ r q) projection, so the power-sum merge did not create a heavier atom than a single multiset's projection.

**Projective bank.** x = A^{{idx}} (q+1) and y = r x, with a prime A > j L. There is no carry in a sum of j coefficients, so the abscissa sum determines the per-line sums and the ordinate follows. The atom is the same multinomial formula. Different lines occupy different powers of A, so different multisets do not stack even when their slope products agree.

The formula was checked by a direct histogram: for slopes {{1, 2}}, L = 4 and j = 4 it returns 96, and for j = 5 it returns 480, both matching the brute force. At every j = 4 cell the formula's heaviest cross partition is 6 L², and the C++ per-multiset projection equals that number (96, 1536, 24576 at d = 1, 2, 3). At j = 5 and j = 6 the coarser (∑ q, ∑ r q) projection, which merges distinct per-line allocations whenever their totals agree, is strictly larger than the digit-separated atom. That projection is exactly the cube-ratio atom, because the cube-ratio terminal sees the power sums and those two totals. It is not the digit-separated atom and it is not the projective atom. For every d ≤ 3 the cube-ratio maximum equals this projection, so merging distinct multisets of equal power sums did not raise it further.

## 5. Census

The aligned column is the exact maximum of the valuation-aligned grid over cross words. The digit column is the exact heaviest cross atom of the digit-separated and projective banks. The diagonal is the monochromatic arithmetic-progression atom. The configuration's equal-step maximum is the larger of the diagonal and the aligned cross atom. `dist` is the heaviest atom that uses only words with j distinct slopes.

| d | N | j | diagonal | aligned cross | digit cross | distinct-slope | winner | mass of the winner |
|---|---|---|----------|---------------|-------------|---------------|--------|--------------------|
{census}

The winner column compares the diagonal with the valuation-aligned cross atom. At j = 2 the diagonal wins, at mass exactly N^{{-4}}. At j = 3 the diagonal wins for every d ≥ 2, and d = 1 is a tie. At j = 4 the aligned cross wins for d = 1 and d = 2, and the diagonal wins for d = 3.

The other banks split at N = 4. For j = 5 the digit-separated atom is 30720, below the diagonal 39280, while the cube-ratio bank, whose atom is the per-multiset (∑ q, ∑ r q) projection, reaches {by[(2,5)]['generic_projection']}, above the diagonal and below the aligned atom 105540. For j = 6 a single digit-separated multiset already wins: the partition (3, 3) has atom

6!/(3! 3!) · 192² = 737280 > 577744,

the cube-ratio projection reaches {by[(2,6)]['generic_projection']}, and the aligned bank reaches 4021740.

Which bank is used decides the atom. Digit separation and the projective coordinate keep per-line sums apart, and at N = 4 that is the difference between falling short of the diagonal at j = 4 and j = 5 and clearing it at j = 6. The cube-ratio bank, which adds those per-line sums back together, clears the diagonal one word-length earlier. Valuation alignment, which also stacks distinct multisets of one product, clears it at j = 4.

No computed distinct-slope atom beats the diagonal. The words that beat it repeat slopes. Repetition is legal for the uniform law on records; several Round XXVIII arguments condition on distinct rows, and those arguments do not see this atom.

## 6. What N = 4, j = 4 actually looks like

Slopes {{1, 2, 3, 6}}, L = 16, diagonal 2736. The balanced class κ = (2, 2) has 36 ordered words and pivot ceiling 36 · 16² = 9216.

The valuation-aligned grid puts 3192 of them on the single bin (∑ q, ∑ r q) = (30, 75). Of those, 2136 repeat a slope and 1056 do not. Each piece alone is below 2736. Their sum is above it. The achievement ratio against the ceiling is 3192/9216 = {b2}.

The same class splits into three multisets:

| multiset | ordered words | own maximum | bin |
|---|---|---|---|
| {{1,1,6,6}} | 6 | 1536 | (30, 105) |
| {{2,2,3,3}} | 6 | 1536 | (30, 75) |
| {{1,2,3,6}} | 24 | 1152 | (26, 66) |

Each double multiset is the two-slope configuration of Section 7 and saturates: 6 · 16² = 1536, and all 12 of those words have a fiber of size 256 at their own mode. The sum of the three maxima is 4224, which is also the sum of the 36 per-word maxima. No alignment can exceed 4224 while every line keeps step 1, because a translation does not change a word's internal histogram.

The three recorded modes are not themselves translatable onto one bin. Multiplicities satisfy M₂ = (M₁ + M₃)/2 coordinatewise, and the same identity holds after weighting by the slopes, so every integer per-line translation obeys

shift(M₂) = (shift(M₁) + shift(M₃)) / 2

on both the abscissa sum and the ordinate sum. The recorded gaps violate that relation (the linear system over ℚ is inconsistent; rank 2). Each multiset nevertheless attains its maximum at more than one bin. An exhaustive search of translations with coordinates in {{−6,…,6}} — 28561 vectors, every evaluation exact — finds β = (−4, −5, −5, −6) with count 4224, equal to the upper bound. The zero translation, which is the valuation-aligned grid, scores 3192. Both point sets are admissible: the translated intervals were rebuilt with gaps G = 32 and K = 500 and had 64 distinct abscissae and ordinates.

Unequal steps change the shape, not only the location. The exhaustive grid of steps in {{1,2,3,4,5}}⁴, with a separate histogram for each κ, has maximum 4320 at steps (2, 1, 2, 1), on κ = (2, 2), at bin (45, 120). The same grid reproduces 3192 at (1, 1, 1, 1). Of the 4320 realizations, {sig['repeated']} repeat a slope and {sig['distinct']} do not. The configuration is admissible for gaps G = 64 and K = 500. The pivot ceiling is still 9216, since each line still has L points. 4320 remains far below that ceiling and far below any reading of the universal cap as an AC failure: the mass is 4320/64⁴ = {winner_mass(4320, 4, 16, 4)}.

The digit-separated and projective banks stop at 1536 on this class, and their heaviest atom overall is the diagonal 2736. Cube-ratio agrees with the digit projection. Alignment, and then a translation, and then a change of steps, are what cross the diagonal. Separation does not.

## 7. The two-slope saturation, and why it dies as L grows

Let the slopes be {{1, r}} and let j = 4. The class with two copies of each slope has C(4, 2) = 6 ordered words. For every such word the pair-sums U (the two positions of slope 1) and V (the two positions of slope r) are the only data in the two equations, and both words peak when U = V = L−1, at the same (S, T), with L² realizations each. The aligned baselines agree, so the atom is exactly 6 L².

At L = 4 this is 96, against diagonal 44. At L = 16 it is 1536, against diagonal 2736. The diagonal grows like L³ and the saturated cross atom grows like L², so the two-slope figure wins only while L is small. The N = 4 win in Section 6 is not this figure alone. It is the stacking of that figure with a second saturated pair and with the 24 distinct-slope words.

Measured achievement ratios on the balanced class, aligned grid, j = 4:

| d | N | aligned count | ceiling 6ᵈ L² | β |
|---|---|---|---|---|
| 1 | 2 | 96 | {betas[1]['ceiling']} | {b1} |
| 2 | 4 | 3192 | {betas[2]['ceiling']} | {b2} |
| 3 | 8 | 80502 | {betas[3]['ceiling']} | {b3} |

β = 1, then {b2}, then {b3}. Three values are not a scaling law. They are recorded so that a later asymptotic claim has to face them.

## 8. At N = 8 the equal-step cross atom loses, and the loss is strict

For d = 3, j = 4 the aligned cross atom is 80502 at (124, 820), κ = (2, 2, 2), against diagonal 174784. The digit and cube-ratio cross atoms are 24576 = 6 · 64², the saturated two-line pattern, also below the diagonal. The distinct-slope atom is 41448, still below.

The same cap covers every equal-step bank, not only the four named ones. The sum of the per-word maxima inside κ = (2, 2, 2) is 144240, and every other κ is at most 67200. A per-line translation cannot push a class above the sum of its per-word maxima. Different classes have different products. The diagonal is 174784. Therefore every admissible configuration whose lines are arithmetic progressions of one common step has maximum atom 174784 on this slope set, achieved by any single line. Every equal-step cross terminal, under every choice of per-line translations, sits at or below 144240. Unequal steps change each word's histogram and are outside this cap.

Unequal steps were optimized only at N = 4, where they raised 4224 to 4320. They were not searched at N = 8. That search is open. The equal-step cap is not open.

## 9. Larger N, as lower bounds only

At d = 4, j = 4 the balanced class has 1296 words and L = 256. A full histogram is about 5.6·10¹² inner steps and was not run. An exact coordinate search, starting at the mean bin (510, 18360) and at eight deterministic shifts, every evaluation an exact count, reached {search['count']} at ({search['best_S']}, {search['best_T']}). The diagonal, from the same dynamic program as the census, is 11184896. The search did not beat the diagonal. It is a lower bound on one class, not a determination of the maximum. The pivot ceiling on that class is 1296 · 256² = 84934656, which does sit above the diagonal, so the comparison is genuinely open.

At d = 5, j = 4 the mean bin of the balanced class, S = {d5['S']} and T = {d5['T']}, has exact count {d5['count']}. The diagonal is {payload['d5_diagonal']}. The ratio of those two integers is {Fraction(payload['d5_diagonal'], d5['count'])}, about 171.68. The mean bin is a lower bound on the cross atom, and it lies below the diagonal. The location of the maximum bin was not determined.

## 10. Round XXVIII's two sparse fixtures, rebuilt as admissible sets

Both fixtures in Round XXVIII were written to show that a high conditional filling rate can coexist with a low unconditional terminal. The question here is whether an admissible densification turns either one into a high-mass terminal, or whether the small mass is an artifact of forbidding the configurations above.

**Block scales.** The design fixes k = 2 blocks of h roles, j = kh, and one exponent coordinate of odd length M = 3. A block-complete word uses each role once, the same exponent inside a block, and exponents summing to S = k(M−1)/2. The displacements satisfy one global sum and one weighted sum per block, rank k+1, so the fiber has codimension k+1.

For h = 3, j = 6, N = 18 and Q = N² = 324 the centered box [−162, 161] contains exactly {h3['fiber']} kernel points. There are {h3['ordered_words']} ordered block-complete words, all of the same slope product, and the cancelling tags give them the same baseline sum. Their contribution to that one terminal is

{h3['ordered_words']} · {h3['fiber']} = {h3['contribution']}.

The same lines, as centered arithmetic progressions of length 324, have monochromatic atom {h3['diagonal_cmax']}. The ratio of the two atoms is {ratio} = {float(ratio):.6f} approximately, from the exact fraction. The masses on the uniform law of this configuration are

design contribution / (18·324)⁶ = {design_mass},

diagonal / (18·324)⁶ = {diag_mass}.

The point set was built and checked: {h3['points']} distinct abscissae and the same number of distinct ordinates. The design contribution is the exact number of block-complete fillings of that terminal. Other words could add further fillings, so it is a lower bound on the atom and the diagonal is another, larger, lower bound on the maximum atom. The global maximum was not enumerated at this size. What the construction does show is that the terminal isolated by the k+1 block equations is three orders of magnitude below the monochromatic atom of the same admissible configuration, which is itself far below the universal cap N^{{-4}}. Densifying the design inside its own equations does not change the count: the fiber is already the full integer kernel in the box. Removing the equations is a different terminal, and on this slope set the monochromatic one is already heavier.

The exponent N^{{-j-k-3}} of the note is the same comparison with Q = N²: the design mass is N^{{-11}} up to the determinant of the kernel, and the diagonal mass is N^{{-8}} up to the local central coefficient. The measured ratio {ratio} sits next to 18³ = 5832. That is a finite identity at this (h, k, M, Q), not a theorem for every block design.

A smaller cousin with h = 2, so that the two slopes inside a block are rationally dependent and the model is not the one in the note, can be enumerated completely. At Q = 4, N = 12, centered box [−2, 1], the configuration is admissible ({h2['points']} points), the block-complete contribution is {h2['block_contribution']}, the diagonal is {h2['diagonal_cmax']}, and the exact maximum atom is {h2['max_atom']}. Even in this miniature the maximum is the cross side, and it is larger than the block contribution. The block terminal is a selected low atom of an admissible configuration whose heaviest atom lies elsewhere.

**MDS.** The Round XXVIII menu uses many disjoint families and keeps a high fiber only inside one family, so the unconditional mass stays small. On the hypercube the whole slope set is one family when one asks for a single product class. The digit-separated bank is the admissible form of "one multiset, no stacking across multisets." At N = 4, j = 4 its cross atom is 1536, below the diagonal. The valuation-aligned bank is the densification, and it reaches 3192 by stacking the three multisets of one product, including repeated draws of the same lines. The densification is real, it is admissible, and it is a bounded factor (4224/1536 = 11/4 after the optimal translation), not an escape from the N^{{-4}} cap.

## 11. Displacement rank, cofactor, and shape, on the terminals that are actually heavy

Round XXVIII bounds the multiplicative rank of genuine abscissa changes, and the number of projective cofactor orbits, under an all-law failure hypothesis this search does not produce. The same quantities are nevertheless well-defined on any positive terminal. They were evaluated on the aligned terminals by replaying every filling.

On (30, 75) at N = 4, j = 4, all 36 words of κ = (2, 2) contribute. The atom splits 2136 + 1056 as above. There are {fag['shapes_scale_reciprocal']} ordered shapes up to a common scale and componentwise reciprocal, and {fag['moebius_cross_ratios']} distinct ordered cross ratios. A full-dimensional fiber has affine dimension j−2 = 2, so its annihilator is exactly span{{1, r}} and the cofactor orbit is the Möbius orbit of the slope word.

The richest repeated word is {rep['slopes']}, with {rep['fillings']} fillings, conditional rate {rep['rate']}, affine dimension {rep['affine_dim']}, and displacement rank {rep['displacement_rank']} on {len(rep['displacement_primes'])} primes. The slice whose coordinate changes from the lexicographically smallest filling are all powers of 2 has size {rep['power_of_two_subfiber']} out of {rep['fillings']}. The richest distinct word is {dist['slopes']}, with {dist['fillings']} fillings, rate {dist['rate']}, affine dimension {dist['affine_dim']}, rank {dist['displacement_rank']}. Its power-of-two slice has size {dist['power_of_two_subfiber']}.

The repeated word saturates the pivot bound. Its displacements are not confined to a rank-1 group: rank 6, and only 25 of the 256 fillings lie in the power-of-two slice. This is compatible with a theorem that limits low-rank subfibers, and it is not a counterexample to that theorem. The hypotheses of the Round XXVIII forecast, in particular an all-law failure at a large moment, are not met by any configuration in this note.

At the N = 8 aligned terminal (124, 820) the replay returns 80502, matching the enumerator, split {fd3['distinct_count']} distinct-slope and {fd3['repeated_count']} repeated. Shapes up to scale and reciprocal: {fd3['shapes_scale_reciprocal']}. Möbius cross ratios: {fd3['moebius_cross_ratios']}. The richest repeated word {rep3['slopes']} has {rep3['fillings']} fillings, rate {rep3['rate']}, affine dimension {rep3['affine_dim']}, displacement rank {rep3['displacement_rank']}. The richest distinct word {dist3['slopes']} has {dist3['fillings']} fillings, rate {dist3['rate']}, affine dimension {dist3['affine_dim']}, rank {dist3['displacement_rank']}. The conditional rate on the repeated word is close to 1, and the unconditional atom is still below the diagonal, by Section 8. High conditional filling and a high unconditional atom are independent properties. The first can hold while the second fails, which is the Round XXVIII phenomenon, and both can hold together, which is Section 6.

## 12. Collision energy

Eⱼ = (N · SS(AP) + SS(cross)) / (NL)^{{2j}}, where SS(AP) is the sum of squares of the monochromatic representation counts and SS(cross) is the sum of squares of the aligned cross histogram, summed over product classes. The monochromatic lines have distinct products, so there is no cross term between them. Every computed moment passes Eⱼ < N^{{-j/150000}}.

| d | j | E | ρ_eff | single-line E | single-line ρ_eff | passes |
|---|---|---|-------|---------------|-------------------|--------|
{rho_lines}

ρ_eff = −log E / (2 j log N). The single-line energy is the uniform law on one arithmetic progression, with the slope coordinate frozen. At these small j both laws pass, because N^{{-j/150000}} is still close to 1. The cap of Section 1 puts the uniform law under the threshold for all j < 600000. A single progression, whose energy is of order 1/L = N^{{-2}}, stays under the threshold only for j < 300000. Neither statement is an AC failure, and neither is a proof of the test at every moment.

## 13. Ledger

**Proved, and checked against the enumerator.**

- The universal atom and energy cap of Section 1, for every admissible configuration.
- j = 2: the maximum atom on this slope set is L for every AP bank, mass exactly N^{{-4}}, and the cross side cannot win.
- j = 3, even L: the monochromatic atom is 3L²/4. For every d ≥ 2 it is strictly heavier than every cross atom of every admissible configuration on this slope set. Mass (3/4) N^{{-5}} on AP banks.
- Two slopes, j = 4: the aligned atom of the balanced class is exactly 6L².
- N = 4, j = 4: no unit-step translation stacks the three recorded multiset modes, and a translation does achieve the sum of the per-word maxima, 4224.
- N = 8, j = 4: every equal-step AP bank has maximum atom equal to the diagonal 174784. The equal-step cross cap 144240 is strict.

**Exact at the computed sizes, and not extended.**

- The census table, including the digit-separated atoms from the multinomial formula and the aligned atoms from the integer histogram.
- The step search: maximum 4320 on {{1,…,5}}⁴ at N = 4, j = 4, with the distinct/repeated split above.
- The N = 16, j = 4 lower bound 795048 and the N = 32 mean-bin count {d5['count']}.
- The block configuration at N = 18, Q = 324, and the miniature at Q = 4.
- The displacement ranks, cofactor dimensions, and shape counts on the two aligned terminals.
- Admissibility of all four banks for d ≤ 5, of the translated and unequal-step banks at N = 4, and of the block point sets.

**Open.**

- Whether any unequal-step bank at N ≥ 8, j = 4 beats the diagonal. The equal-step case is settled and does not.
- The true maximum at N ≥ 16, j = 4. The search lower bound does not beat the diagonal, and the pivot ceiling does, so the comparison is open.
- The behaviour of β(d) for the balanced class. The three computed values are 1, {b2}, {b3}. No scaling is claimed, and the N = 16 search is not a fourth value of β.
- The affine collision test at moments j ≥ 600000, where the universal cap stops being enough.
- Whether a non-progression point set can push a j = 3 monochromatic atom above 3L²/4. The cross side cannot, on this slope set.

**Refuted at the sizes where the histograms were finished.**

- Admissibility does not force a projective, digit-separated, low-mass regime. At N = 4, j = 4 the aligned and translated banks sit above the diagonal, and at j = 6 even the digit-separated bank does.
- Admissibility does not force a high joint terminal mass either. At N = 8, j = 4 every equal-step bank is capped by the diagonal, strictly below the equal-step cross ceiling.
- A conditional filling rate of 1 does not by itself produce a high unconditional atom, and it does not forbid one. The block design has a large fiber and a small atom. The N = 4 balanced terminal has saturated repeated words and an atom above the diagonal.
- Cross words do not beat the diagonal at j = 2, or at j = 3 for any d ≥ 2, on this hypercube.
- None of these configurations is an affine-collision counterexample.

## 14. Reproduction

From `grok-research/11-joint-terminal-mass-lab`:

```
g++ -O3 -march=native -std=c++17 -o scripts/enum_ag scripts/enum_ag.cpp
g++ -O3 -march=native -std=c++17 -o scripts/enum_extra scripts/enum_ag.cpp
```

The census in `results/cpp_enum.jsonl` is the output of `enum_ag` on

`full` for (d, j) in {{1}}×{{2..6}}, {{2}}×{{2..6}}, {{3}}×{{2..4}}, {{4}}×{{2,3}},

then `search 4 4`. The balanced-class mean at d = 5 is `bin 5 4 2046 441936`, saved as `results/d5_center.json`. The census file also contains one earlier probe of the same class at T = 11970, whose count 144 is the exact size of that off-mean bin and is not the center. Peak sums, the step grid, and the translation search are `enum_extra peaks`, `grid 5`, and `shifts 6`. Then

```
python3 scripts/build_report.py
```

regenerates `results/joint_terminal_mass.json` and this file. The script exits if the N = 4, j = 4 aligned count is not 3192, if the d = 1, j = 3 tie is not 12, if the two-slope atom is not 96, or if the N = 8 equal-step cap is not strictly below the diagonal.
"""


if __name__ == "__main__":
    main()
