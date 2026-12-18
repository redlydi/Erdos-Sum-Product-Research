// node experiments/round-22-recursive-paid-packets.js
"use strict";
const assert=require("node:assert/strict");
const bit=(x,i)=>(x>>i)&1, pc=x=>{let s=0;while(x){s+=x&1;x>>=1;}return s;};
function permutations(x){return x.length?x.flatMap((v,i)=>permutations(x.filter((z,j)=>j!==i)).map(rest=>[v,...rest])):[[]];}
function online(N,Q){
 const H=N*N,rows=Array.from({length:N},(_,r)=>Array.from({length:H},(_,j)=>20*r+j+100000*(100*r*r+(r+1)*j))), cache=new Map,ac=new Map,rc=new Map;
 function hist(Z){const key=Z.slice().sort((a,b)=>a-b).join(",");if(cache.has(key))return cache.get(key);let h=new Map([[0,1]]);for(let z of Z){let g=new Map;for(let [x,c] of h)for(let y of rows[Math.abs(z)-1]){let k=x+Math.sign(z)*y;g.set(k,c+(g.get(k)||0));}h=g;}cache.set(key,h);return h;}
 function adm(W){const key=W.slice().sort().join(",");if(ac.has(key))return ac.get(key);
 for(let sub=1;sub<2**W.length;sub++){let ws=W.filter((x,i)=>bit(sub,i));for(let sig=0;sig<2**ws.length;sig++){let m=hist(ws.map((x,i)=>bit(sig,i)?x:-x));for(let c of m.values())if(c>Q**ws.length){ac.set(key,false);return false;}}}ac.set(key,true);return true;}
 function covered(G,r){let ky=G.slice().sort().join(",")+":"+r;if(rc.has(ky))return rc.get(ky);for(let sig=0;sig<2**G.length;sig++){let h=hist(G.map((x,i)=>bit(sig,i)?x:-x)),a=new Map;for(let y of rows[r-1])for(let x of h.keys()){let t=x-y,c=1+(a.get(t)||0);if(c>Q){rc.set(ky,true);return true;}a.set(t,c);}}rc.set(ky,false);return false;}
 let perm=permutations([0,1,2,3]),words=0,steps=0;for(let a=1;a<=N;a++)for(let b=1;b<=N;b++)for(let c=1;c<=N;c++)for(let d=1;d<=N;d++){
 let W=[a,b,c,d],q=0;for(let B=0;B<16;B++)if(adm(W.filter((_,i)=>bit(B,i))))q=Math.max(q,pc(B));
 let acc=[0,0,0,0],miss=[0,0,0,0];for(let P of perm){let g=[];for(let i=0;i<4;i++){let x=W[P[i]],newg=[...g,x];let notHit=!covered(g,x),done=adm(newg);
 assert(!notHit||done);miss[i]+=notHit;acc[i]+=done;if(done)g=newg;steps++;}}
 for(let i=0;i<4;i++){if(i)assert(acc[i]<=acc[i-1]);assert((i+1)*miss[i]<=q*perm.length);}words++;
 }return {N,Q,words,permutationSteps:steps};
}
function grid(N,L){const H=N*N,M=1000000007n,T=[];for(let j=1;j<=N/2;j++)T.push(j,-j);let P=1n,Q=1n,terms=[];
 for(let i=0;i<L;i++){let u=2*i+1;for(let [t,s] of [[u,1],[-u,1],[u+1,-1],[-u-1,-1]]){let x=M+BigInt(t),y=M-BigInt(t);
 P*=s>0?x:y; Q*=s>0?y:x;terms.push([s,t]);}}assert.equal(P,Q);
 let blocks=0,points=0,len=Math.floor(H/(5*N)),mid=Math.floor(H/2);for(let i=0;i<L;i++){let u=2*i+1;for(let t of T){for(let j=0;j<len;j++){
 let a=(u+1-t)*j,b=(t-u)*j;assert(mid+a>=1&&mid+a<=H&&mid+b>=1&&mid+b<=H);
 assert.equal(a+b,j);assert.equal(u*a+(u+1)*b,t*j);points++;}blocks++;}}
 return {N,H,L,blocks,verifiedPoints:points};
}
function atom(H){let dp=new Map([[0,1n]]),K=10000;for(let [s,t] of [[1,1],[1,-1],[-1,2],[-1,-2],[1,3],[1,-3],[-1,4],[-1,-4]]){
 let nd=new Map;for(let [z,v] of dp)for(let j=1;j<=H;j++){let k=z+s*j*(1+K*t);nd.set(k,(nd.get(k)||0n)+v);}dp=nd;}
 let total=0n,best=0n;for(let v of dp.values()){total+=v;if(v>best)best=v;}assert.equal(total,BigInt(H)**8n);assert(best*BigInt(dp.size)>=total);
 return {H,outputs:dp.size,maxMultiplicity:best.toString(),total:total.toString()};}
console.log(JSON.stringify({online:[online(2,1),online(2,2),online(3,1),online(3,2)],grid:[grid(16,2),grid(32,5)],atom:[atom(8),atom(16)]}));
