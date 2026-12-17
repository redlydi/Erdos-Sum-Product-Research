// Run: node experiments/round-19-tate-rotation-checks.js
// Exact finite checks, not a proof of the general estimates.
'use strict';
const check=(x,s)=>{if(!x)throw Error(s)};
function gcd(a,b){while(b)[a,b]=[b,a%b];return a<0n?-a:a}
let bins=0;
for(let x=1n;x<=11n;x++)for(let y=x+1n;y<=13n;y++)for(let z=y+1n;z<=16n;z++){
  const P=x*y*z,Q=(1n+x)*(1n+y)*(1n+z),K=Q-P-1n,L=P*Q;
  let A=x*(1n+y),B=y*(1n+z),C=z*(1n+x),X=-A*B,Y=A*A*B;
  check(A+B+C===K&&A*B*C===L,'norms');check(x*(Q-A)===A*(1n+C)&&y*(Q-B)===B*(1n+A)&&z*(Q-C)===C*(1n+B),'inverse');
  check(Y*Y+K*X*Y+L*Y===X**3n,'Tate form');
  const h=s=>s*s*(K-s)**2n-4n*(K-s)**3n-4n*P*s**3n-27n*P*P+18n*P*s*(K-s);
  check(h(x+y+z)===(x-y)**2n*(x-z)**2n*(y-z)**2n,'cubic discrim');bins++;
}
function m(x,p){return (x%p+p)%p}
function inv(x,p){for(let i=1;i<p;i++)if(m(x*i,p)===1)return i;throw Error('not invertible')}
function add(V,W,p,K,L){if(!V)return W;if(!W)return V;let [a,b]=V,[c,d]=W,l;
if(a===c){if(m(b+d+K*a+L,p)===0)return null;l=m((3*a*a-K*b)*inv(m(2*b+K*a+L,p),p),p)}
else l=m((d-b)*inv(m(c-a,p),p),p);
let e=m(l*l+K*l-a-c,p);return[e,m(-b-l*(e-a)-K*e-L,p)]}
let W=[2,7],cur=null;for(let i=1;i<=18;i++){cur=add(cur,W,13,4,1);if(i<18)check(cur!==null,'early zero');}check(cur===null,'order eighteen');
const f=(s,x)=>x**3-s*x*x+(17-s)*x-6,disc=s=>s**4-54*s**3-23*s*s+5304*s-20624;
for(let [s,p,ct] of [[1,7,0],[3,11,1]]){check(m(disc(s),p)!==0,'inseparable seed');check(Array.from({length:p},(_,x)=>m(f(s,x),p)).filter(v=>v===0).length===ct,'Frobenius');}
for(let s=-100;s<100;s++)check(disc(s)===s*s*(17-s)**2-4*(17-s)**3-24*s**3-27*36+108*s*(17-s),'disc polynomial');
function nonconst(a){return a[0]!==a[1]||a[1]!==a[2]}
function valid(A,B){return nonconst(A)&&nonconst(B)&&(A[0]*B[1]!==A[1]*B[0]||A[1]*B[2]!==A[2]*B[1])}
function d3(R,S){return R.reduce((s,v,i)=>s+v*(S[(i+1)%3]-S[(i+2)%3]),0)}
let tests=0,st=37;function rnd(){st=(st*1664525+1013904223)>>>0;return st}
for(let rep=0;rep<1500;rep++){let A=[],B=[];for(let k=0;k<3;k++){
 let a,b;do{a=Array.from({length:3},()=>rnd()%7+1);b=Array.from({length:3},()=>rnd()%7+1)}while(!valid(a,b));A.push(a);B.push(b)}
 let witness=false;for(let u=0;u<3;u++)for(let v=0;v<3;v++){let R=[],S=[];for(let i=0;i<3;i++){R[i]=A[0][i]*A[1][(i+u)%3]*A[2][(i+v)%3];S[i]=B[0][i]*B[1][(i+u)%3]*B[2][(i+v)%3]}if(d3(R,S)!==0)witness=true}
 check(witness,'3 independent rotations');tests++;
}
const out={rationalDistinctTripleBins:bins,exactTatePointReductionOrder:18,discriminantPolynomialChecks:200,integralFourierFixtures:tests};
if(typeof console!=='undefined') console.log(JSON.stringify(out));else text(out);
