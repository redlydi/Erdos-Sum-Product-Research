"use strict";
// node experiments/round-21-slopes-popular-frame.js  ; no external packages.
const assert=(x,m)=>{if(!x)throw Error(m)};
const ar=[0,1,2,3];const xs=[[0,1,3,7],[0,2,4,8],[0,1,3,5],[0,3,5,8]];
const ps=[1,2,3,4],u=4,D=4;
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a),det=(a,b)=>a[0]*b[1]-a[1]*b[0];
function perms(a){return a.length?a.flatMap(x=>perms(a.filter(y=>y!==x)).map(q=>[x,...q])):[[]]}
function words(a,n){return n?words(a,n-1).flatMap(w=>a.map(x=>[...w,x])):[[]]}
const os=perms(ar),rows=xs.map((a,i)=>a.map(x=>[x,ps[i]*x]));
const vv=(a,p)=>{let n=0;while(a&&a%p===0){n++;a/=p}return n};
function cosets(ord){
 let vs=[],by=new Map;
 for(const i of ord){
  let idx=0;for(let a of vs)for(let b of vs)idx=gcd(idx,det(a,b));
  by.set(i,rows[i].map(pt=>rows[i].filter(q=>{
   let z=[q[0]-pt[0],q[1]-pt[1]];
   return idx?vs.every(w=>det(w,z)%idx===0):z[0]===0;
  }).length));
  let g=0;for(let x of xs[i])g=gcd(g,x-xs[i][0]);
  vs.push([g,g*ps[i]]);
 }
 return by;
}
function fresh(ord,p){
 let gx=new Set,gy=new Set;
 for(const i of ord){
  const ds=new Set;for(let a of xs[i])for(let b of xs[i])if(a!==b)ds.add(vv(a-b,p));
  const shift=vv(ps[i],p);for(let t of ds)if(gx.has(t)&&gy.has(t+shift))return false;
  for(let t of ds){gx.add(t);gy.add(t+shift)}
 }
 return true;
}
let gmax=0,passes=0;for(let p of [2,3,5,7])for(let perm of os)for(let mask=0;mask<16;mask++){
 let a=perm.filter((_,k)=>mask>>k&1);if(fresh(a,p)){passes++;gmax=Math.max(gmax,a.length)}
}
let fibers=0,flags=0,nontrivial=0;const cs=os.map(cosets),ws=words(ar,4);
for(let sig of words([-1,1],4)){
 let bins=new Map;
 for(let w of ws){let x=0,y=0;for(let i of ar){x+=sig[i]*rows[i][w[i]][0];y+=sig[i]*rows[i][w[i]][1]}
  let k=x+','+y;if(!bins.has(k))bins.set(k,[]);bins.get(k).push(w)}
 for(let bin of bins.values()){fibers++;
  let n=bin.length;if(n>1)nontrivial++;assert(BigInt(n*n)<=BigInt(D)**BigInt(2*u-gmax),'p-adic bound');
  for(let c of cs){
   let rhs=1n;for(let w of bin)for(let i of ar)rhs*=BigInt(c.get(i)[w[i]]);
   assert(BigInt(n)**BigInt(n)<=rhs,'exact mixed-lattice entropy bound');flags++;
  }
 }
}
// Whole-cloud horizontal/vertical fixed-list algebra in a toy main-row family.
let base=21n,pairs=0,points=0,terms=0;
for(let I of [[4,5],[4,6],[5,7]])for(let J of [[4,5,6],[4,6,7],[5,6,7]]){
 let powers=k=>base**BigInt(k), x=J.map(powers).reduce((a,b)=>a+b,0n);
 let r=I.reduce((acc,i)=>acc*(1n+powers(i)),2n), sx=0n,sy=0n;
 let make=(v,vert)=>{let p=BigInt(2*terms+11),q=p+1n;terms++;let a,b;
  if(vert){a=b=-2n*v}else{a=q*v;b=p*v}
  sx+=a-b;sy+=p*a-q*b;pairs++;
 };
 terms=0;for(let j of J)make(powers(j),false);
 for(let j of J)for(let mask=0;mask<4;mask++){let k=j;for(let i=0;i<2;i++)if(mask>>i&1)k+=I[i];make(powers(k),true)}
 assert(sx===x&&sy===r*x,'whole-cloud fixed list');points++;
}
console.log(JSON.stringify({fibers,nontrivial,flags,passes,gmax,fixturePoints:points,fixtureGadgets:pairs}));