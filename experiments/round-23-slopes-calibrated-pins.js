"use strict";
// node experiments/round-23-slopes-calibrated-pins.js ; exact local tests only.
const ok=(b,w)=>{if(!b)throw Error(w)},gcd=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a},abs=x=>x<0n?-x:x;
function rat(a,b=1n){if(!b)throw Error("zero denominator");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}
const add=(a,b)=>rat(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),sub=(a,b)=>rat(a[0]*b[1]-b[0]*a[1],a[1]*b[1]),mul=(a,b)=>rat(a[0]*b[0],a[1]*b[1]),div=(a,b)=>rat(a[0]*b[1],a[1]*b[0]);
const A=rat(1n),B=rat(2n),i=rat(7n,8n),j=rat(25n,26n);
const minor=(a,b,x,y)=>sub(mul(rat(3n),mul(sub(y,a),sub(x,b))),mul(sub(x,a),sub(y,b)));
ok(minor(A,B,i,j)[0]===0n,"numeric two-pin");
let form=minor(A,mul(B,rat(2n**10n)),mul(i,rat(2n**2n)),mul(j,rat(2n**5n)));
ok(form[0]!==0n,"guarded original deformation");
const T=8,base=4n,c=base**2n,K=44n,U=c-base;
const F=Array.from({length:T},(_,i)=>base**BigInt(i+1));
const G=Array.from({length:T},(_,i)=>c**BigInt(i+1));
let recurrences=0,physical=0,tuples=0,detChecks=0;
for(let z=0;z<T-1;z++){
 ok(base*F[z]-F[z+1]===0n&&base*G[z]-G[z+1]===-U*G[z],"F-pure");
 ok(c*F[z]-F[z+1]===U*F[z]&&c*G[z]-G[z+1]===0n,"G-pure");recurrences+=2
}
// Check simultaneous relation exclusion on bounded signed coefficient words.
function sum(a,b){return a.reduce((s,x,i)=>s+x*b[i],0n)}
function rec(w,l1){if(w.length<5){for(let z=-5;z<=5;z++)if(l1+Math.abs(z)<=12)rec([...w,BigInt(z)],l1+Math.abs(z));return}
 if(l1){tuples++;ok(sum(w,F)!==0n||sum(w,G)!==0n,"joint cancellation below BC")}}
rec([],0);
// Full-label core/adjuster monomial and main plane target arithmetic, toy index subsets.
for(let I of [[1,2],[1,3],[2,3]])for(let J of [[1,2],[2,3],[1,3]]){
 let rr=2n*I.reduce((v,k)=>v*(1n+c**BigInt(k)),1n), x=U*J.reduce((v,k)=>v+c**BigInt(k),0n);
 let z=101n, h=I.length, sc=I.reduce((v,k)=>v*(2n*z**BigInt(h-1)*(1n+c**BigInt(k))),1n);
 ok(sc===rr*(2n*z**BigInt(h))**BigInt(h-1),"true product");
 let terms=[];for(let a of J)for(let mask=0;mask<4;mask++){
  let exponent=a+I.reduce((v,i,j)=>v+((mask>>j&1)?i:0),0);terms.push(exponent)}
 let rx=2n*U*terms.reduce((v,k)=>v+c**BigInt(k),0n);
 ok(rx===rr*x&&((rx-x)-(rx-2n*x))===x,"F,G main coords");physical++;
}
const det=(v,w)=>v[0]*w[1]-v[1]*w[0];const V=[[1n,0n],[0n,1n],...F.map((x,k)=>[x,G[k]])];
let ds=[];for(let a=0;a<V.length;a++)for(let b=0;b<a;b++)ds.push(abs(det(V[a],V[b])));
let g=ds.reduce(gcd,0n),M=ds.reduce((a,b)=>a>b?a:b)/g;
for(let a=0;a<V.length;a++)for(let b=0;b<a;b++)for(let p=0;p<b;p++)for(let q=0;q<p;q++){
 let x=rat(det(V[a],V[p])*det(V[b],V[q]),det(V[a],V[q])*det(V[b],V[p]));ok(abs(x[0])<=M*M&&x[1]<=M*M,"intrinsic cross ratio");detChecks++;
}
console.log(JSON.stringify({numericMinor:0,formalAtTwo:form.join("/"),recurrences,boundedWords:tuples,physicalTargets:physical,guardCrossRatios:detChecks}));