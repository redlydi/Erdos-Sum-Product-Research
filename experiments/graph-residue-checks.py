"""Exact finite checks for graph likelihood, ordered fibers and cube recovery."""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations, product
from math import gcd, prod
from random import Random


def vp(x, q):
    j = 0
    while x % q == 0:
        x //= q
        j += 1
    return j


def conditional(word, prime, j, counts):
    a = prime**j
    previous = sum(n for x, n in counts.items() if x % a == word % a)
    if not previous:
        return Fraction(0)
    return Fraction(sum(n for x, n in counts.items()
                        if x % (a * prime) == word % (a * prime)), previous)


def expected_lr(sample, numerator, denominator, p, positions):
    return sum(Fraction(c, sum(sample.values())) *
               prod(conditional(x, p, i, numerator) /
                    conditional(x, p, i, denominator) for i in positions)
               for x, c in sample.items())


def graph_checks():
    rng = Random(1729)
    checks = 0
    for _ in range(30):
        a = rng.sample(range(1, 200), 12)
        b = rng.sample(range(1, 100), 6)
        fibers = {y: rng.sample(a, rng.randint(2, len(a))) for y in b}
        graph_product = Counter(x*y for y in b for x in fibers[y])
        for p, y in product((2, 3, 5), b):
            neighborhood = Counter(fibers[y])
            conditional_product = Counter(x*y for x in fibers[y])
            for indices in ((0,), (0, 2, 3), (1, 3, 5), (0, 2, 6, 8)):
                shifted = tuple(i+vp(y,p) for i in indices)
                assert expected_lr(Counter(a), neighborhood, Counter(a), p, indices) <= 1
                assert expected_lr(conditional_product, graph_product,
                                   conditional_product, p, shifted) <= 1
                for x in neighborhood:
                    for j in indices:
                        assert conditional(x,p,j,neighborhood) == conditional(
                            x*y,p,j+vp(y,p),conditional_product)
                checks += 1
    return checks


def residue_checks():
    cases = 0
    edge_count = 0
    for bits in range(1, 1 << 8):
        a = tuple(i+1 for i in range(8) if bits >> i & 1)
        for q, t in product(range(2, 5), range(6)):
            edges = [(x,y,vp(y,q)) for x,y in product(a, repeat=2)
                     if vp(x,q) < vp(y,q)]
            if not edges:
                continue
            for f in (lambda x,y:x+y, lambda x,y:x-y, lambda x,y:(x+t)*(y+t)):
                groups = defaultdict(list)
                for x,y,j in edges:
                    m = q**j
                    d = m//gcd(t,m)
                    size = sum((x-u)%d == 0 for u in a)
                    groups[f(x,y)].append((j,size))
                for g in groups.values():
                    for rank, (_,size) in enumerate(sorted(g)):
                        assert size >= len(g)-rank
            cases += 1
            edge_count += len(edges)
    return cases, edge_count


def affine_checks():
    checks = 0
    # Compute the required distinguishing depth from exact power moments,
    # then check the weaker evaluation threshold on every eligible pair.
    for r in range(3, 10):
        for k in (2, 3):
            if k == 3 and r > 6:
                continue
            offsets = [2*i+(i % 3 == 2) for i in range(r)]
            words = list(product(range(k), repeat=r))
            depth = 1
            while len({tuple(sum(e*a**j for e,a in zip(w, offsets))
                             for j in range(depth+1)) for w in words}) < len(words):
                depth += 1
            base = (k-1)*r*(offsets[-1]+1)
            x = base + 4*base**(depth+1) + 1
            values = [prod((x+a)**e for a,e in zip(offsets,w)) for w in words]
            assert len(set(values)) == len(words)
            degrees = [sum(w) for w in words]
            pairs = [(u,v) for i,u in enumerate(values) for j,v in enumerate(values)
                     if degrees[i] >= degrees[j]+depth+1]
            for sign in (-1, 1):
                assert len({u+sign*v for u,v in pairs}) == len(pairs)
                checks += len(pairs)
    return checks


def peeling_checks():
    checks = 0
    for r in range(2, 9):
        cutoff = r//2
        high = r+1
        g = []
        for i in range(r):
            a = i+1 if i < cutoff else high
            b = high if i < cutoff else i+1-cutoff
            q5, q7 = 5**(a+1), 7**(b+1)
            g5, g7 = 1+5**a, 1+7**b
            unit_mod = 2*prod(g)
            # Previous generators are units at 5 and 7, so this CRT is valid.
            z = g5 + q5*((g7-g5)*pow(q5,-1,q7)%q7)
            z += q5*q7*((1-z)*pow(q5*q7,-1,unit_mod)%unit_mod)
            g.append(z)
        assert all(gcd(a,b) == 1 for a,b in combinations(g,2))
        words = [prod(a**e for a,e in zip(g,w)) for w in product((0,1), repeat=r)]
        for sign in (-1,1):
            assert len({a+sign*2*b for a,b in product(words,repeat=2)}) == 4**r
            checks += 4**r
    return checks


def sharpness_checks():
    for r,d,m in product(range(1,4),range(1,5),range(1,5)):
        p = (2,3,5)[:r]
        b = (17,19,23,29)[:m]
        a = [v*prod(x**u for x,u in zip(p, exps)) for v in b
             for exps in product(range(d),repeat=r)]
        assert len({x*y for x,y in product(a,repeat=2)}) == m*(m+1)//2*(2*d-1)**r
    return 48


if __name__ == "__main__":
    print("graph likelihood tests:", graph_checks())
    print("ordered residue tests and edges:", residue_checks())
    print("affine pair/operation checks:", affine_checks())
    print("peeling pair/operation checks:", peeling_checks())
    print("exact product-count examples:", sharpness_checks())
