// Exact synthetic test of the XXIV Slopes signed-repair construction.
// BigInt true prime products and integer plane coordinates. No dependencies.
// This checks finite identities and self-coverage at a concrete scale,
// not the full-uniform-law estimate for unrestricted configurations.
'use strict';
const check=(x,s)=>{if(!x)throw Error(s)};
const D=3,M=41,T=30,K=2,B=BigInt(M-1),N=M**D;
const primes=[];for(let p=2;primes.length<D*M;p++){
  let ok=true;for(let q=2;q*q<=p;q++)if(p%q===0){ok=false;break}
  if(ok)primes.push(BigInt(p));
}
const name=i=>i[0]*10000+i[1]*100+i[2];
const slope=i=>i.reduce((r,x,j)=>r*primes[j*M+x-1],1n);
const xs=new Set(),ys=new Set(), pts=new Map();
let nextTag=0,fixNo=0;
function insert(ix,rawx,rawy){
  function gettag(raw,used,seed){
    let t=BigInt(seed);
    while(raw.some(z=>used.has(z+t)))++t;
    for(const z of raw)used.add(z+t);
    return t;
  }
  const tag=++nextTag*99991;
  const a=gettag(rawx,xs,tag),b=gettag(rawy,ys,tag+153);
  return ix.map((i,k)=>{
    const key=name(i);check(!pts.has(key),'carrier row reused');
    const p={i,key,r:slope(i),x:a+rawx[k],y:b+rawy[k]};
    pts.set(key,p);return p;
  });
}
function line(j,fix,xf,yf){
  const ix=Array.from({length:M},(_,k)=>{let i=fix.slice();i[j]=k+1;return i});
  return insert(ix,ix.map((_,k)=>xf(k+1)),ix.map((_,k)=>yf(k+1)));
}
function f0(){let k=fixNo++;return [0,1+Math.floor(k/24),1+k%24]}
const digit=d=>BigInt(d), eq=d=>d===M?0n:BigInt(d);
const rounds=[];
for(let k=0;k<K;k++){
 const stars=[];
 for(let u=0;u<=D;u++){
   const t=[1+u+4*k,33+u,33+u];
   const center=insert([t],[0n],[0n])[0];
   const axes=[line(0,f0(),digit,digit),
     line(1,[25+4*k+u,0,31],digit,digit),
     line(2,[33+4*k+u,32,0],digit,digit)];
   stars.push({t,center,axes});
 }
 const rects=[];
 for(let coord=0;coord<2;coord++)for(let sg of [1,-1])for(let t=0;t<T;t++){
   const w=B**BigInt(t);
   const payload=d=>d===M?0n:BigInt(d)+BigInt(d-1)*w;
   const a=line(0,f0(),coord===0?payload:eq,coord===1?payload:eq);
   const b=line(0,f0(),eq,eq);
   rects.push({coord,sg,t,a,b});
 }
 rounds.push({stars,rects});
}
const H=B**BigInt(T)-1n;
function recover(p,g){
 const z=g.stars.find(z=>p.i.every((a,j)=>a!==z.t[j]));
 check(z,'no usable center');
 const word=[[1,z.center]];
 for(let j=0;j<D;j++)word.push([1,z.axes[j][p.i[j]-1]],[-1,z.axes[j][z.t[j]-1]]);
 const rem=[p.x-word.reduce((v,[s,z])=>v+BigInt(s)*z.x,0n),
            p.y-word.reduce((v,[s,z])=>v+BigInt(s)*z.y,0n)];
 check(rem.every(x=>x>=-H&&x<=H),'target displacement outside digit range');
 for(const {coord,sg,t,a,b} of g.rects){
   const u=rem[coord]*BigInt(sg);
   const index=Number((u>0n?u:0n)/(B**BigInt(t))%B);
   word.push([sg,a[index]],[sg,b[M-1]],[-sg,b[index]],[-sg,a[M-1]]);
 }
 check(word.length===2*D+1+16*T,'slot length');
 check(word.reduce((a,[s])=>a+s,0)===1,'sign count');
 check(new Set(word.map(([s,z])=>z.key)).size===word.length,'source reuse');
 let x=0n,y=0n,rp=1n,rm=1n;
 for(const [s,z] of word){x+=BigInt(s)*z.x;y+=BigInt(s)*z.y;
   if(s>0)rp*=z.r;else rm*=z.r;}
 check(x===p.x&&y===p.y&&rp===p.r*rm,'wrong mixed readout');
}
const marked=[...pts.values()];
check(xs.size===marked.length&&ys.size===marked.length,'coordinate clash');
let checked=0;
for(let n=0;n<310;n++){
 let p=marked[(n*7919+59)%marked.length];
 // Same true row: test marked points and distant admissible padding locations.
 const u=n%2?BigInt(3*N**3-n*97):0n;
 p={...p,x:p.x+u,y:p.y+p.r*u};
 for(const g of rounds){recover(p,g);checked++;}
}
for(let n=0;n<50;n++){
 const i=[n%M+1,(n*17)%M+1,(n*23)%M+1], r=slope(i), u=187n*BigInt(n);
 const p={i,r,x:123n+u,y:345n+r*u};
 for(const g of rounds){recover(p,g);checked++;}
}
console.log('XXIV signed repair: '+marked.length+' disjoint true carrier rows; '+checked+
 ' exact recoveries in '+K+' disjoint rounds; '+(2*D+1+16*T)+' signed slots.');