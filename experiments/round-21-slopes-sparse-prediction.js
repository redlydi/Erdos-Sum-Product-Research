// An exact m=2 finite check for the true-law secant inequality and terminal carriers.
// Node.js, no dependencies. Numerators are integer weights; no Fourier sampling.
"use strict";
const A=(x,y,r,w)=>({x,y,r,w:BigInt(w)});
function group(list){let M=new Map;for(const z of list){let k=[z.x,z.y,z.r].join(",");
 if(M.has(k))M.get(k).w+=z.w;else M.set(k,{...z})}return [...M.values()]}
function energy(S){let v=new Map;for(let a of S)for(let b of S){let k=[a.x+b.x,a.y+b.y,a.r*b.r].join(",");v.set(k,(v.get(k)||0n)+a.w*b.w)}
 let e=0n;for(let x of v.values())e+=x*x;return e}
function root(a){if(a<=1n)return a;let z=a,y=(1n+a)/2n;while(y<z){z=y;y=(z+a/z)/2n}return z}
function val(x,p){if(!x)return 10000;let v=0;while(x%p===0){x/=p;v++}return v}
function split(s,f){let o=new Map;for(let z of s){let k=f(z);if(!o.has(k))o.set(k,[]);o.get(k).push(z)}return [...o.values()]}
function boundTerminal(S){
 const lines=new Map;for(let z of S){if(!lines.has(z.r))lines.set(z.r,[]);lines.get(z.r).push(z)}
 const rr=[...lines.keys()], H=new Map,A=new Map,eps=[1,1,-1,-1];
 for(let i of rr){H.set(i,lines.get(i).reduce((a,b)=>a+b.w,0n));A.set(i,lines.get(i).reduce((a,b)=>a>b.w?a:b.w,0n))}
 function key(x,y){return x+","+y}
 let res=0n;
 // Enumerate masks with proper accepted positions; multiply rejected-row
 // masses only for balanced words with all rejected slopes in the carrier.
 for(let i0 of rr)for(let i1 of rr)for(let i2 of rr)for(let i3 of rr){
 let ids=[i0,i1,i2,i3];if(i0*i1!==i2*i3)continue;
 for(let mask=0;mask<16;mask++){let points=[[0,0]],w=1n,ok=true;
 for(let j=0;j<4;j++)if(mask>>j&1){let next=[],seen=new Set;
 for(let [x,y] of points)for(let a of lines.get(ids[j])){
 let xx=x+a.x,yy=y+a.y,k=key(xx,yy);if(seen.has(k)){ok=false;break}
 seen.add(k);next.push([xx,yy])}if(!ok)break;points=next;w*=A.get(ids[j])}
 if(!ok)continue;
 for(let j=0;j<4;j++)if(!(mask>>j&1)){let r=ids[j],v=new Set;let hit=false;
 for(let [x,y] of points){let u=y-r*x;if(v.has(u)){hit=true;break}v.add(u)}if(!hit){ok=false;break}w*=H.get(r)}
 if(ok)res+=w;
 }}
 return res;
}
let tests=0, leaves=0, boundTests=0;
const scale=10n**18n;
for(let mask=1;mask<32;mask++){
 const slopes=[2,3,4,6,9].filter((_,j)=>mask>>j&1);
 if(slopes.length<2)continue;
 for(let variant=0;variant<2;variant++){let U=[],D=[],rows=[];
 for(let [i,r] of slopes.entries()){let X=[11*i,11*i+1,11*i+2+variant+i%2];
 for(let x of X)U.push(A(x,r*x+1000*i,r,1));
 for(let x of X)for(let y of X)D.push(A(x-y,r*(x-y),r,1));
 rows.push(A(0,0,r,1))}
 D=group(D);let eU=energy(U),eD=energy(D),eR=energy(rows);
 if(eU*eU>eD*eR)throw Error("paired-point inequality");
 const pos=D.filter(z=>z.x!==0),inCos=pos.filter(z=>val(z.r,2)===0),out=pos.filter(z=>val(z.r,2)!==0);
 let parts=[{S:inCos,c:1}];
 for(let u of split(out,z=>val(z.x,2)))for(let v of split(u,z=>val(z.y,2)))parts.push({S:v,c:27});
 parts=parts.filter(({S})=>S.length);
 // Check sqrt(E_pos) <= sum_l cost_l sqrt(E_l). Fixed-point lower/upper
 // certificates; single nonempty unchanged leaf is an exact equality.
 if(parts.length>1){
 let lower=parts.reduce((s,{S,c})=>s+BigInt(c)*root(energy(S)*scale*scale),0n);
 if(lower*lower<energy(pos)*scale*scale)throw Error("tree estimate")}
 for(let {S} of parts){leaves++;if(new Set(S.map(z=>z.r)).size<=2){
 let b=boundTerminal(S);if(energy(S)>b)throw Error("terminal carrier");boundTests++}}
 tests++
 }}
console.log("PASS m=2 physical instances="+tests+", nonempty leaves="+leaves+", exact terminal-carrier checks="+boundTests);
