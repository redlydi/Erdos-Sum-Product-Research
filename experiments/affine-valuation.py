"""Finite exact audits of the affine digit-surprisal transfer."""
from collections import Counter
from fractions import Fraction


def prefix_counts(values, p, depth):
    return [Counter(x % (p**j) for x in values) for j in range(depth+1)]


def probability(counts, x, p, j):
    return Fraction(counts[j+1][x % (p**(j+1))], counts[j][x % (p**j)])


def valuation(a,p):
    t = 0
    while a % p == 0:
        t += 1
        a //= p
    return t


def main():
    inputs = ((1,2,4,8,16,32,64),(1,3,5,7,9,11,13,15),
              (2,6,9,12,24,27,35,48),(9,27,49,81,125,343,625))
    transforms = ((1,0),(2,-19),(-3,4),(12,11),(-49,-29),(121,17))
    cases=0
    for A in inputs:
        outputs=[a*x+b for a,b in transforms for x in A]
        for p in (2,3,5,7,11):
            X=prefix_counts(A,p,5)
            P=prefix_counts(outputs,p,9)
            for a,b in transforms:
                Q=prefix_counts([a*x+b for x in A],p,9)
                t=valuation(a,p)
                for mask in range(32):
                    total=Fraction(0)
                    for x in A:
                        z=a*x+b
                        src=dst=ratio=Fraction(1)
                        for j in range(5):
                            if mask>>j&1:
                                src*=probability(X,x,p,j)
                                q=probability(Q,z,p,j+t)
                                dst*=q
                                ratio*=probability(P,z,p,j+t)/q
                        assert src==dst
                        total+=ratio
                    assert total<=len(A)
                    cases+=1
    print(cases,"exact affine shift/likelihood checks passed")


if __name__=="__main__":
    main()
