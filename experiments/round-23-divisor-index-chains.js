"use strict";
// node experiments/round-23-divisor-index-chains.js ; exact local tests only.
const ok=(x,m)=>{if(!x)throw Error(m)};
const gcd=(x,y)=>{x=Math.abs(x);y=Math.abs(y);while(y){let t=x%y;x=y;y=t}return x};
function comb(a,k){if(!k)return [[]];return a.flatMap((x,i)=>comb(a.slice(i+1),k-1).map(z=>[x,...z]))}
function det(m){if(!m.length)return 1;if(m.length===1)return m[0][0];return m[0].reduce((s,x,i)=>s+(i%2?-1:1)*x*det(m.slice(1).map(a=>a.filter((_,k)=>k!==i))),0)}
const B=[[1,0,0],[2,0,0],[6,0,0],[0,2,0],[0,6,0],[3,3,0],[0,0,5],[2,2,15]];
const all=B.map((_,i)=>i),axes=[0,1,2],states=[];
for(let mask=0;mask<256;mask++){
 let ss=all.filter(i=>mask>>i&1),r=0,content=1;
 for(let k=1;k<=3;k++){let g=0;for(let I of comb(ss,k))for(let J of comb(axes,k))g=gcd(g,det(I.map(i=>J.map(j=>B[i][j]))));
  if(!g)break;r=k;content=g}
 states.push({r,content});
}
const dind=comb(all,3).map(I=>Math.abs(det(I.map(i=>B[i])))/states[255].content).filter(Boolean);
let chains=0,multi=0,maxProduct=0,pairs=0;
function rec(mask,prod,nonunits){
 if(!mask){chains++;multi+=Number(nonunits>=2);maxProduct=Math.max(prod,maxProduct);
  ok(dind.some(D=>D%prod===0),"single basis divisibility");return}
 for(let i of all)if(mask>>i&1){let v=mask^(1<<i),step=states[v].r===states[mask].r?states[v].content/states[mask].content:1;
 ok(Number.isInteger(step)&&step>=1,"index integrality");pairs++;rec(v,prod*step,nonunits+Number(step>1))}
}
rec(255,1,0);
const pseq=[2,3,5,7],AL=[1,2,3,4,5,6,8,9,10,12,15,16,18,24,30,36,45,48,60,72,81,120];
const val=(x,p)=>{let a=0;while(x%p===0){x/=p;a++}return a};
let paths=0,distinctCost=0;
for(let x of AL){let K=[...AL],cost=1,bits=0;
 for(let p of pseq){let levels=[...new Set(K.map(z=>val(z,p)))].sort((a,b)=>a-b);
  let sel=val(x,p),j=levels.indexOf(sel);cost*=p**j;bits+=Math.log2(1+j);K=K.filter(y=>val(y,p)===sel)}
 ok(AL.some(y=>y%cost===0),"adaptive skipped-prime divisibility");paths++;distinctCost+=Number(cost>1);
}
console.log(JSON.stringify({exhaustiveNestedChains:chains,stepTests:pairs,multipleNonunitTransitions:multi,largestIndexProduct:maxProduct,actualFullBasisIndices:[...new Set(dind)].sort((a,b)=>a-b),valuationPaths:paths,nontrivialPaths:distinctCost}));