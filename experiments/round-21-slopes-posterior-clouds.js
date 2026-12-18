// node experiments/round-21-slopes-posterior-clouds.js
"use strict";
const assert=require("node:assert/strict");
function factTable(D) {
 const N=2**D,H=N*N,ps=[257n,263n,269n,271n],R=Array.from({length:N},(_,i)=>ps.slice(0,D).reduce((a,p,j)=>((i>>j)&1)?a*p:a,1n));
 const B=4n*R[N-1]*BigInt((N+1)**2)+1n,rows=[],xs=new Set,ys=new Set; let pow=1n;
 for(let i=0;i<N;i++){const a=BigInt(i+1),r=R[i];rows.push([]);
 for(let j=0;j<H;j++){if(j)pow*=B;const x=j?pow:a, y=a*a+r*(x-a);assert(!xs.has(x)&&!ys.has(y));xs.add(x);ys.add(y);rows[i].push([x,y,r]);}}
 const table=new Map; for(const P of rows.flat())for(const Q of rows.flat()){const key=[P[0]+Q[0],P[1]+Q[1],P[2]*Q[2]].join(",");table.set(key,(table.get(key)||0)+1);}
 const n=N*H;assert.equal([...table.values()].reduce((s,c)=>s+c*c,0),2*n*n-n); return {records:n,orderedPairs:n*n,energyNumerator:2*n*n-n};
}
function anchorTable(D,k){const N=2**D,counts={queries:0,tuples:0};for(let probe=0;probe<D;probe++)for(let bit=0;bit<=1;bit++)for(let drop=-1;drop<N;drop++)for(let mask=0;mask<2**k;mask++){
 const S=Array.from({length:N},(_,i)=>i).filter(i=>((i>>probe)&1)===bit&&i!==drop),freq=new Map;
 let total=0;function rec(L,ss,s2,ex){if(L.length===k){let z=[ss,s2,...ex].join(",");freq.set(z,(freq.get(z)||0)+1);total++;return;}
 let e=(mask>>L.length&1)?1:-1;for(let i of S)if(!L.includes(i))rec([...L,i],ss+e*(i+1),s2+e*(i+1)**2,ex.map((v,j)=>v+e*((i>>j)&1)));}
 rec([],0,0,Array(D).fill(0));let expected=1;for(let j=0;j<k;j++)expected*=Math.max(S.length-j,0);assert.equal(total,expected);assert(freq.size<=(2*k*N+1)*(2*k*N*N+1)*(k+1)**D);if(total){assert(Math.max(...freq.values())>=total/freq.size);}
 counts.queries++;counts.tuples+=total;
 }return counts;}
const result={physical:[factTable(1),factTable(2)],anchors:[anchorTable(3,3),anchorTable(4,3)]};
console.log(JSON.stringify(result));
