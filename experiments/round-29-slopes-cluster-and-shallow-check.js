// Run: node round-29-slopes-cluster-and-shallow-check.js
// Finite checks of local arguments only, not a certificate for Vojta or AC.
'use strict';
const assert=require('node:assert/strict');
function pow(a,n,p){a=BigInt(a)%BigInt(p); n=BigInt(n);p=BigInt(p);let x=1n;while(n){if(n%2n)x=x*a%p;a=a*a%p;n/=2n;}return x;}
function prime(n){if(n<2)return false;for(let i=2;i*i<=n;i++)if(n%i===0)return false;return true;}
function divisors(n){return Array.from({length:n},(_,i)=>i+1).filter(d=>n%d===0);}
function order(a,p){if(a%p===0)return 0;for(let d of divisors(p-1))if(pow(a,d,p)===1n)return d;throw 0;}
let B=null;
outer:for(let a=2;a<=30;a++)for(let b=a+2;b<=45;b++)for(let c=b+2;c<=70;c++){
 const v=[0,a,b,c],g=[];for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)g.push(v[j]-v[i]);
 if(g.some((x,i)=>g.some((y,j)=>j!==i&&x%y===0)))continue;
 let bad=false;for(let i=0;i<=4;i++)for(let j=0;j<=4-i;j++)for(let k=0;k<=4-i-j;k++)for(let l=0;l<=4-i-j-k;l++){
 const s=i+j+k+l;if(s>0&&4*(j*a+k*b+l*c)===s*(a+b+c)&&!(i===1&&j===1&&k===1&&l===1))bad=true;}
 if(!bad){B=v;break outer;}
}
assert(B);const edges=[];for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)edges.push([i,j,B[j]-B[i]]);
let seen=new Set(),privateCases=0,localOrders=0,syzygies=0,codes=0;
for(let ell of [1,3,11])for(let [i,j,d] of edges){
 const n=4*4*ell*d;let p=n+1;while(!prime(p)||seen.has(p))p+=n;seen.add(p);
 const factors=divisors(n).filter(prime);let w=2;while(pow(w,n,p)!==1n||factors.some(f=>pow(w,n/f,p)===1n))w++;
 if(pow(w,n,BigInt(p)**2n)===1n)w+=p;
 assert.notEqual(pow(w,n,BigInt(p)**2n),1n);
 const Z=Number(pow(w,4*4*ell,p));assert.equal(order(Z,p),d);
 const vals=B.map(b=>pow(Z,b,p));for(let [a,b] of edges)assert.equal(vals[a]===vals[b],a===i&&b===j);
 privateCases++;
}
// For every possible active order on this 4-tuple, the 3-slot polynomial
// syzygy can move every selected coordinate at a primitive residue root.
for(let d=1;d<=Math.max(...B);d++){
 const eq=(i,j)=>(B[i]-B[j])%d===0;
 const masses=[[0,1,2,3],[0,2,1,3],[0,3,1,2]].map(([i,j,k,l])=>Number(eq(i,j))+Number(eq(k,l)));
 if(Math.max(...masses)===Math.min(...masses))continue;
 localOrders++;
 let p=d+1;while(p<=100||!prime(p))p+=d;
 let z=1;while(order(z,p)!==d)z++;
 const r=B.map(b=>pow(z,b,p));for(let i=0;i<4;i++){
 let ids=[0,1,2,3].filter(u=>u!==i),pair=null;for(let u of ids)for(let v of ids)if(r[u]!==r[v])pair=[u,v];assert(pair);
 let [u,v]=pair,s=Array(4).fill(0n);s[i]=r[u]-r[v];s[u]=r[v]-r[i];s[v]=r[i]-r[u];
 assert.notEqual(s[i]%BigInt(p),0n);assert.equal(s.reduce((a,b)=>a+b,0n),0n);assert.equal(s.reduce((a,b,k)=>a+b*r[k],0n)%BigInt(p),0n);syzygies++;}
 const zz=BigInt(z)+BigInt(p);for(let h=1;h<=3;h++)for(let t=0;t<5;t++){
 let mod=BigInt(p)**BigInt(h),F=zz**2n+3n*zz+BigInt(t),corr=(zz**BigInt(d)-1n)**BigInt(h)*(1n+BigInt(t)*zz);
 assert.equal((F+corr)%mod,F%mod);codes++;}
}
console.log(JSON.stringify({exponents:B,privateCases,activeOrders:localOrders,movingSyzygies:syzygies,finiteRemainderChecks:codes}));