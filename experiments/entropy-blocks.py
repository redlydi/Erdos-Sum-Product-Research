"""Exact sanity checks for aligned valuation blocks (not a proof of the bound)."""
from fractions import Fraction as Q
from math import floor
from random import Random


def valuation(x,p):
    def f(a):
        s=0
        while a%p==0:
            s+=1
            a//=p
        return s
    return f(abs(x.numerator))-f(x.denominator)


def check(p,q,B,d):
    w=valuation(q,p)
    assert w>0
    A={b*q**i for b in B for i in range(d)}
    h=d//2
    steps=[q**i for i in range(h)]
    starts=[x for x in A if floor(Q(valuation(x,p),w))%h==0 and
            all(x*s in A for s in steps)]
    generated=[(x*s,i) for x in starts for i,s in enumerate(steps)]
    retained={x for x,_ in generated}
    assert len(retained)==len(generated) and 3*len(retained)>=len(A)
    assert all(floor(Q(valuation(x,p),w))%h==i for x,i in generated)


rng=Random(311)
for p,q in ((2,Q(2)),(2,Q(4,3)),(3,Q(9,2)),(5,Q(125,3))):
    for d in range(2,18):
        for _ in range(12):
            B={Q(rng.randrange(1,21),rng.randrange(1,12))*q**rng.randrange(-7,8)
               for _ in range(14)}
            check(p,q,B,d)
print("768 exact rational audits of aligned blocks passed")
