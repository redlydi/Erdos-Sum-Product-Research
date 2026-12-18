"""Exact fast-G norm-7 certificate for (n+2,2n+3;n+3,2n+5), n<=-3."""
import sys
mode=sys.argv[1] if len(sys.argv)>1 else "negative"
assert mode in ("negative","minus3")
from check_dot2_shear_cones import key,clip,viable,diff,val,primitive,I,J,signed
from itertools import product,combinations,permutations
from functools import reduce
from math import gcd
from collections import Counter
N=range(8)
R=((1,0),(0,1),(-1,-1))
start=tuple((tuple(int(j==i) for j in N),((1<<len(N))-1)^(1<<i)) for i in N)
def chart(o,sh1,sg1,sh2,sg2):
    live={key(start):start};bit=len(N)
    rows={}
    for h,r in product(I,repeat=2):
        V=[]
        for s,k in product(range(2),I):
            i=(k+r)%3;j=(i+1-2*s)%3
            xx=tuple(a*b for a,b in zip(o[:2],R[i]))
            zz=tuple(a*b for a,b in zip(o[2:],R[j]))
            V.append((*fast(s,(k+h)%3),*xx,*zz,signed(s,k+r+h,sg1,sh1,0),signed(s,k+r-h,sg2,sh2,0)))
        rows[h,r]=V
        new={}
        for C in live.values():
            for i in J:
                T=C
                for j in J:
                    if i==j: continue
                    T=clip(T,diff(V[j],V[i]),1<<(bit+j))
                    if not viable(T): break
                if not viable(T):continue
                for j in range(i+1,6):
                    U=diff(V[j],V[i]);F=[(t,m) for t,m in T if val(U,t)==0]
                    if viable(F):new[key(F)]=F
        live=new
        if not live:break
        bit+=6
    return list(live),rows

def mask(V,x):
    a=[val(v,x) for v in V];m=min(a)
    return ''.join(str(i) for i in J if a[i]==m)


G,G1={
 'negative':(((6,-5,-1),(4,2,-6)),((2,-3,1),(1,2,-3))),
 'minus3':(((4,-2,-2),(3,0,-3)),((0,0,0),(0,0,0)))}[mode]
