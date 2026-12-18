// Finite last step in dot-round-27-slopes-projective-rank-three.md.
// JS arrays of eight small integers; all products and sums are exact (<2^53).
"use strict";
const n=8, I=Array.from({length:n},(_,i)=>i), all=new Map();
const diff=(i,j)=>I.map(t=> +(t===i)- +(t===j));
const minus=(x,y)=>x.map((v,i)=>v-y[i]);
function mark(v){let x=v.find(y=>y!==0);if(x===undefined)return;let g=v.some(y=>Math.abs(y)===1)?1:2;v=v.map(y=>y*Math.sign(x)/g);all.set(v.join(','),v)}
for(let i of I)for(let j of I)for(let k of I)for(let l of I)mark(minus(diff(i,j),diff(k,l)));
if(all.size!==406)throw Error('short list');
const rep=[[1,-1,0,0,0,0,0,0],[2,-1,-1,0,0,0,0,0],[1,1,-1,-1,0,0,0,0]];
const stats={bases:0,singleton:0,sign:0,diagonal:0,exact:0,three:0,twoPairs:0};
for(let a of rep)for(let b of all.values()){
 let det=(i,j)=>a[i]*b[j]-b[i]*a[j], v=I.filter(i=>a[i]||b[i]), u=v.find(i=>a[i]!==0),z=v.find(j=>det(u,j)!==0);
 if(z===undefined)continue;stats.bases++;let D=det(u,z);
 let quotient=w=>w.map((x,k)=>D*x-det(k,z)*w[u]-det(u,k)*w[z]).join(',');
 let bins=new Map;for(let i of v)for(let j of v)if(det(i,j)){let t=quotient(diff(i,j));if(!bins.has(t))bins.set(t,[]);bins.get(t).push([i,j,det(i,j)]);}
 let classes=[...bins.values()];if(classes.some(C=>C.length===1)){stats.singleton++;continue}
 let exact=[],pos=false;for(let C of classes)if(C.length===2){let [[i,j,c],[k,l,d]]=C;if(c*d>0){pos=true;break}if(d===-c)exact.push(minus(diff(i,j),diff(k,l)))}
 if(pos){stats.sign++;continue}if(exact.some(w=>w.filter(x=>x!==0).length===2)){stats.diagonal++;continue}
 if(exact.length){let f=exact[0],k=f.findIndex(x=>x!==0);if(exact.some(w=>I.some(t=>w[t]*f[k]!==w[k]*f[t]))){stats.exact++;continue}}
 let zero=quotient(I.map(()=>0)),same=(i,j)=>quotient(diff(i,j))===zero;
 if(v.length===3&&v.every(i=>same(v[0],i))){stats.three++;continue}
 if(v.length===4&&v.every(i=>v.filter(j=>same(i,j)).length===2)){stats.twoPairs++;continue}
 throw Error('unclassified '+JSON.stringify([a,b]));
}
console.log(JSON.stringify(stats));