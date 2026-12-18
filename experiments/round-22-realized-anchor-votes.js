// node experiments/round-22-realized-anchor-votes.js
"use strict";
const assert=require("node:assert/strict"); const pop=x=>x.toString(2).replaceAll("0","").length;
function run(N,Q){const H=N*N,sg=[1,1,-1,-1],rows=Array.from({length:N},(_,r)=>Array.from({length:H},(_,j)=>20*r+j+100000*(100*r*r+(r+1)*j))),all=rows.flatMap((C,r)=>C.map(z=>({z,r})));
 const by=new Map;for(let a of all)for(let b of all){let k=[a.z+b.z,(a.r+1)*(b.r+1)].join(":");if(!by.has(k))by.set(k,[]);by.get(k).push([a,b]);}
 let cache=new Map;function dist(ns){let k=ns.slice().sort((x,y)=>x-y).join(",");if(cache.has(k))return cache.get(k);
 let h=new Map([[0,1]]);for(let n of ns){let g=new Map;for(let [z,v]of h)for(let w of rows[Math.abs(n)-1]){let t=z+Math.sign(n)*w;g.set(t,(g.get(t)||0)+v);}h=g;}cache.set(k,h);return h;}
 let words=0,votes=0,bases=0;for(let lists of by.values())for(let x of lists)for(let y of lists){let w=[...x,...y],m=[],z=[],ok=[];words++;
 for(let S=1;S<16;S++){let names=[],t=0;for(let i=0;i<4;i++)if(S>>i&1){t+=sg[i]*w[i].z;names.push(sg[i]*(w[i].r+1));}
 z[S]=t;m[S]=dist(names);ok[S]=m[S].get(t)<=Q**pop(S);}
 for(let S=1;S<16;S++)if(ok[S]&&!ok.some((v,T)=>v&&T!==S&&(S&T)===S)){bases++;
 for(let i=0;i<4;i++)if(!(S>>i&1)){let cnt=0;for(let a of rows[w[i].r])if(a!==w[i].z)cnt+=m[S].get(z[S]+sg[i]*(w[i].z-a))||0;assert(cnt>(Q-1)*Q**pop(S));votes++;}}
 }return {N,Q,collisionWords:words,maximalLightLists:bases,weightedHiddenVotes:votes};}
console.log(JSON.stringify([run(2,1),run(2,2),run(3,1),run(3,2),run(3,3)]));
