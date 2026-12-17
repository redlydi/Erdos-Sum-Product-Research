// Node 18+. Exact finite checks of the physical stripe and two-depth identities.
'use strict';
const check=c=>{if(!c)throw Error('check failed')};
let rootTests=0,tripleTests=0,opTests=0;
function test(layers,M,T,val,primary,top){
 const palettes=Array.from({length:T},()=>new Set()),ambient=new Set();
 for(const l of layers)for(let a=0;a<M;a++)for(let b=0;b<M;b++)ambient.add(val(l,a,b));
 check(ambient.size===layers.length*M*M);
 for(let i=0;i<T;i++)for(const l of layers){palettes[i].add(val(l,i,i));for(let a=T;a<M;a++)palettes[i].add(val(l,a,i));for(let b=T;b<M;b++)palettes[i].add(val(l,i,b));}
 const union=new Set(palettes.flatMap(p=>[...p]));check(union.size===palettes.reduce((a,p)=>a+p.size,0));
 for(const l of layers)for(let a=T;a<M;a++)for(let b=T;b<M;b++){
  const x=val(l,a,b),wits=new Set();check(!union.has(x));
  for(let i=0;i<T;i++){
   let t=primary(l,a,b,i,val);check(t.every(v=>palettes[i].has(v)));for(let v of t){check(v!==x&&!wits.has(v));wits.add(v);}
   if(top==='plus')check(x*t[2]===t[0]*t[1]);else check(x+t[2]===t[0]+t[1]);tripleTests++;
  }
  const others=layers.filter(h=>h!==l).map(h=>val(h,a,b));
  check(others.some((w,i)=>top==='plus'?x+w===others[(i+1)%3]+others[(i+2)%3]:x*w===others[(i+1)%3]*others[(i+2)%3]));opTests++;rootTests++;
 }
 return ambient;
}
const LF=[1n,2n,5n,6n],LG=[1n,2n,3n,6n],M=16,T=3,P=[7n,11n,13n,17n,19n,23n,29n,31n];
const product=(l,a,b)=>P.reduce((v,p,i)=>v*((i<4?(a>>i):(b>>(i-4)))&1?p:1n),l);
let A=test(LF,M,T,product,(l,a,b,i,V)=>[V(l,a,i),V(1n,i,b),V(1n,i,i)],'plus');
const prods=new Set();for(let x of A)for(let y of A)prods.add(x*y);check(prods.size===10*3**8);
// Small-radix finite physical sample. Common shift makes all bases squarefree.
// Sieve modulo p^2 is easy here (offsets are monodigits and Q is a multiple of 36).
function sq(v){for(let p=2;p*p<=v;p++)if(v%(p*p)===0)return false;return true;}
const k=4,K=4, Q=2**2*3**2*5**2*7**2;let B=1;
outer:for(B=1;B<100000000;B+=6){
 for(let u=0;u<k*k;u++)if(!sq(B+Q*u))continue outer;
 let x=Array.from({length:k*k},(_,u)=>BigInt(B+Q*u)),z=new Set(x.flatMap((a,i)=>x.slice(i).map(b=>a*b))),all=new Set(LG.flatMap(l=>x.map(a=>a*l)));
 if(z.size===k*k*(k*k+1)/2 && all.size===LG.length*k*k)break;
}
check(B<100000000);
A=test(LG,k,1,(l,a,b)=>l*(BigInt(B)+BigInt(Q*(a+K*b))),(l,a,b,i,V)=>[V(l,a,i),V(l,i,b),V(l,i,i)],'times');
const report={rootTests,tripleTests,opTests,productBins:prods.size,finiteAdditiveShift:B};
if(typeof console!=='undefined')console.log(report);