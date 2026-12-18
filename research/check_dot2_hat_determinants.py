from sympy import symbols,solve,factor
from itertools import product
g,D,x,y,z,t=symbols('g D x y z t')
Y=(1-g,0,g-1); U=(2-g,-2,g)
A=(x+t,y-z-t,-x-y+z); B=(x-z-t,y+z,-x-y+t)
for w in ['0134/04/03','03/03/04','03/04/034','03/04/04','03/04/34','03/13/04','03/14/04']:
 rows=[[D*G[k]+H[(k+q)%3] for G,H in [(Y,A),(U,B)] for k in range(3)] for q in range(3)]
 masks=[list(map(int,p)) for p in w.split('/')]
 sol=solve([L[j]-L[M[0]] for L,M in zip(rows,masks) for j in M[1:]],[x,y,z,t,D])
 print(w,sol)
 if sol:
  print('  det=',factor((x*t-y*z).subs(sol)))
  print('  inequalities',[[factor((L[j]-L[M[0]]).subs(sol)) for j in range(6) if j not in M] for L,M in zip(rows,masks)])
