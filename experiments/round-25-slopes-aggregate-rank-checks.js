// Exact toy checks of aggregate adjugate rank, exchangeability and short-component lifting.
// Run: node round-25-slopes-aggregate-rank-checks.js
const fail=(b,s)=>{if(!b)throw Error(s)};
const dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0);
const comb=(n,k,from=0)=>k===0?[[]]:Array.from({length:Math.max(n-from-k+1,0)},(_,i)=>from+i).flatMap(i=>comb(n,k-1,i+1).map(w=>[i,...w]));
function det(a){if(a.length===0)return 1;if(a.length===1)return a[0][0];return a[0].reduce((s,x,j)=>s+(-1)**j*x*det(a.slice(1).map(r=>r.filter((_,k)=>k!==j))),0)}
const adj=a=>a.map((_,j)=>a.map((_,i)=>(-1)**(i+j)*det(a.filter((_,k)=>k!==i).map(r=>r.filter((_,k)=>k!==j)))));
let pts=[];for(let i=0;i<3;i++)for(let j=0;j<9;j++)pts.push([9*i+j,50*i+2**i*j,i]);
const g=new Map();for(const a of pts)for(const b of pts)for(const c of pts){let z=[a,b,c],key=[0,1,2].map(j=>a[j]+b[j]+c[j]).join(",");let w=z.map(x=>x[2]);if(!g.has(key))g.set(key,[]);g.get(key).push(w)}
const vec=[[1,1,0],[1,0,1],[0,1,1]];let tests=0,fixedHits=0,allHits=0,adjChecks=0,counts=[0,0,0,0];
// Precompute all rank pivots, small finite catalog.
let piv=[];for(let mask=0;mask<8;mask++){const a=vec.filter((_,i)=>(mask>>i)&1);
 let res={d:0};outer:for(let d=a.length;d>0;d--)for(const ii of comb(a.length,d))for(const jj of comb(3,d)){
 const rows=ii.map(i=>a[i]),M=rows.map(b=>jj.map(j=>b[j])),D=det(M);
 if(D){res={d,rows,jj,D,B:adj(M)};break outer}}piv.push(res)}
for(const words of g.values())for(const w of words)for(const neg of words){
 // A is specified by the genuine opposite word. Here it predicts the log_2 of a 2-packet product.
 const A=new Set([neg[0],neg[1]+neg[2]]),mask=vec.reduce((v,b,i)=>v+(A.has(dot(b,w))?1<<i:0),0);
 const pr=piv[mask];counts[pr.d]++;tests++;fixedHits+=mask&1;allHits+=vec.filter((_,i)=>(mask>>i)&1).length;
 if(!pr.d)continue;
 const ys=pr.rows.map(b=>dot(b,w)-b.reduce((s,x,i)=>s+(pr.jj.includes(i)?0:x*w[i]),0));
 for(let k=0;k<pr.d;k++){fail(pr.D*w[pr.jj[k]]===dot(pr.B[k],ys),"Cramer");adjChecks++}
}
fail(3*fixedHits===allHits,"exchangeability on true full mixed collision");
const bs=[[1,0],[2,0],[0,1],[0,2],[30,55]],Q=bs.length,L=8,words=(n,l)=>n===0?[[]]:Array.from({length:2*l+1},(_,i)=>i-l).flatMap(x=>words(n-1,l-Math.abs(x)).map(w=>[x,...w]));
const wt=w=>w.reduce((s,x)=>s+Math.abs(x),0),image=w=>[0,1].map(j=>w.reduce((s,x,i)=>s+x*bs[i][j],0));
const kern=words(Q,L).filter(w=>wt(w)>0&&image(w).every(x=>x===0)).sort((a,b)=>wt(a)-wt(b));
const atoms=[];for(const w of kern)if(!atoms.some(a=>a.every((x,j)=>x*w[j]>=0&&Math.abs(x)<=Math.abs(w[j]))))atoms.push(w);
let par=Array.from({length:Q},(_,i)=>i);function root(i){return par[i]===i?i:(par[i]=root(par[i]))}
for(const w of atoms){const I=w.map((x,i)=>x?i:-1).filter(j=>j>=0);for(const j of I)par[root(j)]=root(I[0]);}
const ks=[...new Set(par.map((_,i)=>root(i)))];
const lift=w=>ks.flatMap(K=>image(w.map((x,j)=>root(j)===K?x:0)));
for(const w of kern)fail(lift(w).every(x=>!x),"component split");
const S=new Map();for(const w of words(Q,2)){const v=image(w);if(!S.has(v.join(",")))S.set(v.join(","),[v,lift(w)])}
const rows=[...S.values()],counts0=new Map(),counts1=new Map();
for(const [a,la] of rows)for(const [b,lb] of rows){for(const [x,y,M] of [[a,b,counts0],[la,lb,counts1]]){
 let k=x.map((c,i)=>c+y[i]).join(",");M.set(k,(M.get(k)||0)+1)}}
const energy=M=>[...M.values()].reduce((s,c)=>s+c*c,0);
fail(energy(counts0)===energy(counts1),"not all physical product equalities lifted");
console.log({trueMixedCollisions:tests,rankHistogram:counts,fixedHits,allHits,adjChecks,
kernelRelations:kern.length,minimalRelations:atoms.length,components:ks.length,
representedRows:S.size,scalarEnergy:energy(counts0),liftedEnergy:energy(counts1)});
