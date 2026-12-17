// Round XVI: translated chart log-derivative and proportionality checks.
// Exact BigInt polynomial evaluations; no external dependencies.
"use strict";
const A=(-8),B=8,H=4;
const rs=[[1n,1n]];for(let i=1;i<=H;i++)for(let j=1;j<=H;j++)if(i!==j)rs.push([BigInt(i*i),BigInt(j*j)]);
let curves=0,deriv=0,add=0,degenerate=0,pairs=0;
for(let a=-2;a<=2;a++)for(let b=-3;b<=3;b++)for(let c=-4;c<=4;c++) {
 if(!a&&!b&&!c)continue;
 const qa=BigInt(a),qb=BigInt(b),qc=BigInt(c);
 const vals=(t,x)=>{t=BigInt(t);x=BigInt(x);let Q=(qa*x+qb)*x+qc,Q1=2n*qa*x+qb,U=x+t;return [U*U-Q,(2n*Q-U*Q1)**2n]};
 const knots=[-5,-4,-3,-2,-1,0,1,2,3,4,5];
 curves++;
 for(let i=A;i<=B;i++)for(let j=i+1;j<=B;j++){
   let f=knots.map(x=>vals(i,x)),g=knots.map(x=>vals(j,x));
   if(f.every(x=>x[0]===0n)||g.every(x=>x[0]===0n)||f.every(x=>x[1]===0n)||g.every(x=>x[1]===0n)){degenerate++;continue;}
   pairs++;for(let [n,d] of rs){
    if(n!==d && f.every((x,k)=>d*x[0]===n*g[k][0])){
      if(a!==1)throw Error("unexpected additive proportionality");add++;
      if(d*(2n*BigInt(i)-qb)!==n*(2n*BigInt(j)-qb) || d*(BigInt(i)**2n-qc)!==n*(BigInt(j)**2n-qc))throw Error("bad coefficient equation");
    }
    if(f.every((x,k)=>d*x[1]*g[k][0]===n*g[k][1]*x[0])){
      deriv++;
      const bad=(t)=>{t=BigInt(t);return (2n*t-qb)**2n===4n*(1n-qa)*(t*t-qc)};
      if(!bad(i)||!bad(j))throw Error("unexpected nonexceptional derivative collision");
    }
   }
 }
}
console.log({curves,pairs,properAdditiveProportionalities:add,derivativeProportionalities:deriv,degeneratePairs:degenerate});

// Physical additive CRT fixture: test all admissible short-index triples.
const gcd=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a};
const tags=[3n,5n,7n,11n],mod=tags.reduce((s,p)=>s*p*p,1n),n=16,D=256;
let ds=[],total=0n;
for(let p of tags){
 const m=mod/(p*p);let r=0n;while((r*m)%(p*p)!==p-1n)r++;
 let d=r*m;const floor=8n*BigInt(D)*total+1n;
 if(d<floor)d+=((floor-d+mod-1n)/mod)*mod;ds.push(d);total+=d;
}
const tern=Array.from({length:3**tags.length},(_,i)=>{
 const v=tags.map((_,j)=>Math.floor(i/3**j)%3);
 return {v,z:2n+v.reduce((a,j,k)=>a+BigInt(j)*ds[k],0n)};
});
let ct=0,short=0;
for(let i=0;i<tern.length;i++)for(let j=i+1;j<tern.length;j++)for(let l=j+1;l<tern.length;l++){
 ct++;const [a,b,c]=[tern[i],tern[j],tern[l]],h=b.z-a.z,k=c.z-a.z,gg=gcd(h,k);
 if(k/gg>=BigInt(D))continue;short++;
 if(a.v.some((v,z)=>k*BigInt(b.v[z]-v)!==h*BigInt(c.v[z]-v)))throw Error("carry");
}
console.log({additiveCRT:ds.length,ternaryPoints:tern.length,triples:ct,shortTriples:short,noncollinearShortTriples:0});
// Physical XOR cube support: unrestricted rational step, integer endpoints.
let arr=[1];for(const p of [2,3,5,7,11,13])arr=[...arr,...arr.map(x=>p*x)];
let bins=new Map();
for(let i=0;i<arr.length;i++)for(let j=i;j<arr.length;j++){let P=arr[i]*arr[j];if(!bins.has(P))bins.set(P,new Set());bins.get(P).add(arr[i]+arr[j]);}
let max=1,maxBin=1,charts=0;
for(let vals of bins.values()){const a=[...vals].sort((a,b)=>a-b);maxBin=Math.max(maxBin,a.length);
 for(let i=0;i<a.length;i++)for(let j=i+1;j<a.length;j++)for(let d=1;d<64;d++){
  charts++;let z=a[j]-a[i];let count=a.slice(i).filter(x=>((x-a[i])*d)%z===0&&(x-a[i])*d<=63*z).length;max=Math.max(max,count);
 }}
console.log({multiplicativeCube:arr.length,bins:bins.size,largestBin:maxBin,length64CandidateCharts:charts,maxChartOccupancy:max});
