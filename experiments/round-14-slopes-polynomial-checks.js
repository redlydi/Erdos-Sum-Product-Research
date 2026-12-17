// Exact local checks for the binary p-adic trie and a finite specialization fixture.
// node round-14-slopes-polynomial-checks.js
"use strict";
const assert=require("node:assert/strict");
const gcd=(a,b)=>{a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a;};
function primitiveDet(words){
 const [x,y]=words[0], ds=words.slice(1).map(([a,b])=>[a-x,b-y]);
 const v=ds.find(([a,b])=>a!==0||b!==0);
 if(!v)return [0,1];
 let det=0;
 for(let i=0;i<ds.length;i++)for(let j=i+1;j<ds.length;j++)
  det=gcd(det,ds[i][0]*ds[j][1]-ds[i][1]*ds[j][0]);
 if(det)return [2,det];
 return [1,ds.reduce((g,[a,b])=>gcd(g,gcd(a,b)),0)];
}
let branches=0,same=0,drop=0,cases=0;
for(const p of [2,3,5])for(let a=-12;a<=12;a++)for(let b=-12;b<=12;b++){
 if(!a&&!b)continue;
 for(const offset of [0,3,11,30]){
  const X=new Set();for(let x=0;x<64;x++){let q=x,z=0;for(let j=0;j<6;j++,q>>=1)z+=(q&1)*p**j;X.add(z);}
  const reps=new Map();
  for(let i=-4;i<=4;i++)for(let j=-4;j<=4;j++){let v=offset+a*i+b*j;if(X.has(v)&&!reps.has(v))reps.set(v,[i,j]);}
  const walk=(vs,j)=>{
   if(vs.length<2)return;
   assert(j<6);
   const kids=[[],[]];for(const v of vs)kids[Math.floor(v/p**j)%p].push(v);
   if(kids.every(k=>k.length)){
    branches++; const [r,t]=primitiveDet(vs.map(v=>reps.get(v)));
    for(const kid of kids){const [s,h]=primitiveDet(kid.map(v=>reps.get(v)));if(s<r)drop++;
     else {assert.equal(s,r);assert.equal(h%(p*t),0);same++;}}
   }
   for(const kid of kids)walk(kid,j+1);
  };
  walk([...reps.keys()],0);cases++;
 }
}
// Every coefficient in a balanced product of m=3 binary polynomials
// of degree <=5 is <32, so radix 257 detects formal multiplication;
// radix 2 need not. Count all ordered triples, then square multiplicities.
const table=new Map();
function polynomialTimes(a,b){let w=Array(a.length+b.length-1).fill(0);a.forEach((v,i)=>b.forEach((x,j)=>w[i+j]+=v*x));return w;}
const pol=Array.from({length:31},(_,i)=>Array.from({length:5},(_,j)=>((i+1)>>j)&1));
function incr(map,k){map.set(k,(map.get(k)||0)+1);}
const e2=new Map(),e257=new Map();const evalAt=(c,p)=>c.reduceRight((s,v)=>s*p+BigInt(v),0n);
for(const a of pol)for(const b of pol)for(const c of pol){let w=polynomialTimes(polynomialTimes(a,b),c);incr(table,w.join(","));incr(e2,evalAt(w,2n));incr(e257,evalAt(w,257n));}
const energy=m=>[...m.values()].reduce((s,c)=>s+c*c,0);
assert.equal(energy(table),energy(e257));assert(energy(e2)>energy(table));
console.log(JSON.stringify({cases,branches,same,drop,formalEnergy:energy(table),radix257Energy:energy(e257),radix2Energy:energy(e2)}));