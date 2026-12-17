// Finite decoder replay and one-neighbor information checks, not an asymptotic proof.
function check() {
"use strict";
const A0=[1,2,3,4,5,6,8,9,10,12,15,16,18,20,24,25,27,30], ps=[2,3,5];
let pairs=0, auxHigh=0, marks=0, markedBitRevisits=0, events=0, infoCases=0;
const lg=Math.log2;
const val=(x,p)=>{let v=0;while(x%p===0){++v;x/=p;}return v;};
const bit=(x,p,j)=>(val(x,p)>>j)&1;
const diff=(a,b)=>a.length===b.length&&a.every((x,j)=>x===b[j]);
const assert=x=>{if(!x)throw new Error("assertion failed");};
for(let seed=1;seed<=24;++seed){
 const A=A0.filter((x,i)=>((i*31+seed*13+i*seed*7)%17)<10);
 if(A.length<3)continue;
 const m=A.length, N=lg(m), top=ps.map(p=>Math.max(1,Math.ceil(lg(1+Math.max(...A.map(x=>val(x,p)))))));
 for(const T of [0.7,1.1,1.7,2.1]) {
 const words=new Map();
 function walk(y,x,z,tape,decode){
  let ay=A.slice(), ax=A.slice(), ac=A.slice(), j=[0,0,0], h=seed%31, pos=0, li=0, hi=[], marked=new Set(), full=new Map(), paid=0, series=[], data=[];
  const put=(v)=>{if(!decode){tape.push(v);return v;}return tape[pos++];};
  while(j.some((b,i)=>b<top[i])){
   let i=h%3;while(j[i]>=top[i])i=(i+1)%3;const p=ps[i],b=j[i]++;
   const onesU=(C)=>C.reduce((s,u)=>s+bit(u,p,b),0);
   const hy=+(2*onesU(ay)>ay.length), hx=+(2*onesU(ax)>ax.length);
   const vy=decode?0:bit(y,p,b),vx=decode?0:bit(x,p,b);
   const zi=val(z,p), residueX=val(ax[0],p)%2**b,residueY=val(ay[0],p)%2**b;
   const par=((zi>>b) ^ ((residueX+residueY)>>b))&1;
   let by,bx;
   if(marked.has(p)){by=(full.get(p)>>b)&1;bx=par^by;if(!decode)markedBitRevisits++;}
   else if((hx^hy)===par){const both=put(+(vx!==hx&&vy!==hy));by=hy^both;bx=hx^both;}
   else {by=put(vy);bx=par^by;}
   if(!decode)assert(by===vy&&bx===vx);
   ay=ay.filter(v=>bit(v,p,b)===by);ax=ax.filter(v=>bit(v,p,b)===bx);
   ac=ac.filter(v=>bit(v,p,b)===by);
   const newMark=bx!==hx&&by!==hy&&!marked.has(p);
   if(newMark){marked.add(p);if(!decode)marks++;}
   series.push("b"+p+":"+b+":"+by);
   if(by!==hy){
     li++; const counts=new Map();for(const e of ac){const v=val(e,p);counts.set(v,(counts.get(v)||0)+1);}
     const small=v=> -lg(counts.get(v)/ac.length)>T+1e-12;
     const high=decode?tape.high.includes(li):small(val(y,p));series.push("h"+(+high));
     if(high){hi.push(li);const xp=put(decode?0:val(x,p));const yp=zi-xp;data.push([p,xp]);series.push("x"+p+":"+xp,"y"+p+":"+yp);if(!decode)auxHigh++;
       ac=ac.filter(e=>val(e,p)===yp);full.set(p,yp);
     }else{
       ac=ac.filter(e=>!small(val(e,p)));
       if(newMark){const yp=put(decode?0:val(y,p));full.set(p,yp);paid++;}
     }
   }
   h=(h*13 + 7*by+3*p+b+1)%997;
  }
  assert(ay.length===1&&ax.length===1&&ay[0]*ax[0]===z);
  assert(hi.length*T<=N+1e-9&&li<=N+1e-9&&paid<=marked.size);
  if(decode){assert(pos===tape.length&&diff(hi,tape.high));}else tape.high=hi;
  return {x:ax[0],y:ay[0],w:marked.size,obs:JSON.stringify([ay[0],data]),series};
 }
 const G=[];
 for(const x of A){const E=[];
  for(const y of A){const t=[];const a=walk(y,x,x*y,t,false),b=walk(null,null,x*y,t,true);assert(a.x===b.x&&a.y===b.y&&a.obs===b.obs);pairs++;
    if(a.w<=1)E.push(a);
  }G.push(E);}
 const total=G.reduce((s,e)=>s+e.length,0);
 if(!total)continue;
 const tab=new Map(), mass=(t,k,w)=>t.set(k,(t.get(k)||0)+w);
 function H(key){const t=new Map();for(const [X,o1,o2,w] of tab.values())mass(t,key(X,o1,o2),w);return [...t.values()].reduce((s,w)=>s-w*lg(w),0);}
 for(let i=0;i<m;i++)for(const a of G[i])for(const b of G[i]){
   const w=1/(total*G[i].length),k=JSON.stringify([i,a.obs,b.obs]);
   tab.set(k,[i,a.obs,b.obs,w]);events++;
 }
 const Hx=H((x)=>x), H1=H((x,a)=>a), H12=H((x,a,b)=>JSON.stringify([a,b])), Hx1=H((x,a)=>JSON.stringify([x,a])), Hx12=H((x,a,b)=>JSON.stringify([x,a,b]));
 const I1=Hx+H1-Hx1,I2=Hx1+H12-H1-Hx12;
 assert(I2>=-1e-8&&I2<=I1+1e-8&&I1+I2<=Hx+1e-8&&I2<=N/2+1e-8);infoCases++;
 }
}
return {pairs,auxHigh,marks,markedBitRevisits,events,infoCases};
}
console.log(check());
