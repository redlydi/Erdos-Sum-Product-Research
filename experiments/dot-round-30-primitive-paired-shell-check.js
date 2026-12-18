// Node.js, no dependencies. Exact finite check of the deterministic paired-shell alternative.
// Compression only aggregates equal displacements on one physical row, retaining actual multiplicities.
const rows=[[2,1],[1,2],[2,3]],Q=9, K=[1,2,3], P=[2,3,5,7];
function gcd(a,b){return b?gcd(b,a%b):Math.abs(a)}
function vp(t,p){if(!t)return 100;let s=0;while(t%p===0){s++;t/=p}return s}
let outcomes=0,tests=0, mass=0n, singles=0;
const Z=rows.flatMap(([b,a],i)=>Array.from({length:2*Q-1},(_,u)=>{let t=u-Q+1;return {b,a,i,t,x:b*t,y:a*t,w:BigInt(Q-Math.abs(t))}}));
const GL=[ [1,0,0,1],[1,1,1,0],[2,1,0,3] ];
const F=Z.map(z=>GL.map(([f,g,h,j])=>{let b=f*z.b+g*z.a,a=h*z.b+j*z.a,c=gcd(b,a);return {a:a/c,b:b/c,t:z.t*c}}));
function test(ids,sgn){
outcomes++;mass+=ids.reduce((v,i)=>v*Z[i].w,1n);
for(let f=0;f<GL.length;f++){const rec=ids.map(i=>F[i][f]);for(let i=0;i<ids.length;i++){
if(!rec[i].t)continue;
for(const p of P)for(const k of K){tests++;let ell=vp(rec[i].t,p);let below=[];for(let j=0;j<rec.length;j++)if(j!==i&&vp(rec[j].t,p)<ell+k)below.push(j);
if(!below.length)throw Error('missing companion');
if(below.length===1){const w=rec[below[0]],v=rec[i];singles++;if(vp(w.t,p)!==ell||(w.a*v.b-w.b*v.a)%(p**k)!==0)throw Error('projective failure')}
}}
}}
const bins=new Map();for(let i=0;i<Z.length;i++)for(let j=0;j<Z.length;j++){let v=Z[i],w=Z[j],a=v.a*w.a,b=v.b*w.b,d=gcd(a,b);let k=[v.x+w.x,v.y+w.y,a/d,b/d].join(':');if(!bins.has(k))bins.set(k,[]);bins.get(k).push([i,j]);}
for(const sets of bins.values())for(const [i,j] of sets)for(const [k,l] of sets)test([i,j,k,l],[1,1,-1,-1]);
for(let i=0;i<Z.length;i++)for(let j=0;j<Z.length;j++)for(let k=0;k<Z.length;k++)if(Z[i].x+Z[j].x+Z[k].x===0&&Z[i].y+Z[j].y+Z[k].y===0)test([i,j,k],[1,1,1]);
if(outcomes!==14298||tests!==1881792||singles!==230304||mass!==9972234n)throw Error('regression');
console.log({outcomes,tests,singles,combinedPhysicalCount:String(mass)});