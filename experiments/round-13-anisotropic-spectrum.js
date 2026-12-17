// Exact finite checks of anisotropic joint-lattice valuation signature bounds.
// node experiments/round-13-anisotropic-spectrum.js
let seed=132913;
function rnd(m){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%m;}
function words(H,i=0,pre=[],out=[]){if(i===H.length){out.push(pre);return out;}
 for(let j=-H[i];j<=H[i];j++)words(H,i+1,[...pre,BigInt(j)],out);return out;}
function vp(x,p){x=x<0n?-x:x;let c=0;while(x%p===0n){x/=p;c++;}return c;}
function binom(n,k){let r=1n;for(let i=1;i<=k;i++)r=r*BigInt(n-k+i)/BigInt(i);return r;}
function budgetCount(P,b,i=0,prod=1n){if(i===P.length)return 1n;let c=0n;for(let v=prod;v<=b;v*=P[i]*P[i])c+=budgetCount(P,b,i+1,v);return c;}
let cases=0,wordScans=0,ratioCases=0;
for(let d=1;d<=4;d++)for(let trial=0;trial<80;trial++){
 let H=Array.from({length:d},()=>1+rnd(4));
 let P=[2n,3n,5n,7n,11n].slice(0,1+rnd(5));
 let X=words(H),a=H.map(()=>BigInt(rnd(4001)-2000)),b=H.map(()=>BigInt(rnd(4001)-2000));
 let Q=H.reduce((v,h)=>v*BigInt(h),1n), cap=Q*Q*BigInt(d)**BigInt(d);
 let bound=binom(d+P.length,P.length)*budgetCount(P,cap);
 let sa=new Set,sb=new Set,sq=new Set;
 for(let u of X){let av=u.reduce((v,x,i)=>v+x*a[i],0n),bv=u.reduce((v,x,i)=>v+x*b[i],0n);
  let aa=av===0n?null:P.map(p=>vp(av,p)),bb=bv===0n?null:P.map(p=>vp(bv,p));
  if(aa)sa.add(aa.join(','));if(bb)sb.add(bb.join(','));
  if(aa&&bb)sq.add(aa.map((v,i)=>v-bb[i]).join(','));
  wordScans++;
 }
 if(BigInt(sa.size)>bound||BigInt(sb.size)>bound||BigInt(sq.size)>bound*bound)throw Error('signature bound failed');
 cases+=2;ratioCases++;
}
console.log(JSON.stringify({formCases:cases,ratioCases,wordScans}));