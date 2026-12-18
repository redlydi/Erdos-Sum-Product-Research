'use strict';
// node experiments/round-20-shifts-proper-swap-circuits.js ; no packages.
function ok(x,msg){if(!x)throw Error(msg)}
const count={models:0, admissible:0, positiveMinima:0, localMinima:0, exterior:0, swaps:0, degreeTests:0, subdivisions:0, edges:0, minors:0, pullbackRanks:0};
const ids=(x,n)=>Array.from({length:n},(_,i)=>i).filter(i=>(x>>i)&1);
function swaps(n,m,s,tags,vals){
  const max=1<<n, wt=Array(max), F=Array(max).fill(0);
  const fac=[1,1,2,6]; wt[0]=0;
  for(let X=1;X<max;X++){wt[X]=1+wt[X&(X-1)]; if(wt[X]!==2*m)continue;
    for(let Y=X;Y;Y=(Y-1)&X){if(wt[Y]!==m)continue;
      let a=ids(Y,n).reduce((a,i)=>a+vals[i],0),b=ids(X^Y,n).reduce((a,i)=>a+vals[i],0);
      if(a===b)F[X]+=fac[m]**2;
    }
  }
  for(let i=0;i<n;i++)for(let X=0;X<max;X++)if(X>>i&1)F[X]+=F[X^(1<<i)];
  function R(X,x){return (F[X|(1<<x)]-F[X])/(2*m)}
  for(let D=0;D<max;D++){if(wt[D]!==s)continue;let B=ids(D,n);
    if(new Set(B.map(i=>tags[i])).size<s)continue;
    let ext=ids(max-1-D,n),leg=(a,x)=>B.every(b=>b===a||tags[b]!==tags[x]);
    let loc=true;
    for(let x of ext)for(let a of B)if(leg(a,x)){
      let Da=D^(1<<a),Dax=Da|(1<<x);
      ok(F[Dax]-F[D]===2*m*(R(Da,x)-R(Da,a)),'delta');
      count.swaps++;if(F[Dax]<F[D])loc=false;
    }
    count.admissible++;if(!loc)continue;count.localMinima++;
    if(F[D]>0)count.positiveMinima++;
    const Ebits=j=>{let q=new Map([[0,1]]);for(let t=0;t<j;t++){let p=new Map;for(let [z,v]of q)for(let i of B)p.set(z+vals[i],(p.get(z+vals[i])||0)+v);q=p}return [...q.values()].reduce((a,b)=>a+b*b,0)};
    const em=Ebits(m), prev=Ebits(m-1);
    ok(F[D]>=em-(m*(2*m-1))*s*prev,'collision loss');
    for(let x of ext){if(!B.every(a=>leg(a,x)))continue;let sum=B.reduce((v,a)=>v+R(D^(1<<a),x),0);
      ok(sum===(s-2*m+1)*R(D,x)&&sum>=F[D],'swap root');
      for(let a of B){ok(R(D,x)-R(D^(1<<a),x)<=(2*m-1)*prev,'deletion');count.degreeTests++}
      count.exterior++;
    }
  }count.models++;
}
for(let n of [10,11,12])for(let s of [6,7,8])for(let mode=0;mode<3;mode++){
 let vals=Array.from({length:n},(_,i)=>mode===0?i:mode===1?i%4:(i*i+17*i)%11);
 let tags=vals.map((_,i)=>mode===2&&(i===1||i===3)?i-1:i);
 swaps(n,2,s,tags,vals);if(s>=7)swaps(n,3,s,tags,vals);
}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a<0n?-a:a}
function rat(n,d=1n){n=BigInt(n);d=BigInt(d);ok(d!==0n,'denom');if(d<0n){n=-n;d=-d}let g=gcd(n,d);return [n/g,d/g]}
const mul=(a,b)=>rat(a[0]*b[0],a[1]*b[1]),div=(a,b)=>rat(a[0]*b[1],a[1]*b[0]),add=(a,b)=>rat(a[0]*b[1]+a[1]*b[0],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),eq=(a,b)=>String(a)===String(b);
const dot=(a,b)=>a.reduce((z,x,i)=>add(z,mul(x,b[i])),rat(0));
function rank(rr){let a=rr.map(row=>row.slice()),n=a.length,d=a[0].length,i=0;
 for(let j=0;j<d&&i<n;j++){let k=i;while(k<n&&a[k][j][0]===0n)k++;if(k===n)continue;
 [a[k],a[i]]=[a[i],a[k]];let p=a[i][j];a[i]=a[i].map(x=>div(x,p));
 for(k=i+1;k<n;k++){let q=a[k][j];if(q[0]!==0n)a[k]=a[k].map((x,z)=>sub(x,mul(q,a[i][z])))}i++;
 }return i}
for(let t=3;t<=8;t++){
 // u_i points, center ij uses B and (q1,q2) satisfying
 // q1*u_i + q2*u_i^2 = B-u_i, and likewise at j.
 let E=[],path=new Map,raw=new Set,rs=[];
 for(let i=0;i<t;i++)for(let j=i+1;j<t;j++){
  const L=BigInt(i+2),J=BigInt(j+2),B=100n**BigInt(3+path.size),
        q1=sub(mul(rat(B),add(rat(1,L),rat(1,J))),rat(1)),q2=rat(B,L*J);
  let loc=[];
  for(let a of [i,j]){
   let u=BigInt(a+2),cL=rat(19+a),cR=rat(101+path.size);
   let x=mul(q2,rat(u*u)),y=mul(q1,rat(u)),h=rat(B-u),U=div(x,cL),V=div(y,cR);
   let tl=div(rat(u),cL), tr=div(q1,mul(q2,cR)),k=div(tl,U);
   ok(eq(sub(y,x),h)&&eq(div(tr,tl),div(V,U))&&eq(mul(k,h),sub(mul(tr,cR),mul(tl,cL))),'arithmetic');
   for(let z of [x,y]){ok(!raw.has(String(z)),'raw endpoint');raw.add(String(z))}
   loc.push(E.length);E.push({h,k,U,V});
  }path.set(i+','+j,loc);
 }
 for(let i=1;i<t;i++)for(let j=i+1;j<t;j++){
  let C=Array.from(E,()=>rat(0));function go(a,b){let loc=path.get(Math.min(a,b)+','+Math.max(a,b)),sign=a<b?1:-1;C[loc[0]]=rat(sign);C[loc[1]]=rat(-sign)}
  go(0,i);go(i,j);go(j,0);let W=C.map((c,z)=>mul(c,E[z].k)),H=E.map(z=>z.h);
  ok(!dot(C,H)[0]&&!dot(W,H)[0],'two cycle equations');
  let [e,f]=path.get(i+','+j);ok(sub(mul(C[e],W[f]),mul(C[f],W[e]))[0]!==0n,'private minor');
  rs.push(C,W);count.minors++;
 }
 ok(rank(rs)===rs.length,'combined cycle rank');
 // Signed disjoint blocks of 3; verify pulled-back matrix rank after
 // selecting just one seed per designated chord edge (vary its sign).
 let col=[];for(let i=1;i<t;i++)for(let j=i+1;j<t;j++)col.push(...path.get(i+','+j));
 let pr=rs.map(r=>col.map((z,k)=>k%3===2?neg(r[z]):r[z]));ok(rank(pr)===rs.length,'seed rank');
 count.pullbackRanks++;count.subdivisions++;count.edges+=E.length;
}
console.log(JSON.stringify(count));