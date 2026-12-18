// Node.js, exact small-instance identities supporting (not proving) Round XXIII.
"use strict";
function ok(x){if(!x)throw Error("check failed")}
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b!==0n)[a,b]=[b,a%b];return a}
function Q(a,b=1n){if(!b)throw Error("zero denominator");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}
function add(x,y){return Q(x[0]*y[1]+x[1]*y[0],x[1]*y[1])}
function mul(x,y){return Q(x[0]*y[0],x[1]*y[1])}
let rootTests=0,gridTests=0;for(let u=1n;u<=8n;u++)for(let v=1n;v<=8n;v++)if(gcd(u,v)===1n&&(u>2n||v>2n))
for(let a=-2n;a<=2n;a++)for(let b=-2n;b<=2n;b++)for(let c=-2n;c<=2n;c++)if(a||b||c){
 ok(a*v*v+b*u*v+c*u*u!==0n);rootTests++}
const g1=Q(11n,7n), g2=Q(100003n,99991n);
for(let z=1;z<3**6;z++){let h=z,S=Q(0n),nz=false; // use balanced ternary with digit map 0->0,1->1,2->-1
for(let j=0;j<2;j++)for(let i=0;i<3;i++){let d=[0n,1n,-1n][h%3];h=Math.floor(h/3);if(!d)continue;nz=true;
S=add(S,Q(d*g1[0]**BigInt(i)*g2[0]**BigInt(j),g1[1]**BigInt(i)*g2[1]**BigInt(j)))}
if(nz){ok(S[0]!==0n);gridTests++}}
const vec=[0,1,1,3,4,4],n=vec.length,a=4,t=1;
function enumerate(q,mask){let M=new Set([0]);for(let k=0;k<q;k++){let V=new Set(M);for(let z of M)for(let i=0;i<n;i++)if(!(mask&(1<<i))){V.add(z+vec[i]);V.add(z-vec[i])}M=V}return M}
function bits(x){let c=0;for(;x;x&=x-1)c++;return c}
let bans=[];for(let e=0;e<1<<n;e++)if(bits(e)<=t)bans.push(e);
let avail=Array.from({length:a+1},(_,q)=>bans.map(e=>enumerate(q,e)));
function obstruct(q,z){return avail[q].findIndex(x=>!x.has(z))}
let lists=Array.from({length:n},()=>0),classes=new Map(),chains=0,assertions=0;
function visit(i,budget){if(i<n){for(let v=-budget;v<=budget;v++){lists[i]=v;visit(i+1,budget-Math.abs(v))}return}
let w=lists.slice(),target=w.reduce((x,v,j)=>x+v*vec[j],0),y=target,depth=0,core=[];
while(true){let bi=obstruct(a-depth,y);if(bi<0)break;let E=bans[bi],idx=w.findIndex((v,i)=>v!==0&&(E&(1<<i)));ok(idx>=0);
let sign=Math.sign(w[idx]);core.push(sign*(idx+1));w[idx]-=sign;y-=sign*vec[idx];depth++;ok(depth<=a)}
ok(obstruct(a-depth,y)<0);ok(target===y+core.reduce((x,j)=>x+Math.sign(j)*vec[Math.abs(j)-1],0));
if(!classes.has(target))classes.set(target,[]);classes.get(target).push(depth);chains++}
visit(0,a);
for(let ds of classes.values())for(let L=0;L<=a;L++){
ok(ds.filter(x=>x>=L).length <=(2*t)**L*(2*n+1)**(a-L));assertions++}
console.log(JSON.stringify({rationalRootTests:rootTests,triangularTierTests:gridTests,signedBlacklistWords:chains,distinctTargets:classes.size,depthCaps:assertions}));