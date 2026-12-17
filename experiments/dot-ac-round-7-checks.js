// Exact checks accompanying the Round VII synchronized-path notes.
const assert = (ok, label) => { if (!ok) throw new Error(label); };
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;};
const key=(a,b)=>{const g=gcd(a,b);return (a/g)+"/"+(b/g);};
const cs=[1n,2n,4n], edges=Array.from({length:18},(_,i)=>({a:Math.floor(i/6),b:Math.floor(i/2)%3,x:BigInt(2*i+2),y:BigInt(2*i+3)}));
const P=[]; for(const e of edges) if(e.a===0) for(const f of edges) if(f.b===e.b) for(const g of edges) if(g.a===f.a&&g.b===0) P.push([e,f,g]);
let unequal=0; const prod=new Map(), quo=new Set();
for(const p of P)for(const r of P){
 const keys=[], ratios=[];
 for(let j=0;j<3;j++){
  const e=p[j], f=r[j], rev=j===1;
  const [x,y,a,b]=rev?[e.y,e.x,e.b,e.a]:[e.x,e.y,e.a,e.b];
  const [u,w,c,d]=rev?[f.y,f.x,f.b,f.a]:[f.x,f.y,f.a,f.b];
  keys.push(key(x*u,cs[a]*cs[c]),key(y*w,cs[b]*cs[d]));
  ratios.push(key(u*cs[a],x*cs[c]),key(w*cs[b],y*cs[d]));
  if(j<2){keys.push(String(cs[b]*cs[d]));ratios.push(key(cs[d],cs[b]));}
 }
 const k=keys.join(";");prod.set(k,1+(prod.get(k)||0));
 if(p.every((e,j)=>e!==r[j])){unequal++;quo.add(ratios.join(";"));}
}
assert(P.length===72&&prod.size===2259&&Math.max(...prod.values())===8&&unequal===3528&&quo.size===unequal,"decoder");
function mod(a,p){return ((a%p)+p)%p;}
function F(x,y,z){return (x+z)*(y+x)*(y+30*z)-72*x*y*z;}
const curves=[];
for(const [p,wanted] of [[7,12],[13,15]]){
 const pts=[];for(let x=0;x<p;x++)for(let y=0;y<p;y++)pts.push([x,y,1]);
 for(let x=0;x<p;x++)pts.push([x,1,0]);pts.push([1,0,0]);
 const count=pts.filter(t=>mod(F(...t),p)===0).length;
 assert(count===wanted,"reduction point count");
 curves.push([p,count]);
}
const W=(n,d=1n)=>{if(d<0n){n=-n;d=-d;}const g=gcd(n,d);return[n/g,d/g];};
const add=([a,b],[c,d])=>W(a*d+b*c,b*d), mul=([a,b],[c,d])=>W(a*c,b*d), neg=([a,b])=>[-a,b], sub=(a,b)=>add(a,neg(b)), div=(a,[b,c])=>mul(a,W(c,b));
const sum=(...a)=>a.reduce(add,W(0n));
const A=W(184n), B=W(10560n), C=W(193600n);
function ec([x,y],[u,v]){const k=(x[0]===u[0]&&x[1]===u[1])?div(sum(mul(W(3n),mul(x,x)),mul(W(2n),mul(A,x)),B),mul(W(2n),y)):div(sub(v,y),sub(u,x)); const t=sub(sub(sub(mul(k,k),A),x),u);return[t,sub(mul(k,sub(x,t)),y)];}
const p=[W(-440n,9n),W(440n,27n)], p2=ec(p,p), p3=ec(p,p2), us=add(mul(W(9n),p3[0]),W(552n));
assert(key(...p2[0])==="-200/9"&&key(...p2[1])==="5320/27"&&key(...p3[0])==="-5423/81"&&key(...p3[1])==="77363/729"&&key(...us)==="-455/9","elliptic multiples");
console.log({paths:P.length,orderedPairs:P.length**2,productKeys:prod.size,maxFiber:Math.max(...prod.values()),quotientKeys:quo.size,curves,u3:key(...us)});
