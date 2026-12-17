// Finite reproducibility test of the repeated-prime / adaptive singleton decoder.
// node experiments/round-13-adaptive-prime-collision.js
// Keeps actual signed valuations. Tests the decoder, not asymptotic bounds.
"use strict";
const assert = require("node:assert/strict");
const primes = [2,3,5,7,11,13];
const data = [[1,1],[2,1],[3,1],[1,2],[5,1],[6,1],[7,1],[11,1],[13,1],
              [3,2],[2,3],[5,2],[7,3],[11,5],[13,7]];
const vp=(u,p)=>{let e=0;while(u%p===0){e++;u/=p;}return e;};
const values=data.map(([a,b])=>primes.map(p=>vp(a,p)-vp(b,p)));
const K=primes.length;
const key=(a)=>a.join(",");
function run(m,eps) {
  const size=values.length,n=2*m,tree=new Map();
  for(const w of values)for(let j=0;j<K;j++){
    const a=key(w.slice(0,j));if(!tree.has(a))tree.set(a,new Map());
    const b=tree.get(a);b.set(w[j],(b.get(w[j])||0)+1);}
  const model=new Map();for(const [a,b] of tree){
    const e=[...b].sort((x,y)=>y[1]-x[1]||x[0]-y[0]),sum=e.reduce((v,t)=>v+t[1],0);
    model.set(a,{def:e[0][0],thick:e[0][1]/sum<=1-eps});}
  const cache=values.map(w=>w.map((v,j)=>model.get(key(w.slice(0,j)))));
  const products=new Map();
  function rec(ids,w){if(ids.length===m){const s=key(w);if(!products.has(s))products.set(s,[]);
    products.get(s).push(ids);return;}for(let i=0;i<size;i++)rec([...ids,i],w.map((e,j)=>e+values[i][j]));}
  rec([],Array(K).fill(0));
  const stats={m,eps,balanced:0,thick:0,singletons:0,repeated:0,thinAndThick:0,signedDigits:0};
  for(const words of products.values())for(const left of words)for(const right of words){
    const ids=[...left,...right],advice=new Map(),seq=[],answers=ids.map(()=>[]);
    for(let j=0;j<K;j++){
      const dep=[];let thick=false;
      for(let i=0;i<n;i++){const c=cache[ids[i]][j],v=values[ids[i]][j];
        if(c.thick){answers[i].push(v);stats.thick++;thick=true;}
        else if(v!==c.def)dep.push(i);}
      if(dep.length===1){seq.push(dep[0]);stats.singletons++;}
      if(dep.length>=2){advice.set(j,dep);stats.repeated++;
        if(thick)stats.thinAndThick++;for(const i of dep)answers[i].push(values[ids[i]][j]);}
    }
    const prefix=ids.map(()=>[]),head=ids.map(()=>0);let q=0;
    for(let j=0;j<K;j++){
      let total=0;const digits=[];
      for(let i=0;i<n;i++){const c=model.get(key(prefix[i])),dep=advice.get(j);
        let x=c.def;if(c.thick||(dep&&dep.includes(i))){x=answers[i][head[i]++];if(x<0)stats.signedDigits++;}
        assert.ok(Number.isInteger(x));digits.push(x);total+=(i<m?1:-1)*x;}
      if(!advice.has(j)&&total!==0){assert.ok(q<seq.length);const i=seq[q++];digits[i]-=(i<m?1:-1)*total;}
      for(let i=0;i<n;i++)prefix[i].push(digits[i]);
    }
    assert.equal(q,seq.length);
    for(let i=0;i<n;i++){assert.equal(head[i],answers[i].length);assert.deepEqual(prefix[i],values[ids[i]]);}
    stats.balanced++;
  }return stats;
}
const checks=[run(2,0.2),run(2,0.45),run(3,0.2),run(3,0.45)];
assert.ok(checks.some(x=>x.singletons&&x.repeated&&x.thinAndThick&&x.signedDigits));
console.log(JSON.stringify(checks));