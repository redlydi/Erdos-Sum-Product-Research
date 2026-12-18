// Exact finite checks of the physical replica grid and hierarchical-pin identities.
// Run with node; no dependencies.
"use strict";
function key(a){return a.join(",")}
function assert(x,s){if(!x)throw Error(s)}
// 2x2 checkerboard, full Q=N² points per physical row.
let N=4,Q=N*N,T=4096,B=8,D2=BigInt(10000000),D1=201n*D2,D3=10000000000n;
let pts=[],rows=[];
for(let i=0;i<2;i++)for(let j=0;j<2;j++){let z=2*i+j,S=[];for(let u=1;u<=Q;u++){
 let x=D1*8n+D2*BigInt(z)+BigInt(T)**BigInt(j)*BigInt(u);
 let y=D3*BigInt(z)+BigInt(T)**BigInt(2*i)*BigInt(u);
 S.push([x,y]);pts.push([x,y]);}rows.push(S)}
assert(new Set(pts.map(x=>String(x[0]))).size===N*Q,"unique x");assert(new Set(pts.map(x=>String(x[1]))).size===N*Q,"unique y");
let balance2=0;
for(let a of rows[0])for(let b of rows[3])for(let c of rows[1])for(let d of rows[2])if(a[0]+b[0]===c[0]+d[0]&&a[1]+b[1]===c[1]+d[1])balance2++;
assert(balance2===Q,"2x2 role packet true physical solutions");
// 4x4, all 2^16 binary assignments: exactly the margins of the signed role array.
let balance4=0;
for(let mask=0;mask<65536;mask++){let r=Array(4).fill(0),c=Array(4).fill(0);
for(let i=0;i<4;i++)for(let j=0;j<4;j++){let t=1+(mask>>(4*i+j)&1),z=(i+j)%2?-t:t;r[i]+=z;c[j]+=z}
if(r.every(z=>!z)&&c.every(z=>!z))balance4++}
assert(balance4===90,"4x4 binary signed margins");
// Genuine small Slopes relation: all actual 4-slot successes. Rows indexed r=0...5,
// slopes 1,2,3,4,6,8. Here Q=3, deliberately just a small finite grid check.
const n=6,q=3,sl=[1,2,3,4,6,8];let records=[];
for(let r=0;r<n;r++)for(let t=0;t<q;t++){let x=10*r+t,y=100*r+sl[r]*t;records.push([r,t,x,y])}
let F=[];
for(let a of records)for(let b of records)for(let c of records)for(let d of records)
if(a[2]+b[2]===c[2]+d[2]&&a[3]+b[3]===c[3]+d[3]&&sl[a[0]]*sl[b[0]]===sl[c[0]]*sl[d[0]])F.push([a,b,c,d]);
const masks=Array.from({length:81},(_,i)=>{let o=[];for(let h=0;h<4;h++){o.push(i%3);i=Math.floor(i/3)}return o});
function desc(w,m){return key(w.map((x,i)=>m[i]===0?"-":m[i]===1?"r"+x[0]:"a"+x[0]+"/"+x[1]))}
function powers(m){let A=m.filter(x=>x>=1).length,B=m.filter(x=>x===2).length;return [A,B]}
let testedCells=0,partial=0,F0=F.slice();
while(F.length&&testedCells<16){let best=-1,mask0,tag0,ct0=0;
 for(let m of masks){let ct=new Map;for(let w of F){let t=desc(w,m);ct.set(t,(ct.get(t)||0)+1)}
 let [A,B]=powers(m);for(let [s,c] of ct){let score=c*3**A*2**B;
 if(score>best){best=score;ct0=c;mask0=m;tag0=s}}}
 // F conditional on a pin with sr=1/3,sp=1/2. Every further compatible
 // cylinder has prob <= (1/3)^extraRows*(1/2)^extraPoints, checked exactly.
 let C=F.filter(w=>desc(w,mask0)===tag0);assert(C.length===ct0,"pin mass");
 let [a0,b0]=powers(mask0);
 assert(ct0*n**a0*q**b0>=F.length*2**a0*(q/2)**b0,"density gain");
 for(let m of masks)if(m.every((v,i)=>v>=mask0[i])){let ct=new Map;
 for(let w of C){let t=desc(w,m);ct.set(t,(ct.get(t)||0)+1)}
 let [A,B]=powers(m);for(let c of ct.values())assert(c*3**(A-a0)*2**(B-b0)<=ct0,"spread")}
 if(a0<4||b0<4)partial++;F=F.filter(w=>desc(w,mask0)!==tag0);testedCells++}
console.log("PASS: true 2x2 solutions="+balance2+", signed 4x4 binary="+balance4+
", physical word successes="+F0.length+", greedy cells="+testedCells+", not fully pinned="+partial);
// Exact two-level disjoint-palette mean and variance with actual affine records.
// N=6, full Q=36 rows; one fixed physical target pair (1,60). Two alternative
// row pairs (2,30),(3,20) share product 60 and additive total (100,1000).
{
 const sl=[1n,60n,2n,30n,3n,20n],X=[5n,95n,9n,91n,13n,87n],Y=[11n,989n,22n,978n,33n,967n];
 let xx=new Set,yy=new Set;
 for(let h=0;h<6;h++)for(let u=0n;u<36n;u++){let k=10n**BigInt(5*(h+1)),x=X[h]+k*u,y=Y[h]+sl[h]*k*u;
 assert(!xx.has(x.toString())&&!yy.has(y.toString()),"unique physical row filler");xx.add(x.toString());yy.add(y.toString())}
 for(let [a,b] of [[0,1],[2,3],[4,5]])assert(X[a]+X[b]===100n&&Y[a]+Y[b]===1000n&&sl[a]*sl[b]===60n,"genuine target equality");
 let samples=0,sum=0,sq=0;
 for(let a=0;a<4;a++)for(let b=a+1;b<4;b++)for(let mask=0;mask<16;mask++){
 // The two source slots are complementary 2-subsets of the four candidate
 // rows. A uniform 18/36 point sample independently includes each row's
 // distinguished atom with probability 1/2, so the 16 masks are equiprobable.
 let inside=i=>i===a||i===b;let y=0;
 for(let [i,j] of [[0,1],[2,3]])if(inside(i)!==inside(j)&&(mask>>i&1)&&(mask>>j&1))y++;
 samples++;sum+=y;sq+=y*y}
 assert(samples===96&&3*sum===samples&&12*sq===5*samples,"two-level thinning moments");
 console.log("PASS: disjoint grids: 96 equiprobable states, E[Y]=1/3, E[Y²]=5/12.");
}
