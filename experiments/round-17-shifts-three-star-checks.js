// Exact arithmetic sanity checks; run with Node. No external dependencies.
"use strict";
function gcd(a,b){while(b!==0n)[a,b]=[b,a%b];return a}
function value(a,b){const g=gcd(a,b);return (a/g).toString()+"/"+(b/g).toString()}
function assert(p,s){if(!p)throw Error(s)}
const types={nondegenerate:0,only_AD:0,only_C:0,both:0};
for(let h=1;h<=15;h++)for(let a=1;a<=20;a++)for(let b=a+1;b<=40;b++)for(let c=b+1;c<=65;c++){
  // AD,C,B | CB,A,D after multiplication by a(a+h)
  const t=[b*(c+h),c*(a+h),a*(b+h),c*(b+h),b*(a+h),a*(c+h)];
  assert(t[0]+t[1]+t[2]===t[3]+t[4]+t[5],"identity");
  assert(t[2]<Math.min(t[4],t[5])&&Math.max(t[4],t[5])<Math.min(t[0],t[1])&&Math.max(t[0],t[1])<t[3],"strict separation");
  const ad=t[0]===t[4]+t[5], cc=t[1]===t[4]+t[5];
  types[ad?(cc?"both":"only_AD"):(cc?"only_C":"nondegenerate")]++;
}
console.log("ordered triple tests",types);
function flat(input){
 const N=BigInt(input),K=3n*N*N,U=N*K,W=K*U,U0=W+1n;
 const V0=20n*(K*(U0+U)+W)**2n,J=20n*N*(V0+W+1n)**2n;
 const b=2n*K*U*U+N*K*K*U;
 const seen=new Set(),counts=[];
 for(let j=1n;j<=N;j++){
  const h=J+j;let count=0n;
  for(let k=1n;k<=K;k++)for(let d=1n;d<=W;d++)for(let u=1n;u<=U;u++){
   const v=k*u+d, den=d+V0-k*U0;
   // Point weights shared by all rows; line weights are shift-specific.
   const x=(u+U0)*(h*k),y=(v+V0)*h;
   assert(v>=1n&&v<=2n*W&&den>0n&&y-x===den*h,"flat edge/shift");
   for(const z of [x,y]){const raw=value(z,den);assert(!seen.has(raw),"repeated actual endpoint");seen.add(raw)}
   count++;
  }
  assert(count===b*N*N,"row size");counts.push(Number(count));
 }
 assert(b===81n*N**8n,"center budget");
 console.log("globally flat N="+N,{centers:Number(b),rows:counts,distinctEndpoints:seen.size});
}
flat(1);flat(2);
