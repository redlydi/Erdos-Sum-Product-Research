// Exact Q_p squareclasses: all tested local x yield a Q_p point iff the
// three classes add to zero. The predicted images are compared as entire sets.
'use strict';
function pow(a,n,p){let r=1n;for(a=(a%p+p)%p;n;n>>=1n,a=a*a%p)if(n&1n)r=r*a%p;return r;}
function sc(a,p){if(!a)throw Error('zero');let k=0;while(a%p===0n){a/=p;k++;}return 2*(k%2)+ +(pow(a,(p-1n)/2n,p)!==1n);}
function ord(a,p){let k=0;while(a&&a%p===0n){a/=p;k++;}return k;}
const pair=(a,b)=>a+4*b;
function tors(e,i,p){let out=[],tot=0;for(let j=0;j<3;j++)if(i!==j){out[j]=sc(e[i]-e[j],p);tot^=out[j];}out[i]=tot;return pair(out[0],out[1]);}
let models=0,localProbes=0,localPoints=0,comparedEntries=0;
for(const p of [3n,5n,7n,11n,13n])for(let h=0;h<=3;h++)for(let n=0;n<=4;n++)for(let c=1n;c<p;c++){
 if(!n&&c===1n)continue;const H=p**BigInt(h),e=[0n,H*p**BigInt(n),H*c];models++;
 const tr1=tors(e,0,p),tr2=tors(e,1,p),pred=new Set();
 if(h%2){pred.add(0);pred.add(tr1);pred.add(tr2);pred.add(tr1^tr2);}
 else for(let a=0;a<4;a++)for(let b=0;b<4;b++){
  const d=a^b,t=a>>1,delta=d&1,gamma=sc(-c,p)&1;
  if(!n){if(a<2&&b<2)pred.add(pair(a,b));}
  else if(d<2&&(!gamma?!delta:(n%2?delta===t:!t)))pred.add(pair(a,b));
 }
 if(pred.size!==4)throw Error('wrong predicted size');
 const found=new Set([0,tr1,tr2,tr1^tr2]);
 for(const x0 of e)for(let k=0;k<=h+n+2;k++)for(let u=1n;u<p;u++){
  const x=x0+p**BigInt(k)*u; if(e.includes(x))continue;localProbes++;
  const [a,b,d]=e.map(z=>sc(x-z,p));if((a^b^d)!==0)continue;localPoints++;found.add(pair(a,b));
 }
 for(let key=0;key<16;key++){comparedEntries++;if(pred.has(key)!==found.has(key))throw Error('mismatch '+[p,h,n,c,key]);}
}
console.log({models,ordinaryLocalXProbes:localProbes,ordinaryLocalPointHits:localPoints,fullMembershipEntriesCompared:comparedEntries});
