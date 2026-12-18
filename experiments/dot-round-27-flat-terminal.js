// Standalone arithmetic regression for the flat-terminal synchronization of part II.
// Two representative families suffice for this check; this does not test the asymptotic hypergraph lemma.
"use strict";
const N=8,M=N*N,D=[927838n,192732n],reps=[11n,13n],s=[];
let seed=4131231n;
function rnd(){seed=(48271n*seed)%2147483647n;return seed}
for (const r of reps){
  const n=[6n*r*r,12n*r*r,18n,1n],den=6n*r;
  const K=[19n-24n*r*r,12n*r*r-19n,6n*r*r,6n*r*r];
  const vx=K.map(k=>k*den),vy=K.map((k,i)=>k*n[i]);
  if(vx.reduce((a,b)=>a+b)!==0n || vy.reduce((a,b)=>a+b)!==0n) throw "kernel";
  const x=vx.reduce((p,k)=>p*(k<0n?-k:k),1n),y=x*r;
  const di=[x,x,y,y];
  const u=Array.from({length:M},rnd);
  for(let a=0;a<4;a++)u[2*a+1]=u[2*a]+di[a]/vx[a];
  const cx=[rnd(),rnd(),rnd()],cy=[rnd(),rnd(),rnd()];
  cx.push(D[0]-cx.reduce((a,b)=>a+b));cy.push(D[1]-cy.reduce((a,b)=>a+b));
  for(let a=0;a<4;a++){
    let p=u.map(t=>[cx[a]+t*vx[a],cy[a]+t*vy[a]]);
    const [v,w]=[p[2*a],p[2*a+1]];
    if(w[0]-v[0]!==di[a] || (w[1]-v[1])*den!==n[a]*di[a])throw "bad secant";
    s.push({p,n:n[a],d:den});
  }
}
for(let c=0;c<2;c++)if(new Set(s.flatMap(b=>b.p.map(z=>z[c]))).size!==N*M) throw "noninjective";
let actual=0,rowWords=0;
for(const a of s)for(const b of s){
 const freq=new Map();
 for(const x of a.p)for(const y of b.p){
   const key=(x[0]+y[0])+','+(x[1]+y[1]);freq.set(key,(freq.get(key)||0)+1)
 }
 for(const c of s)for(const d of s){
   if(a.n*b.n*c.n*d.n!==a.d*b.d*c.d*d.d)continue;
   rowWords++;
   for(const z of c.p)for(const w of d.p)
     actual+=freq.get((D[0]-z[0]-w[0])+','+(D[1]-z[1]-w[1]))||0;
 }
}
const expected=6*N**3;
if(actual!==expected)throw "unexpected terminal";
console.log(JSON.stringify({N,M,distinctLabels:N*M,orderedRowWordsAtProductOne:rowWords,orderedTerminalWords:actual,expected,flatMarginal:"follows from the synchronized subfamily attaining the exact count"}));