def fast(s,k):return G[s][k],G1[s][k]
assert G[0][1]-G[1][2]==1 and G1[0][1]-G1[1][2]==0
def brank(W):
    from fractions import Fraction as F
    T=[]
    for (h,r),word in W.items():
        if len(word)!=2: continue
        i,j=map(int,word);t=[0]*6
        for sign,n in ((1,i),(-1,j)):
            k=n%3; t[k]+=sign;t[3+((k+1-2*(n//3))%3)]+=sign
        T.append([F(t[0]-t[2]),F(t[1]-t[2]),F(t[3]-t[5]),F(t[4]-t[5])])
    p=0
    for j in range(4):
        i=next((i for i in range(p,len(T)) if T[i][j]),None)
        if i is None:continue
        T[p],T[i]=T[i],T[p]
        for i in range(p+1,len(T)):
            if T[i][j]:
                z=T[i][j]/T[p][j]; T[i]=[x-z*y for x,y in zip(T[i],T[p])]
        p+=1
    return p

stats=Counter(); active=Counter(); h0=len(N)-6; c0=len(N)-2
for o,sh1,sg1,sh2,sg2 in product(product((-1,1),repeat=4),range(2),(-1,1),range(2),(-1,1)):
    cones,rows=chart(o,sh1,sg1,sh2,sg2)
    for rays in cones:
        for i in range(1,len(rays)+1):
            for S in combinations(rays,i):
                x=tuple(sum(r[j] for r in S) for j in N)
                if x[0]==0:continue
                W={k:mask(V,x) for k,V in rows.items()}
                if any(x[c0:]):
                    assert brank(W)==4
                    active[sum(u>0 for u in x[c0:]),any(x[h0:c0])]+=1; continue
                ws=tuple(W[0,q] for q in I)
                assert '15' in ws
                stats[ws]+=1
                if sum(len(w)==2 for w in ws)<2:
                    v={primitive(tuple(t*u for t,u in zip(o,r[h0:c0]))) for r in S if any(r[h0:c0])}
                    assert len(v)==1
                    a,b,c,d=next(iter(v)); assert abs(a*d-b*c)!=1
if mode=='negative':assert active=={(2,True):142} and len(stats)==39
else: assert active=={(2,True):116,(1,False):272} and len(stats)==21
print("primary",active,len(stats))
from math import gcd
from functools import reduce
from itertools import permutations
def rr(a,b):return [-a-b,a,b]
def orders(M):
    a,b,c,d=M;return rr(a,b),rr(c,d)
def terms(S,i,n):
    k=(i+n%3)%3
    return S[0][k]+S[1][(k+1-2*(n//3))%3]
sg=[]
for p in permutations(I):
    for sign in (-1,1):
        sa=orders([1,0,0,1]);sg.append([[sign*v[j] for j in p]for v in sa])
basis=[orders([int(j==i)for j in range(4)])for i in range(4)]
def rref(rows):
    a=[list(r) for r in rows if any(r)]
    p=0; piv=[]
    for j in range(6):
        i=next((i for i in range(p,len(a)) if a[i][j]),None)
        if i is None:continue
        a[p],a[i]=a[i],a[p]
        for i in range(len(a)):
            if i==p or not a[i][j]:continue
            u,v=a[p][j],a[i][j];z=[u*x-v*y for x,y in zip(a[i],a[p])];g=reduce(gcd,z);a[i]=[x//g for x in z]if g else z
        p+=1;piv.append(j)
    return a[:p]
def primitive(r):
    g=reduce(gcd,r)
    if next(u for u in r if u)<0:g=-g
    return tuple(i//g for i in r)
families=set();state={}
for ws in stats:
    # Determinant = -(3n+7) D^2 there, D=x-z a positive integer.
    if mode=='negative' and min(ws[i:]+ws[:i]for i in I)==('15','15','245'):
        continue
    bins=[(q,int(w[0]),int(w[1])) for q,w in enumerate(ws) if len(w)==2]
    if len(bins)<2:continue
    for C,E in product(sg,repeat=2):
        eq=[]
        for q,i,j in bins:
            for s in I:
                def ext(v,k):return terms(v,k,i)-terms(v,k,j)
                eq.append([ext(C,q-s),ext(E,q+s)]+[ext(v,s)for v in basis])
        ns=tuple(sorted(primitive(r[2:])for r in rref(eq) if r[0]==r[1]==0));assert ns
        families.add(ns); state.setdefault((ws,sg.index(C)%2,sg.index(E)%2),set()).add(ns)
print("families",len(families),Counter(len(f) for f in families))
def admiss(M):return all(any(sum(x*y for x,y in zip(M,r))for r in f)for f in families)

import sympy as sy
from math import isqrt
def binary(A,B,C,k):
 if not A:
    if C:
        return [(v,u)for u,v in binary(C,B,A,k)]
    if not B or k%B:return []
    w=k//B
    return [(u,w//u)for a in sy.divisors(abs(w)) for u in (int(a),-int(a))]
 delta=B*B-4*A*C
 if not delta:assert False
 if delta<0:
    if 4*A*k<0:return []
    h=isqrt(4*A*k//abs(delta)); vals=[]
    for v in range(-h,h+1):
        m=4*A*k+delta*v*v;z=isqrt(m)
        if z*z==m:vals.extend((a,v)for a in {z,-z})
 else:
    t=isqrt(delta);assert t*t==delta
    vals=[]
    for d in sy.divisors(abs(4*A*k)):
        for f in (int(d),-int(d)):
            e=4*A*k//f
            if (e+f)%2==0 and (e-f)%(2*t)==0:
               vals.append(((e+f)//2,(e-f)//(2*t)))
 return [((z-B*v)//(2*A),v)for z,v in vals if (z-B*v)%(2*A)==0]

# The six B cusp requirements are genuine simultaneous constraints on the same
# effective B matrix: intersect the relevant unions before enumerating GL2.
def canonical(eq):
    return tuple(sorted(primitive(r[:4])for r in rref([tuple(r)+(0,0)for r in eq]) if any(r)))
def preperm(M,p):
    X,Z=orders(M)
    return X[p[1]], X[p[2]], Z[p[1]], Z[p[2]]
def invtrans(f,p):
    return canonical([tuple(sum(x*y for x,y in zip(preperm(tuple(int(j==i)for j in range(4)),p),r))for i in range(4))for r in f])
allstates={}
if mode=='negative':
    assert len(families)==100
    new=set()
    for k,fs in state.items():
        live=fs
        for p in list(permutations(I))[1:]:
            A={invtrans(f,p)for f in fs}
            live={canonical(u+v)for u in live for v in A}
            live={f for f in live if len(f)<4}
            if not live: break
        allstates[k]=live
        new|=live
    families=new
    assert Counter(len(f)for f in families)=={2:34,3:36}
    print('after intersecting all cusp subspaces',len(families))
bad=set()
def det(v):return v[0]*v[3]-v[1]*v[2]
for f in families:
 B=sy.Matrix(f).nullspace()
 if len(B)==0:continue
 D=int(sy.ilcm(*[sy.denom(x)for v in B for x in v]));B=[[int(D*x)for x in v]for v in B]
 if len(B)==1:
    p=primitive(B[0])
    if abs(det(p))==1:bad|={p,tuple(-x for x in p)}
    continue
 assert len(B)==2
 a,b=B;P=det(a);R=det(b);Q=det([u+v for u,v in zip(a,b)])-P-R
 if P==Q==R==0:continue
 for k in (-D*D,D*D):
    for u,v in binary(P,Q,R,k):
        m=[x*u+y*v for x,y in zip(a,b)]
        if any(x%D for x in m):continue
        t=tuple(x//D for x in m)
        assert abs(det(t))==1;bad.add(t)
norms=lambda M:tuple(sorted(x*x+x*y+y*y for x,y in (M[:2],M[2:],(M[0]-M[2],M[1]-M[3]))))
print("whole GL",len(bad),Counter(norms(M)for M in bad),max(max(map(abs,M))for M in bad))

def keep(M,fs):
 return any(all(sum(x*y for x,y in zip(M,r))==0 for r in f)for f in fs)

from functools import lru_cache
def possible(ws,bc,C,E):
   forms=[]
   for q,w in enumerate(ws):
    for s in I:
     vs=[(terms(bc,s,int(i)),terms(C,q-s,int(i)),terms(E,q+s,int(i)))for i in w];forms.append(vs)
   # equalities from binomials, also candidate boundary lines of both axes and term comparisons
   eq=[diff(u,v)for vs in forms if len(vs)==2 for u,v in [(vs[0],vs[1])]]
   if any(x[0] and x[1:]==(0,0)for x in eq):return False
   pairs1=[(0,1,0),(0,0,1)]+[diff(u,v)for vs in forms for u,v in combinations(vs,2)]
   uniq=[primitive(p)for p in eq if any(p)]
   if len(uniq)>0:
       line=uniq[0]
       line2=next((v for v in uniq if line[1]*v[2]!=line[2]*v[1]),None)
       cand=[(line,line2)] if line2 else [(line,p)for p in pairs1]
   else:cand=combinations(pairs1,2)
   for (a,b,c),(d,e,f) in cand:
       det=b*f-c*e
       if not det:continue
       m=c*d-a*f;n=a*e-b*d
       if det<0:det,m,n=-det,-m,-n
       if min(m,n)<0 or any(a*det+b*m+c*n for a,b,c in eq):continue
       if all((t:=[a*det+b*m+c*n for a,b,c in vs]).count(min(t))>=2 for vs in forms):return True
   return False
@lru_cache(maxsize=None)
def stage(M,ws,sign1,sign2):
 return any(possible(ws,orders(M),C,E)for C in sg[sign1::2]for E in sg[sign2::2])
still=set();words=set()
for k,fs in state.items():
 ws,x,y=k
 sols={M for M in bad if (keep(M,allstates[k]) if mode=='negative' else all(keep(preperm(M,p),fs)for p in permutations(I)))}
 sols={M for M in sols if all(stage(preperm(M,p),ws,x,y)for p in permutations(I))}
 if sols:words.add(ws);still|=sols
assert (len(families),len(bad))==((70,60) if mode=='negative' else (40,36))
assert len(still)==12 and {norms(M)for M in still}=={(1,1,1)}
bases={('14','25','15')}
if mode=='minus3':bases|={('12','15','25'),('1245','25','15')}
assert words=={base[i:]+base[:i]for i in I for base in bases}
print("secondary survivors",len(still),sorted(words))

