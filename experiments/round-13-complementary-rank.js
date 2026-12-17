'use strict';
// Finite checks only. Run: node experiments/round-13-complementary-rank.js
const assert=require('node:assert/strict');
const primes=[2,3,5,7,11,13,17,19,23,29,31];
function valu(n){let out=[];for(const p of primes){let k=0;while(n%p===0){k++;n/=p}out.push(k)}assert.equal(n,1);return out}
function sub(x,y){return x.map((a,i)=>a-y[i])}
function gcd(n,m){while(m){[n,m]=[m,n%m]}return Math.abs(n)}
function rank(vectors){let a=vectors.map(v=>v.slice()),k=0;for(let j=0;j<primes.length;j++){let i=k;while(i<a.length&&!a[i][j])i++;if(i===a.length)continue;[a[i],a[k]]=[a[k],a[i]];for(let t=k+1;t<a.length;t++){let c=a[t][j],d=a[k][j];if(!c)continue;let row=a[t].map((e,l)=>e*d-c*a[k][l]);for(const x of row)assert(Number.isSafeInteger(x));let g=row.reduce(gcd,0);a[t]=g?row.map(x=>x/g):row}k++}return k}
let fibers=0, partitions=0, nonvacuous=0, triples=0, rectangles=0;
const good=[];
for(let s=3;s<=16;s++){
  const half=Array.from({length:Math.floor(s/2)},(_,i)=>i+1);
  // Limit to <=4 unordered pairs per test so exhaustive min-max is cheap.
  for(let subset=1;subset<1<<half.length;subset++){
    const H=half.filter((_,i)=>subset>>i&1);if(H.length>4)continue;
    const A=[...new Set(H.flatMap(x=>[x,s-x]))];const N=A.length,all=(1<<N)-1,opp=A.map(x=>A.indexOf(s-x));
    const u=A.map(x=>sub(valu(x),valu(s))),v=opp.map(i=>u[i]);
    let cache=new Map;function rk(mask){if(cache.has(mask))return cache.get(mask);let k=rank(u.filter((_,i)=>mask>>i&1));cache.set(mask,k);return k}
    function flip(mask){return opp.reduce((m,j,i)=>m|(((mask>>i)&1)<<j),0)}
    let R=0,row=null,T=1e9;
    for(let I=0;I<=all;I++){let k=rk(I),l=rk(flip(I)),len=I.toString(2).replaceAll('0','').length;if(k===len&&l===len)R=Math.max(R,len);
      let h=k+rk(flip(all^I));if(h<T){T=h;row=I}partitions++}
    assert.equal(R,T);let F=row,G=flip(all^row);
    let flagged=Array.from({length:N},(_,i)=>(rk(F|(1<<i))===rk(F))&&(rk(G|(1<<i))===rk(G)));
    let U=[],V=[];
    for(let i=0;i<N;i++){const j=opp[i];if(flagged[i]!==flagged[j]){(flagged[i]?U:V).push(A[i])}else{assert((rk(F|1<<i|1<<j)===rk(F))||(rk(G|1<<i|1<<j)===rk(G)))}}
    assert.equal(U.length,V.length);
    assert.deepEqual(U.map(x=>s-x).sort((a,b)=>a-b),V.slice().sort((a,b)=>a-b));
    if(U.length){nonvacuous++;good.push({s,U,V})}
    fibers++;
  }
}
for(let i=0;i<good.length;i+=Math.max(1,Math.floor(good.length/40)))for(let j=0;j<good.length;j+=Math.max(1,Math.floor(good.length/40))){
 let A=good[i],B=good[j],count=0;
 for(let x of A.U)for(let y of B.U){let p=(A.s-x)*(B.s-y);assert.equal(x*B.s+y*A.s-x*y,A.s*B.s-p);assert(x*(B.s-y)>0&&y*(A.s-x)>0);count+=3;triples++}
 assert.equal(count,3*(A.U.length+A.V.length)*(B.U.length+B.V.length)/4);rectangles++;
}
console.log({fibers,partitions,nonvacuous,triples,rectangles});