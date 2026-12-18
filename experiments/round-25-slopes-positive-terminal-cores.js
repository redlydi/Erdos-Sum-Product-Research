// Exact finite checks for the XXV two positive-terminal proofs. Node, no dependencies.
'use strict';
const ck=(b,s)=>{if(!b)throw Error(s)};
const freq=(m,k,n=1)=>m.set(k,(m.get(k)||0)+n);
const sumsq=m=>[...m.values()].reduce((s,c)=>s+BigInt(c)**2n,0n);
// Small full physical instance for both terminal identities, no sampling.
const sl=[1,2,3,6], z=[];
for(let i=0;i<4;i++)for(let q=0;q<16;q++)z.push([100*i+q,1000*i+sl[i]*q,sl[i]]);
const n=BigInt(z.length),p2=new Map(),p3=new Map(),d1=new Map(),d2=new Map();
for(let a=0;a<z.length;a++)for(let b=0;b<z.length;b++){
 const u=z[a],v=z[b];const x=u[0]+v[0],y=u[1]+v[1],r=u[2]*v[2];
 freq(p2,x+','+y+','+r);
 for(let c=0;c<z.length;c++){const w=z[c],t=(x+w[0])+','+(y+w[1])+','+(r*w[2]);
   freq(p3,t);freq(d1,t+'/'+a);freq(d2,t+'/'+a+'/'+b);}
}
const e2=sumsq(p2),e3=sumsq(p3);
ck(sumsq(d2)===n**3n,'pair square numerator');   // only one remaining record
ck(sumsq(d1)===n*e2,'one-slot square numerator');
ck(n*n*sumsq(d2)===n**5n,'pair terminal identity scaled by e3');
ck(n*sumsq(d1)===n*n*e2,'single terminal identity scaled by e3');
// A real full configuration at a chosen terminal. Marks (i+1,3(i+1)) with
// slope 2^(i+1) are exactly the only records that can occur at our terminal.
const N=48,Q=N*N,C=71,allX=new Set(),allY=new Set();
for(let i=0;i<N;i++){const m=BigInt(i+1),r=2n**m;
 for(let k=0;k<Q;k++){const x=k===0?m:BigInt(N**5+i*Q+k);
   const y=3n*m+r*(x-m);
   ck(!allX.has(x)&&!allY.has(y),'physical coordinate collision');
   if(k>0)ck(x>BigInt(C+3),'pad hit possible');
   allX.add(x);allY.add(y);}
}
let edges=[],all=0;
for(let a=0;a<N;a++)for(let b=0;b<N;b++){const c=C-a-b;if(c<0||c>=N)continue;
 all++;
 if(a===b||b===c||a===c||((a*b+b*c+a*c)%13===7))continue;
 edges.push([a,b,c]);}
const deg=new Array(N).fill(0), pair=Array.from({length:N},()=>new Array(N).fill(0));
for(const [a,b] of edges){deg[a]++;pair[a][b]++;}
ck(deg.every(a=>a>0),'lost test labels');
// Sibling eigenvalue -1/2 for the centered slope-exponent and abscissa.
const v=deg.map((_,i)=>3*i-C);
for(let a=0;a<N;a++)ck(2*pair[a].reduce((s,l,b)=>s+l*v[b],0)===-deg[a]*v[a],
  'wrong bottom eigenvalue');
let rng=91;function uni(){rng=(Math.imul(1664525,rng)+1013904223)>>>0;return rng/2**32;}
function repairs(B){const bb=new Set(B),out=new Array(N), anc=edges.find(e=>e.every(x=>bb.has(x)));
 if(!anc)return null;
 for(const [x,y,z] of edges)if(bb.has(y)&&bb.has(z))out[x]=[y,z];
 for(let i=0;i<N;i++)if(!out[i])return null;
 return {anc,out,B};}
let sets;
for(let k=0;k<20000&&!sets;k++){
 const a=[],b=[];for(let i=0;i<N;i++)(uni()<.5?a:b).push(i);
 let h=repairs(a),g=repairs(b);if(h&&g)sets=[h,g];
}
ck(sets,'no disjoint internal universal positive sets found');
function rank(mat,p){let A=mat.map(row=>row.map(v=>(v%p+p)%p)),s=0,n=A[0].length;
 for(let j=0;j<n&&s<A.length;j++){let i=s;while(i<A.length&&!A[i][j])i++;if(i===A.length)continue;
  [A[s],A[i]]=[A[i],A[s]];let u=1;while((u*A[s][j])%p!==1)u++;
  for(let k=j;k<n;k++)A[s][k]=(A[s][k]*u)%p;
  for(let i=s+1;i<A.length;i++){const f=A[i][j];if(f)for(let k=j;k<n;k++)
    A[i][k]=(A[i][k]-f*A[s][k]+p*p)%p;}s++;}
 return s;}
function relators(B,anc,out){const ix=new Map(B.map((z,i)=>[z,i]));
 const vec=z=>{let v=Array(B.length).fill(0);
  if(ix.has(z))v[ix.get(z)]++;else{
    for(const a of anc)v[ix.get(a)]++;for(const a of out[z])v[ix.get(a)]--;}
  return v;};
 return edges.map(w=>{const r=Array(B.length).fill(0);
  for(const z of w){const v=vec(z);for(let i=0;i<B.length;i++)r[i]+=v[i];}
  for(const a of anc)r[ix.get(a)]--;
  ck(r.reduce((s,x)=>s+Math.abs(x),0)<=18,'relator too long');return r;});}
const nn=Array.from({length:N},(_,i)=>i),full=relators(nn,edges[0],null);
const primes=[2,3,101],base=primes.map(p=>N-rank(full,p));
for(const {B,anc,out} of sets){
 for(let z=0;z<N;z++){
   const [q,v]=out[z];ck(z+q+v===C,'wrong repair sum');
   ck(2n**BigInt(z+1)*2n**BigInt(q+1)*2n**BigInt(v+1)===2n**BigInt(C+3),'wrong true repair product');}
 const rr=relators(B,anc,out);
 for(let i=0;i<primes.length;i++)ck(B.length-rank(rr,primes[i])===base[i],'presentation changed');
}
console.log('XXV: '+n+'-record global exact triples, '+p3.size+' terminals, collision count '+e3+
 '; '+allX.size+' physical records at closure fixture; '+edges.length+'/'+all+
 ' retained positive marked-word orderings, '+sets.map(h=>h.B.length).join('+')+
 ' disjoint universal palette sizes; quotient dimensions mod 2/3/101 '+base.join('/'));