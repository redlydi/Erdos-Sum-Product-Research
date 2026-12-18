// Exact local arithmetic checks of the positive all-record construction and valuation grid.
// The high-dimensional asymptotic existence and the true-posterior estimate are proofs, not simulations.
"use strict";
function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a}
function Q(a,b=1n){a=BigInt(a);b=BigInt(b);if(!b)throw "zero denominator";if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}
const add=(x,y)=>Q(x[0]*y[1]+y[0]*x[1],x[1]*y[1]),neg=x=>[-x[0],x[1]],sub=(x,y)=>add(x,neg(y)),
 mul=(x,y)=>Q(x[0]*y[0],x[1]*y[1]),div=(x,y)=>mul(x,Q(y[1],y[0])),eq=(x,y)=>x[0]===y[0]&&x[1]===y[1];
function pp(d){let p=2n,out=[];while(d>1n){if(d%p===0n){let t=1n;while(d%p===0n){d/=p;t*=p}out.push(t)}p++}return out}
function inv(a,m){let [r,s,t,u]=[a,m,1n,0n];while(s){const q=r/s;[r,s]=[s,r-q*s];[t,u]=[u,t-q*u]}if(r!==1n)throw "nonunit";return (t%m+m)%m}
function mod(a,m){return (a%m+m)%m}
let frac=0,donor=0;
for(let d=1n;d<=240n;d++){
 const P=pp(d);if(P.some(x=>x>11n))continue;
 const G=[];for(const p of P){if(G.length&&G[G.length-1]*p<=11n)G[G.length-1]*=p;else G.push(p)}
 for(let a=-40n;a<=40n;a++){
   let num=a;let parts=[];
   for(const g of G){const c=mod(a*inv((d/g)%g,g),g);num-=c*(d/g);parts.push(Q(c,g))}
   if(num%d||!eq(parts.reduce(add,Q(num/d)),Q(a,d)))throw "CRT fraction";
   frac++;
 }
}
for(const T of [15n,21n,35n,55n])for(const w of [Q(1),Q(7),Q(1,11)])for(const d of [1n,2n,3n,5n,7n])if(gcd(T,d)===1n){
 const slopes=[Q(T),Q(2n*T),div(w,Q(2n*T*T))];
 if(!eq(slopes.reduce(mul,Q(1)),w))throw "gate product";
 for(let x=-3n;x<=3n;x++)for(let y=-3n;y<=3n;y++)for(let l=-2n;l<=2n;l++){
  const t0=slopes[2],ux=Q(l*t0[1]),uy=Q(l*t0[0]);
  const X=sub(Q(x,d),ux),Y=sub(Q(y,d),uy);
  const x1=sub(mul(Q(2),X),div(Y,Q(T))),x2=sub(div(Y,Q(T)),X);
  if(!eq(add(add(x1,x2),ux),Q(x,d))||!eq(add(add(mul(slopes[0],x1),mul(slopes[1],x2)),uy),Q(y,d)))throw "donor sum";
  for(const z of [x1,x2,mul(slopes[0],x1),mul(slopes[1],x2)])if((T*d)%z[1]!==0n)throw "unexpected denominator";
  donor++;
 }
}
// Two independent target expressions S_1=U_1+U_3,S_2=U_2+U_3. Nine primes encode a 3-by-3 valuation grid.
const primes=[17n,19n,23n,29n,31n,37n,41n,43n,47n];let U=[0n,0n],M=1n;
for(let e=0;e<9;e++){let p=primes[e],v=p**3n;
 for(let a=0;a<2;a++){const digit=BigInt(a?e%3:Math.floor(e/3)),res=p**digit-1n;U[a]+=M*mod((res-U[a])*inv(M%v,v),v)}M*=v}
for(let e=0;e<9;e++)for(let a=0;a<2;a++){let v=U[a]+1n,h=0;while(v%primes[e]===0n){v/=primes[e];h++}if(h!==(a?e%3:Math.floor(e/3)))throw "bad valuation"}
console.log(JSON.stringify({exactPartialFractionIdentities:frac,exactThreeRowGateCases:donor,simultaneousGridValuations:18}));
