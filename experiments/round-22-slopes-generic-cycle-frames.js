"use strict";
// node experiments/round-22-slopes-generic-cycle-frames.js
// Toy checks only. The asymptotic concentration and posterior exponents are proved analytically.
const must=(v,m)=>{if(!v)throw Error(m)};
const p=[7,11,13,19],q=[23,31,43,53],m=4;
const r=p.map((v,i)=>v*q[i]).concat(p.map((v,i)=>v*q[(i+1)%m]));
must(new Set(r).size===8,"no repeats");
const prod=x=>x.reduce((a,b)=>a*BigInt(b),1n);
must(prod(r.slice(0,4))===prod(r.slice(4)),"cycle product");
let tests=0,zeros=0;
function search(w,mask){if(w.length<6){for(let i=0;i<8;i++)if(!(mask>>i&1))search([...w,BigInt(r[i])],mask|(1<<i));return}
const [a,b,c,d,e,f]=w;let z=(b-f)*(a-d)*(c-e)-(c-f)*(a-e)*(b-d);zeros+=Number(z===0n);tests++}
search([],0);must(zeros===0,"accidental K4 in toy cycle");
let rankTests=0,tradeTests=0; // n=8, H=4096. Use this 4-by-4 subcycle of larger primes pools.
const H=8**4,sig=i=>i<4?1:-1;
for(let mask=0;mask<256;mask++){
 const I=Array.from({length:8},(_,i)=>i).filter(i=>mask>>i&1);if(I.length<2)continue;
 const [a,b,...rest]=I;
 for(let j of rest){let d=Array(8).fill(0);
  d[a]=sig(a)*(r[b]-r[j]); d[b]=sig(b)*(r[j]-r[a]);d[j]=sig(j)*(r[a]-r[b]);
  must(d[j]!==0&&d.every(x=>Math.abs(x)<H/2),"private pivot genuine");
  must(d.reduce((s,x,i)=>s+x*sig(i),0)===0&&d.reduce((s,x,i)=>s+x*sig(i)*r[i],0)===0,"both planar trades");tradeTests++;
 }
 rankTests++;
}
// For 4 actual source slopes with gcd of differences 2, test the central
// target rays and all signed point maxima at tiny full-digit sizes.
const slopes=[3,5,7,9],ds=Array.from({length:17},(_,i)=>i-8);
let bins=0,ray=0,signs=0;
for(let mask=0;mask<16;mask++){
 let a=new Map([["0,0",1]]);
 for(let i=0;i<4;i++){let b=new Map,sg=mask>>i&1?-1:1;
  for(let [k,n] of a){let [x,y]=k.split(",").map(Number);for(let z of ds){let key=(x+sg*z)+","+(y+sg*z*slopes[i]);b.set(key,(b.get(key)||0)+n)}}
  a=b
 }
 for(let [key,n] of a){let [x,y]=key.split(",").map(Number);
  must((y-3*x)%2===0&&n<=ds.length**2,"lattice / two pivots");bins++}
 if(mask===0){for(let rr of [2,4,6,8,10])for(let x of [-4,-2,0,2,4]){must(a.has(x+','+(rr*x)),"central target missing");ray++}}
 signs++;
}
console.log(JSON.stringify({K4OrderedTests:tests,K4Hits:zeros,punctures:rankTests,physicalTradeBasisRows:tradeTests,signedLists:signs,integralBinsChecked:bins,centralRayTargets:ray}));