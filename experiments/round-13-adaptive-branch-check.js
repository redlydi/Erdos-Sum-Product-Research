// Exact finite checks for two-sided-light ordered product-slice decoding.
// Run: node experiments/round-13-adaptive-branch-check.js
"use strict";
const assert=(ok,msg)=>{if(!ok)throw Error(msg)};
const universe=[1,2,3,4,5,6,8,10,12,15], primes=[2,3,5];
const orders=[[2,3,5],[2,5,3],[3,2,5],[3,5,2],[5,2,3],[5,3,2]];
let slices=0, paths=0, anchors=0, orientation=0, bothLight=0, twoPositions=0;
const val=(x,p)=>{let e=0;while(x%p===0){x/=p;e++}return e};
const maskSet=(A,s)=>A.filter((_,i)=>s>>i&1);
for(let mm=1;mm<2**universe.length;mm++){
 const A=maskSet(universe,mm), fibers=new Map();
 for(const x of A)for(const y of A){const z=x*y;if(!fibers.has(z))fibers.set(z,[]);fibers.get(z).push(y)}
 for(const ord of orders){
  const words=new Map(A.map(a=>[a,ord.map(p=>val(a,p))]));
  const pref=(a,d)=>words.get(a).slice(0,d).join(",");
  const tr=new Map();for(const a of A)for(let d=0;d<ord.length;d++){
   const k=d+":"+pref(a,d);if(!tr.has(k))tr.set(k,new Map());
   const m=tr.get(k),v=words.get(a)[d];m.set(v,1+(m.get(v)||0))}
  const heavy=new Map([...tr].map(([k,m])=>[k,[...m].sort((a,b)=>b[1]-a[1]||a[0]-b[0])[0][0]]));
  for(const [z,F] of fibers)for(let ss=1;ss<2**F.length;ss++){
   slices++;const C=maskSet(F,ss), zv=ord.map(p=>val(z,p));
   function walk(y,rec){
    let U=C.slice(),yp=[],xp=[],iW=0,iO=0,W=[],digits=[],flags=[];
    for(let d=0;d<ord.length;d++){
     const S=[...new Set(U.map(b=>words.get(b)[d]))].sort((a,b)=>a-b);
     const ty=heavy.get(d+":"+yp.join(",")),tx=heavy.get(d+":"+xp.join(","));
     const T=S.filter(k=>k===ty||k===zv[d]-tx);
     let v;
     if(!rec){
      v=words.get(y)[d];
      if(S.length>1&&!T.includes(v)){W.push(d);digits.push(v);bothLight++;assert(v!==ty&&zv[d]-v!==tx,"not both light")}
      else if(S.length>1&&T.length===2){flags.push(T.indexOf(v));orientation++}
     }else if(S.length===1)v=S[0];
     else if(rec.W[iW]===d){v=rec.digits[iW++];assert(!T.includes(v),"wrong exceptional digit")}
     else if(T.length===1)v=T[0];
     else {assert(T.length===2,"missing digit");v=T[rec.flags[iO++]]}
     yp.push(v);xp.push(zv[d]-v);U=U.filter(b=>words.get(b)[d]===v);
    }
    if(rec){assert(iW===rec.W.length&&iO===rec.flags.length&&U.length===1&&U[0]===y,"decode");return}
    if(W.length&&flags.length)twoPositions++;return {W,digits,flags}
   }
   // Optimal deterministic multiary predictor via Horton-Strahler recursion.
   const tree=(U,d)=>{if(d===ord.length)return {rank:0};
    const by=new Map();for(const a of U){let k=words.get(a)[d];if(!by.has(k))by.set(k,[]);by.get(k).push(a)}
    const ch=new Map([...by].map(([k,V])=>[k,tree(V,d+1)])), order=[...ch].sort((a,b)=>b[1].rank-a[1].rank||a[0]-b[0]);
    return {ch,pred:order[0][0],rank:Math.max(order[0][1].rank,order.length>1?order[1][1].rank+1:0)}
   }, root=tree(C,0);
   for(const y of C){
    let u=root,yp=[],xp=[],data=new Map(),mist=0;
    for(let d=0;d<ord.length;d++){
     let v=words.get(y)[d], hy=heavy.get(d+":"+yp.join(",")), hx=heavy.get(d+":"+xp.join(","));
     if(u.pred!==v){mist++;if(v!==hy&&zv[d]-v!==hx)data.set(d,v)}
     yp.push(v);xp.push(zv[d]-v);u=u.ch.get(v)
    }
    assert(mist<=root.rank,"rank mistake budget");let mask=[],orient=[],ordCount=0;u=root;yp=[];xp=[];
    for(let d=0;d<ord.length;d++){
     const v=words.get(y)[d],hy=heavy.get(d+":"+yp.join(",")),hx=heavy.get(d+":"+xp.join(",")), pv=u.pred;
     if(!data.has(d)&&(pv!==hy||zv[d]-pv!==hx)){
      ordCount++;if(pv!==v){mask.push(ordCount);orient.push(v===hy?0:1)}
     }
     yp.push(v);xp.push(zv[d]-v);u=u.ch.get(v)
    }
    let i=0,o=0;u=root;yp=[];xp=[];
    for(let d=0;d<ord.length;d++){
     const hy=heavy.get(d+":"+yp.join(",")),hx=heavy.get(d+":"+xp.join(",")),pv=u.pred;let v=pv;
     if(data.has(d))v=data.get(d);
     else if(pv!==hy||zv[d]-pv!==hx){o++;if(mask[i]===o){v=orient[i++]===0?hy:zv[d]-hx}}
     yp.push(v);xp.push(zv[d]-v);u=u.ch.get(v);assert(u!==undefined,"mistake prediction inconsistent")
    }
    assert(i===mask.length&&yp.join(",")===words.get(y).join(","),"mistake decode");
   }
   for(const y of C){paths++;const rec=walk(y,null);walk(y,rec);if(!rec.W.length&&!rec.flags.length)anchors++}
  }
 }
}
// A CRT additive cube: choose actual BigInt affine coefficients one prime-square at a time.
// Here R=4; root-to-leaf subtree count is recovered from valuations of products.
const R=4,ps=[5n,7n,11n,13n,17n,19n,23n,29n,31n,37n,41n,43n,47n,53n,59n];
const mod=(a,m)=>(a%m+m)%m;
const eg=(a,b)=>b===0n?[1n,0n]:((v)=>[v[1],v[0]-a/b*v[1]])(eg(b,a%b));
let co=Array(R+1).fill(0n), modulus=1n,nodes=[];
for(let j=1;j<=R;j++)for(let u=0;u<2**(j-1);u++){
 const t=(u*2+1).toString(2).padStart(j,"0"),p=ps[nodes.length],q=p*p;
 const target=[p+BigInt([...t].filter(v=>v==="1").length),...Array.from({length:R},(_,i)=>i>=j?0n:t[i]==="1"?-1n:1n)];
 const inv=mod(eg(modulus%q,q)[0],q); co=co.map((v,i)=>v+mod((target[i]-v)*inv,q)*modulus);
 modulus*=q;nodes.push({t,p,j});
}
const a=Array.from({length:2**R},(_,j)=>{const w=j.toString(2).padStart(R,"0");return co[0]+[...w].reduce((s,c,i)=>s+BigInt(c)*co[i+1],0n)});
for(let j=0;j<a.length;j++)for(const {t,p} of nodes){let v=a[j],e=0;while(v%p===0n){e++;v/=p}assert(e===Number(j.toString(2).padStart(R,"0").startsWith(t)),"CRT tag")}
const sums=new Set(),prods=new Set(),triples=new Set();
for(let i=0;i<a.length;i++)for(let j=0;j<=i;j++){sums.add(a[i]+a[j]);prods.add(a[i]*a[j]);for(let k=0;k<=j;k++)triples.add(a[i]*a[j]*a[k])}
const n=a.length;assert(sums.size<=3**R&&prods.size===n*(n+1)/2&&triples.size===n*(n+1)*(n+2)/6,"cube supports");
console.log(JSON.stringify({slices,paths,noBits:anchors,orientation,bothLight,twoPositions,cubeSize:n,sums:sums.size,products:prods.size,tripleProducts:triples.size}));