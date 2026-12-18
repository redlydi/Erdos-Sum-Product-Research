"""Primary signed-G certificate: opposite fast shores, rates 1:2.
For sign patterns (+,-) and (-,-), all actual nonsigned designated
H candidates are finite. Does not dispose of finite-H coefficients.
"""
import sys
sign_a=int(sys.argv[1]); sign_b=-1
assert sign_a in (-1,1)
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
            V.append((signed(s,k+h,sign_a,0,0)+2*signed(s,k,sign_b,1,0),*xx,*zz,signed(s,k+r+h,sg1,sh1,0),signed(s,k+r-h,sg2,sh2,rot)))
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




from math import gcd,isqrt
from functools import lru_cache

def det(v):return v[0]*v[3]-v[1]*v[2]
def norm(a,b):return a*a+a*b+b*b
def eligible(v):
 x,y,z,t=v
 return abs(det(v))==1 and {norm(x,y),norm(z,t),norm(x-z,y-t)}!={1}

@lru_cache(maxsize=None)
def physical(P):
 if len(P)==1:return eligible(P[0])
 assert len(P)==2,P
 a,b=P
 den=gcd(*(a[i]*b[j]-a[j]*b[i] for i,j in combinations(range(4),2)))
 if den==0:return eligible(a)
 p,r=det(a),det(b)
 q=det(tuple(x+y for x,y in zip(a,b)))-p-r
 if p==q==r==0:return False
 if min(p,q,r)<0:
  assert max(p,q,r)<=0,(a,b,p,q,r)
  p,q,r=(-p,-q,-r)
 d=den**2
 if q:
  ni=nj=d//q
 else:
  assert p and r,(a,b,p,q,r)
  ni,nj=isqrt(d//p),isqrt(d//r)
 for i,j in product(range(1,ni+1),range(1,nj+1)):
  if p*i*i+q*i*j+r*j*j!=d:continue
  z=[i*x+j*y for x,y in zip(a,b)]
  if any(w%den for w in z):continue
  if eligible(tuple(w//den for w in z)):return True
 return False

survive={}
checked=Counter()
for o,sh1,sg1,sh2,sg2,rot in product(product((-1,1),repeat=4),range(2),(-1,1),range(2),(-1,1),I):
 cones,rows=chart(o,sh1,sg1,sh2,sg2,rot)
 for rays in cones:
  for i in range(1,len(rays)+1):
   for S in combinations(rays,i):
    a=tuple(sum(r[j] for r in S) for j in N)
    if a[0]==0:continue
    P=tuple(sorted({primitive(tuple(o[i]*r[i+1]for i in range(4))) for r in S if any(r[1:5])}))
    if P:
     assert not physical(P),(P,o,S)
     checked[len(P)]+=1
     continue
    W=tuple(mask(V,a) for V in rows.values())
    key0=(rot,(sh1,sg1) if a[5] else None,(sh2,sg2) if a[6] else None)
    survive.setdefault(key0,set()).add(W)
assert checked==({1:367,2:53} if sign_a==-1 else {1:1366,2:288})
expected_neg={
 (0,(1,-1),(0,-1)):{('03','23','13','13','03','23','23','13','03')},
 (0,(1,1),(0,1)):{('12','03','03','23','23','01','13','02','13'),('123','03','03','23','23','013','13','023','13')},
}
def rotw(w,a):
 return tuple(w[3*h+(r+a)%3]for h in I for r in I)
wC=('123','13','23','013','03','13','023','23','03')
wE=('123','13','23','03','13','013','03','023','23')
expected_pos={(rot,(0,1),None):{wC} for rot in I}
expected_pos.update({(rot,None,(0,1)):{rotw(wE,rot)} for rot in I})
expected_pos.update({
 (0,(1,1),(0,-1)):{('03','23','13','13','03','23','23','13','03')},
 (0,(1,1),(0,1)):{('12','13','23','03','13','01','03','02','23')},
})
assert survive==(expected_neg if sign_a==-1 else expected_pos),survive
print('Excluded nonzero-A faces by designated ray count',checked)
print('Finite designated H masks:')
for k,V in sorted(survive.items(), key=lambda x:str(x[0])):print(k,sorted(V))
