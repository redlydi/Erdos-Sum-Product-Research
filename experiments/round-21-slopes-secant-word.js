// node experiments/round-21-slopes-secant-word.js
// Exact integer checks of both the per-word charges and summed signed-product bound.
"use strict";
const assert=require("node:assert/strict");
function one(N,Q){
 const H=N*N,M=1_000_000,sg=[1,1,-1,-1],rows=[];
 for(let r=1;r<=N;r++)rows[r]=Array.from({length:H},(_,j)=>{const x=20*r+j,y=100*r*r+r*j;return x+M*y});
 const cache=new Map,rich=new Map;
 function hist(S){let key=S.slice().sort((a,b)=>a-b).join(",");if(cache.has(key))return cache.get(key);
 let h=new Map([[0,1]]);for(const v of S){let g=new Map;for(const [a,w] of h)for(const z of rows[Math.abs(v)]){const k=a+Math.sign(v)*z;g.set(k,(g.get(k)||0)+w);}h=g;}cache.set(key,h);return h;}
 function admissible(W,B){for(let sub=B;sub;sub=(sub-1)&B){let z=W.filter((x,i)=>(sub>>i)&1);for(let sg=0;sg<2**z.length;sg++){const s=z.map((v,j)=>sg>>j&1?v:-v);for(let val of hist(s).values())if(val>Q**z.length)return false;}}return true;}
 function covers(z,r){let ky=z.slice().sort().join(",")+";"+r;if(rich.has(ky))return rich.get(ky);for(let sg=0;sg<2**z.length;sg++){
 const h=hist(z.map((v,j)=>sg>>j&1?v:-v)),g=new Map;for(let a of h.keys())for(let x of rows[r]){const k=a-x,v=1+(g.get(k)||0);if(v>Q){rich.set(ky,true);return true;}g.set(k,v);}}
 rich.set(ky,false);return false;}
 let words=0,allPhysical=0,collisionCount=0,rhs=0,covered=0,weightedWitnessWords=0;
 for(let a=1;a<=N;a++)for(let b=1;b<=N;b++)for(let c=1;c<=N;c++)for(let d=1;d<=N;d++){
 let W=[a,b,c,d],match=a*b===c*d,actual=match?(hist(W.map((x,i)=>x*sg[i])).get(0)||0):0;
 let max=0,wordRhs=0;const good=[];
 for(let B=1;B<16;B++)if(admissible(W,B)){let z=W.filter((v,i)=>B>>i&1),rest=W.filter((v,i)=>!(B>>i&1));
 max=Math.max(max,z.length);good.push([z,rest]);if(match&&rest.every(r=>covers(z,r)))wordRhs+=(Q**z.length)*(H**(4-z.length));}
 for(let [z,rest] of good)if(z.length===max)for(let r of rest){assert(covers(z,r));covered++;}
 assert(actual<=Q**max*H**(4-max));assert(actual<=wordRhs);collisionCount+=actual;rhs+=wordRhs;weightedWitnessWords+=!!actual;words++;allPhysical+=H**4;
 }
 return {N,Q,words,allPhysical,weightedWitnessWords,collisionCount,rhs,certifiedExtensions:covered};
}
console.log(JSON.stringify([one(2,1),one(2,2),one(3,1),one(3,2),one(3,3)]));
