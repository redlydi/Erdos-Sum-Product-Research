#!/usr/bin/env python3
"""Exact finite consistency checks, NOT a proof of any Lang/Slopes statement."""
from fractions import Fraction as F
from itertools import product
from math import gcd
from collections import defaultdict

def divisorial():
    n = 0
    for h in range(3, 22):
        for a,b in product(range(85),repeat=2):
            if (a+b)%h: continue
            ram_lower=max(0,a-1)
            assert h*ram_lower >= (h-1)*a-b
            n+=1
    return n

def val(q,p):
    def v(x):
        n=0
        while x%p==0:
            x//=p; n+=1
        return n
    return v(q.numerator)-v(q.denominator)

def conductor():
    A=[F(1),F(2),F(3),F(1,2),F(1,3),F(2,3),F(3,2)]
    n=0
    for j in (2,3):
        fibers=defaultdict(list)
        for word in product(A,repeat=j):
            R=F(1)
            for x in word:R*=x
            fibers[R].append(word)
        for R,words in fibers.items():
            for seed in range(len(words)):
                packet=[words[(seed+offset)%len(words)] for offset in range(j)]
                for p in (2,3):
                    d_p=[val(R,p)-j*min(val(x,p) for x in w) for w in packet]
                    flag=any(len({val(x,p) for x in w})>1 for w in packet)
                    assert min(d_p)>=0 and sum(d_p)>=j*int(flag)
                    n+=1
    return n

def normalized_words():
    # Build many actual nonzero, distinct positive rows on fixed shapes, and
    # validate exact Kummer normalization and scale reconstruction per word.
    h=6
    shapes=[(0,1,3,7,9,12),(0,1,2,7,12,16),(0,1,5,8,11,15)]
    n=0
    for scales in product((F(1,2),F(2),F(3,5)),repeat=3):
        for zs in product((F(1,5),F(6),F(7,3)),repeat=3):
            words=[[s*(z+l) for l in lam] for s,z,lam in zip(scales,zs,shapes)]
            vals=[x for w in words for x in w]
            R=F(1)
            for x in vals:R*=x
            norm=F(1);prod_sc=F(1)
            for w,s,z,lam in zip(words,scales,zs,shapes):
                assert w[1]-w[0]==s and w[0]/s==z
                assert [(x-w[0])/s for x in w]==list(lam)
                prod_sc*=s
                for l in lam:norm*=z+l
            assert R==prod_sc**h*norm
            n+=1
    return n

def toric():
    # Exact per-block displacement rank and common product on a genuine j=6
    # rational affine-row fixture with nontangent finite interval supports.
    c=(1,3,5); d=(2,4,7)
    R0=1
    for v in c+d:R0*=v
    n=0
    for z in [53,59,61]:
        slopes=[F(v*z) for v in c]+[F(v,z) for v in d]
        R=F(1)
        for x in slopes:R*=x
        assert R==R0
        for q in product(range(-2,3),repeat=6):
            if sum(q):continue
            u=sum(q[i]*c[i] for i in range(3))
            v=sum(q[3+i]*d[i] for i in range(3))
            assert (sum(a*b for a,b in zip(q,slopes))==0)==(u==v==0)
            n+=1
    return n

if __name__=="__main__":
    print("ramification multiplicity cases:",divisorial())
    print("shared-product local prime packets:",conductor())
    print("multi-block normalizations:",normalized_words())
    print("rank-three exact displacement cases:",toric())
