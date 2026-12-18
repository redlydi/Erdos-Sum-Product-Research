"""Exact companion classification in the upper-shear G / upper-shear H chart.
The mathematics deriving the necessary tests is in the accompanying proof."""
from itertools import product
from math import gcd
from fractions import Fraction as Q
import sympy as sp

from check_dot2_shear_tropical import A, D, choices, det, rank

S = (0, 1, -1)
L_EXPECTED = {(2,1,0,0),(1,0,2,2),(1,0,-1,-1),(1,-1,-1,1),
              (2,-1,0,1),(-1,-1,0,1),(0,-2,1,3),(0,0,1,2),
              (0,1,1,0),(2,2,0,1),(1,1,-1,0),(1,0,-1,2),(3,1,-2,0)}
EXCEPT = {(4,-1,3,-1),(4,-3,3,-2),(3,1,2,1),(3,-4,2,-3),
          (1,3,1,2),(1,-4,1,-3)}
Z = lambda c,d: (-c-d,c,d)
dvec = lambda z: tuple(z[(-h-1)%3]-z[(-h+1)%3] for h in range(3))


def cases(e1,e2):
    for H in product(choices(A,1),choices(D,e1),choices(D,e2)):
        for K in product(range(3),repeat=3):
            E = tuple(tuple(H[j][0][(K[h]+S[j]*h)%3] -
                            H[j][1][(K[h]+S[j]*h)%3] for j in range(3))
                      for h in range(3))
            yield H,K,E


def solve(E,b,dete):
    return tuple(Q(det([[b[h] if i==j else E[h][i]
                         for i in range(3)] for h in range(3)]),dete) for j in range(3))


def cross(u,v):
    return tuple(u[(i+1)%3]*v[(i+2)%3]-u[(i+2)%3]*v[(i+1)%3] for i in range(3))


def constraints(e1,e2):
    bad, maps, cnt = set(),set(),0
    for H,K,E in cases(e1,e2):
        dete=det(E)
        if not dete:
            vecs=list(zip(*E))
            n=next((x for a,b in product(vecs,repeat=2) if any(x:=cross(a,b))),None)
            if n is None or sum(n): continue
            p,q=(sum(a*b for a,b in zip(n,dvec(Z(*basis)))) for basis in [(1,0),(0,1)])
            assert p or q
            x,y=q,-p
            g=gcd(x,y)
            x,y=x//g,y//g
            bad.add((x,y) if (x or y)>0 else (-x,-y))
            continue
        w=solve(E,(1,1,1),dete)
        if min(w)<0: continue
        for h in range(3):
            U,V=[[sum(w[j]*H[j][s][(k+S[j]*h)%3] for j in range(3))
                  for k in range(3)] for s in range(2)]
            u,v=min(U),min(V)
            if u-v!=1 or U[K[h]]!=u or [i for i in range(3) if U[i]==u]!=[i for i in range(3) if V[i]==v]:
                break
        else:
            assert w==(1,0,0)
            cnt+=1
            equations=[]
            for h,r in product(range(3),repeat=2):
                terms=[(A[s][(k+h)%3]+H[0][s][(k+r)%3],s,k) for s,k in product(range(2),range(3))]
                m=min(v[0] for v in terms)
                hits=[(s,k) for vv,s,k in terms if vv==m]
                if len(hits)!=2 or hits[0][0]==hits[1][0] or hits[0][1]==hits[1][1]: continue
                (sy,k),(su,l)=hits
                assert (sy,su)==(0,1)
                equations.append((h,r,k,l))
            assert len(equations)==3
            cols=[]
            for basis in [(1,0),(0,1)]:
                z=Z(*basis); u=solve(E,dvec(z),dete); rows=[]
                for h,r,k,l in equations:
                    rhs=z[(l-1)%3]-z[(k+1)%3]+sum(u[j]*(H[j][1][(l+r+S[j]*h)%3]-H[j][0][(k+r+S[j]*h)%3]) for j in range(3))
                    rows.append((Z(1,0)[k]-Z(1,0)[l],Z(0,1)[k]-Z(0,1)[l],rhs))
                (a,b,g),(c,d,i)=rows[:2]
                denom=a*d-b*c
                assert denom
                x,y=Q((d*g-b*i),denom),Q((a*i-c*g),denom)
                assert all(a*x+b*y==g for a,b,g in rows)
                cols.append((x,y))
            maps.add((cols[0][0],cols[1][0],cols[0][1],cols[1][1]))
    assert bad=={(0,1),(1,0),(1,-1)},bad
    assert maps==L_EXPECTED,maps
    assert cnt==72,cnt


def exceptional():
    c,d=sp.symbols('c d')
    found=set()
    for a,b,e,f in L_EXPECTED:
        F=sp.expand((a*c+b*d)*d-(e*c+f*d)*c)
        if F==c*c+c*d+d*d:
            continue
        s, factors=sp.factor_list(F)
        assert abs(s)==1 and len(factors)==2 and all(e==1 for _,e in factors)
        z=sp.Matrix([[sp.expand(g).coeff(v) for v in [c,d]] for g,_ in factors])
        assert z.det()
        for v in product((-1,1),repeat=2):
            x,y=z.inv()*sp.Matrix(v)
            if not (x.is_Integer and y.is_Integer and x*x+x*y+y*y>1): continue
            found.add((a*x+b*y,e*x+f*y,x,y))
    assert found==EXCEPT|{tuple(-x for x in h) for h in EXCEPT},found
    return found


def finite_exclusion(rows,e1,e2):
    a,b,c,d=rows
    X,W=Z(a,b),Z(c,d)
    B=[[X[k]+W[(k+v)%3] for k in range(3)] for v in (1,-1)]
    delta=tuple(100+v for v in dvec(W))
    nr,np=0,0
    assert all([k for k in range(3) if 100*A[s][(k+h)%3]+B[s][k]==min(100*A[s][(i+h)%3]+B[s][i] for i in range(3))]==[(-h)%3] for s,h in product(range(2),range(3)))
    for H,K,E in cases(e1,e2):
        d=det(E)
        if not d:
            assert rank(E)<rank([list(row)+[val] for row,val in zip(E,delta)])
            continue
        nr+=1
        w=solve(E,delta,d)
        if min(w)<0: continue
        np+=1
        for h,r in product(range(3),repeat=2):
            v=[100*A[s][(k+h)%3]+B[s][k]+
               sum(w[j]*H[j][s][(k+r+S[j]*h)%3] for j in range(3))
               for s,k in product(range(2),range(3))]
            if v.count(min(v))==1: break
        else: raise AssertionError((rows,e1,e2,H,K,E,w))
    assert (nr,np)==(4032,504),(nr,np)


if __name__=='__main__':
    found=exceptional()
    for e1,e2 in product((-1,1),repeat=2):
        constraints(e1,e2)
        for X in sorted(found):
            finite_exclusion(X,e1,e2)
        print(e1,e2,'72 cases, 13 linear maps, all 12 candidates excluded',flush=True)
