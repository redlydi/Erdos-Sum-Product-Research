// Node 18+; no dependencies. Two opposite small-support fixtures.
// Product fixture is enumerated by unique-factorization words (not floating point).
'use strict';
const assert=require('node:assert/strict');
let pairs=0,prods=0;
for(let m=1;m<=3;++m){
 const h=2**m,b=2**(2*m),n=h*b,byZ=new Map(),cost=new Map();
 for(let i=0;i<h;i++)for(let u=0;u<b;u++)for(let j=0;j<h;j++)for(let v=0;v<b;v++){
   let payload=0,p=1;for(let t=0;t<2*m;t++){payload+=p*(((u>>t)&1)+((v>>t)&1));p*=3;}
   let key=Math.min(i,j)+','+Math.max(i,j)+','+payload;
   if(!byZ.has(key))byZ.set(key,new Set());byZ.get(key).add(i);
   const disagreements=i^j;cost.set(disagreements,(cost.get(disagreements)||0)+1);
   ++pairs;
 }
 assert.equal(byZ.size,h*(h+1)/2*3**(2*m));
 for(let S of byZ.values())assert.ok(S.size<=2);
 for(let a=0;a<h;a++)assert.equal(cost.get(a),n*n/h);
 prods+=byZ.size;
}
function mod(a,n){return (a%n+n)%n;}
function inv(a,n){let r=a,t=n,x=1n,y=0n;while(t){let q=r/t;[r,t]=[t,r-q*t];[x,y]=[y,x-q*y];}assert.equal(r,1n);return mod(x,n);}
const CRT=(res,mods)=>{let x=0n,M=1n;for(let i=0;i<mods.length;i++){const m=mods[i];x+=M*mod((res[i]-x)*inv(mod(M,m),m),m);M*=m;}return x;};
let totals=0,rows=[];
for(let m=1;m<=3;m++){
 let h=2**m,b=2**(2*m),qs=[3,5,7,11,13,17,19,23,29,31,37,41,43,47].map(BigInt).slice(0,h+2*m),mods=qs.map(q=>q*q),Q=mods.reduce((a,b)=>a*b);
 let D=Array.from({length:2*m},(_,t)=>CRT(qs.map((q,j)=>j===h+t?q-1n:0n),mods));
 // superincrease payload offsets and separate label rows; CRT prescriptions unchanged.
 let span=0n;for(let t=0;t<D.length;t++){D[t]+=(1n+2n*span/Q)*Q;span+=D[t];}
 let A=[];for(let i=0;i<h;i++){const c=CRT(qs.map((q,j)=>j===i?q:1n),mods)+BigInt(i+1)*(2n+span/Q)*Q;
  for(let u=0;u<b;u++){let x=c;for(let t=0;t<D.length;t++)if((u>>t)&1)x+=D[t];A.push([x,i]);}}
 assert.equal(new Set(A.map(e=>e[0])).size,A.length);
 let S=new Set();for(let [x,i] of A)for(let [y,j] of A){
   for(let r=0;r<h;r++){let p=qs[r],z=x*y,e=0;while(z%p===0n){z/=p;e++;}assert.equal(e,Number(r===i)+Number(r===j));}
   S.add(x+y);totals++;
 }
 assert.ok(S.size<=h*(h+1)/2*3**(2*m));rows.push(S.size);
}
console.log(JSON.stringify({product_pairs:pairs,product_bins:prods,crt_pairs:totals,crt_sumset_sizes:rows}));