// Finite algebraic checks, not a physical closed-core construction or AC proof.
// Mixed diagonal rank increase; actual p-adic secant cuts; good-prime threshold closure.
function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a}
function rank(A){if(!A.length)return 0;A=A.map(r=>r.map(BigInt));let i=0;for(let j=0;j<A[0].length&&i<A.length;j++){let p=A.findIndex((r,k)=>k>=i&&r[j]!==0n);if(p<0)continue;[A[i],A[p]]=[A[p],A[i]];for(let k=i+1;k<A.length;k++)if(A[k][j]!==0n){const a=A[i][j],b=A[k][j];let r=A[k].map((x,l)=>a*x-b*A[i][l]);const g=r.reduce(gcd,0n);if(g)r=r.map(x=>x/g);A[k]=r;}i++;}return i;}
function val(a,p){if(a===0n)return Infinity;let t=0;while(a%p===0n){a/=p;t++;}return t;}
function dot(a,b){return a.reduce((s,x,i)=>s+BigInt(x)*BigInt(b[i]),0n)}
let seed=246813579;function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
let rankChecks=0,cutChecks=0,thresholdChecks=0;
for(let q=2;q<=12;q++)for(let trial=0;trial<400;trial++){
 const d=1+rng(q-1),C=Array.from({length:d},()=>Array.from({length:q},()=>rng(7)-3));
 if(C[0].some((_,j)=>C.every(r=>r[j]===0)))continue;
 const rr=rank(C);if(rr===0||rr===q)continue;
 const slopes=Array.from({length:q},(_,i)=>BigInt(1+i)*BigInt(1+i)+(i===0?0n:1n));
 const D=C.map(r=>r.map((v,i)=>BigInt(v)*slopes[i]));
 if(rank(C.concat(D))<rr+1)throw Error('mixed rank increase'); rankChecks++;
}
for(const p of [2n,3n,5n,101n])for(let t=0;t<500;t++){
 const X=Array.from({length:3},()=>BigInt(1+rng(20))*p**BigInt(rng(4)));
 const Y=Array.from({length:3},()=>BigInt(1+rng(20))*p**BigInt(rng(4)));
 const a=Math.min(...X.map(x=>val(x,p))),b=Math.min(...Y.map(y=>val(y,p)));
 for(let h=0;h<10;h++){
  const w=Array.from({length:3},()=>1+rng(5)),x=dot(X,w),y=dot(Y,w),v=val(y,p)-val(x,p);
  if(v>b-a && y%(p**BigInt(b+1))!==0n)throw Error('upper cut');
  if(v<b-a && x%(p**BigInt(a+1))!==0n)throw Error('lower cut');
  cutChecks++;
 }
}
for(let t=0;t<1000;t++){
 const W=Array.from({length:10},()=>Array.from({length:3},()=>1+rng(4)));
 const p=1009n,X=Array.from({length:3},()=>BigInt(1+rng(4))*p**BigInt(rng(4)));
 const v=W.map(w=>val(dot(X,w),p));
 // Every nonzero minor of these 3-coordinate words has absolute value <1009.
 for(const h of new Set(v)){
  const A=W.filter((_,i)=>v[i]>=h),d=rank(A);
  for(let i=0;i<W.length;i++) if(rank(A.concat([W[i]]))===d && v[i]<h)throw Error('good-prime threshold closure');
  thresholdChecks++;
 }
}
console.log({rankChecks,cutChecks,thresholdChecks});