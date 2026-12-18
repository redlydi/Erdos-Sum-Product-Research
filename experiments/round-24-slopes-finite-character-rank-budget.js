// Exact rank checks for finite-character block packing over G=(Z/2)^k.
// All arithmetic in rank() is integer; row gcd reduction does not change Q-rank.
function gcd(a,b){ a=a<0n?-a:a; b=b<0n?-b:b; while(b){[a,b]=[b,a%b]} return a; }
function rank(A){
 if(!A.length)return 0; A=A.map(r=>r.map(BigInt));
 let i=0; for(let j=0;j<A[0].length&&i<A.length;j++){
  const p=A.findIndex((r,k)=>k>=i&&r[j]!==0n);if(p<0)continue;
  [A[i],A[p]]=[A[p],A[i]];
  for(let k=i+1;k<A.length;k++)if(A[k][j]!==0n){
   const a=A[i][j],b=A[k][j]; let r=A[k].map((x,l)=>a*x-b*A[i][l]);
   let g=r.reduce(gcd,0n); if(g)r=r.map(x=>x/g); A[k]=r;
  } i++;
 }return i;
}
function parity(n){let s=0;while(n){s^=n&1;n>>=1}return s;}
function test(k,t,X,Y){
 const n=1<<k,d=rank(X),e=rank(Y),dx=X[0].length,dy=Y[0].length;
 let total=0,fractionNumerator=0;
 for(let g=0;g<n;g++){
  const M=X.map((r,j)=>r.concat(Y[j].map(v=>-v*(parity((j/t|0)&g)?-1:1))));
  const h=rank(M);let kg=1e9;
  for(let c=0;c<n;c++){
   const G=X.slice(c*t,(c+1)*t).map(r=>r.concat(Array(dy).fill(0)));
   const kappa=rank(M.concat(G))-h; kg=Math.min(kg,kappa); fractionNumerator+=kappa;
  }total+=kg;
 }
 if(fractionNumerator>n*d*e)throw new Error('fractional rank budget');
 if(total>d*e)throw new Error(JSON.stringify({k,t,d,e,total,X,Y}));
 return {d,e,total,fractionNumerator};
}
let seed=12345678;function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
let checked=0,nonzero=0,maxRatio=0;
for(let k=1;k<=3;k++)for(let t=1;t<=3;t++)for(let l=0;l<100;l++){
 const n=1<<k,dx=1+rng(Math.min(n*t,7)),dy=1+rng(Math.min(n*t,7));
 const X=Array.from({length:n*t},()=>Array.from({length:dx},()=>rng(5)<2?0:rng(5)<2?0:rng(5)-2));
 const Y=Array.from({length:n*t},()=>Array.from({length:dy},()=>rng(5)-2));
 const s=test(k,t,X,Y);checked++;if(s.total)nonzero++;if(s.d*s.e)maxRatio=Math.max(maxRatio,s.total/(s.d*s.e));
}
// Character monomial subspaces give equality for Sidon cross-differences.
for(let k=2;k<=4;k++){
 const n=1<<k,X=Array.from({length:n},(_,c)=>[0,1].map(g=>parity(c&g)?-1:1));
 const Y=Array.from({length:n},(_,c)=>[0,2].map(g=>parity(c&g)?-1:1));
 const s=test(k,1,X,Y);if(s.total!==4)throw Error('equality fixture');checked++;
}
console.log({checked,nonzero,maxRatio,equalityFixtures:3});