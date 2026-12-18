"""Exact small checks of the congruence determinant filtration; no dependencies."""
from itertools import product
from random import Random
from math import comb
r=Random(2818)
def bareiss(a):
 a=[v[:] for v in a]; n=len(a); old=1; sign=1
 if n==1:return a[0][0]
 for k in range(n-1):
  z=next((i for i in range(k,n) if a[i][k]),None)
  if z is None:return 0
  if z!=k:a[k],a[z]=a[z],a[k];sign=-sign
  h=a[k][k]
  for i in range(k+1,n):
   for j in range(k+1,n):
    u=a[i][j]*h-a[i][k]*a[k][j]
    assert u%old==0
    a[i][j]=u//old
  old=h
 return sign*a[-1][-1]
def mon(x,a):
 u=1
 for z,k in zip(x,a):u*=z**k
 return u
samples=nonzero=nontrivial=0
for k in (1,2):
 for L in (2,3,4):
  for d in range(1,L+1):
   ex=sorted((a for a in product(range(L+1),repeat=k) if sum(a)<=L),key=lambda a:(sum(a),a))
   M=len(ex)
   for p in (2,3,5,7):
    for trial in range(10):
     gamma=r.choice([a for a in ex if sum(a)==d])
     ix=ex.index(gamma)
     co=[r.randint(-3,3) for _ in range(ix)]+[1]
     F=lambda x:sum(w*mon(x,a) for w,a in zip(co,ex))
     pts=[tuple(r.randrange(-12,13) for _ in range(k)) for _ in ex]
     vals=[F(x) for x in pts]; hits=sum(v%p==0 for v in vals)
     powers=[min(a[i]//g for i,g in enumerate(gamma) if g) for a in ex]
     for t in range(L//d+1):
      assert sum(s>=t for s in powers)==comb(L-t*d+k,k)
     orig=bareiss([[mon(x,a) for a in ex] for x in pts])
     change=bareiss([[v**j*mon(x,tuple(h-j*g for h,g in zip(a,gamma))) for a,j in zip(ex,powers)] for x,v in zip(pts,vals)])
     assert orig==change
     lb=sum(max(0,hits-M+comb(L-t*d+k,k)) for t in range(1,L//d+1))
     assert orig%p**lb==0
     samples+=1;nonzero+=bool(orig);nontrivial+=bool(orig and lb>0)
print(f"{samples} integral matrices, {nonzero} nonzero, {nontrivial} nonzero with positive predicted val; all passed")
