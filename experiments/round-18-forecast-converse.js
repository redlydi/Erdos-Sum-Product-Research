// Node 18+. No dependencies. Exact arithmetic and exact count identities.
'use strict';
const check=(v,m='failed check')=>{if(!v)throw Error(m)};
const add=(m,k)=>m.set(k,1+(m.get(k)||0));
const pop=x=>{let n=0;for(;x;x&=x-1)n++;return n};
const primes=[3n,5n,7n,11n,13n,17n,19n,23n];
const sig=o=>o.join(',');
function scan(x,y,r){
 const left=Array.from({length:r},(_,i)=>i),o=[];
 let right=0;
 while(left.length){let i=right?left.pop():left.shift();o.push(i);right=((x^y)>>i)&1;}
 return o;
}
function perms(a){if(!a.length)return [[]];return a.flatMap((v,i)=>perms(a.filter((_,k)=>i!==k)).map(t=>[v,...t]));}
function lcs(a,b){let d=Array(b.length+1).fill(0);for(const v of a){let old=d.slice();for(let j=1;j<=b.length;j++)d[j]=v===b[j-1]?old[j-1]+1:Math.max(old[j],d[j-1]);}return d[b.length];}
function choose(n,k){let s=1;for(let i=1;i<=k;i++)s=s*(n+1-i)/i;return s}
let pairs=0,prices=0,orders=0;
for(let r=2;r<=7;r++){
 const n=2**r,A=Array.from({length:n},(_,x)=>primes.slice(0,r).reduce((a,p,i)=>a*(x>>i&1?p:1n),1n)), sums=new Set(),prods=new Map(),yy=new Map(),rows=[];
 for(let x=0;x<n;x++)for(let y=0;y<n;y++){
  const z=A[x]*A[y],o=scan(x,y,r);sums.add(A[x]+A[y]);add(prods,z);add(yy,[y,sig(o)].join('/'));rows.push([x,y,z]);pairs++;
 }
 check(prods.size===3**r);check([...yy.values()].every(v=>v===4));
 for(let k=0;k<=r;k++){
  const F=2**k-1, J=(x,z)=>{let t=z;for(let i=0;i<k;i++)while(t%primes[i]===0n)t/=primes[i];return (x&F)+':'+t;};
  const zj=new Map(),jc=new Map(),xj=new Map(),yj=new Map();
  for(const [x,y,z] of rows){let j=J(x,z);add(zj,z+'/'+j);add(jc,j);add(xj,x+'/'+j);add(yj,y+'/'+j);}
  for(const [x,y,z] of rows){
   let j=J(x,z), f=2**pop((x^y)&F),t=2**pop((x^y)&(~F));
   check(zj.get(z+'/'+j)*f===prods.get(z));
   check(xj.get(x+'/'+j)*yj.get(y+'/'+j)*t===jc.get(j));
   check(f*t===prods.get(z));prices++;
  }
 }
 if(r<=6){
  const O=Array.from({length:n},(_,x)=>scan(x,0,r)),C=perms(Array.from({length:r},(_,i)=>i));
  for(let u of C){const losses=O.map(o=>r-lcs(o,u));
   for(let h=0;h<=r;h++){
    let bin=0;for(let k=0;k<=h;k++)bin+=choose(r,k);
    check(losses.filter(v=>v<=h).length<=4*2**h*bin**2);
   }orders++;
  }
 }
}
function crtD(r,i){
 const mods=primes.slice(0,r).map(p=>p*p),M=mods.reduce((a,b)=>a*b);
 let step=M/mods[i],j=0n;while(step*j%mods[i]!==primes[i]-1n)j++;
 return step*j;
}
let plusPairs=0,smallAdd=[];
for(let r=2;r<=5;r++){
 const n=2**r, M=primes.slice(0,r).reduce((a,p)=>a*p*p,1n),D=primes.slice(0,r).map((_,i)=>crtD(r,i)+M*(1000003n**(3n**BigInt(i))));
 let A=Array.from({length:n},(_,x)=>D.reduce((a,v,i)=>a+(x>>i&1?v:0n),1n));
 let S=new Set(),P=new Set();for(let i=0;i<n;i++)for(let j=0;j<n;j++){
   S.add(A[i]+A[j]);P.add(A[i]*A[j]);plusPairs++;
   for(let k=0;k<r;k++){let q=primes[k],u=A[i]%(q*q);check(u===(i>>k&1?q:1n));}
 }
 check(S.size===3**r);check(P.size===n*(n+1)/2);smallAdd.push([r,S.size,P.size]);
}

function enumeratePartitions(n,visit){
 const a=Array(n).fill(0);
 function rec(i,hi){if(i===n){visit(a);return;}for(let v=0;v<=hi+1;v++){a[i]=v;rec(i+1,Math.max(hi,v));}}
 rec(1,0);
}
let entropyChecks=0;
for(const A of [[1,2],[1,2,4]]){
 const n=A.length, W=n*n, cells=Array.from({length:W},(_,i)=>[Math.floor(i/n),i%n,A[Math.floor(i/n)]*A[i%n]]),dz=new Map();
 for(let [,,z] of cells)add(dz,z);
 const gs=(n===2?Array.from({length:15},(_,i)=>1+i):[1,43,73,109,170,219,273,341,382,439,511]).map(m=>cells.map((_,i)=>i).filter(i=>m>>i&1));
 enumeratePartitions(W,j=>{
   const R=new Map();for(let i=0;i<W;i++)add(R,cells[i][0]+','+j[i]);
   for(const g of gs){
    const gz=new Map(),gj=new Map(),gzj=new Map();
    for(let i of g){let z=cells[i][2];add(gz,z);add(gj,j[i]);add(gzj,z+','+j[i]);}
    let l=BigInt(g.length)**BigInt(2*g.length),r=BigInt(W)**BigInt(2*g.length);
    for(let i of g){let [x,,z]=cells[i];l*=BigInt(dz.get(z)*gzj.get(z+','+j[i])*R.get(x+','+j[i]));r*=BigInt(gz.get(z)*gj.get(j[i]));}
    check(l<=r,'exponentiated converse');entropyChecks++;
   }
 });
}
const report={entropyChecks,cubePairs:pairs,pointwisePriceChecks:prices,LCSReferencePermutations:orders,CRTAdditivePairs:plusPairs,additiveSupportRows:smallAdd};
if(typeof console!=='undefined')console.log(JSON.stringify(report));
