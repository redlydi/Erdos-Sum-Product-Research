// Exact finite checks of short-relation connectedness and the repaired numerical gap determinant.
"use strict";
let patterns=0, pairs=0, seed=103812;
function rand(q){seed=Number((BigInt(seed)*48271n)%2147483647n);return seed%q}
function partitions(t) {
 const z=t.map((v,i)=>[v,i]).filter(([v])=>v!==0);
 function rec(a){
 if(!a.length)return [[]];
 let ret=[];const mask=(1<<a.length)-1;
 for(let h=1;h<=mask;h+=2){
    let A=a.filter((_,i)=>h>>i&1),B=a.filter((_,i)=>!(h>>i&1));
    if(A.reduce((S,[v])=>S+v,0)!==0)continue;
    let min=true;
    for(let k=1;k+1<(1<<A.length);k++)if(A.reduce((S,[v],i)=>S+((k>>i&1)?v:0),0)===0){min=false;break}
    if(min)for(const p of rec(B))ret.push([A.map(x=>x[1]),...p]);
 }
 return ret;
 }
 return rec(z);
}
for(let n=2;n<=6;n++)for(let q=0;q<250;q++){
 const x=Array.from({length:n},()=>1+rand(8)),den=x.reduce((a,b)=>a+b),T=[den,...x];
 // b.v=0 exactly, using common denominator den.
 const u=Array.from({length:n},()=>rand(9)-4);
 const B=[-u.reduce((S,v,i)=>S+v*x[i],0),...u.map(v=>den*v)];
 const A=[-1,...Array(n).fill(1)];
 let i=0,j=A.findIndex((a,k)=>B[k]*A[i]!==B[i]*a);
 if(j<0)continue;
 const lists=[i,j].map(h=>partitions(A.map((ai,k)=>(A[h]*B[k]-B[h]*ai)*T[k])));
 if(!lists[0].length||!lists[1].length)throw "no valid partition";
 for(const l of lists[0])for(const r of lists[1]){
    let seen=new Set([0]);const E=l.concat(r);
    for(let it=0;it<=n;it++)for(const e of E)if(e.some(t=>seen.has(t)))e.forEach(t=>seen.add(t));
    if(seen.size!==n+1||E.some(e=>e.length>n))throw "invalid block graph";
    patterns++;
 }
 pairs++;
}
let candidates=0,numericTriple=0,unbounded=0;
for(let N=3;N<=10;N++){
 const T=BigInt(N*N);
 for(let u=1;u<N-1;u++)for(let v=1;u+v<N;v++){
    const U=BigInt(u),V=BigInt(v),TV=T**V,TUV=T**(U+V);
    if(V*T**V*TUV-(U+V)*TUV*TV+U*TUV*T**V!==0n)throw "counterfixture";
    unbounded++;
    for(let a=1n;a<T;a++)for(let b=1n-T;b<T;b++)if(b){
       const den=(U+V)*a*TV - V*b*TUV, num=U*a*b;
       if(den&&num%den===0n){const c=num/den;if(c&&c>-T&&c<T)numericTriple++}
       candidates++;
    }
 }
}
if(numericTriple!==0)throw "physical triple";
console.log(JSON.stringify({genuineIndependentRelationPairs:pairs,allAdmissibleBlockPatterns:patterns,physicalIntegerCases:candidates,physicalTriple:numericTriple,unboundedCounterfixtures:unbounded}));
