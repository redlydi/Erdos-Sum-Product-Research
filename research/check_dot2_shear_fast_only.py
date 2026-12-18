"""Fast-only upper-shear cusp: exact valuation vertices and tangent test."""
from itertools import product,combinations
from math import gcd
from functools import reduce
from check_dot2_shear_tropical import A,D,choices,rank
from check_dot2_shear_hex import I,S,EQ,sub,dot,cross,AX

def norm(v,rhs):
    z=(*v,rhs); g=reduce(gcd,z) or 1
    if next((x for x in z if x),1)<0: g=-g
    return tuple(x//g for x in z)

def check():
    G=[[A[u][(k+h)%3] for u,k in product(range(2),I)] for h in I]
    survivors=set()
    for e,g in product((-1,1),repeat=2):
        for H in product(list(choices(A,1))[::3],choices(D,e),choices(D,g)):
            B=[[tuple(H[j][u][(k+r+S[j]*h)%3] for j in I) for u,k in product(range(2),I)]
                for h,r in product(I,repeat=2)]
            L={norm(u,0) for u in AX}
            L|={norm(sub(B[q][i],B[q][j]),G[q//3][j]-G[q//3][i])
                for q in range(9) for i,j in EQ}
            P=[(v[:3],v[3]) for v in L if any(v[:3])]
            seen=set()
            for K in product(I,repeat=3):
                E=[sub(B[3*h][k],B[3*h][k+3]) for h,k in enumerate(K)]
                d=rank(E)
                if d!=rank([(*v,1) for v in E]):continue
                base=[]
                for v in E:
                    k=len(base)
                    if (k==0 and any(v)) or (k==1 and any(cross(base[0],v))) or (k==2 and dot(cross(base[0],base[1]),v)):
                        base.append(v)
                assert len(base)==d
                if d==0: raise AssertionError('zero rank cannot give RHS 1')
                for ext in combinations(P,3-d):
                    rows=[(v,1) for v in base]+list(ext)
                    (u,a),(v,b),(x,c)=rows; nn=cross(u,v); den=dot(nn,x)
                    if not den:continue
                    p,rr=cross(v,x),cross(x,u);sg=1 if den>0 else -1; den=abs(den)
                    w=tuple(sg*(a*p[l]+b*rr[l]+c*nn[l]) for l in I)
                    if min(w)<0 or any(dot(v,w)!=den for v in E):continue
                    key=norm(w,den)
                    if key in seen:continue
                    seen.add(key)
                    for q in range(9):
                        values=[den*G[q//3][i]+dot(w,v) for i,v in enumerate(B[q])]
                        if values.count(min(values))==1:break
                    else:
                        assert w==(den,0,0) and H[0]==((-1,1,0),(-2,0,2)), (H,w,den)
                        survivors.add((e,g,H))
    assert len(survivors)==144,len(survivors)
    for e,g,H in survivors:
        # The only candidate nontrivial local tangent is (0,1,1).
        rejected=False
        for h,r in product(I,repeat=2):
            V=[(A[u][(k+h)%3]+H[0][u][(k+r)%3],
                H[1][u][(k+r+h)%3]+H[2][u][(k+r-h)%3])
               for u,k in product(range(2),I)]
            if V.count(min(V))==1:
                rejected=True;break
        assert rejected,(e,g,H)
    return len(survivors)

if __name__=='__main__': print(check(),'oriented configurations; unique vertex, no tangent')
