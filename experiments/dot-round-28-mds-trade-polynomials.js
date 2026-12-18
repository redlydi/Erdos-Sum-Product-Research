// Checks formal minimal-size trade vectors used in the high-filling MDS construction.
// Zero-sum tests are in the multivariate Laurent polynomial ring with exact integer coefficients.
"use strict";
function choose(A,k){if(k===0)return [[]];if(A.length<k)return [];return choose(A.slice(1),k-1).map(a=>[A[0],...a]).concat(choose(A.slice(1),k))}
function vand(a){let d=1n;for(let i=0;i<a.length;i++)for(let j=i+1;j<a.length;j++)d*=BigInt(a[j]-a[i]);return d}
function add(P,exp,v){let x=exp.join(",");let z=(P.get(x)||0n)+v;if(z)P.set(x,z);else P.delete(x)}
function minpoly(J,s,j){
 let P=new Map();
 for(const bot of choose(J,s)){
   const top=J.filter(i=>!bot.includes(i)),ord=top.concat(bot);
   let v=vand(top)*vand(bot);
   for(let a=0;a<ord.length;a++)for(let b=a+1;b<ord.length;b++)if(ord[a]>ord[b])v=-v;
   const ex=Array(j-1).fill(1); // multiply by product of independent representatives
   for(const i of bot) if(i===j){for(let h=0;h<j-1;h++)ex[h]--}else ex[i-1]++;
   if(ex.some(t=>t<0||t>2))throw Error("bad support");
   add(P,ex,v);
 }
 return P;
}
let tests=0,minors=0,zeros=0,terms=0;
for(let j=3;j<=9;j++)for(let s=1;2*s<j;s++){
 const idx=Array.from({length:j},(_,i)=>i+1),cache=new Map();
 for(const J of choose(idx,2*s)){const p=minpoly(J,s,j);if(p.size!==choose(J,s).length)throw Error("monomial collision");cache.set(J.join(","),p);minors++;terms+=p.size}
 for(const T of choose(idx,2*s+1)){
   let V=T.map((i,t)=>[i,t%2===0?1n:-1n,cache.get(T.filter(a=>a!==i).join(","))]);
   for(let b=0;b<s;b++){
     const x=new Map(),y=new Map();
     for(const [i,sign,p] of V)for(const[k,v]of p){
       let ex=k.split(",").map(Number),ey=ex.slice(),d=sign*BigInt(i)**BigInt(b)*v;
       if(i===j){ey=ey.map(a=>a-1)}else ey[i-1]++;
       add(x,ex,d);add(y,ey,d);
     }
     if(x.size||y.size)throw Error("circuit does not preserve sums"); zeros+=2;
   }
   tests++;
 }
}
console.log(JSON.stringify({maxJ:9,fullSparkMinors:minors,distinctMonomialTerms:terms,physicalMasks:tests,exactZeroPolynomialChecks:zeros}));
