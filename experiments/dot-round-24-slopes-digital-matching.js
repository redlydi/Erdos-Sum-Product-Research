// Exact finite endpoint, point-adaptive support decoder and frozen-terminal checks.
// Runs directly with Node.js. This checks finite identities, not asymptotic AC.
'use strict';
const check=(x,s)=>{if(!x)throw Error(s)};
const N=3,H=N**2,p=4,g=2;const rows=[];
for(let i=0;i<N;i++){const pts=[];for(let j=0;j<H;j++){
  const S=new Map();if(j===0)S.set(0,1);if(j===1)S.set(i+1,1);
  if(j===2){S.set(i+1,1);S.set(i+2,1)}if(j===3)S.set(0,3);if(j>=4)S.set(0,50+j);
  const x=[...S].reduce((z,[s,c])=>z+(g**s)*c,0);pts.push({i,j,S,x:100*i+x,y:1000*i+(g**i)*x})}rows.push(pts)
  check(new Set(pts.map(a=>a.x)).size===H,'duplicate point')
}
const P=rows.flat(),d=2;check(new Set(P.map(z=>z.x)).size===P.length&&new Set(P.map(z=>z.y)).size===P.length,'global coordinate clash');
function add(M,k,x){M.set(k,(M.get(k)||0)+x);if(M.get(k)===0)M.delete(k)}
function encode(a,b){return JSON.stringify([Array.from(a).sort((x,y)=>x[0]-y[0]),Array.from(b).sort((x,y)=>x[0]-y[0])])}
function defineGraph(D){
 const wt=[new Map(),new Map()];for(const z of P)for(const e of z.S.keys()){
 add(wt[0],e,1);add(wt[1],e+z.i,1)}
 const low=(j,e)=>(wt[j].get(e)||0)<=H*D;
 function occ(z,j,e){return z.S.has(j===0?e:e-z.i)}
 function safe(word,i) {const z=word[i];
 for(const e of z.S.keys()){
  if(!low(0,e)&&!low(1,e+z.i))return false;
  for(let j=0;j<2;j++){const v=e+j*z.i;if(low(j,v)&&word.some((q,k)=>k!==i&&occ(q,j,v)))return false}
 }return true}
 return safe
}
const safe=defineGraph(1),sg=[1,1,-1,-1],records=P.length**p;
let words=0,mixed=0,safeRecords=0,unsafeRecords=0,trials=0,carryNonformal=0,checkedFibers=0;
const fibers=new Map();
for(const q0 of P)for(const q1 of P)for(const q2 of P)for(const q3 of P){
 const w=[q0,q1,q2,q3],Xs=new Map,Ys=new Map;words++;
 for(let i=0;i<p;i++)for(const [e,c] of w[i].S){add(Xs,e,sg[i]*c);add(Ys,e+w[i].i,sg[i]*c)}
 let ss=[];for(let i=0;i<p;i++){if(!safe(w,i)){unsafeRecords++;continue}safeRecords++;ss.push(i);const z=w[i];
  for(const [e,c] of z.S)check(Xs.get(e)===sg[i]*c||Ys.get(e+z.i)===sg[i]*c,'invisible safe digit');
  // Recover the candidate records from the names + complete formal total, NOT the support.
  const options=rows[z.i].filter(t=>[...t.S].every(([e,c])=>Xs.get(e)===sg[i]*c||Ys.get(e+t.i)===sg[i]*c));
  check(options.includes(z)&&options.length<=3**(2*p*d),'decoder failed')
 }
 const dot=f=>w.reduce((a,z,i)=>a+sg[i]*f(z),0);
 if(dot(z=>z.i)||dot(z=>z.x)||dot(z=>z.y))continue;mixed++;
 if(Xs.size||Ys.size)carryNonformal++;
 for(const mask of [0,1,3,5,7]){
  const X=new Map,Y=new Map,rkey=w.map((z,i)=>mask>>i&1?z.i+':'+z.j:z.i).join('/');
  let nfree=0;for(let i=0;i<p;i++)if(!(mask>>i&1)){nfree++;for(const [e,c] of w[i].S){add(X,e,sg[i]*c);add(Y,e+w[i].i,sg[i]*c)}}
  const k=mask+'|'+rkey;if(!fibers.has(k))fibers.set(k,{N:new Map,nfree,total:0});
  let f=fibers.get(k);f.total++;let u=p-ss.length;const k2=encode(X,Y)+'|'+u;if(!f.N.has(k2))f.N.set(k2,0);f.N.set(k2,f.N.get(k2)+1);
  trials++
 }
}
for(const f of fibers.values()) {checkedFibers++;check(f.total<=H**f.nfree,'bad conditional completion count');
 let total=0;for(const [k,v] of f.N){const u=Number(k.split('|').at(-1));let g=Math.max(0,f.nfree-u);const L=Math.min(H,3**(2*p*d));
 check(v<=2**p*H**(f.nfree-g)*L**g,'subfiber cap failed');total+=v}
 check(total===f.total,'bad disintegration')
}
check(words===records&&mixed>0&&carryNonformal>0&&safeRecords>0&&unsafeRecords>0,'vacuous');
console.log(JSON.stringify({words,mixed,safeRecords,unsafeRecords,nonformalZeroTerminalWords:carryNonformal,frozenMaskTrials:trials,checkedFibers}));