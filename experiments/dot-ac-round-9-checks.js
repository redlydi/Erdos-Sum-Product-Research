// Run with Node. Exact finite smoke checks, not proofs of AC.
const assert=(x,m)=>{if(!x)throw new Error(m);};
const gcd=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a;};
const frac=(a,b=1n)=>{if(b<0n){a=-a;b=-b;}const g=gcd(a,b);return[a/g,b/g];};
const f0=frac(0n),f1=frac(1n),key=a=>a.join("/");
const add=([a,b],[c,d])=>frac(a*d+b*c,b*d),neg=([a,b])=>[-a,b],mul=([a,b],[c,d])=>frac(a*c,b*d);
const sub=(x,y)=>add(x,neg(y)),div=([a,b],[c,d])=>frac(a*d,b*c),sq=x=>mul(x,x);
const eq=(x,y)=>key(x)===key(y);
const prime=x=>{for(let p=2;p*p<=x;p++)if(x%p===0)return false;return x>1;};
const mod=(a,b)=>(a%b+b)%b;
const k=32;let M=1n,T=0n,seed=65;
const blocks=[];
for(let i=1;i<=k;i++){const block=[];for(let j=0;j<2;j++){while(!prime(seed))seed++;const p=BigInt(seed++);
 let t=0n;while(mod(T+M*t+BigInt(i),p)!==0n)t++;
 T+=M*t; M*=p; block.push(p);
 }blocks.push(block);}
T+=M*(BigInt(10*k**4)+1n);
const A=[];for(let i=1;i<=k;i++)for(let d=1;d<=k;d++){const x=BigInt(d)*(T+BigInt(i));assert(blocks[i-1].every(p=>x%p===0n),"CRT block");A.push(x);}
assert(new Set(A).size===k*k,"CRT distinct");
const S=new Set(),P=new Set(),PTiny=new Set();
for(let i=0;i<A.length;i++)for(let j=i;j<A.length;j++){S.add(A[i]+A[j]);P.add(A[i]*A[j]);}
for(let i=1;i<=k;i++)for(let j=i;j<=k;j++)PTiny.add(i*j);
assert(S.size<=4*k**3&&P.size===k*(k+1)/2*PTiny.size,"CRT cardinalities");
let t=frac(1n),r=frac(3n),s=frac(5n);const d2=[];
for(let i=0;i<6;i++){
 const r2=add(sq(t),frac(8n)),s2=add(sq(t),frac(24n));
 assert(eq(r2,sq(r))&&eq(s2,sq(s)),"elliptic recursion");
 let q=t[1],v=0;while(q%2n===0n){v++;q/=2n;}d2.push(v);
 if(i===5)break;
 const z=sq(t),z2=sq(z),h=mul(frac(2n),mul(t,mul(r,s))),tn=sub(z2,frac(192n));
 t=div(tn[0]<0n?neg(tn):tn,h);
 r=div(add(add(z2,mul(frac(16n),z)),frac(192n)),h);
 s=div(add(add(z2,mul(frac(48n),z)),frac(192n)),h);
}
assert(d2.join(",")==="0,1,2,3,4,5","elliptic denominator depth");
const unit=[];
for(const nodes of [[1,2,4,8],[1,2,4,8,16],[1,2,5,11,23,47]]){
 const z=nodes.map(BigInt), weights=z.map((a,i)=>frac(1n,z.reduce((v,b,j)=>i===j?v:v*(a-b),1n)));
 let count=0;const words=new Set();
 function visit(left,point){
  if(left){for(let u=100n;u<=104n;u++)visit(left-1,point.map((x,j)=>mul(x,frac(z[j]+u,z[0]+u))));return;}
  count++; words.add(point.map(key).join(" "));
  const terms=point.map((v,j)=>mul(v,weights[j]));
  assert(eq(terms.reduce(add,f0),f0),"unit equation");
  for(let mask=1;mask<(1<<z.length)-1;mask++)assert(!eq(terms.filter((_,i)=>mask>>i&1).reduce(add,f0),f0),"proper subsum");
 }
 visit(z.length-2,z.map(()=>f1));unit.push([count,words.size]);
}
assert(JSON.stringify(unit)==="[[25,15],[125,35],[625,70]]","unit counts");
console.log({crtSize:A.length,crtSums:S.size,crtProducts:P.size,ellipticDenominatorDepth:d2,unitTuplesAndDistinct:unit});
