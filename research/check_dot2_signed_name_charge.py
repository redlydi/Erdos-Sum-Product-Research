"""Exact exponent and resultant checks for the two mixed/reciprocal signed-G menus.
The matching primary mask certificate is check_dot2_both_signed_scout.py.
All ranks are for Laurent monomial exponents; numerical signs are not discarded in solving the equations.
"""
from itertools import product
from sympy import symbols, Integer, Matrix, simplify, expand, Poly, factor
P,Q,p,q,R,S,r,s,c,e=symbols('P Q p q R S r s c e',nonzero=True)
a0,a1,b0,b1,d0,d1,e0,e1=symbols('a0 a1 b0 b1 d0 d1 e0 e1',nonzero=True)
Gnames=[P,Q,p,q,R,S,r,s]
def raw(P,Q,u,active,sg):
 if active=='Y': X=[-P/u,-1,u]; Z=[1,Q/u,u]
 else: X=[-P/u,u,-1];Z=[1,u,Q/u]
 X=list(map(Integer_if,X));Z=list(map(Integer_if,Z))
 return tuple(tuple(simplify((X[i]*Z[(i+1-2*j)%3])**sg) for i in range(3)) for j in (0,1))
def Integer_if(x):return Integer(x) if isinstance(x,int) else x
def cen(a,b,c,d):
 X=(a,b,1/(a*b)); Z=(c,d,1/(c*d))
 return tuple(tuple(X[i]*Z[(i+1-2*j)%3] for i in range(3)) for j in (0,1))
wlists={
 ('minus', 'first'): ['03','23','13','13','03','23','23','13','03'],
 ('minus', 'second'): ['12','03','03','23','23','01','13','02','13'],
 ('minus', 'tri'): ['123','03','03','23','23','013','13','023','13'],
 ('mixed', 'first'): ['03','23','13','13','03','23','23','13','03'],
 ('mixed', 'second'): ['12','13','23','03','13','01','03','02','23'],
 ('mixed', 'C'): ['123','13','23','013','03','13','023','23','03'],
 ('mixed', 'E'): ['123','13','23','03','13','013','03','023','23'],
}
for kind,case in wlists:
 G=raw(P,Q,Integer(1),'Y',-1 if kind=='minus' else 1); B=raw(p,q,Integer(1),'U',-1)
 if case=='C':
  HC=raw(R,S,c,'Y',1);HE=cen(d0,d1,e0,e1);HA=cen(a0,a1,b0,b1)
  VX=[c,a0,a1,b0,b1,d0,d1,e0,e1]
 elif case=='E':
  HC=cen(a0,a1,b0,b1);HE=raw(R,S,c,'Y',1);HA=cen(d0,d1,e0,e1)
  VX=[c,a0,a1,b0,b1,d0,d1,e0,e1]
 else:
  HC=raw(R,S,c,'U', -1 if kind=='minus' and case=='first' else 1)
  HE=raw(r,s,e,'Y', -1 if case=='first' else 1)
  HA=cen(a0,a1,b0,b1)
  VX=[c,e,a0,a1,b0,b1]
 V=VX+Gnames
 triples=[]; rows=[]
 def logs(x):
  d=simplify(x).as_powers_dict()
  return Matrix([[d.get(y,0) for y in V]])
 for h,z in product(range(3),repeat=2):
  w=wlists[kind,case][3*h+z]
  arr=[]
  for a in map(int,w):
   t,j=divmod(a,3)
   arr.append(G[t][(j+h)%3]*B[t][j]*HA[t][(j+z)%3]*HC[t][(j+z+h)%3]*HE[t][(j+z-h)%3]*(-1)**t)
  if len(arr)==2: rows.append(list(logs(arr[1]/arr[0])))
  else: triples.append([logs(x/arr[-1]) for x in arr[:-1]])
 K,piv=Matrix(rows).rref()
 if case not in {'C','E'}:
  # Recover all 4 independent centered effective coordinates of A.
  for i in range(2,6):
   assert i in piv
   row=K.row(piv.index(i))
   assert all(int(j==i)==row[j] for j in range(6))
  print(kind,case,'finite A recovered')
 else:
  assert piv==(0,1,2,3,5,7)
  T=[]
  for group in triples:
   for row in group:
    for j,i in enumerate(piv):row-=row[i]*K.row(j)
    T.append(row)
  expected=[
    {b1:3,d1:3,P:1,Q:-1,R:-2,S:1},
    {b1:3,d1:3,e1:-3,p:1,q:1,R:-2},
    {b1:3,e1:-3,Q:1},
    {b1:3,d1:-3,P:1,Q:1,p:1,q:-2,R:-1,S:1},
    {b1:3,e1:3,P:2,Q:-1,p:-2,q:1,S:-1},
    {b1:3,d1:-3,e1:3,P:2,R:-1,S:-1},
  ]
  assert T==[Matrix([[b.get(z,0) for z in V]]) for b in expected]
  assert K.row(4)[:9]==[0,0,0,0,0,1,2,0,0]
  assert K.row(5)[:9]==[0,0,0,0,0,0,0,1,2]
  print(kind,case,'three equations in B,D,E, two centered relations verified')
a,b,c,e,g,h,D,t=symbols('a b c e g h D t',nonzero=True)
den=a*D**2-e;num=c*D-b*D**2
p=expand((g*D+h)*num**2-c*D*den**2-e*num*den)
assert Poly(p,D).all_coeffs()==[-a*a*c+b*b*g,a*b*e+b*b*h-2*b*c*g,a*c*e-2*b*c*h+c*c*g,-b*e*e+c*c*h,0,0]
p=expand(p.subs({g:a*a*c/(b*b),h:b*e*e/(c*c)}).subs(e,t*a*c*c/(b*b)))
assert [factor(v)for v in Poly(p,D).all_coeffs()]==[a*a*c*c*(t-1)*(t+2)/b,-a*a*c**3*(t-1)*(2*t+1)/b**2,0,0,0]
print('all monomial reductions and exceptional cubic tests passed')
