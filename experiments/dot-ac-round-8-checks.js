// Run with node; finite exact smoke checks, not proofs of AC.
const assert=(c,msg)=>{if(!c)throw new Error(msg);};
const gcd=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a;};
const frac=(a,b=1n)=>{if(b<0n){a=-a;b=-b;}const g=gcd(a,b);return [a/g,b/g];};
const fkey=a=>a.join("/");
const mul=([a,b],[c,d])=>frac(a*c,b*d), add=([a,b],[c,d])=>frac(a*d+b*c,b*d);
const pow2=e=>e>=0?frac(2n**BigInt(e)):frac(1n,2n**BigInt(-e));
const div=([a,b],[c,d])=>frac(a*d,b*c), neg=([a,b])=>[-a,b];
const min=(a,b)=>a<b?a:b,max=(a,b)=>a>b?a:b;
// Primitive triple adelic determinant.
const tri=[]; for(let c=2n;c<=55n;c++)for(let a=1n;a<c;a++)if(gcd(a,c)===1n)tri.push([a,c-a,c]);
let pairCount=0; for(let i=0;i<tri.length;i++)for(let j=0;j<i;j++){
 const [a,b,c]=tri[i], [u,v,w]=tri[j], H=gcd(a,u)*gcd(b,v)*gcd(c,w);
 assert((a*v-b*u)%H===0n && H*c*w<=max(a*w,u*c)*max(b*w,v*c),"adelic inequality");
 pairCount++;
}
// Superpolynomial-budget construction at toy size, only disjointness & support.
const A=[3,5,7,11,13], B=[17,19,23,29,31], Ds=A.flatMap(p=>B.map(q=>p*q)), K=1612,H=649637, M=211537397683n;
const edges=[];for(const d of Ds)for(let i=2;i+d<=K;i+=2)edges.push([H+i,H+i+d,d]);
assert(edges.length===17817,"edge count");
const endpoints=new Set();for(let j=1n;j<=2n;j++)for(const [x,y,d] of edges.slice(0,12896))for(const z of [x,y]){
 const k=fkey(frac((M+j)*BigInt(z),BigInt(d)));assert(!endpoints.has(k),"endpoint repeat");endpoints.add(k);
}
let products=new Set([1n]);const counts=[];for(let m=1;m<=4;m++){const nx=new Set();for(const d of Ds)for(const p of products)nx.add(BigInt(d)*p);products=nx;counts.push(nx.size);}
assert(counts.join(",")==="25,225,1225,4900","product support");
// Multi-slot secants (m=4, side L=2) with exact subset-product checks.
const cs=[frac(1009n),frac(1013n),frac(1019n)],ds=[frac(1n,101n),frac(1n,103n),frac(1n,107n)], one=frac(1n);
const prod=a=>a.reduce(mul,one);
cs.push(div(one,prod(cs)));ds.push(div(one,prod(ds)));
const lookup=new Map(), E=new Set(), raw=new Set();
function edge(i,a,b){
 const pos=[i,a,b].join();if(lookup.has(pos))return lookup.get(pos);
 const r=mul(cs[i],pow2(a)),s=mul(ds[i],pow2(b)),x=div(add(one,neg(s)),add(mul(r,s),neg(one))),y=mul(r,x);
 for(const z of [x,y]){assert(z[0]>0n,"negative raw"); const zj=fkey(z);assert(!raw.has(fkey(div(one,z))),"reciprocal inputs");raw.add(zj);
 for(const zz of [z,add(z,one)]){const k=fkey(zz);assert(!E.has(k),"secant endpoint repeat");E.add(k);}}
 lookup.set(pos,[x,y]);return [x,y];
}
function subsets(a){return new Set(Array.from({length:16},(_,i)=>fkey(prod(a.filter((_,j)=>i>>j&1)))));}
let secants=0;
for(let mask=0;mask<64;mask++){
 const a=[0,1,2].map(i=>1+(mask>>(2*i)&1)),b=[0,1,2].map(i=>1+(mask>>(2*i+1)&1));
 a.push(-a.reduce((x,y)=>x+y)); b.push(-b.reduce((x,y)=>x+y));
 const e=a.map((z,i)=>edge(i,z,b[i])), x=e.map(z=>z[0]),y=e.map(z=>z[1]);
 assert(fkey(prod(x))===fkey(prod(y)) && fkey(prod(x.map(z=>add(z,one))))===fkey(prod(y.map(z=>add(z,one)))),"missing collision");
 const Y=subsets(y), shared=[...subsets(x)].filter(z=>Y.has(z));assert(shared.length===2,"nonprimitive");secants++;
}
assert(E.size===112 && secants===64,"secant totals");
console.log({primitiveTriples:tri.length,adelicPairs:pairCount,centerCandidates:edges.length,distinctCenterEndpoints:endpoints.size,productSupport:counts,secantEndpoints:E.size,primitiveCollisions:secants});
