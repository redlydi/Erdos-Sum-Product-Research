"""Finite-part Laurent normalization on the equal triangular-shear cusp."""
import sympy as sp

def check():
    b=sp.symbols('b:3', nonzero=True)
    e=sp.symbols('e:3', nonzero=True)
    p=sp.symbols('p:3', nonzero=True)
    v=sp.symbols('v:3', nonzero=True)
    t=sp.Symbol('t',nonzero=True)
    for degree in (0,1,2):
        zc=tuple(t**((-s)%3)*b[s]*e[s] for s in (0,2,1))
        wc=tuple(t**((-(degree+1)*s)%3)*p[s]*v[(s-1)%3] for s in (0,2,1))
        def product(s,k,u):
            h=-s; r=h+1
            return sp.prod(w[i%3]/z[(i+2*u-1)%3]
                           for z,w,i in [(b,p,k),(zc,wc,k+r+h),(e,v,k+r-h)])
        for s in range(3):
            alpha=b[(s+1)%3]**3/sp.prod(b)
            beta=e[s]**3/sp.prod(e)
            gamma=v[(s+1)%3]**3/sp.prod(v)
            base=product(s,s-1,0)
            actual=[product(s,s,0)/base,sp.S.One,product(s,s,1)/base,product(s,s-1,1)/base]
            expected=[t**degree*alpha*gamma/beta,sp.S.One,t**(degree+1)*gamma,t*alpha]
            for x,y in zip(actual,expected):
                rat=sp.cancel(x/y); power=rat.as_powers_dict().get(t,0)
                assert power%3==0 and sp.cancel(rat/t**power)==1, rat
    print('All indexed factors agree modulo theta^3=1 in every residue class.')

if __name__=='__main__': check()
