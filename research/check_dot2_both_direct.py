"""Primary two-direct signed G: same fast Y shores, rates 1:2.
After excluding a charged pair-minor case, the designated nonsigned H must be finite.
"""
import sys
sign_a=sign_b=1
from check_dot2_shear_cones import key,clip,viable,diff,val,primitive,I,J,signed
from itertools import product,combinations,permutations
from functools import reduce
from math import gcd
from collections import Counter
N=range(7)
R=((1,0),(0,1),(-1,-1))
start=tuple((tuple(int(j==i) for j in N),((1<<len(N))-1)^(1<<i)) for i in N)
def chart(o,sh1,sg1,sh2,sg2,rot):
    live={key(start):start};bit=len(N)
    rows={}
    for h,r in product(I,repeat=2):
        V=[]
        for s,k in product(range(2),I):
            i=(k+r)%3;j=(i+1-2*s)%3
            xx=tuple(a*b for a,b in zip(o[:2],R[i]))
            zz=tuple(a*b for a,b in zip(o[2:],R[j]))
            V.append((signed(s,k+h,sign_a,0,0)+2*signed(s,k,sign_b,0,0),*xx,*zz,signed(s,k+r+h,sg1,sh1,0),signed(s,k+r-h,sg2,sh2,rot)))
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
    return list(live.values()),rows

def mask(V,x):
    a=[val(v,x) for v in V];m=min(a)
    return ''.join(str(i) for i in J if a[i]==m)




from math import gcd,isqrt
from functools import lru_cache

def det(v):return v[0]*v[3]-v[1]*v[2]
def norm(a,b):return a*a+a*b+b*b
def eligible(v):
 x,y,z,t=v
 return abs(det(v))==1 and {norm(x,y),norm(z,t),norm(x-z,y-t)}!={1}

from itertools import permutations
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


def extend(cones,rows):
    w=[[[tuple([0]+list(rows[h,0][3*s+k][1:])) for k in I] for s in (0,1)] for h in I]
    live={key(C):C for C in cones}
    bit=64
    for h in I:
        new={}
        for C in live.values():
            for i,j in product(I,repeat=2):
                T=C
                for s,p in ((0,i),(1,j)):
                    for k in I:
                        if k!=p and viable(T):
                            T=clip(T,diff(w[h][s][k],w[h][s][p]),1<<(bit+3*s+k))
                if not viable(T):continue
                eq=list(diff(w[h][0][i],w[h][1][j]));eq[0]-=3
                T=clip(T,eq,1<<(bit+6))
                T=[(r,m)for r,m in T if val(eq,r)==0]
                if viable(T):new[key(T)]=T
        live=new
        bit+=7
    return list(live.values()),w

def minor_gcd(P):
 from sympy import Matrix
 return gcd(*(int(Matrix([[p[i]for p in P]for i in J]).det()) for J in combinations(range(4),len(P))))

def physical(P):
 if len(P)==1:return eligible(P[0])
 if len(P)==2:
    a,b=P; den=minor_gcd(P)
    if den==0:return eligible(a)
    A,C=det(a),det(b)
    B=det(tuple(x+y for x,y in zip(a,b)))-A-C
    for k in (-den**2,den**2):
      for i,j in binary(A,B,C,k):
        if i<=0 or j<=0:continue
        z=[i*x+j*y for x,y in zip(a,b)]
        if any(t%den for t in z):continue
        if eligible(tuple(t//den for t in z)):return True
    return False
 assert len(P)==3,P
 den=minor_gcd(P);assert den==1,(P,den)
 squares=[det(v)for v in P]
 mixed={ (i,j):det(tuple(x+y for x,y in zip(P[i],P[j])))-squares[i]-squares[j]
             for i,j in combinations(range(3),2)}
 targets=((-3,-3,-4,-2,0,-1),)
 def coeff(p):
    u,v,w=p
    return (squares[u],mixed[tuple(sorted((u,v)))],mixed[tuple(sorted((u,w)))],
            mixed[tuple(sorted((v,w)))],squares[v],squares[w])
 assert any(coeff(p)in targets for p in permutations(I)),(P,squares,mixed)
 # Thus every coefficient nonpositive and a>0 implies |det|>=3.
 return False

survive={}
checked=Counter()
charges=0
for o,sh1,sg1,sh2,sg2,rot in product(product((-1,1),repeat=4),range(2),(-1,1),range(2),(-1,1),I):
 cones,rows=chart(o,sh1,sg1,sh2,sg2,rot)
 if not cones:continue
 cones,w=extend(cones,rows)
 for records in cones:
  rays=tuple(r for r,m in records)
  for i in range(1,len(rays)+1):
   for S in combinations(rays,i):
    a=tuple(sum(r[j] for r in S) for j in N)
    if a[0]==0:continue
    M=[]
    for h in I:
     V=[[val(v,a)for v in vv]for vv in w[h]]
     M.append(tuple(v.count(min(v))for v in V))
    if any(v==1 and u<3 for u,v in M[1:]):continue
    if M[0]==(1,1):continue
    if M[1]==M[2]==(1,2):
     charges+=1;continue
    P=tuple(sorted({primitive(tuple(o[i]*r[i+1]for i in range(4))) for r in S if any(r[1:5])}))
    if P:
     assert not physical(P),(P,o,S)
     checked[len(P)]+=1
     continue
    key0=(rot,(sh1,sg1) if a[5] else None,(sh2,sg2) if a[6] else None)
    survive.setdefault(key0,set()).add(tuple(M))
print('Minor-catalogue faces:',charges,'other nonzero-A:',checked)
for rot in I:
 cases=[k for k in survive if k[0]==rot]
 assert len(cases)==7,cases
 def sh(k):
  return ((k[1]or ()),(k[2]or ()))
 print(rot,Counter(tuple(sorted(v for v in sh(k) if v))for k in cases))
assert all(((u is None and v and v[0]==1)or(v is None and u and u[0]==1)or
            (u,v)in [((1,1),(1,1)),((0,1),(1,1)),((1,1),(0,1))]) for _,u,v in survive)
