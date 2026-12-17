"use strict";
// Node.js, no dependencies. Finite tests, not evidence that the hypotheses of
// the asymptotic ES implication are realized along a sequence.
const assert=require("node:assert/strict");
const family=[]; for(let mask=1;mask<32;mask++) family.push([1,2,3,4,5].filter((_,i)=>mask>>i&1));
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a), norm=(a,b,c)=>{const g=gcd(gcd(a,b),c);return [a/g,b/g,c/g]};
const key=(a,b)=>a+","+b, inc=(m,k,x=1)=>m.set(k,(m.get(k)||0)+x);
const stats={rectangles:0,graphs:0,edges:0,switchTriples:0,gridWitnesses:0,parallelPencils:0,finitePencilTests:0,comparisonNodes:0,comparisonPairs:0,leafPairs:0,leaves:0};
for (const U of family) {
 const L=new Map();
 for(const u of U)for(const i of U)for(const j of U){const a=norm(u,-u*(u-i),j); inc(L,a.join(","))}
 const lines=[...L].map(([key,w])=>[...key.split(",").map(Number),w]);
 const slopes=new Map();for(const [a,b,c,w] of lines)inc(slopes,(a/gcd(a,c))+"/"+(c/gcd(a,c)),w);
 for(const w of slopes.values()){assert(w<=U.length**2); stats.parallelPencils++}
 for(let i=0;i<lines.length;i++)for(let j=i+1;j<lines.length;j++){
    const [a,b,c]=lines[i], [d,e,f]=lines[j], h=a*f-d*c, k=e*c-b*f;
    if(!h)continue;let w=0;
    for(const [a2,b2,c2,t] of lines)if(c*(a2*k+b2*h)===c2*(a*k+b*h))w+=t;
    assert(w<=U.length**2);stats.finitePencilTests++;
 }
 for(const V of family){
  stats.rectangles++;
  for(let mode=0;mode<3;mode++){
   const G=new Set(),E=[],S=new Map(),P=new Map();
   for(const u of U)for(const v of V){
    if(mode===1&&(2*u+3*v)%4===1)continue;if(mode===2&&(u+v+u*v)%5>=3)continue;
    E.push([u,v]);G.add(key(u,v));inc(S,u+v);inc(P,u*v)
   }
   let rhs=0,lhs=E.reduce((z,[u,v])=>z+S.get(u+v)*P.get(u*v),0);
   for(const u of U)for(const i of U)for(const j of U){
    stats.switchTriples++; for(const v of V)if(G.has(key(u,v))&&G.has(key(i,v+u-i))&&G.has(key(j,u*v/j))){
     assert.equal(j*(u*v/j),u*((v+u-i)-(u-i)));rhs++
    }
   }
   assert.equal(lhs,rhs);stats.graphs++;stats.edges+=E.length;stats.gridWitnesses+=rhs;
  }
 }
}
const val=(x,p)=>{let k=0;while(x%p===0){k++;x/=p}return k};
const A=[1,2,3,4,5,6,8,9,10,12,15,16,18,24,27,30];
const cross=(U,V)=>U.flatMap(x=>V.map(y=>[x,y]));
function check(U,V,primes,h){
 if(!primes.length){stats.leaves++;stats.leafPairs+=U.length*V.length;return}
 const idx=(U.length+2*V.length+h)%primes.length,p=primes[idx];
 const rem=primes.filter(q=>q!==p), bins=new Map(),cx=new Map(),cy=new Map();
 U.forEach(x=>inc(cx,val(x,p)));V.forEach(y=>inc(cy,val(y,p)));
 for(const k of new Set([...cx.keys(),...cy.keys()])){
   const a=(cx.get(k)||0)*V.length,b=(cy.get(k)||0)*U.length;
   assert(4*a*b<=(a+b)**2); // 2*pi*sigma/(pi+sigma) <= (pi+sigma)/2
 }
 for(const [x,y] of cross(U,V)){
  const a=val(x,p),b=val(y,p),k=Math.min(a,b),side=a===b?2:a<b?0:1;
  if(side!==2)assert.equal(k,val(x+y,p)); const bb=val(x*y,p)-a;
  assert.equal(bb,b);const j=key(k,side);if(!bins.has(j))bins.set(j,[]);bins.get(j).push([x,y]);stats.comparisonPairs++;
 }
 stats.comparisonNodes++;for(const B of bins.values()){
   const U1=[...new Set(B.map(e=>e[0]))],V1=[...new Set(B.map(e=>e[1]))];assert.equal(B.length,U1.length*V1.length);check(U1,V1,rem,h+1)
 }
}
for(const U of family)for(const V of family)check(U,V,[2,3,5],0);
check(A,A,[2,3,5,7],0);
assert.equal(stats.leafPairs,family.reduce((s,a)=>s+a.length,0)**2+A.length**2);
console.log(JSON.stringify(stats));
