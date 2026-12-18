#!/usr/bin/env python3
"""Round XX: exact tropical and signed initial tests for reciprocal-slot circuit.
Run python3 experiments/reciprocal-slot-circuit.py; no external packages.
"""
from fractions import Fraction as F
from itertools import permutations
from collections import Counter

orders = list(permutations(range(3)))
raw = [(1,0),(0,1),(-1,-1)] # (zero, minus one, infinity)
def row(e, orient, shift):
    return [e*(raw[orient[(r+shift)%3]][0]+raw[orient[(s+shift)%3]][1])
            for r,s,_ in orders]
def minimizing(C,D,y):
    vals=[c+y*d for c,d in zip(C,D)]
    return [i for i,v in enumerate(vals) if v==min(vals)]
def ispossible(cs,d,y):
    return all(len(minimizing(c,d,y))>=2 for c in cs)
cs=[row(-1,orders[0],u) for u in range(3)]
for e in [1,-1]:
    for ix,h in enumerate(orders):
        d=row(e,h,0)
        cuts={F(0),F(1),F(2)}
        for c in cs:
            for n in range(6):
                for m in range(n):
                    if d[n]!=d[m]:
                        y=F(c[n]-c[m],d[m]-d[n])
                        if y>=0: cuts.add(y)
        cuts=sorted(cuts)
        probes=cuts+[(a+b)/2 for a,b in zip(cuts,cuts[1:])]+[cuts[-1]+1]
        for y in probes:
            expected=ix in (1,2,5) and (y>=2 if e==1 else y==1)
            assert ispossible(cs,d,y)==expected,(e,h,y)
# Symbolic signed leading coefficient monomials (P,Q,p,q and w).
# Store (sign,P_exp,Q_exp,p_exp,q_exp,w_exp,X_idx,Y_idx) for each term.
def leading(e,u):
    oo=orders[0]; h=orders[1]; d=row(e,h,0)
    y=F(2 if e==1 else 1)
    out=[]
    for n in minimizing(cs[u],d,y):
        r,s,_=orders[n]
        a,b=(r+u)%3,(s+u)%3
        k,l=h[r],h[s]
        # raw x at zero, -1, infinity has lead -P, -1, 1
        # raw 1+x has lead 1, Q, 1.
        detsign=(1,-1,-1,1,1,-1)[n]
        sign=detsign*(-1 if a<2 else 1)*(-1 if k<2 else 1)
        out.append((sign,-int(a==0),-int(b==1),e*int(k==0),e*int(l==1),d[n],(r-u)%3,(s-u)%3))
    return out
assert Counter(leading(1,0))==Counter([(1,-1,-1,1,0,0,0,1),(1,0,0,0,0,-1,1,0),(1,0,-1,0,0,-1,2,1)])
assert Counter(leading(1,1))==Counter([(-1,0,-1,0,0,-1,0,2),(1,-1,-1,0,0,0,1,2),(-1,-1,0,0,0,-1,1,0)])
assert Counter(leading(-1,0))==Counter([(1,-1,-1,-1,0,0,0,1),(-1,-1,0,-1,-1,-2,0,2)])
assert Counter(leading(-1,1))==Counter([(-1,0,0,-1,-1,-2,2,1),(1,-1,-1,0,0,0,1,2)])
print("PASS: exact lower envelopes and all four signed symbolic initial forms")
