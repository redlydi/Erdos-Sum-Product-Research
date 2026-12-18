"""Parametric integer tropical test for positive/negative triangular shear parameters.
Each variable is one positive integer p. For (p,p) this verifies the vertex
classification; the (0,1,1) tangent test is inherited from fast-only.
"""
from itertools import product,combinations
from math import gcd,isqrt
from functools import reduce
from check_dot2_shear_tropical import A,D,rank
from check_dot2_shear_hex import I,S,EQ,INF,merge

ZERO=(0,0,0);ONE=(1,0,0)
def const(c):return (c,0,0)
def lin(c,b):return (c,b,0)
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def neg(a):return tuple(-x for x in a)
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def mul(a,b):
    if b[1]==b[2]==0:return tuple(x*b[0] for x in a)
    if a[1]==a[2]==0:return tuple(x*a[0] for x in b)
    assert a[1]*b[2]+a[2]*b[1]==a[2]*b[2]==0
    return (a[0]*b[0],a[0]*b[1]+a[1]*b[0],a[0]*b[2]+a[1]*b[1]+a[2]*b[0])
def cross(a,b):
    return tuple(sub(mul(a[(i+1)%3],b[(i+2)%3]),mul(a[(i+2)%3],b[(i+1)%3])) for i in I)
def dot(a,b):
    return add(add(mul(a[0],b[0]),mul(a[1],b[1])),mul(a[2],b[2]))

def meet(A,B):
    return merge([(max(l,u),min(h,v)) for l,h in A for u,v in B if max(l,u)<=min(h,v)])

def sign_intervals(q):
    c,b,a=q
    if not a:
        if b>0:return [(max(1,-(c//b)),INF)]
        if b<0:return [(1,(-c)//b)] if (-c)//b>=1 else []
        return [(1,INF)] if c>=0 else []
    D=b*b-4*a*c
    if a>0:
        if D<=0:return [(1,INF)]
        r=isqrt(D);r+=r*r<D
        lo,hi=(-r-b)//(2*a),-((b-r)//(2*a))
        return merge(([(1,lo)] if lo>=1 else [])+[(max(1,hi),INF)])
    if D<0:return []
    r=isqrt(D); ap=-a; bp=-b
    lo,hi=max(1,-((bp+r)//(2*ap))),(r-bp)//(2*ap)
    return [(lo,hi)] if lo<=hi else []

def eq_intervals(q):
    c,b,a=q
    if not a:
        if not b:return [(1,INF)] if not c else []
        x=(-c)//b
        return [(x,x)] if x>=1 and b*x+c==0 else []
    D=b*b-4*a*c
    if D<0:return []
    s=isqrt(D)
    if s*s!=D:return []
    out=[]
    for n in {-b+s,-b-s}:
        x=n//(2*a)
        if x>=1 and n%(2*a)==0:out.append((x,x))
    return merge(out)

def two_min(L,V):
    out=[]
    for i,j in EQ:
        R=meet(L,eq_intervals(sub(V[i],V[j])))
        for v in V:
            if not R:break
            R=meet(R,sign_intervals(sub(v,V[i])))
        out.extend(R)
    return merge(out)

def T(kind):
    if kind=='+':
        return ((lin(-1,-1),const(2),lin(-1,1)),(lin(0,-1),const(0),lin(0,1)))
    if kind=='-':
        return ((lin(-1,-1),lin(-1,1),const(2)),(lin(0,-1),lin(0,1),const(0)))
    assert kind=='1'
    return tuple(tuple(const(x) for x in z) for z in A)

def orient(C,sg=1,full=True):
    for f,r in product(range(2),range(3) if full else [0]):
        yield tuple(tuple(mul(const(sg),C[s^f][((-1 if f else 1)*k+r)%3])
                          for k in I) for s in range(2))

def norm(v,rhs):
    z=(*v,rhs); ff=[a for x in z for a in x]; g=reduce(gcd,ff) or 1
    if next((a for a in ff if a),1)<0:g=-g
    return tuple(tuple(a//g for a in x) for x in z)

def check(gkind,hkind):
    G0=T(gkind); H0=T(hkind); Dc=tuple(tuple(const(x) for x in z) for z in D)
    G=[[G0[u][(k+h)%3] for u,k in product(range(2),I)] for h in I]
    out=[]; count=0
    for e,g in product((-1,1),repeat=2):
        for H in product(orient(H0,full=False),orient(Dc,e),orient(Dc,g)):
            B=[[tuple(H[j][u][(k+r+S[j]*h)%3] for j in I) for u,k in product(range(2),I)]
                for h,r in product(I,repeat=2)]
            L={norm(tuple(const(int(i==j)) for j in I),ZERO) for i in I}
            L|={norm(tuple(sub(x,y) for x,y in zip(B[q][i],B[q][j])),sub(G[q//3][j],G[q//3][i]))
                 for q in range(9) for i,j in EQ}
            P=[(v[:3],v[3]) for v in L if any(x!=ZERO for x in v[:3])]
            seen=set()
            for K in product(I,repeat=3):
                E=[tuple(sub(x,y) for x,y in zip(B[3*h][k],B[3*h][k+3])) for h,k in enumerate(K)]
                assert all(x[1:]==(0,0) for v in E for x in v)
                En=[tuple(x[0] for x in v) for v in E]
                d=rank(En)
                if d!=rank([(*v,1) for v in En]):continue
                base=[]
                for v in E:
                    k=len(base)
                    if (k==0 and any(x!=ZERO for x in v)) or (k==1 and any(x!=ZERO for x in cross(base[0],v))) or (k==2 and dot(cross(base[0],base[1]),v)!=ZERO):
                        base.append(v)
                assert len(base)==d
                for ext in combinations(P,3-d):
                    (u,a),(v,b),(x,c)=[(r,ONE) for r in base]+list(ext)
                    nn=cross(u,v); den=dot(nn,x)
                    if den==ZERO:continue
                    p,rr=cross(v,x),cross(x,u)
                    w=tuple(add(add(mul(a,p[i]),mul(b,rr[i])),mul(c,nn[i])) for i in I)
                    key=norm(w,den)
                    if key in seen:continue
                    seen.add(key);count+=1
                    for sign in (-1,1):
                        dd=mul(const(sign),den); ww=tuple(mul(const(sign),t) for t in w)
                        J=sign_intervals(sub(dd,ONE))  # signed integer determinant strictly positive
                        for z in ww: J=meet(J,sign_intervals(z))
                        for v in E: J=meet(J,eq_intervals(sub(dot(v,ww),dd)))
                        for q in range(9):
                            if not J:break
                            V=[add(mul(dd,G[q//3][i]),dot(B[q][i],ww)) for i in range(6)]
                            J=two_min(J,V)
                        if J:
                            if gkind==hkind=='+':
                                expected=next(list(orient(H0,full=False))[i] for i in [1])
                                assert H[0]==expected,(H,J)
                                for z,z0 in zip(ww,[dd,ZERO,ZERO]):
                                    assert meet(J,eq_intervals(sub(z,z0)))==J,(J,z,z0)
                            out.extend(J)
    return count,merge(out)

if __name__=='__main__':
    import sys
    for case in sys.argv[1:] or ['+1','-1','1+','1-','++']:
        kind,interval=check(*case)
        expected=[] if '-' in case else ([(1,INF)] if case=='++' else [(1,1)])
        print(case,kind,interval,flush=True)
        assert interval==expected
