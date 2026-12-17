// Round XIV: exact integer two-AP fixtures; no external dependencies.
// Checks the CRT, valuation bits, sum sizes, adaptive light masks and recovered marker law.
"use strict";
function must(x, msg) { if (!x) throw Error(msg); }
function mod(x,m){return (x%m+m)%m;}
function inv(x,m){let [a,b,u,v]=[m,mod(x,m),0n,1n];while(b){let q=a/b;[a,b,u,v]=[b,a%b,v,u-q*v];}must(a===1n,"noncoprime");return mod(u,m);}
function crt(moduli,targets){let x=0n,h=1n;for(let i=0;i<moduli.length;i++){let p=moduli[i];x+=h*mod((targets[i]-x)*inv(h,p),p);h*=p;}return x+h;}
function prime(n){for(let j=2;j*j<=n;j++)if(n%j===0)return false;return n>1;}
function valuation(x,p){let t=0;while(x%p===0n){t++;x/=p;}return t;}
let pairs=0, caps=0, nsets=0;
for(let m=2;m<=24;m++){
 let primes=[];for(let i=m+1;primes.length<2*m;i++)if(prime(i))primes.push(BigInt(i));
 let moduli=primes.map(p=>p*p), D=crt(moduli,primes.map((_,j)=>j<m?1n:0n));
 let B=[0,1].map(b=>crt(moduli,primes.map((p,j)=>j<m?p-BigInt(j+1):b?p:1n)));
 let v=[],A=[];for(let b=0;b<2;b++)for(let i=1;i<=m;i++){
   let x=B[b]+BigInt(i)*D;A.push(x);let word=primes.map(p=>valuation(x,p));
   for(let j=0;j<2*m;j++)must(word[j]===(j<m?Number(i===j+1):b),"valuation");
   v.push(word);
 }
 must(new Set(A).size===2*m,"duplicate");
 let sums=new Set();for(let x of A)for(let y of A)sums.add(x+y);
 must(sums.size<=3*(2*m-1),"sum bound");
 let f=Array(m).fill(0);
 for(let x=0;x<A.length;x++)for(let y=0;y<A.length;y++){
   let cx=A.map((_,i)=>i),cy=[...cx],W=[];
   function step(j){
     let hx=Number(cx.reduce((v0,k)=>v0+v[k][j],0)*2>cx.length);
     let hy=Number(cy.reduce((v0,k)=>v0+v[k][j],0)*2>cy.length);
     if(v[x][j]!==hx && v[y][j]!==hy) W.push(j);
     cx=cx.filter(k=>v[k][j]===v[x][j]);cy=cy.filter(k=>v[k][j]===v[y][j]);
   }
   for(let j=0;j<m;j++)step(j);
   let first=m+x%m;step(first);
   for(let j=m;j<2*m;j++)if(j!==first)step(j);
   must(cx.length===1 && cy.length===1,"incidental tests should be forced");
   must(W.length<=2,"mask");
   let marker=W.find(j=>j>=m);
   if(x>=m&&y>=m){must(marker===first,"marker");f[marker-m]++;caps++;}
   else must(marker===undefined,"unexpected marker");
   pairs++;
 }
 must(f.every(q=>q===m),"not uniform");
 nsets++;
}
console.log(JSON.stringify({nsets,pairs,marker_hits:caps,status:"passed"}));
